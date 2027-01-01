# Positivity of the partial diagonal sum and of sparse full-rank matrix counts

## The result

Write $[i]=1+q+\cdots+q^{i-1}$ for $i\ge1$, $[i]!=\prod_{j=1}^i[j]$ and $[0]!=1$. For $m\ge 2n$,

$$
\boxed{\displaystyle
\frac{1}{q^n [m-n]!}
\sum_{i=0}^n(-1)^i\binom ni[m-i]!\ \in\ \mathbb N[q].}
\tag{1}
$$

Here $\mathbb N$ includes zero. The constant coefficient of the quotient is $1$. At $m=2n$, this proves [Lewis and Morales, Conjecture 6.8](https://arxiv.org/pdf/1707.08192#page=24), also posed as [OPAC-012](https://www.samuelfhopkins.com/OPAC/files/blog.pdf#page=15). The [OPAC discussion](https://realopacblog.wordpress.com/2019/09/30/matrix-counting-over-finite-fields/) records an earlier proposed solution communicated by Dave Anderson. In the matrix formulation the forbidden cells are a matching of size $n$ in a $2n$ by $2n$ square.

We prove (1) by placing disjoint sets of inversion sequences inside the set counted by the leading factorial. The same placement works with a family of terms omitted. This gives a second theorem for sparse boards, including a range of [Conjecture 6.9](https://arxiv.org/pdf/1707.08192#page=24).

## A packing of prefixes

Let $r=m-n$. An inversion sequence in the order used here is a word $(d_1,\ldots,d_n)$ with $0\le d_i\le m-i$. Its weight is $q^{\sum_i d_i}$. The enumerator is $[m]!/[r]!$.

For each $1\le h\le j\le n$, we can choose $\binom{j-1}{h-1}$ prefixes of length $h$ and digit sum $m-j-h+1$ so that all chosen prefixes, across all pairs, have disjoint sets of extensions.

Indeed, choose the first $h-1$ digits as any weak composition of a number at most $r-h+1$ into $h-1$ parts. There are $\binom r{h-1}$ choices, by adding a slack part. This is at least $\binom{j-1}{h-1}$. Retain that many choices for this pair and put

$$
d_h=r-h+1-\sum_{i<h}d_i+(n-j).
$$

The earlier digits all satisfy their bounds, and $0\le d_h\le m-2h+1\le m-h$. The first index $i$ at which $i+\sum_{a\le i}d_a\ge r+1$ is exactly $h$. The excess there is $n-j$. Hence any extension determines both $h$ and $j$ and then the chosen prefix. This also works at $h=1$, with one empty initial segment.

Consequently for arbitrary integers $0\le c_{h,j}\le\binom{j-1}{h-1}$,

$$
\frac{[m]!}{[r]!}+
\sum_{1\le h\le j\le n}(-1)^h c_{h,j}
q^{m-j-h+1}\frac{[m-h]!}{[r]!}
\ \in\ \mathbb N[q].
\tag{2}
$$

Delete the extensions of the indicated prefixes for odd $h$, then add the enumerators for even $h$. All prefixes have positive digit sum since $m\ge 2n$. The constant coefficient is therefore $1$.

## Finite differences

Define

$$
B_j(m)=q^{-j}\sum_{i=0}^j(-1)^i\binom ji[m-i]!.
$$

Initially we work in Laurent polynomials. We have $B_0(m)=[m]!$ and $B_j(m)=q^{-1}(B_{j-1}(m)-B_{j-1}(m-1))$. Thus the differences $D_j(m)=B_j(m)-B_{j-1}(m)$ satisfy the same recurrence for $j\ge2$. Since $D_1(m)=-q^{m-1}[m-1]!$, iterating it gives

$$
D_j(m)=\sum_{h=1}^j(-1)^h\binom{j-1}{h-1}
 q^{m-j-h+1}[m-h]!.
$$

Indeed the shift $m\mapsto m-1$ occurs $h-1$ times among $j-1$ steps. Sum over $j=1,\ldots,n$ and use (2) to get (1), including the empty case $n=0$.

## Sparse boards

Let $B$ be a set of $n$ forbidden cells in a $p$ by $m$ rectangle, $p\le m$. A pivot $e=(u,v)$ in $B$ is eligible if for every $(i,v),(u,j)\in B$ we have $(i,j)\in B$. Denote by $B-e$ deletion of the cell alone and by $B/e$ removal of its entire row and column. Suppose one can recursively choose an eligible pivot and continue on **both** smaller boards until the boards are empty.

This hypothesis holds if rows and columns can be ordered so that the northwest, southwest and southeast cells of any rectangle in the board force its northeast cell. Take the leftmost cell of the lowest nonempty row. The hypothesis makes it eligible, and deletion cannot remove a required northeast cell since there is no occupied row below it. Contraction preserves the property by restriction. In particular this covers skew Ferrers diagrams, whose row intervals have both endpoints weakly decreasing down the rows. Forests in the row-column incidence graph also qualify, by choosing an edge incident with a leaf at each step.

For a prime power $q$ let $M_p(\overline B,q)$ count full-row-rank matrices over $\mathbb F_q$ zero on $B$, divided by $(q-1)^p$. If $m\ge 2n$, then

$$
\boxed{\displaystyle
M_p(\overline B,q)=q^{\binom p2}\frac{[m-n]!}{[m-p]!}\,P_B(q),
\qquad P_B(q)\in\mathbb N[q],\qquad P_B(0)=1.}
\tag{3}
$$

When $p<n$, the displayed factorial ratio is interpreted as a rational function. In that case the full count still has nonnegative polynomial coefficients by the packing argument with word length $p$ below.

To prove this, let $M_i(B,q)$ be the number of rank $i$ matrices **supported on** $B$ divided by $(q-1)^i$. Put

$$
F_B(m)=q^{-|B|}\sum_i(-1)^i M_i(B,q)[m-i]!.
$$

The [full-rank complement identity, Corollary 2.2 of Lewis and Morales](https://arxiv.org/pdf/1707.08192#page=6), gives $M_p(\overline B,q)=q^{\binom p2}F_B(m)/[m-p]!$. For an eligible pivot, splitting according to its vanishing gives

$$
M_i(B,q)=M_i(B-e,q)+q^{|B|-1-|B/e|}M_{i-1}(B/e,q).
$$

The negative-index term is zero. For a nonzero pivot the remaining entries on its row and column are free at occupied cells. The Schur complement changes only cells permitted by the eligibility condition and decreases rank by one. The $q-1$ pivot choices account for the normalization. It follows that

$$
F_B(m)=q^{-1}\big(F_{B-e}(m)-F_{B/e}(m-1)\big).
$$

For the empty board $F_\varnothing(m)=[m]!$. Subtract this common term by setting $E_B(m)=F_B(m)-[m]!$. At each nonempty node the recurrence becomes

$$
E_B(m)=-q^{m-1}[m-1]!+
q^{-1}\big(E_{B-e}(m)-E_{B/e}(m-1)\big).
$$

Expand until reaching empty boards. A nonempty node reached after $j-1$ choices, of which $h-1$ were contractions, contributes

$$
(-1)^h q^{m-j-h+1}[m-h]!.
$$

Each operation removes at least one cell, so $j\le n$. There are at most $\binom{j-1}{h-1}$ such nodes, since the choices determine the path after fixing the pivots. Also $h\le p$, since a nonempty node still needs a row. Now (2) gives $P_B=F_B(m)/[m-n]!$ as in (3). When $p<n$, take words only through digit $p$ in the packing. All required prefixes have length at most $p$, and their extension enumerators now have denominator $[m-p]!$. Thus $F_B(m)/[m-p]!$ also has nonnegative coefficients.

For a matching, both branches remove exactly one cell at each step, so the multiplicities are the full binomial coefficients. Equivalently $M_i(B,q)=\binom ni$, giving (1) directly from (3). The sparse theorem treats full row rank under its stated size and pivot hypotheses. General skew forbidden boards in the permutation conjecture can have more than half the ambient side length in cells.
