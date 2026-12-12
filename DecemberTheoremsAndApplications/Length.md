# A one-step gap in commutator length that every finite quotient misses

**Theorem.** Fix any positive integer $g$. There is a fixed finitely generated torsion-free nilpotent group $G$ of class two and two fixed central elements $z_0,z_1$ such that for $t\ge0$ the element $z(t)=z_0 z_1^t$ has commutator length either $g$ or $g+1$. The set where the length equals $g$ is computably enumerable complete under many-one reductions. Yet for every $t$ the supremum of its commutator lengths in finite quotients is exactly $g$. Its length in the profinite completion is also $g$.

The equations for representing $z(t)$ by $g$ commutators in the integral coordinates below have a smooth solution scheme over the integers with geometrically integral rational fibers. They have polynomial solutions over the two localizations at 2 and 3 in the sense of inverting 2 or inverting 3 respectively.

**Context.** Undecidability for a single commutator is classical, see [Roman’kov, Theorem 9 in his survey](https://www.mathnet.ru/links/6644a8d70da573894f3eac1a0a19f7d5/pdm736.pdf#page=16). We track exact lengths, all finite quotients and the geometry of the solutions in the same construction. The proof uses [the smooth rational family](RationalFibers.md) and a symplectic version of the normalization in [Manin, Lemma 7.1](https://arxiv.org/pdf/2007.10632#page=17). No December manuscript assumption is needed. No priority claim is intended.

## Encoding quadratic equations by alternating forms

Write $f(x)=b(t)$ for the fixed quadratic list in the smooth rational family, with $m$ equations in $N$ variables. Use columns in a free module of dimension $2g$ with symplectic form
$$
 \langle u,v\rangle=\sum_{j=1}^g(u_{2j-1}v_{2j}-u_{2j}v_{2j-1}).
$$
Write $p_{ij}$ for pairings of the columns. Take $2g$ frame columns $E_j$, two columns $P_i,Q_i$ per variable, and auxiliary columns $A,B_1,\ldots,B_m$.

Require the pairings among the frame columns to give the standard symplectic matrix. Over every commutative ring the frame matrix then has an inverse given by its symplectic adjoint. Acting by that inverse normalizes the frame to the standard basis and leaves all pairings unchanged. Every entry of every other column in that basis is a signed pairing with a frame column.

By homogeneous linear conditions on those entries require
$$
 P_i=x_i E_1,\qquad Q_i=x_i E_2,\qquad A=B_1=\cdots=B_m=0.
$$
Here $x_i$ denotes the first coordinate of $P_i$. Thus $p_{P_i Q_j}=x_i x_j$. Replace quadratic monomials of $f$ by these pairings and linear terms by the corresponding frame pairings, moving constants to the right. Add $p_{A B_j}$ on the left of equation $j$. This extra term vanishes under normalization.

The resulting list is a fixed integral linear map $L$ on alternating matrices with a right hand side $c(t)$ affine in $t$. Its solution space in column variables is isomorphic to the product of the symplectic group with the original fiber. Indeed normalization and its inverse are polynomial over the integers.

## Reading the length in one fixed group

Let $d$ be the number of columns and $s$ the number of output coordinates of $L$. On $\mathbb Z^d\times\mathbb Z^s$ take the multiplication
$$
 (u,a)(v,b)=(u+v,a+b+L((u_i v_j)_{i<j})).
$$
We specify an alternating matrix by its strict upper entries. Bilinearity of the extra term gives associativity. Coordinate generators generate the group since the last block is central and contains every multiplication correction. Projection to the first block and torsion-freeness of the kernel give torsion-freeness. With $[X,Y]=XYX^{-1}Y^{-1}$ the commutator has central part $L((u_i v_j-v_i u_j)_{i<j})$ and first block zero. This is nonzero for some arguments by the frame equations, giving class two.

Set $z(t)=(0,c(t))$. Stacking the first blocks of the arguments of $g$ commutators as consecutive pairs of rows gives exactly the columns of the preceding construction. Central coordinates of the arguments are arbitrary. Thus the solution scheme acquires just an affine factor, and the representation by $g$ commutators exists precisely on the stated complete set. The symplectic group here is smooth with rational geometrically integral fibers. One can see this recursively by choosing a nonzero first vector, then a partner pairing to one in an affine hyperplane, then a symplectic frame in their orthogonal complement. Locally on the base of pairs the complement has a symplectic basis by repeatedly choosing an invertible pairing and splitting off that plane. This gives locally trivial charts for the induction starting with the trivial rank-zero group.

Representations by fewer than $g$ commutators are impossible even in the finite coordinate quotient modulo two. The $2g$ frame columns would have a pairing matrix of rank $2g$ in fewer than $2g$ rows. Conversely $g+1$ always suffice over the integers. Use a standard frame in the first $2g$ coordinates, zero variable columns and an extra orthogonal plane for $A,B_j$. Put $A$ equal to the first basis vector of that plane and $B_j$ equal to its partner scaled by the required residual in equation $j$. These columns are orthogonal to the frame as required by the actual equations. Their extra pairings supply exactly the missing values.

For every modulus choose solutions from the two polynomial sections prime power by prime power and combine them by the Chinese remainder theorem. They represent $z(t)$ by $g$ commutators in every coordinate quotient. Every finite quotient factors through one of these. Indeed take $M$ the exponent of the quotient. A vector with coordinates divisible by $M$ is a product of powers divisible by $M$ of the coordinate generators, followed by a central correction still divisible by $M$ by bilinearity. Such elements therefore vanish in the quotient. Choosing the same section at all powers of each prime also gives compatible arguments in the inverse limit. The lower bound modulo two now proves both exact length statements.
