# Exact threshold for all iterated hyperjumps at once

Use the order tests $\mathcal C_\alpha$ and ordinals $\kappa_X$ of [The first ordinal that suffices](Ordinals.md). Let $X\in\mathcal C_{\kappa_X}$. This includes the computable starting point. It also includes the coanalytic singleton witnesses obtained there.

Take every index $e$ for an $X$-computable presentation of a well-order on a subset of the natural numbers. At each valid position $a$ form

$$
O_{e,a}=X\oplus\bigoplus_{b<_e a}H_{e,b},\qquad
H_{e,a}=H(O_{e,a}).
$$

The hyperjump $H$ is the path-existence problem for oracle trees. Let $U(X)$ record $X$, every validity bit and all rows $H_{e,a}$ with zeros on invalid or absent rows. Set

$$
\beta_X=\sup_{e,a\ {\rm valid}}\kappa_{O_{e,a}} .
$$

**Theorem.** The first threshold for the whole table $U(X)$ is exactly $\beta_X$. More precisely,

$$
\kappa_X\le\beta_X<\kappa_{U(X)},\qquad
\mathcal C_{\beta_X}=\Delta^1_1(U(X)).
$$

Every individual tower join has degree strictly below the table. Iterating the whole-table operation and taking effective countable joins produces a single $\Delta^1_2$ probability strictly above all the finite iterations, including the earlier construction that takes one ordinary jump above the first table.

## Proof of the threshold

A singleton order supplies a row with base equivalent to $X$, giving the first inequality. Given a well-order $L$, existentially supply the table and the following certificates.

* Certify the $X$ column by its simultaneous order tests.
* Invalidity of a proposed order is analytic in $X$, allowing a failure of totality or of the linear-order rules, or an infinite descent. Use the tree representation of [Basis](Basis.md). Certify invalidity by a path, validity by decreasing labels in $L$ on this failure tree.
* For a valid row, certify each positive bit by a path through the indicated tree and each negative bit by decreasing labels in $L$. Read oracle answers from the proposed earlier rows.

One real can supply all these data. The check is arithmetic after the existential witnesses are given. Truth persists under embeddings of $L$. On every well-order the checks force correctness, first for validity and then by induction through each valid presentation. Once $|L|\ge\beta_X$, every required well-founded tree has a node order embeddable in $L$, by the definition of the corresponding $\kappa$ and the node-order argument in [Ordinals](Ordinals.md). Thus $U(X)\in\mathcal C_{\beta_X}$.

Conversely the table can present $\beta_X$. List all valid rows and all programs for well-orders relative to their respective bases, using the associated hyperjump to recognize validity. More precisely enumerate the pairs of indices in natural-number order with empty summands for invalid entries. Form the ordinal sum. Every finite partial sum is below $\beta_X$. To see this, choose the greatest of the finitely many relevant $\kappa_O$. Every smaller type has a presentation computable in that one $O$ by restriction to an initial segment. Hence so does the finite sum. The partial sums are cofinal by construction. This proves $\beta_X<\kappa_{U(X)}$ and the class equality follows from the substitution law.

If $\alpha<\beta_X$, choose a row with $\alpha<\kappa_{O_{e,a}}$. Every member of $\mathcal C_\alpha$ is $\Delta^1_1(O_{e,a})$ but the row $H(O_{e,a})$ is not. It is computable from the table. This proves minimality. Finally any given valid order can be extended effectively by a last point. The new last row computes the hyperjump of the old tower with $X$, strictly above that tower. The table contains both. This argument also shows $\beta_X>\kappa_X$ by taking a two-point order.

## Beyond repeating the construction a fixed number of times

Start with $X_0$ computable and put $X_{n+1}=U(X_n)$. The theorem applies at each step since $X_{n+1}\in\mathcal C_{\beta_{X_n}}$ with $\beta_{X_n}<\kappa_{X_{n+1}}$. For $Y=\bigoplus_n X_n$ put $\gamma=\sup_n\kappa_{X_n}$. Then

$$
\min\{\alpha:Y\in\mathcal C_\alpha\}=\gamma,
\qquad \mathcal C_\gamma=\Delta^1_1(Y).
$$

For the upper bound use one simultaneous certificate for all steps, reading the preceding input directly from the proposed table. All required tree orders fit by $\gamma$, and soundness follows by induction on $n$. For the lower bound any smaller ordinal misses some $H(X_n)$, which occurs up to uniform oracle coding in $X_{n+1}$. The join presents $\gamma$ by summing the valid $X_n$-computable orders, using $X_{n+1}$ to decide validity. The same finite-sum proof applies. Thus $\gamma<\kappa_Y$, proving the class equality and permitting the process to continue with $U(Y)$.

There is a useful generalization. Use any fixed nonempty computable well-order $P$. At position $a$ take the join $B_a$ of all preceding outputs and put $Y_a=U(B_a)$. Write $Y_P$ for the full join. Its exact first threshold is

$$
\sup_{a\in P}\beta_{B_a}.
$$

Indeed the same table certificate can address every position by its integer label, without expanding any definitions recursively. Earlier outputs in each proposed base are literal columns. Soundness is induction on $P$, and the displayed supremum supplies all decrease labels. Each row gives the same lower bound argument. Summing all orders from all rows gives a presentation of this supremum computable from $Y_P$. This proof applies also to each initial segment, which supplies the hypothesis on each $B_a$ by induction, with the empty base computable. No recognition of valid presentations of $P$ is needed.

By [Basis](Basis.md), $p_{Y_P}$ is the conditional probability of a single relatively open $\Delta^1_2$ test. The fixed dyadic scaling there gives the same degree for a raw Gaussian probability. This is an exact threshold for recovering the coded bits by order tests. It does not assign the ordinal as a topological rank of the open set.
