# One congruence on a fixed rational variety

Fix any nonzero integral bilinear map $B$ on finite free lattices. A raw Manin system has rows $\sum a_{ij}B(u_i,v_j)=c$ with scalar integer coefficients. There exists a **single fixed system** and a distinguished block of its variables for which deciding integral solvability with one additional congruence condition at 2 is computably enumerable complete. More precisely the condition is one congruence on an element of the adjoint center, expressed by a fixed block of vector congruences on the original variables. All these congruence classes contain integral adelic points surviving the étale Brauer–Manin obstruction of the rational variety.

Equivalently one can absorb the congruence into the equations. The resulting raw systems have fixed shape, with a single varying scalar substitution. Their rational solution schemes are all isomorphic to one smooth geometrically integral rational variety, in fact a principal open in affine space up to isomorphism. They all have integral adelic points surviving étale Brauer–Manin, and integral solvability is computably enumerable complete. The result needs no real embedding of the adjoint center.

The underlying idea is to test a polynomial on units along a finite arithmetic progression. This converts exact arithmetic into membership in an open subscheme without losing the integral decision problem. The local sections lie on intersecting affine lines.

## 1. An open subscheme testing integral equations

Let $C$ be a nonzero commutative unital ring free of rank $d$ over $\mathbb Z$, and put $C_0=C/\sqrt{0}$. The quotient is finite free over $\mathbb Z$ since $kx$ nilpotent for a nonzero integer $k$ implies $x$ nilpotent. Fix finitely many polynomials $P_i(T,w)$ over $C_0$ and choose coefficient lifts to $C$, denoted by the same letters. Introduce $u,v,z$ and impose one equation over $C$:
$$
 H=(2u-1)(3v-1),\qquad
 z\prod_i\prod_{j=1}^{d}(1+3jH P_i(T,w))=1 .
$$
Here $H$ abbreviates a polynomial.

For $C$-valued inputs this equation is solvable in $u,v,z$ precisely when all $P_i$ vanish after reduction to $C_0$. Each factor must be a unit. For $a=H P_i$ let $M_a$ be its integral multiplication matrix. The polynomial
$$N(X)=\det(I+3X M_a)$$
has degree at most $d$ and takes values $\pm1$ at $1,\ldots,d$. Each value is 1 modulo 3, hence is 1. Also $N(0)=1$. Thus $N$ is constant, the characteristic polynomial of $M_a$ is $X^d$ and $a$ is nilpotent. In every residue field of the rational Artinian algebra $C_\mathbb Q$, the images of $u,v$ are algebraic integers. Neither $1/2$ nor $1/3$ is one. Therefore $H$ is invertible in $C_\mathbb Q$, and $P_i$ is nilpotent there and hence in $C$. Conversely, if all $P_i$ are nilpotent, the factors are units and their product has a unique inverse.

Viewed in integral coordinates of $C$, this scheme is the principal open where the determinant of multiplication by the product is invertible. This identification holds over any commutative base ring. Invertibility of the matrix gives an inverse element by applying its inverse to 1. The extra variable $z$ records that inverse. The scheme is smooth over $\mathbb Z$ and has geometrically integral fibers. In every characteristic at least one of 2 and 3 is invertible and then $H=0$ is possible, so the open fiber is nonempty.

## 2. The decision problem on one fixed model

Fix a computably enumerable complete set $E\subseteq\mathbb N$ and put $A=\{2^e:e\in E\}$. Choose a number-field residue $K$ of $(C_0)_\mathbb Q$ with map $\pi$. Choose the $P_i$ so that over $C_0$ they express $\pi(T)\in A$ with existential witnesses $w$. To recall the construction, the image of $C_0$ is an order, and $\mathcal O_K$ is a finitely presented module over $C_0$. Represent elements by coefficient tuples on generators beginning with 1. Impose equality using generators of the relation module and multiplication by a fixed table. Apply [Koymans–Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768) to define the integers there and [DPRM](https://www.scholarpedia.org/article/Matiyasevich_theorem) to the set $A$. Thus each scalar $T=2^e$ with $e\in E$ has witnesses and arbitrary lifts of those witnesses suffice for Section 1.

Consider the fixed open scheme of Section 1 with the condition
$$T\equiv 2^n1_C\pmod{2^{n+1}C}.$$
If it has an integral point, $2^e-2^n$ lies in $2^{n+1}\mathcal O_K$ for some $e\in E$. A rational algebraic integer is an integer, so this congruence holds in $\mathbb Z$. It forces $e=n$. Conversely use the scalar $T=2^n$ if $n\in E$. This proves completeness by enumeration.

One can remove the external condition by replacing $T$ throughout by $2^n+2^{n+1}h$, with one unrestricted $C$ variable $h$. This is an affine change of coordinates over $\mathbb Z[1/2]$, so all resulting open models are already isomorphic away from 2.

## 3. Integral adelic points and finite descent

For the congruence version fix $T=2^n$ and all $w=0$. For the substituted version set $h=0$. In either case the two rational choices
$$L=(u,v,z)=(1/2,0,1),\qquad R=(0,1/3,1)$$
solve the equation. Use $L$ at the real place and every odd prime, and $R$ at 2. This gives the required integral adelic point. In fact $L$ and $R$ are joined over $\mathbb Q$ by two affine lines with common point $(1/2,1/3,1)$. Keep one factor of $H$ zero along each line.

Here is why the entire étale Brauer–Manin test passes. For any torsor under a finite étale group on the rational variety, choose its twist having a rational point above $L$ by twisting by the fiber there. Lift the two affine lines in succession from that point. In characteristic zero any finite étale cover of the affine line becomes a disjoint union of trivial covers over an algebraic closure, by Riemann–Hurwitz applied at infinity. A rational point selects a Galois-invariant component, hence a section. This gives rational points above $L$ and $R$ joined by the lifted lines. Use the former everywhere except at 2 and the latter at 2. This is an adelic lift, since it differs from a rational point at one place. Every Brauer class has equal evaluations on the two endpoints by $\operatorname{Br}(\mathbb A^1_\mathbb Q)=\operatorname{Br}(\mathbb Q)$. Reciprocity gives orthogonality. The argument applies separately to every finite torsor, as required for the [étale Brauer–Manin obstruction](https://math.mit.edu/~poonen/papers/Qpoints.pdf). No assertion that the lifts are integral on every possible model of a twist is needed.

In particular the closure of the integral points in the 2-adic integral locus, tested against these explicit residue cylinders in the $T$ coordinate, has a computably enumerable complete intersection problem. Each cylinder is open, so meeting the closure is equivalent to meeting the original integral points.

## 4. Translating to every nonzero bilinear map

Take the integral left and right radical quotients of $B$ with induced pairing $\beta$. They are free and have integral sections. Write $\mathcal A$ for the integral adjoint ring of pairs $(P,Q)$ with
$$\beta(Px,y)=\beta(x,Qy),\qquad (P,Q)(P',Q')=(PP',Q'Q).$$
Take $C=Z(\mathcal A)$, which is nonzero and finite free as required above. Compile the equation in Section 1 into additions, multiplications and fixed constants over $C$. In the substituted version compute the extra affine expression by a linear row. Only the two coefficients in this expression depend on $n$, both determined by $2^n$.

We recall the scheme details of the [integral frame method](../BilinearDiophantineUndecidability/PROOF.md) and [Ganz, Section 2](https://hexagonmath.org/pdf/2612.00484v2), since a decision reduction alone would not imply a statement about the rational variety.

Choose quotient bases $e_i,f_j$. A frame consists of columns of maps $A,D$ with $\beta(Ae_i,Df_j)=\beta(e_i,f_j)$. On integral points these maps are unimodular. Indeed they are invertible rationally by the zero radicals. If $\Phi(x)=\beta(x,-)$, choose a rational left inverse of $\Phi$ with denominators cleared by $N$. The identity $\Phi(A^{-k}x)=\Phi(x)\circ D^k$ shows $NA^{-k}$ integral for every $k\ge1$. Its nonzero determinant forces $|\det A|=1$ by letting $k$ grow. Similarly for $D$. Apply both inverse changes to normalize all inputs.

In normalized coordinates a center variable $X$ is represented by columns $l_i=P_Xe_i,\ r_j=Q_Xf_j$. Impose
$$\beta(l_i,f_j)=\beta(e_i,r_j),\qquad
\beta(l_i,Q_F f_j)=\beta(P_F e_i,r_j)$$
for a fixed additive basis $F$ of $\mathcal A$. These equations impose adjoint membership and commutation, by the zero radicals. All fixed input vectors here are linear combinations of frame columns. Addition and constants are checked on left columns against the opposite frame. The product $Z=XY$ is checked by $\beta(l_i^Y,r_j^X)=\beta(l_i^Z,f_j)$. Expand by bilinearity to obtain raw rows. This gives precisely the desired integral solutions up to change of frame and arbitrary radical coordinates.

Over any commutative $\mathbb Q$-algebra the same normalization is regular. The determinants are units since they are nonzero after reduction at every maximal ideal, by the field argument. Frames identify with $\mathcal A_\mathbb Q^\times$ by $(A,D)\mapsto(A,D^{-1})$. The adjoint and center tests are kernels of rational linear maps and commute with base change over the field. The calculation gates have unique outputs and the radical coordinates are free. Thus the rational scheme is a product of the open scheme in Section 1 over $\mathbb Q$, the unit open of $\mathcal A_\mathbb Q$ and an affine space. Each open here is principal. In the substituted version the rational isomorphism type is independent of $n$. The identity frames and the fixed integral sections carry the two local witnesses and the two affine lines into the raw scheme. In particular the same argument proves the étale Brauer–Manin assertion there. Smoothness over $\mathbb Z$ was asserted for the open model, not for arbitrary raw frame equations at bad reduction primes.

For the fixed system the congruence in Section 2 can be expressed by requiring the left and right $T$ columns to equal $2^n$ times their respective frame columns modulo $2^{n+1}$ on the quotient lattices. The center is saturated in the pair of integral matrix spaces because its defining tests are homogeneous linear equations. Normalization thus gives exactly the intended congruence.

**A single scalar observation suffices as well.** Use the first residue field in Section 2 and take a nonzero $\lambda\in C$ supported on that local factor of $C_\mathbb Q$ and annihilated by its maximal ideal, as in [the denominator construction](OneDenominator.md). Add the fixed product gate $Z=\lambda T$. Choose $i,j$ and an output coordinate with corresponding integer $\delta\ne0$ in $\beta(P_\lambda e_i,f_j)$, possible by faithfulness. On any integral solution $\pi(T)=2^e$ with $e\in E$, hence $\lambda T=2^e\lambda$. The chosen coordinate of the pairing of the $i$th left $Z$ column with the $j$th right frame column is therefore $2^e\delta$, independently of the frame. Require just this coordinate to be
$$2^n\delta\pmod {2^{n+1+v_2(\delta)}}.$$
Again this is equivalent to $n\in E$ at the level of existence and the displayed adelic witnesses satisfy the test. The added gate is a graph on the normalized rational scheme. This last formulation asks only for the residue of one scalar output of one pairing.

The arguments are written proofs. The problem concerns integral points on specific models and the indicated congruences. Every rational variety constructed here has an explicit rational point.
