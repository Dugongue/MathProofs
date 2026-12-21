# No multiplicity obstructions for a single padded orbit at sufficiently large polynomial padding

Work over $\mathbb C$. Let $\Omega_n$ be the affine orbit closure of the determinant of size $n$ in $\operatorname{Sym}^n V^*$, with $\dim V=n^2$. Let $Z$ be the affine orbit closure of a **fixed** form $L^{n-m}f$, where $L$ is linear and $f$ is homogeneous of degree $m$ and uses at most $r$ variables. Use polynomial weights on the coordinate rings. Write $M_Y(\lambda)$ for the multiplicity of the irreducible polynomial representation of highest weight $\lambda\vdash nd$ in $\mathbb C[Y]_d$.

**Theorem.** Suppose $m\ge1$, $r\ge16m$ and $n\ge (16r)^8$. Then in all coefficient degrees and at all partitions,
$$
                         M_Z(\lambda)\le M_{\Omega_n}(\lambda).
$$
In fact whenever $M_Z(\lambda)>0$ and $S=nd-\lambda_1>n$ the inequality is strict. For $S\le n$ the determinant multiplicity equals the ambient multiplicity.

In particular take $r=m^2$ for $m\ge16$. The full multiplicity test in the padded permanent versus determinant problem cannot prove a superpolynomial lower bound, whether padding is internal or independent. A single polynomial bound on the determinant size suffices for all coefficient degrees, including degrees arbitrarily large compared with the matrix size. The statement for general $m$ follows with $r=\max(16m,m^2)$.

This comparison does **not** imply orbit containment. Even when two multiplicities agree, the corresponding kernels in the ambient multiplicity space can differ. Nor does the argument compare with a union of orbits of varying $f$.

[Bürgisser, Ikenmeyer and Panova](https://arxiv.org/abs/1604.06431) treated occurrence in the full orbit closure and left multiplicities open. See also [Multiplicity gaps and degree bounds](https://hexagonmath.org/pdf/2612.00479v1) on multiplicity comparisons for particular directions, degree ranges and padding conventions. The argument here uses the [quadratic-weight construction and trace calculation](RepWeights.md). The additional observation is that on some **single** column height there is room to fit many algebraically independent functions of different widths. Matching total width then multiplying by a single nonzero vector for the residual shape yields a simultaneous lower bound for arbitrary shapes.

## 1. The upper bound

We may assume $M_Z(\lambda)>0$. By the column argument in [the occurrence proof](RepWeights.md), the tail $\mu=(\lambda_2,\lambda_3,\ldots)$ has height at most $r$ and area $S\le md$. If $S\le n$, the trace calculation there gives the conclusion. Henceforth $S>n$.

Use the first $r+1$ coordinates $t,y_1,\ldots,y_r$. A highest-weight polynomial of weight $\lambda$ only uses coefficient variables supported in these coordinates, as follows from its diagonal weight. The form defining $Z$ uses at most $r+1$ variables including $L$. Call that form $p$. A highest-weight polynomial restricted to $Z$ is determined by its values on
$$
                  p(t v_0+\sum_{i=1}^r y_i v_i)
$$
where each $v_i$ is a vector of $r+1$ scalar variables. Indeed every orbit element after setting the other coordinates to zero has this shape, and the orbit is dense. The evaluation has degree $\lambda_{i+1}$ in each $v_i$, including $\lambda_1$ in $v_0$.

Every coefficient monomial of weighted tail degree $S$ contains at most $S$ factors other than the leading coefficient. All evaluations thus share the nonzero factor $p(v_0)^{\max(0,d-S)}$. After dividing these polynomials by that factor the degree in $v_0$ is at most $nS$ regardless of $d$. Counting possible exponents separately now gives
$$
             M_Z(\lambda)
             \le (nS+1)^{r+1}(S+1)^{r(r+1)}
             \le (S+1)^{(r+1)(r+2)}.                         \tag{1}
$$
Here and throughout multiplicity equals highest-weight space dimension, and highest-weight vectors in a quotient lift by complete reducibility. The common factor removal is important since $d$ has no upper bound in terms of $S$.

## 2. Many rectangular tails in one algebra

Fix any height $1\le h\le r$. Set $K=8r^2$ and
$$
                  k_j=16m+2j,\qquad 1\le j\le K .
$$
For every $j$ we will construct a polynomial $Q_j$ of degree $h+1$ on forms, with highest weight
$$
                  ((h+1)n-hk_j,k_j,\ldots,k_j)
$$
where $k_j$ occurs $h$ times. On the determinant closure all $K$ functions will be algebraically independent.

Take $k_j$ columns of height $h+1$, assigning label $i$ to row $i$ for $i=0,\ldots,h$. Append singleton columns on the right, using $n-k_j$ copies of each label. As in the [occurrence proof](RepWeights.md), alternate in each column on the initial basis vectors and group positions by label to pair against $h+1$ copies of the input form. This gives $Q_j$, of the indicated highest weight once nonvanishing is shown.

Consider the family
$$
                 t^n+\sum_{i=1}^{h}\sum_{j=1}^K z_{ij}t^{n-k_j}y_i^{k_j}.
$$
It belongs to $\Omega_n$. Indeed the cycles with a common central vertex as in the occurrence proof use at most $1+h K\max_j k_j\le1+160r^5\le n$ vertices. That is, put $t$ on the diagonal, and for each summand add a directed cycle of length $k_j$ with edges labeled by $y_i$, one carrying also a signed scalar. The cycles are otherwise vertex-disjoint, so the determinant has just the terms indicated.

Each label of $Q_j$ has capacity $k_j$ outside singleton columns. Terms with larger $k$ cannot appear. Moreover the coefficient of $\prod_{i=1}^h z_{ij}$ is nonzero. Select one pure leading term and one displayed term for each of the $h$ variables with exponent $k_j$. Each assignment requires the same permutation in every nonsingleton column, since the $k_j$ copies of each $y_i$ must all be in those columns. As $k_j$ is even every sign is positive, and symmetric pairing only adds positive factors. Thus the restriction of $Q_j$ depends nontrivially on a fresh set of variables unavailable to the earlier $Q$'s. Induction gives algebraic independence. More precisely, at each step a nonconstant polynomial in the fresh variables is transcendental over the field of rational functions in the earlier variables.

## 3. Matching widths

Some height $h$ occurs in at least $S/r^2$ columns of $\mu$, since
$$
 S=\sum_{i=1}^r i c_i\le r^2\max_i c_i
$$
for column counts $c_i$. Use this $h$ for Section 2. For each vector of exponents $0\le b_j\le\lfloor S^{1/4}\rfloor$ take the monomial $\prod_j Q_j^{b_j}$. Its tail is a rectangle of height $h$ and width
$$
            B=\sum_j b_j k_j
              \le 160r^4 S^{1/4}\le S/(2r^2),
$$
using $S>(16r)^8$. Its total coefficient degree is
$$
                (h+1)\sum_j b_j\le hB/(8m)\le d/8 .
$$
There are more than $S^{2r^2}$ monomials, and at most $S+1$ widths. Choose a common width with more than $S^{2r^2}/(S+1)$ monomials. We need not fix their degrees, since multiplication by a power of the leading coefficient makes all degrees equal to the largest of them, say $D$. The resulting functions remain independent on the displayed family because the leading coefficient there is one. They have the same highest weight.

Remove $B$ columns of height $h$ from $\mu$ to obtain a partition of area $S'=S-hB\ge S/2$. The [block construction](RepWeights.md) realizes this residual tail by a single highest-weight polynomial nonzero on $\Omega_n$ at degree
$$
                      D'\le3 S'/r\le3d/16.
$$
Indeed $S'\ge80r^2$, so one may form complete groups of columns exactly as in that proof, even if $S'\le n$.

Multiply all normalized monomials by this one polynomial and then by the leading coefficient to power $d-D-D'$. They remain independent because the coordinate ring of the irreducible variety $\Omega_n$ is an integral domain and both multipliers are nonzero there. The new functions have degree $d$ and tail $\mu$, hence weight $\lambda$. Thus
$$
      M_{\Omega_n}(\lambda)>
          \frac{S^{2r^2}}{S+1}>
          (S+1)^{(r+1)(r+2)}
          \ge M_Z(\lambda).
$$
For the strict numerical inequality use $S+1\le S^{5/4}$ and $r\ge16$. This proves the theorem.
