# Every term is essential in a one-mode refit of Smirnov’s degeneration

Let \(M\in A\otimes B\otimes C\) be the \(3\times3\) matrix multiplication tensor, with each factor of dimension nine. Label the twenty Laurent rank-one terms in Smirnov’s Table 6 by \(a_i(t)\otimes b_i(t)\otimes c_i(t)\) in its printed order. [Smirnov, 2013, Table 6](https://www.mathnet.ru/links/ce947105ec395002a3a242eefe3cea77/zvmmf9955.pdf#page=13)

**Theorem.** Fix any one of the three modes and delete any one of the twenty terms. Keep the other two factors of each surviving term fixed as functions of \(t\). No choice of the nineteen free factors gives a family with limit \(M\) as \(t\to0\). This holds for arbitrary complex-valued free factors on a punctured neighborhood whenever the assembled tensor has a limit, and for arbitrary formal Laurent or Puiseux series with a regular assembled tensor. With all twenty terms present, Smirnov’s formula attains \(M\).

The obstruction also holds under arbitrary perturbation of the two retained modes that preserves each factor’s normalized Taylor coefficients through degree three. Normalize a factor by dividing out its leading power of \(t\). The coefficients in the free mode remain unrestricted.

## An exact criterion for the fixed pair problem

Assume the first mode is free and put \(w_i(t)=b_i(t)\otimes c_i(t)\) for the surviving terms. The other choices follow by permuting the modes. Independently multiply each \(w_i\) by a power of \(t\) so that it is polynomial with nonzero constant term. This preserves every nonzero-parameter span and permits an inverse rescaling of its free factor.

Over \(\mathbb Q(t)\), reduce the normalized polynomial generators as follows. If their constant terms have a nonzero scalar relation \(\sum_i\lambda_i w_i(0)=0\), choose an index \(j\) with \(\lambda_j\ne0\) and maximal polynomial degree among the participating columns. Replace the \(j\)-th column by \(t^{-d}\sum_i\lambda_i w_i(t)\), where \(d\ge1\) is the least exponent with a nonzero coefficient in the sum. Drop that column if the sum vanishes identically. The operation preserves the span over \(\mathbb Q(t)\). The sum of the degrees plus one over all columns decreases, since the new degree is smaller than the chosen degree. This terminates with polynomial generators \(q_1,\dots,q_s\) with linearly independent constant terms.

Let \(L=\operatorname{span}\{q_i(0)\}\). A coordinate minor of the \(q_i\) is invertible at zero. For any regular slice \(v(t)\) in their span, apply the inverse of this minor to the corresponding coordinates of \(v(t)\). This gives regular coefficients and proves \(v(0)\in L\). The same argument uses continuity of the inverse minor when \(v(t)\) is arbitrary and converges in the complex topology. Conversely, every \(v\in L\) lifts by using constant coefficients in the \(q_i\). The reductions express these generators in the original pair columns with Laurent coefficients. Applying this argument to each slice shows that a refit exists exactly when the slice space \(M(A^*)\) is contained in \(L\). This tests all refits without a degree or pole bound on the free factors.

## Stability under higher-order perturbations

Some directions in \(L\) already have regular lifts with poles of order at most three in their coefficients on the normalized pair columns. Write \(N_3\) for the span of the limits of all such lifts. Coefficients of positive degree contribute nothing at zero, so it suffices to consider combinations \(\sum_i\sum_{j=0}^3 t^{-j}x_{ij}w_i(t)\), with \(i\) ranging over the surviving terms. Let \(H_-\) and \(H_0\) be the linear maps from the scalar coefficients \(x_{ij}\) to the negative and constant Laurent coefficients of that combination. Then \(N_3=H_0(\ker H_-)\). For the target slice space \(M(A^*)\), the dimension of \(N_3+M(A^*)\) is the rank of the stacked map \((H_-,H_0)\) augmented with the target slices in the constant block, minus \(\operatorname{rank}(H_-)\). This follows by projecting the augmented column span onto its negative-coordinate block and counting the kernel there.

In every one of the sixty cases the resulting dimension is twenty. If the normalized retained factors agree through degree three, then their pair columns differ by \(O(t^4)\). Every lift with coefficient pole order at most three still has the same limit, since the change in the lift is \(O(t)\). Any proposed refit of the target slices must lie in the span of the same nineteen perturbed pair columns. All these regular lifted vectors and the refitted target slices consequently have joint rank at most nineteen for nonzero \(t\), and the same bound at zero by closedness of the rank condition. This contradicts the calculated dimension twenty. The argument works for either ordinary limits or formal coefficients.

## Reproducible calculation

The data in [SmirnovTable6.txt](SmirnovTable6.txt) are the Laurent coefficients of the published formula transcribed in its original output, left-input and right-input order. The identity check uses integer arithmetic. All negative powers cancel, and the constant terms are exactly the twenty-seven matrix multiplication coefficients. The refit checker uses rational arithmetic and computes each limit space by the operations above. For each of the sixty cases the limit space has dimension nineteen and adding the target slices increases its dimension to twenty. The stacked ranks independently verify the dimension twenty for the lifts with coefficients of pole order at most three.

Run the two checks from this folder with Python 3.

```sh
python -B check_smirnov_table6.py
python -B check_fixed_pairs.py
```

## Independent obstruction certificates

For each deletion and choice of free mode, [SmirnovDualCertificates.txt](SmirnovDualCertificates.txt) gives a polynomial covector \(f(t)\) in the fixed pair coordinates and a target slice \(m\). The verifier checks \(f(t)w_i(t)=0\) as an exact Laurent identity for every surviving pair, and \(f(0)m\ne0\). Were a refitted slice to converge to \(m\), the continuity of \(f(t)\) would give \(f(0)m=0\). The witnesses have degree at most four, and their direct verification needs only integer addition and multiplication. This gives a separate check of the fixed-pair obstruction.

```sh
python -B check_smirnov_dual.py
```
