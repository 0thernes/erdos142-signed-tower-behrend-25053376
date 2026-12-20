# Signed-tower claims and their domains

The [main file](SignedTowerBehrend/Main.lean) uses the namespace `SignedTowerBehrend`. Each eventual conclusion has its own existential threshold. All coefficients below are exact decimals in their respective declarations.

| ID | Statement | Lean evidence |
|---|---|---|
| B6-C1 | Eventually $N\,2^{-2.5053376\sqrt{\log_2 N}}\le r_3(N)$. | `behrend_signed_tower_rothNumberNat` |
| B6-C2 | Eventually a subset of $\{1,\ldots,N\}$ satisfying `ThreeAPFree` has at least the size in C1. | `behrend_signed_tower_Icc_ThreeAPFree` |
| B6-C3 | Eventually $N\exp(-2.0858304\sqrt{\ln N})\le r_3(N)$. | `behrend_signed_tower_natLog` |
| B6-C4 | For each odd $m\ge3$ and all sufficiently large $n$, a set in $(\mathbb Z/m\mathbb Z)^n$ has at least $(0.580517m)^n$ elements and satisfies the project's [`ThreeAPFreeZMod`](SignedTowerBehrend/Defs.lean). | `behrend_signed_tower_odd_modulus` |
| B6-C5 | For $0<\delta<1/100$, the trimmed tower rooted at $(0,0)$ admits a lattice-block potential at depth $d$. The loss bound $7(d+1)\delta$ requires a valid flag, $-3/8\le z\le5/8$ and distance at least $\delta$ from the flag's cut. | [`exists_trimTower_isLatticeBlock` and `volume_inTower_sdiff_inTrimTower_le`](SignedTowerBehrend/TowerGeom.lean) |
| B6-C6 | The grid has size 8,192. The certified rational rate is $5805171/10^7$. The strict rate used in the main integer transfer is $58051709/10^8$. | [Witness](SignedTowerBehrend/WitnessData.lean), [main proof](SignedTowerBehrend/Main.lean), [independent rational replay](oracle_receipt.json) |
| B6-C7 | The inequalities $2.5053376<2.50735$ and $2.5053376<2.5053379476$ are decimal comparisons. A separate theorem gives $N\,2^{-2.50735\sqrt{\log_2 N}}<r_3(N)$ eventually. | `beats_strijker_250735`, `beats_zachl111_25053379476` and `beats_strijker_250735_asymptotic` |
| B6-C8 | For every real $C>2.5053376$ the eventual inequality in C1 also holds with $C$ in the exponent. The threshold may depend on $C$. | `behrend_signed_tower_asymptotic` |

## What the older comparisons cover

C7 compares constants included in the source. [Lewis's interpolation manuscript](https://github.com/ZachL111/erdos-142/blob/51801158fdfaca691de9aa423e6a38eec4c5013b/tower-interpolation/main.tex#L77-L98) instead uses $\mu=0.580518528100$. The corresponding thresholds are $\sqrt{8\log_2(1/\mu)}<2.505331884336507$ and $\sqrt{8\ln(1/\mu)}<2.085825612784763$. Both are smaller than the coefficients proved here. The manuscript includes an $o(1)$ term, and [describes its formal checks separately](https://github.com/ZachL111/erdos-142/blob/51801158fdfaca691de9aa423e6a38eec4c5013b/tower-interpolation/main.tex#L825-L828).

The [challenge file](PalomarChallenge.lean) gives five placeholder proofs. The [solution](PalomarSolution.lean) supplies the corresponding results. [The 18 reports](AXIOMS.txt) cover selected main declarations and their dependencies. This project claims neither a numerical record nor a solution of the asymptotic problem.
