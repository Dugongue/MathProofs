# Exact cactus rank and smoothable schemes in every odd degree

Let $K$ be a field of characteristic zero, $s\ge1$, $d=2s+1$, and $Q$ symmetric of size $m\ge1$. Choose $\mu_0,\ldots,\mu_{2s-2}$ with invertible Hankel matrix $H=(\mu_{j+k})_{0\le j,k<s}$. Define
$$
 T=\sum_{i=1}^m\sum_{j=0}^{2s-2}\binom dj\mu_j x_i^{d-j}z^j
   +\binom d2 z^{d-2}x^\top Qx+d z^{d-1}w ,
 \qquad
 b_K(Q)=\min_{S,D}\{m-|S|+\operatorname{rank}(Q_{SS}-D)\},
$$
where $D$ is diagonal over $K$. Taking $s=1,\ \mu_0=1$ gives the cubic $G_Q$. Taking $\mu_j=\mathbf1_{j=s-1}$ gives a symmetric binary array whenever $Q$ is binary.

**Theorem.** The following minima all equal $ms+2+b_K(Q)$.

1. Ordinary cactus rank over $K$ using finite $K$-subschemes of the Segre variety.
2. Symmetric cactus rank over $K$ using finite $K$-subschemes of the Veronese variety.
3. Either minimum restricted to schemes geometrically smoothable in the ambient product or projective space.
4. The smallest dimension of a finite commutative unital $K$-algebra $A$ admitting a $K$-linear functional $\lambda$ and linear maps $f_j$ from the individual slot input spaces to $A$ such that $T(v_1,\ldots,v_d)=\lambda(\prod_j f_j(v_j))$.

A finite scheme in the first two minima must have the tensor in its linear span over $K$. Its length is its coordinate-algebra dimension over $K$, including residue-field degrees. Geometric smoothability means being a flat limit of reduced points after extension to an algebraic closure. The proof also gives a symmetric representation in item 4. In degree three the smoothing can be chosen split over $K((e))$. In any of the stated degrees with $K=\mathbb R$ and $H$ positive definite, it can likewise be chosen split over $\mathbb R((e))$.

In particular over $\mathbb C$ the ordinary and symmetric cactus ranks, smoothable ranks, border cactus ranks and border ranks all agree for these tensors, by [the odd-degree border formula](OddDegree.md). This strengthens the upper bound where the optimum uses deletions. A limit of small spans alone would not establish the existence of a scheme of the same length whose span contains the limit tensor.

## 1. Lower bound over the ground field

Every finite scheme used here gives a multiplication representation as in item 4. Indeed one can choose a linear form in each factor nonvanishing on the finite support, since $K$ is infinite. Trivializing by these forms gives functions on the finite scheme. The span condition says that the tensor kills the kernel of restriction of the forms of multidegree $(1,\ldots,1)$, or degree $d$ in the symmetric case. A functional on the image of restriction extends linearly to the entire coordinate algebra.

For completeness we describe the common-subspace lower bound for any representation in item 4. It is the multiplication argument behind [Ganz, Theorem 2.3](https://hexagonmath.org/pdf/2612.02657v1#page=10). Group the slots as $1,s,s$ and retain inputs as in [the odd-degree proof](OddDegree.md). For the first-slot input $a$ the resulting matrix has a factorization
$$
 \begin{pmatrix}P\\p\end{pmatrix}D(a)(C\ \ C')
$$
with inner dimension $\dim_K A$, where $D(a)$ is multiplication by $f_1(a)$. Indeed the column inputs specify products in $A$ and the row inputs specify functionals by multiplication followed by $\lambda$. All $D(a)$ commute.

At the reference $u=(\mathbf1,0,0)$ on the variables $(x,z,w)$, the leading block has size $ms$ and equals $I_m\otimes H$. We may assume $D(u)=I$ after perturbing $D(a)$ by $e\,l(a)I$ with $l(u)=1$, working over $K((e))$, and absorbing the now invertible reference matrix into the columns. The new multiplication operators still commute. Normalize the leading block at $u$ by right multiplication and clear the bottom row on the leading columns at $u$. These last operations are regular at $e=0$. Use the same letters for the transformed factors. Then $PC=I,\ pC=0$.

Write the blocks as $M(a),N(a)$ on top and $r(a),v(a)$ on the bottom. On the kernel $L$ of $a\mapsto pD(a)(I-CP)$, of codimension at most $\dim A-ms$, one has $pD(a)=r(a)P$. Commutativity gives
$$
 r(a)M(b)=r(b)M(a),\qquad v(a)=r(a)N(u)\quad(a,b\in L).
$$
These identities specialize over $K$ on a space of the same dimension. Choose a column basis of $L$ and a nonzero full-size row minor of least valuation, and normalize those rows to the identity. Cramer's rule gives regular coordinates and the identity rows preserve the dimension upon reduction.

By the block calculation in [the odd-degree proof](OddDegree.md), $v(a)=r(a)N(u)$ kills the $z$ coordinate of $a$ and determines the $w$ coordinate from its $x$ coordinates $y$. When the $z$ coordinate vanishes the top block is $\operatorname{diag}(y)\otimes I_s$, and the bottom leading row has block
$$
 ((Qy)_i-y_i(Q\mathbf1)_i)e_s^\top H^{-1}
$$
with $e_s$ the last basis vector. Hence on the projected subspace $(Qy)_i y'_i=(Qy')_i y_i$ for every $i$. For the set $S$ of coordinates not vanishing identically there is a diagonal $D$ with $(Q_{SS}-D)y_S=0$ on the subspace. Therefore $b_K(Q)\le m-\dim L$, which gives $\dim A\ge ms+2+b_K(Q)$.


## 2. Finite moment branches

Fix an optimum $S,D$. Put $J=[m]\setminus S$, $h=\operatorname{rank}(Q_{SS}-D)$. The scheme will have one finite branch per retained coordinate, possibly a shorter one per deleted coordinate, and a common local part supported at the point $z$.

For $i\in S$ append the moment $\mu_{2s-1}=D_{ii}$. There is a unique monic polynomial $P_i(t)=\sum_{l=0}^s p_l t^l$ of degree $s$ satisfying
$$
 \sum_l p_l\mu_{j+l}=0\qquad(0\le j<s).
$$
This is an invertible linear system with matrix $H$. In $K[t]/P_i$ take the functional on the basis $1,t,\ldots,t^{s-1}$ with the prescribed initial moments. Its values on all powers through $2s-1$ are the prescribed moments by the recurrence. Use the form $x_i+t z$ over this algebra. Evaluation of its $d$-th power by the functional contributes all terms on this axis above $x_i^2$ and the diagonal term with coefficient $D_{ii}$ at $x_i^2$ in divided multinomial notation.

For deleted indices we need a different recurrence. Choose the coefficient vector of $P_*(t)$ proportional to $H^{-1}e_s$, normalizing the highest nonzero coefficient to one. Let $r=\deg P_*\le s-1$. Then
$$
 \sum_{l=0}^r p_l\mu_{j+l}=0\quad(0\le j\le s-2),
 \qquad
 \sum_{l=0}^r p_l\mu_{s-1+l}\ne0 .
$$
For each $i\in J$ use the same construction with $K[t]/P_*$ and its first $r$ moments. When $r=0$ omit the branch and take its contributed moments to be zero. For $r>0$ the monic recurrence gives agreement through index $s+r-2$ and a nonzero discrepancy at $s+r-1$. This is true for $r=0$ as well by the displayed equations. Thus after subtraction the highest remaining power of any deleted $x_i$ has exponent
$$
 L=d-(s+r-1)=s+2-r\ge3 .
$$
Its coefficient, with the binomial factor removed, is nonzero. The finite branches so far cost $s|S|+r|J|$.

## 3. A single local algebra for all deleted indices

Denote the remaining terms of $x$ degree at least three by
$$
 \sum_{i\in J}\sum_{a=3}^L \binom da c_{ia} x_i^a z^{d-a},\qquad
 \gamma_i=c_{iL}\ne0.
$$
The remaining quadratic part after removing $\binom d2 z^{d-2}$ has form
$$
 q=\sum_{\nu=1}^h b_\nu l_\nu(x_S)^2
     +2\sum_{i\in J} x_i m_i(x)
$$
where $b_\nu\ne0$, the $l_\nu$ are independent, and $m_i$ are arbitrary linear forms chosen to represent all terms involving a deleted index. The remaining lower terms have the form
$$
 d z^{d-1}(w+M(x))+c z^d .
$$

Use the commutative algebra with basis
$$
 1,\ \sigma,\quad X_i,X_i^2,\ldots,X_i^{L-1}\ (i\in J),\quad
 Y_\nu\ (1\le\nu\le h).
$$
Within each chain multiply powers normally with $X_i^L=\gamma_i\sigma$ and higher powers zero. Set $Y_\nu^2=b_\nu\sigma$. Products between distinct chains, between distinct $Y_\nu$, and between chains and the $Y_\nu$ vanish. The element $\sigma$ kills the entire maximal ideal, including itself. These rules are associative since all products on a chain are truncated powers and the common terminal element kills all positive powers.

Define a functional $\lambda$ by $\lambda(1)=c,\ \lambda(\sigma)=1$, $\lambda(X_i^a)=c_{ia}$ for $3\le a<L$, and zero on the other basis elements. Put
$$
 U_0=\sum_{i\in J}\left(x_i X_i+\gamma_i^{-1}m_i(x)X_i^{L-1}\right)
       +\sum_\nu l_\nu(x_S)Y_\nu,\qquad
 U=U_0+\bigl(w+M(x)-\lambda(U_0)\bigr)\sigma .
$$
Then $\lambda(U)=w+M(x)$ and $\lambda(U^2)=q$. For the latter identity the two cross terms on each chain give $2x_i m_i(x)$, whereas the square of $X_i^{L-1}$ vanishes. In powers of degree at least three every correction in $X_i^{L-1}$ disappears. Consequently
$$
 \lambda((z+U)^d)
$$
is exactly the entire residual. This proves the representation. Its total dimension is
$$
 s|S|+r|J|+2+(L-1)|J|+h=ms+2+|J|+h .
$$

These algebras give embedded finite schemes with the stated length. Each finite branch lies on its own coordinate line with $x_i=1,z=t$, away from the common point $z$. On the latter point's affine chart, the coefficients of $U$ generate the local algebra. The coefficient of $w$ gives $\sigma$. Modulo the square of the maximal ideal the coefficients include all $X_i$ and span all $Y_\nu$, by independence of the $l_\nu$. Lifting generators through the nilpotent powers gives the entire algebra. Thus the support pieces are disjoint closed embeddings. Applying the diagonal embedding into the product gives the ordinary scheme too.


## 4. Smoothing the scheme

Every finite branch is curvilinear after extension to an algebraic closure. One can separate repeated roots of its monic polynomial by distinct linear perturbations, keeping the constant vector space basis of powers. For $s=1$ the finite branches already split. Over $\mathbb R$ with positive definite $H$, the polynomials on the finite branches have simple real roots. For the retained branches this follows from the cyclic self-adjoint multiplication operator on the polynomial basis with Gram matrix $H$, as in [the moment argument](OddDegree.md). For the deleted branches $r=s-1$ when $s>1$, since $(H^{-1})_{ss}>0$. The smaller leading Hankel matrix is positive definite, and the recurrence through $j=s-2$ gives the same self-adjoint argument in dimension $s-1$. Explicitly the functional on the quotient evaluates products of basis polynomials by those moments, so multiplication by $t$ is self-adjoint and cyclic.

The local algebra can be split over the ground field by repeated one-parameter deformations. Treat each $Y_\nu$ as a chain of terminal degree two. For a chain of terminal degree $a\ge2$, coefficient $\gamma\ne0$, deform its last equation to
$$
 X^a=\gamma\sigma+\tau X^{a-1}
$$
keeping $X\sigma=0$ and the indicated mixed products zero. Reduce higher powers by this rule. This gives a free family on the original basis. For example, multiplication by $X$ shifts the powers, sends $X^{a-1}$ to the displayed right side, and kills $\sigma$ and other chains. Its powers satisfy the deformed relation on all basis vectors. Multiplication on distinct chains still commutes and has zero product on the ideal of positive powers, with products of their generators zero. This verifies the table, including associativity.

For $\tau\ne0$ there is an idempotent $E=X^a/\tau^a$ with $XE=\tau E$ and $\sigma E=0$. It splits off one reduced point. In the remaining summand $X'=X-\tau E$ satisfies
$$
 (X')^{a-1}=-\gamma\sigma/\tau .
$$
The other products are unchanged and the remaining basis is given by the shorter chain and the same other chains, with unit $1-E$. When $a=2$ the generator is eliminated. Induct on dimension, finally splitting the two-dimensional algebra by $\sigma^2=\tau\sigma$.

For explicit control of the successive limits, these deformations and the splittings use rational functions of their parameters. At each step first split the idempotent, apply the inductive smoothing of the remaining summand over the rational function field, and transport back to the original basis. The transported structure constants specialize at inner parameter zero to the one-step deformation. Taking the inner parameter to a sufficiently large positive power of the outer one preserves the limit of the finitely many structure constants and the generic splitting. Indeed a nonzero numerator or denominator polynomial has a unique lowest surviving order under this substitution for sufficiently large powers, by comparing powers of the inner parameter first. This produces a single formal splitting.

The embeddings persist in these families. Use a common affine chart nonvanishing on the special support and lift the coordinate functions in the free basis. A list of monomials spanning the special algebra continues to span by an invertible minor. This gives embedded flat families, with distinct points on the split generic fiber. The diagonal embedding preserves such smoothings in the product. This proves the equalities.

## 5. Arithmetic consequence

For any fixed odd degree at least three, take the binary Hankel choice and let $Q$ range over graph adjacency matrices. On this family, deciding any of the minima over a fixed number field $K$ is polynomial-time equivalent to $\operatorname{H10}(K)$ by [the arithmetic proof](CubicArithmetic.md). This includes schemes defined over $K$ that are geometrically smoothable even if their individual geometric points need not be $K$-rational. The [bounded-bandwidth reduction](SparseStrips.md) transfers as well. In the number-field case for $s>1$ we do not infer split formal lengths from geometric smoothability of the finite branches.


