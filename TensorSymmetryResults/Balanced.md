# Direct balanced-range Burnside estimate

## Result for triples

Let $2\le a\le b\le c\le N=ab$. Write $Q=q$ in the standard symmetric bilinear case (either characteristic) and $Q=q^2$ in the Hermitian case. Let $G_l$ be the corresponding isometry group on $K^l$, $K=\mathbb F_Q$. For a uniform tensor $T$, let $H(T)$ be the stabilizer modulo scalar triples of product one and $H_0(T)$ the subgroup represented by triples scalar in dimensions $a,b$. Uniformly as $b\to\infty$,

$$
 \mathbb E\,|H(T)\setminus H_0(T)|=O(Q^{-N/100000}).
$$

This includes the endpoint $a=2,\ b=c$. It uses neither algebra-test density nor the wide-range orbit theorem. In terms of the elementary pointwise stabilizer order $S(W)=|H_0(T)|$, with $z$ scalar isometries on one factor, Burnside gives orbit count

$$
 \frac{z^2Q^{Nc}}{|G_a||G_b||G_c|}
 \left(\mathbb E S(W)+O(Q^{-N/100000})\right).
$$

## Two counting estimates

For an invertible $l$-matrix $Y$, let $D(Y)$ be the dimension of its full matrix centralizer over $K$, and $s(Y)$ equal $l$ minus its maximum eigenspace dimension over an algebraic closure. Put $x_Y=s(Y)/l$ and $A_Y=1-D(Y)/l^2$.

1. The number of $Y\in G_l$ with a prescribed $D$ is at most $Q^{(l^2-D)/2+O(l)}$.
2. If $w<l/2$, the number with $s(Y)=w$ is at most $Q^{lw-w^2/2+O(w+1)}$.

For the first estimate there are $Q^{O(l)}$ similarity classes by rational canonical form (choose degrees summing to $l$, then monic polynomials). A full linear similarity class has size at most $Q^{l^2-D+O(l)}$. To see this, write the underlying module as a direct sum of cyclic blocks of types $(f,j)$ with multiplicities $m_{fj}$, for irreducibles $f$ and lengths $j$. Modulo $f$ on each primary component an endomorphism is block triangular in length order because maps from shorter blocks into longer blocks land in multiples of $f$. Its diagonal blocks are independent uniform matrices over the residue field for a uniform endomorphism. Invertibility modulo $f$ suffices by lifting through the nilpotent filtration. Thus the unit fraction is
$$
 \prod_{f,j}\prod_{i=1}^{m_{fj}}(1-Q^{-i\deg f})\ge 2^{-l}.
$$

A class meeting $G_l$ has a representative $Y\in G_l$. A uniform conjugate lies in $G_l$ exactly when the pulled-back standard form is $Y$-invariant. This pullback is uniform on a congruence orbit of size $|\mathrm{GL}_l(K)|/|G_l|\gg Q^{l^2/2}$ by classical group orders. The number of invariant symmetric forms is at most $Q^{(D+l)/2}$. Indeed all invariant bilinear forms have dimension $D$ as a space since $Y^{-t}=Y$ in the original coordinates. In a Jordan basis off-diagonal blocks are paired by transpose and each diagonal block of length $j$ has dimension at most $j$ by the intertwiner equation. This works also in characteristic two. In the Hermitian case invariant forms are self-adjoint centralizer elements and their number is at most $q^D$, since fixed vectors of the semilinear adjoint independent over $\mathbb F_q$ remain independent over $K$ by splitting coefficients in a quadratic basis and applying adjoint. Multiplication by the class-size bound proves the first estimate.

For the second estimate the largest eigenspace is unique and rational by Frobenius. Choose its eigenvalue and its subspace in at most $4Q^{1+w(l-w)}$ ways. Two isometries agreeing there differ by a pointwise stabilizer element, with at most $Q^{w^2/2+O(w+1)}$ choices by the pointwise order formula (adjoining the fixed vector in even symmetric type can only decrease codimension).

## Fixed tensors

Let $P,R,C$ act in dimensions $a,b,c$, put $X=P\otimes R$, and write $x=x_X,\ y=x_C,\ A=A_X,\ B=A_C$. We sum over $X$ nonscalar. In particular $Nx\ge a$, because $x\ge\max(x_P,x_R)$. For this inequality triangularize one factor and use the sum of diagonal-block nullities as an upper bound on the nullity at any eigenvalue.

Over the algebraic closure the dimension of an intertwiner space is the dot product of the two lists of Jordan partition column lengths indexed by eigenvalue and column number. This follows by summing the minimum of the two block lengths at each matching eigenvalue. The squared length of each list is its centralizer dimension. The entries sum to the matrix size and the maximum is the largest eigenspace dimension, so $A\ge x,\ B\ge y$.

Also $A\ge\max(A_P,A_R)$. On the endomorphism space, conjugation by $X$ is a tensor product of the two conjugations. Triangularize one conjugation and bound the diagonal-block nullities by the maximum eigenspace dimension of the other conjugation. For conjugation by any invertible $Y$ that maximum equals $D(Y)$, since an eigenspace consists of intertwiners of $Y$ and a scalar multiple of $Y$, giving the bound by Cauchy–Schwarz.

Fixed tensors correspond to intertwiners of $X$ and $C^{-t}$, whose column lists have squared lengths $D(X),D(C)$. Consequently the fraction of tensors fixed by a triple is $Q^{-NcL}$, with

$$
 L\ge 1-\sqrt{(1-A)(1-B)}
 \ge (A+B)/2+(A-B)^2/8 .
$$

The last inequality follows by subtracting the geometric mean from the arithmetic mean and rationalizing. Also, for $x,y\le 1/25$, sorting the lists to maximize the dot product gives $L\ge x+y-2xy$, by bounding the tail dot product by the product of the tail sums.

## Summation with explicit slack

Put $t=c/N$, $\rho=(a^2+b^2)/(Nc)$. Uniformly $t\le1$ and $\rho\le 1/a+a/b^2\le 0.51$ for $b\ge100$. First suppose $\max(x,y)\ge1/25$. Group by all centralizer dimensions and supports involved, at polynomial cost. The first counting estimate bounds the exponent of the number of triples, divided by $Nc$, by
$$
 (\rho A+tB)/2+O((a+b+c)/(Nc)).
$$
Subtracting its main term from $L$ leaves at least
$0.245 A+(A-B)^2/8$. If $A\ge1/50$ the first term suffices, otherwise $B\ge1/25$ and the second gives at least $1/20000$. Lower-order errors including summation cost are uniformly $o(1)$ on this scale. This range contributes $O(Q^{-Nc/40000})$.

Now suppose $\max(x,y)<1/25$. For fixed supports use the second counting estimate, dropping the negative quadratic terms for $P,R$ only. With $w=cy$ the exponent for triple counts is at most
$$
 Nc(\rho x+ty-ty^2/2)+O((a+b)x+w+1).
$$
The gap before errors in the unnormalized exponent is at least
$$
 Nc((1-\rho-2y)x+(1-t)y+ty^2/2)
 \ \ge\ 0.41Ncx+w^2/2 .
$$
Since $Ncx\ge ac\ge N$, the error in $(a+b)x$ is $o(Ncx)$, the linear error in $w$ is absorbed by $w^2/2$ up to an absolute constant, and the polynomial number of support choices costs only $O(\log N)$ in the exponent. This completes the sum. We counted actual triples, so dividing by the scalar kernel preserves the upper bound.

## Extension to arbitrary labeled orders in the balanced range

For any number $m\ge2$ of smaller factors $n_i\ge2$, take $b=\max_i n_i,\ N=\prod_i n_i,\ b\le c\le N$. The same estimate holds as $N\to\infty$ with $H_0$ scalar on all $m$ smaller factors and scalar kernel of order $z^m$. Use $X=\bigotimes_i P_i$. The triangular arguments apply by separating any one factor from the rest. In particular $x\ge1/b$ when $X$ is nonscalar. Replace $\rho$ by $\sum n_i^2/(Nc)$, at most $\sum n_i/N\le m/2^{m-1}$. For $m\ge4$ this is at most $1/2$. For $m=3$ it is at most $1/4+1/b$ by separating one largest term, and $m=2$ was proved above. The large-support error is $O((\sum n_i+c)/(Nc))=o(1)$ uniformly: when $m$ grows use $m/2^{m-1}\to0$, and for bounded $m$ use $c\ge b\to\infty$. The small-support error becomes $O(x\sum n_i+w+m)$, absorbed as before since $Ncx\ge N$. Grouping by integer parameters costs $O((1+\log N)^2)$ in the exponent as $m\le\log_2 N$. Thus the identical proof works without regrouping the tensor.

## Scope and comparison

[Bläser, Li, Qiao and Rogovskyy](https://arxiv.org/abs/2503.07299) treat automorphism orders of bilinear maps for the action with a repeated input transformation. [Li et al.](https://arxiv.org/abs/2604.00591v2) study average-case isomorphism algorithms including equal-dimensional orthogonal three-tensors. [Ganz](https://hexagonmath.org/2612.03146v1) counts transporters on a contraction-algebra class. Here the statistic is the first moment of the excess stabilizer for the full tensor space under independent isometry factors. This comparison makes no priority claim. The inputs from [the earlier counting result](../TensorOrbitCounts/TensorOrbits.md) are the elementary pointwise order formula in the counting section and classical isometry group orders as recorded in the wide-range section.
