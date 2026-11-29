# A matching proof of Ardonne's Pfaffian identity

Eddy Ardonne asked for a combinatorial derivation of the identity he obtained from Ising conformal field theory. The proof below uses signed perfect matchings. [MathOverflow 467010](https://mathoverflow.net/questions/467010/combinatorial-interpretation-of-a-pfaffian-identity)

Let $n$ be positive and even, let $z_1,\ldots,z_n,a,b$ be pairwise distinct, and put

\[
c=a-b,\qquad u_i=z_i-a,\qquad v_i=z_i-b,\qquad d_i=u_iv_i.
\]

Order the vertices as $1,\ldots,n,a,b$. Let $A$ be the skew matrix of reciprocals of differences on these $n+2$ vertices. Give the two $n\times n$ skew matrices $B,C$ the off-diagonal entries

\[
B_{ij}=\frac{u_i^2v_j^2+v_i^2u_j^2}{2(z_i-z_j)},
\qquad C_{ij}=\frac{d_id_j}{z_i-z_j}.
\]

Write $K_{ij}=z_i-z_j$. Since $u_iv_j-v_iu_j=c(z_i-z_j)$, expansion of a square gives the entrywise equality

\[
B=C+\frac{c^2}{2}K. \tag{1}
\]

Compute $c\prod_i d_i\,\operatorname{Pf}(A)$ from signed perfect matchings. The matchings that pair $a$ to $b$ contribute exactly $\operatorname{Pf}(C)$, since $A_{ab}=1/c$ and each other vertex appears in one edge. For each $i<j$, group the remaining matchings according to the two partners $i,j$ of $a,b$ and a fixed matching on the other original vertices. The two possibilities on $i,j,a,b$ have weights $-A_{ia}A_{jb}$ and $A_{ib}A_{ja}$ relative to the ordering $i,j,a,b$. This four-vertex sign uses the same shuffle sign as placing $(i,j)$ first in the matching on the original vertices, since moving the last two vertices across any number of original vertices has even sign. Multiplying by $c d_i d_j$ gives

\[
c d_i d_j\left(-\frac{1}{u_iv_j}+\frac{1}{v_i u_j}\right)
= c(u_iv_j-v_iu_j)=c^2K_{ij}.
\]

For the matching on the other vertices the remaining $d$ factors again convert its weights to those of $C$. So the contribution of these grouped matchings is the sum of the signed terms that use exactly one edge from $c^2K$ and all other edges from $C$.

For any scalar $t$, expand $\operatorname{Pf}(C+tK)$ by choosing a set of marked edges to take their weights from $tK$. For each marked edge expand $K_{ij}=z_i\cdot 1-1\cdot z_j$ and orient the edge so its tail contributes $z$ and its head contributes $1$. Reversing the orientation flips the sign, so the sign of the oriented term is the sign of the corresponding concatenation of ordered pairs. Swapping two whole pairs is even and has no effect. On terms with at least two marked edges, take the two smallest head labels and exchange their two incident tails, keeping all other data fixed. The head set and tail set are disjoint, so this is a fixed-point-free involution, still a perfect matching. It preserves the scalar weight and reverses the sign, because the two selected tails are transposed in the concatenation. Thus every term using at least two marked edges cancels. In particular, $f(t)=\operatorname{Pf}(C+tK)$ is affine in $t$.

The matching computation identifies $c\prod_i d_i\,\operatorname{Pf}(A)$ with $f(c^2)$. By (1) and affinity,

\[
c\left(\prod_i d_i\right)\operatorname{Pf}(A)
= f(c^2)=2f(c^2/2)-f(0)=2\operatorname{Pf}(B)-\operatorname{Pf}(C).
\]

Finally, the Vandermonde product on $z_1,\ldots,z_n,a,b$ is the Vandermonde product on $z_1,\ldots,z_n$ multiplied by $c\prod_i d_i$. Multiplying the last equality by the latter, smaller Vandermonde product gives the original identity. Each product of a Pfaffian and its Vandermonde has polynomial entries after expansion and cancellation of the matching-edge denominators. The identity therefore holds as an identity of symmetric polynomials.
