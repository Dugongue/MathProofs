# Witsenhausen's counterexample at the classical parameters

For independent centered Gaussian source and noise with standard deviations 5 and 1, minimize the expected squared movement divided by 25 plus squared receiver error. Denote this infimum over Borel policies by $J_*$.

Combining the shared receiver argument **conditional on the listed structural and energy estimates** with the feasible sender calculation gives

```text
0.16692231009554064768261826809585879283                 < J*
0.166922310095540647682618268095949385256673596196106783 > J*
```

The width is below $9.06\times10^{-32}$, about 65.7% smaller than the interval in [Aram Valafar's global optimality paper](https://github.com/Aram-Valafar/witsenhausen-counterexample/blob/21da23da3d27dd93b80acfa446b0d8491319ad6b/research/papers/global-optimality/global-optimality.tex). Both intervals round to the same 30 decimal places. No claim of priority, uniqueness or a closed form is made.

| Calculation | What it uses | What changes |
| --- | --- | --- |
| [Shared receiver](SharedReceiver.md) | Valafar's retained energy, band geometry and reference profile | Charges the error from decoding core and tail observations together |
| [Coupled tail](CoupledTail.md) | Valafar's movement comparison and coarser band estimates | Keeps a common outgoing action in the two movement bounds |
| [Upper bound](UpperBound.md) | Published sender coefficients from [Quartz et al.](https://arxiv.org/abs/2612.29310) | Bounds the complex denominator by posterior quantiles, reducing the grid to 11,520 positive observations |
| [Interpolation](Lower.md) | Earlier 41 node estimates in the residue method | Uses neighboring risks to raise the separate lower bound to 0.15619918401074 without the retained energy comparison |

The notes contain mathematical arguments and executable arithmetic checks. None of these extensions is Lean-verified. The scripts check numerical inequalities and do not reconstruct the input theorems. The three lower bounds are alternatives and must not be summed.

## Reproduction

Save the last Python block of each note under the indicated name. Use Python 3.12 with assertions enabled. The two rational checks use the standard library. Install `python-flint==0.9.0` for the other two. Save the pinned input linked in [Upper bound](UpperBound.md) in a separate directory named `data`.

```sh
python check.py
python coupled_tail.py
python shared.py
python -X utf8 upper.py data/Upper.py
```
