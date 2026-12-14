# Bounding the asymptotic constant for generic tensor border subrank

For the generic geometric border subrank $Q_3(n)$ of $n\times n\times n$ tensors over an algebraically closed field, put $C_3=\lim_{n\to\infty}Q_3(n)/\sqrt n$. The [variational formula](../ExactGenericBorderSubrank/Limits.md) supplies existence of the limit. We obtain the interval

$$
 \boxed{2.897090124173<C_3<2.897696}.
$$

The remaining width is below $0.021\%$ of the lower endpoint. **The exact constant remains open in this analysis.** The lower bound is the [separated construction](../ExactGenericBorderSubrank/Separated.md). The upper bound uses an exact integer calculation and the [geometric flag criterion](../ExactGenericBorderSubrank/Proof.md). These are research arguments for independent review.

## Main estimate

For $r=Q_3(n)$ put

$$
 k=\frac{445451}{10616832},\qquad
 L_k(x)=\frac{x^3-(3x-1)^3/12-k(1-x)^3}{3x}.
$$

For $x$ maximizing $L_k$ on $[2/3,1]$, or simply $x=855777/10^6$, we prove

$$
 n\ge L_k(x)r^2+\frac{xr}{2}+\frac13+\frac1{18x}.
$$

Thus $C_3\le L_k(x)^{-1/2}$. The exact candidate from the construction is $(\max L_0)^{-1/2}$ over the same interval. The calculations here decrease the coefficient of the cubic loss from $1/2$ in [the reciprocal-pair bound](../ExactGenericBorderSubrank/Reciprocal.md) to $k<0.042$. The issue is whether the loss can be removed altogether.

## Guide to the proofs

1. [The path estimate](Path.md) replaces a count of triples by an integral along six types of pairs. A midpoint recurrence and an interpolation estimate bound arbitrary paths. An exact polynomial comparison covers every endpoint. The sharp packet inequality follows whenever the sorted pair masses $\alpha\le\beta\le\gamma$ satisfy $6\alpha\ge5(\beta+\gamma-\alpha)$.
2. [The finite tensor bound](Finite.md) handles the diagonal correction and rounding to integer flags. It transfers the packet inequality to the displayed bound for $n$.
3. [An order potential](Potential.md) proves the sharp packet inequality for all six orientations under two local exclusions. [The common-row calculation](Sharp.md) gives an explicit additional deficit in a restricted family. These arguments are independent of the large computation.
4. [Endpoint deletion](Endpoint.md) shows that no finite packet system attains the unrestricted packet supremum. If that supremum exceeds $1/12$, all three omission classes must persist along every maximizing sequence. In conjunction with the path estimate, such sequences must also remain sufficiently unbalanced.

The final example in [Path.md](Path.md) proves that one relaxation in the computation can itself cost $1/24$ in normalized units. The relaxation allows the amount of full mass used to change independently at each step. A finer grid alone cannot recover the conjectured constant. The potential argument preserves some of the dependence between steps.

## Reproducing the certificate

Use a C++17 compiler, Python 3.10 or later with assertions enabled, and a 64-bit environment with at least 1 GiB available. Run the following in this directory.

```text
g++ -O3 -std=c++17 Midpoint.cpp -o Midpoint
python Triangles.py ./Midpoint
```

On Windows use the executable name `Midpoint.exe` as the Python argument. The principal check uses only the Python standard library. It computes $2\,072\,671\,875$ states, verifies all $1\,717\,548$ coefficient comparisons and checks the rational decimal bounds. Expected maxima are $445451/10616832$ and $-60779/56623104$ for the full and near-balanced domains.

For a small independent check of the recurrence and coefficient calculation, install SymPy and run `python CrossCheck.py ./Midpoint`. This compares direct rational optimization and interpolation at grid size four, with expected maximum $8519/65536$. The small check tests the arithmetic implementation only. The interpolation error estimate in the proof uses grid size 48.

Run `python PotentialChecks.py` and `python SharpChecks.py` for additional finite tests of the local inequalities. These examples supplement the analytic arguments.

## Background

The general growth bound is due to [Biaggi, Chang, Draisma and Rupniewski](https://arxiv.org/abs/2402.10674). [Oneto and Ventura, Question 15](https://doi.org/10.1007/s40574-025-00472-9) ask for the generic border subrank in arbitrary formats. Here the numerical question concerns the leading constant in the equal three-factor case.
