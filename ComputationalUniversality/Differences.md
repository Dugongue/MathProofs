# Manin’s bilinear problem with only differences and a local promise

Fix any nonzero integral bilinear map $B: \mathbb Z^m\times\mathbb Z^n\to\mathbb Z^p$. We give a short proof of the integral classification in [Ganz, Theorem 2.7](https://hexagonmath.org/pdf/2612.00484v2#page=8), resolving [Manin’s Conjecture 7.2](https://arxiv.org/pdf/2007.10632#page=17). We use the adjoint center and multiplication-successor encoding from Ganz. Our simplifications are specific to lattices. We add a relative-measurement restriction and a simultaneous local promise.

**Theorem.** For any computably enumerable $S\subseteq\mathbb N$, one can encode $n\in S$ by solvability of equations all of the form
$$
                 B(x,y)-B(x',y')=c .
$$
The offsets may all be taken from zero and the entries of **one fixed pairing table** of $B$. No input vectors are named. The number of rows and unknowns is linear in the bit length of $n$, the construction takes polynomial time, occurrences and primal pathwidth are bounded, and every output has solutions over both $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$, hence modulo every positive integer. Constants in size bounds may depend on $B,S$.

Taking a complete enumerable set gives enumerable completeness, since integer solutions can be enumerated. If $B=0$ testing the right sides suffices.

## 1. Recovering an origin

Pass to the free lattices $U,V$ obtained by dividing by the left and right radicals, which are saturated. Every assignment lifts by lattice splittings. Choose bases $e_i,f_j$, and add $e_0=f_0=0$ to the lists. The initial table on unknowns is
$$
            B(a_i,b_j)-B(a_0,b_0)=B(e_i,f_j).
$$
Write $w=B(a_0,b_0)$. If $w\ne0$ apply a scalar linear functional nonzero on $w$. The observed scalar table has rank one greater than the scalar form. Indeed subtract the zeroth row from every other row and then subtract the zeroth column from every other column. This splits off the nonzero scalar from the full matrix of the form. But any table of evaluations factors through that matrix. Thus $w=0$.

The positive-index vectors give endomorphisms $P,Q$ satisfying $B(Pu,Qv)=B(u,v)$. Both are unimodular. Nondegeneracy makes them invertible over the rationals. For any eigenvector $u$ of $P$ over the algebraic closure, of eigenvalue $\lambda$, a nonzero component of $B(u,-)$ is a left eigenvector of $Q$ of eigenvalue $\lambda^{-1}$. Both eigenvalues are algebraic integers, so the determinant of $P$ is a unit, and likewise for $Q$. Applying the inverse pair simultaneously to every unknown preserves all comparisons. We may therefore read the frame as the original bases and the zeroth vectors as zero.

## 2. Computing inside the table

A wire consists of unknown columns $Xe_i,Yf_j$ linked by
$$
                   B(Xe_i,f_j)=B(e_i,Yf_j)
$$
for every positive $i,j$. Here and below the basis symbols mean the normalized frame unknowns. Columns are arbitrary vectors and so specify integral endomorphisms. These equations define the ring of adjoint pairs, with product $(X,Y)(X',Y')=(XX',Y'Y)$. The first component determines the second by nondegeneracy.

To multiply wires $A,B'$ into $C$, impose
$$
          B(X_Ce_i,f_j)=B(X_{B'}e_i,Y_A f_j).
$$
The right side reads the first component of the product. Equality is equality of readings. Install a finite additive basis of the adjoint ring and impose commutation of each arithmetic wire with each basis member by comparing the two product readings directly. This computes in the center $R$, a commutative finite free abelian ring containing the scalar integers.

Successor increases each reading by $B(e_i,f_j)$, one allowed difference. To install a fixed pair, prescribe each $B(Xe_i,f_j)$ separately. Write $Xe_i=\sum_k n_k e_k$ for the desired column. Walk from the zero reading to the desired reading in steps $\pm B(e_k,f_j)$, using fresh intermediate first arguments paired with the same $f_j$. Partial sums of vectors realize the walk. Reversing an equation handles the minus sign. A zero prescription uses equality to the recovered zero. Thus the offsets all belong to the advertised table. They may recur throughout the system.

Addition $x+y=z$ in $R$ follows from the two tests
$$
       (zx+1)(zy+1)=z^2(xy+1)+1
$$
and the same test at $(x+1,y,z+1)$. They say $z(x+y-z)=(z+1)(x+y-z)=0$. Subtraction proves the claim even with zero divisors. Each formula uses only multiplication, successor and comparisons after introducing intermediate wires.

## 3. A number field and two local escapes

Choose a maximal ideal of the nonzero finite-dimensional algebra $R\otimes\mathbb Q$. Its residue field $K$ is a number field. The image $A$ of $R$ is an order, since it spans $K$ and its elements are integral by finite generation as an abelian group. We explain explicitly how equations over the full integer ring $\mathcal O_K$ become equations over $R$.

Represent elements by tuples over $R$ on a fixed integral basis of $\mathcal O_K$. The additive evaluation map $R^d\to\mathcal O_K$ is onto, using the map to $A$ on coefficients. Its kernel is generated over $R$ by a finite list, since even an additive generating list suffices. Equality of represented elements asserts that their difference is an arbitrary $R$-linear combination of this list. Addition is componentwise and multiplication uses the integral structure constants. This is a fixed existential translation using only the gates above. It continues to represent every solution after inverting an integer, since clearing denominators preserves the kernel description.

By the Davis–Putnam–Robinson–Matiyasevich theorem and [Koymans and Pagano, Theorem 1.2](https://arxiv.org/abs/2412.01768), membership in $S$ is equivalent to a fixed finite system $F_j(n,\mathbf x)=0$ over $\mathcal O_K$. In that ring replace every equation by
$$
                   (2u-1)(3u-1) F_j(n,\mathbf x)=0 .
$$
Neither rational reciprocal belongs to $\mathcal O_K$, so cancellation is exact. After inverting 2 or 3, the respective reciprocal solves all guarded equations with arbitrary original witnesses. Translate this guarded system by the preceding construction. All frame and gate witnesses lift over either localization by using the standard frame and the prescribed arithmetic. Reduction to any prime power uses the localization inverting a unit there. Chinese remaindering gives the assertion modulo every integer.

## 4. Size and width

Build the parameter $n$ by successive doublings and bit additions from zero in the scalar subring, before applying the fixed system. Each bit uses a constant number of wires. Give each stage a fresh table and force the positive frame vectors to agree across adjacent stages by comparing the two copies of each left vector against all old right vectors, and conversely. These comparisons force equality in the reduced lattices. Compare outgoing and incoming readings in the same way. All remaining data, including the basis of adjoints, are private to their stage. The last stage is the fixed guarded system. Pairs of successive stages form bags of a path decomposition of constant width and each variable occurs only locally. This proves all bounds. $\square$

For the scalar pairing $B(x,y)=xy$ the offsets are just zero and one. Thus even the question whether a list of differences of two products attains specified bits is enumerable complete on a family that always passes every modular test. The reduction still depends on the number-field theorem for arbitrary pairings. For scalar multiplication one can take $K=\mathbb Q$ and use only the integer representation theorem.

