# Signed-tower lower bounds for three-term progression-free sets

[Lean proofs](SignedTowerBehrend/Main.lean) · [Statements and evidence](CLAIMS.md) · [Paper](paper/main.pdf) · [LaTeX](paper/main.tex) · [Checksums](CHECKSUMS.sha256)

Alexander Stephen Donahue · [ORCID 0009-0006-8168-9648](https://orcid.org/0009-0006-8168-9648) · [Apache-2.0](LICENSE) · AI-assisted, unrefereed preprint

Let $r_3(N)$ be the largest size of a subset of $\{1,\ldots,N\}$ containing no nonconstant three-term arithmetic progression. For all sufficiently large $N$, this repository proves in Lean 4.34.1 with Mathlib that

$$
r_3(N)\ge N\,2^{-2.5053376\sqrt{\log_2 N}}.
$$

The [main declarations](SignedTowerBehrend/Main.lean) use Mathlib's `rothNumberNat` and also give a witness in `Finset.Icc 1 N` satisfying `ThreeAPFree`. In natural logarithms the proved lower bound is $N\exp(-2.0858304\sqrt{\ln N})$. The threshold for $N$ is existential. The asymptotic formula asked for in [Erdős problem 142](https://www.erdosproblems.com/142) remains open.

## Numerical comparison and proof scope

Smaller positive coefficients give stronger lower bounds at a common logarithm base. The old comparisons in the paper and Lean source use fixed benchmarks. They do not establish current priority.

| Source | Binary coefficient | Evidence |
|---|---|---|
| This repository | $2.5053376$ | [Lean proof of the eventual integer inequality](SignedTowerBehrend/Main.lean) |
| Zachary J. Lewis, *Interpolation in the two-regime torus tower* | $C_{4c}+o(1)$ with $2.505331884336506<C_{4c}<2.505331884336507$ | [Theorem 1.1](https://github.com/ZachL111/erdos-142/blob/51801158fdfaca691de9aa423e6a38eec4c5013b/tower-interpolation/main.tex#L77-L98) and [scope of the Lean supplement](https://github.com/ZachL111/erdos-142/blob/51801158fdfaca691de9aa423e6a38eec4c5013b/tower-interpolation/main.tex#L825-L828) |

Lewis reports a smaller asymptotic coefficient. His [table](https://github.com/ZachL111/erdos-142/blob/51801158fdfaca691de9aa423e6a38eec4c5013b/COMPARISON.md#L79-L96) rounds the threshold to `2.5053318843`, slightly below the exact value. The stated $o(1)$ bound gives any fixed coefficient strictly above the threshold for sufficiently large $N$. For example, $2.505332$ qualifies. The supplement checks selected calculations. The transfer to integers is a written proof. This comparison evaluates the stated constants and scope, without independently certifying that argument.

The declaration `beats_zachl111_25053379476` checks only $2.5053376<2.5053379476$. The separate declaration `beats_strijker_250735_asymptotic` proves an eventual strict bound at $2.50735$. See [the claim table](CLAIMS.md) for the domains, including the odd-modulus result.

## How the checks fit together

The [geometric proof](SignedTowerBehrend/TowerGeom.lean) constructs a potential on a trimmed tower. [Piecewise linear estimates](SignedTowerBehrend/PiecewiseLinear.lean) and the [witness data](SignedTowerBehrend/WitnessData.lean) support the rate calculation. The [lattice argument](SignedTowerBehrend/LatticeBridge.lean) connects the construction to integer sets. The [Python verifier](verify_signed_tower_8192.py) checks the rational witness independently. Its [receipt](oracle_receipt.json) records 10,994 inactive and 5,398 active checks.

The [challenge template](PalomarChallenge.lean) intentionally contains five `sorry` placeholders. The [solution](PalomarSolution.lean) imports the main proof and supplies the five matching results. The [dependency audit](SignedTowerBehrend/VerifyAxioms.lean) imports the main proof and checks 18 named declarations. Each [recorded report](AXIOMS.txt) lists `propext`, `Classical.choice` and `Quot.sound`. The [hosted run at bf376ff7](https://github.com/0thernes/erdos142-signed-tower-behrend-25053376/actions/runs/50676026823) covers the unchanged proof sources preceding this documentation revision.

## Reproduce

From a clean checkout, use Python 3.12, elan with the pinned Lean version, GNU sha256sum and diff. The [workflow](.github/workflows/ci.yml) also builds the challenge and solution separately.

~~~sh
sha256sum --check --strict CHECKSUMS.sha256
python3 -I -B verify_signed_tower_8192.py
git diff --exit-code -- oracle_receipt.json
lake exe cache get
lake build SignedTowerBehrend PalomarSolution
lake env lean SignedTowerBehrend/VerifyAxioms.lean > axioms.actual
diff -u AXIOMS.txt axioms.actual
~~~

Cite the exact Git revision with the [citation metadata](CITATION.cff). A hash checks file identity relative to a trusted manifest. Neither the experiments nor the formal checks determine priority or peer review.
