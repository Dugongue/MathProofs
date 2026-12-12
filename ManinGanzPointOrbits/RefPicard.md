# Integral lattices and simultaneous specialization for the K3 construction

*Research draft. The arithmetic arguments use published theorems. Sections 3–4 also give a direct test of the required stabilizer in arbitrary Picard rank when the coordinate span is preserved.*

## 1. Statements

Use the [fixed-conic construction](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitLattice.md). For a pair of nonsingular ternary quadratic forms over $\mathbb Q$ with nonzero pure-square coefficients consider the triquadric in $(\mathbb P^1)^3$ given by separate homogenization of
$$
 q_0(x,y,z)+R(x,y,z)+x^2y^2z^2q_\infty(1/x,1/y,1/z)=0 .
$$
Here $R$ ranges over the seven-dimensional space of homogeneous cubics with each exponent at most two. Resolve the nodes at the zero and infinity vertices. Write $C,D$ for the two exceptional conics, $H_i$ for the three coordinate classes and $M=\sum\mathbb Z H_i$.

**Theorem.** Given any finite list of such pairs of quadrics, a single common integral cubic $R$ can be chosen so that every resolved model $S$ is a K3 surface with the following properties.

1. Its geometric Néron–Severi lattice is exactly $M\oplus\mathbb Z C\oplus\mathbb Z D$. In particular the five displayed classes form an integral basis.
2. The full geometric automorphism group preserving the unordered pair of conics preserves each individually and is the free product $C_2\ast C_2\ast C_2$ on the three coordinate deck involutions. Its symplectic subgroup is free of rank two. All these automorphisms are defined over $\mathbb Q$.
3. The exceptional set of integral cubics in the box of coefficient height at most $B$ has cardinality $O(B^{13/2}\log B)$, with a constant depending on the list. Good choices have density one even within any fixed system of coefficient congruences defining a nonempty coset of a full-rank sublattice.
4. There is an unconditional algorithm to find a good common cubic, also with these congruences. This is an existence result for an algorithm, with no practical complexity estimate.

For the prescribed involutions of the fixed-conic construction, the homomorphism from this abstract free product to the two conic actions can have kernel. The theorem determines the group on the **surface**.

## 2. A second way to exclude moving divisor classes

We record a variant of the generic rank argument that avoids estimating periods. The following local observation applies whenever a projective family of complex K3 surfaces acquires a single ordinary double point at the central fibre of a transverse disk with local equation $\sum_{i=1}^3z_i^2=s$.

Let $\delta$ be the Poincaré dual of the vanishing sphere. We have
$$
 \delta^2=-2,\qquad \delta\cdot A=0
$$
for the restriction $A$ of a relatively ample bundle over the disk. In fact the real sphere for $s>0$ has normal bundle identified by multiplication by $\sqrt{-1}$ with its tangent bundle, with reversed orientation. An oriented tangent basis followed by its imaginary multiples differs by one transposition from a complex oriented basis. Its normal Euler number is therefore $-2$. The sphere contracts in the total space, giving the second equality.

No nonzero multiple of $\delta$ can be algebraic. Otherwise the integral class $\delta$ itself is algebraic by the Lefschetz $(1,1)$ theorem. By [K3 Riemann–Roch and Serre duality](https://ncatlab.org/nlab/files/HuybrechtsLecturesOnK3.pdf#page=11), either $\delta$ or $-\delta$ would be effective, contrary to ampleness. The difference between any transported divisor class and its monodromy around this disk lies in $\mathbb Q\delta$ by excision. Indeed it vanishes off the Milnor ball, and the local Milnor fibre retracts onto the sphere. Thus whenever both classes are algebraic the difference is zero.

For clarity, this applies to every admissible fixed pair of tangent cones. The singular-point incidence in §2 of the fixed-conic paper has a single divisorial image. In the torus chart its base equation $F=t^2G$ is irreducible since the two smooth conics give irreducible nonassociate Laurent polynomials with oppositely oriented Newton triangles. The absence of boundary components follows from the nonzero pure squares. The prescribed first jets and arbitrary torus second jets give a general ordinary node. The tangent hyperplane in cubic parameter space recovers the two ratios by monomial evaluation and then the derivative equation recovers $t$. This uniqueness matters, since a linear combination of several vanishing classes need not have square $-2$.

After spreading a basis of geometric generic divisor classes on a connected finite étale cover of a smooth parameter open, both ends of every transported meridian remain algebraic. A loop in this open bounds a disk in affine seven-space. By transverse perturbation one obtains normal generation by meridians at general points of the divisorial complement, and auxiliary cuts within the smooth locus have trivial local monodromy. The observation above therefore makes the spread classes invariant. Taking norms down the finite cover and dividing by the degree supplies them rationally from the total family. The point incidence over the ambient threefold minus its six base edges is an affine bundle before restricting the parameter open. Thus, as in §§3–4 of the fixed-conic paper, its divisor group modulo linear equivalence is generated by the coordinate classes, and passing to the resolved total family adds at most the two exceptional divisors. This gives the geometric generic rank bound five. The five classes are visibly independent from the intersection numbers below.

## 3. Integral saturation

Assume there are just the two designated nodes. Work geometrically. We have $H_i^2=0$, $H_i H_j=2$ for $i\ne j$, and $C,D$ are orthogonal to the coordinate classes and each other, with square $-2$. Put $H=\sum_i H_i$. This class is nef and big. Each $H_i$ is nef with exactly two independent sections by the hypersurface exact sequence and normality of the nodal surface. Its general member is a smooth genus-one curve, since a general slice misses the nodes and is a smooth connected divisor of bidegree $(2,2)$ on a product of lines.

The lattice $M$ is primitive in any rank. Its determinant is $16$, so a proper saturation would give an element of order two modulo $M$. Half a sum of two or three distinct coordinate classes has odd square and is excluded by evenness. If $H_i=2A$, then $A^2=0$ and $A\cdot H>0$, so $h^0(A)\ge2$ by Riemann–Roch. The three products of two independent sections would be independent sections of $H_i$, a contradiction.

Suppose now the geometric Picard number is five. The orthogonal complement of $C,D$ is $M$ by primitivity. No coordinate line can be contained in the nodal surface. Such a line could not pass through either node, by the nonzero pure-square coefficients, so its strict transform would belong to $M$ and have intersection one with a coordinate class, impossible. Thus each double projection of the nodal model to a product of two lines is finite.

The five-class sublattice has determinant of absolute value $64$. If it is proper, there is again an element of order two modulo it. Subtracting lattice elements, we get an integral class
$$
 A=\tfrac12\Big(\sum_{i\in I}H_i+\epsilon C+\eta D\Big),\qquad
 \epsilon,\eta\in\{0,1\}.
$$
Writing $s=|I|$, its square is $(s(s-1)-\epsilon-\eta)/2$. By primitivity of $M$ and evenness the only cases left have $\epsilon=\eta=1$ and $s=2$ or $3$. Here $H\cdot A>0$, so $h^0(A)\ge2$ or $3$, respectively. Restrict to a smooth member of $H_i$ with $i\in I$. The restriction has positive degree $s-1$, hence exactly $s-1$ independent sections on this elliptic curve. Therefore $A-H_i$ is effective.

If $s=2$, pairing with the other $H_j$ in the sum gives $-1$, contradicting nefness. If $s=3$, the effective class has pairing zero with both remaining coordinate classes. All its components are contracted by that double projection. By finiteness downstairs only $C,D$ are contracted, yet $(A-H_i)H_i=2$, impossible. This proves integral equality.

## 4. The stabilizer in arbitrary rank

The following conditions suffice for the group calculation on a model with only the two nodes.

* Its three double projections before resolution are finite.
* No nonidentity ambient automorphism preserves both the equation and the unordered pair of nodes.

Consider automorphisms preserving $\{C,D\}$ and $M\otimes\mathbb Q$. Preservation of $M$ itself follows by primitivity. The deck involutions lie in this group and act on $M$ by
$$
 \tau_i^* H_i=-H_i+2H_j+2H_k,\qquad
 \tau_i^* H_j=H_j,\quad \tau_i^* H_k=H_k.
$$
Indeed a general coordinate section in direction $i$ and its conjugate add to the pullback of a bidegree $(2,2)$ divisor under the finite double projection. The section and its conjugate miss the nodes. Each deck involution fixes both exceptional curves setwise by the local quadratic formula.

We detail the descent. If an automorphism in the group sends $H$ by pullback to $\sum x_iH_i$, the integral coefficients satisfy $\sum_{i<j}x_ix_j=3$ by self-intersection and $\sum x_i>0$ by pairing big nef classes. Reflecting at any negative coefficient decreases this positive sum, terminating in a nonnegative solution. These solutions are $(1,1,1)$ and permutations of $(0,1,3)$. The latter have a pairing of two with $M$ while $H$ pairs in multiples of four, excluding them. The remaining automorphism fixes $H$ and permutes the $H_i$, since an integral isotropic class of $M$ pairing to four with $H$ has sum and sum of squares both one. The coordinate pencils thus descend the action to the ambient product. Our second hypothesis makes it trivial.

There are no further relations. Start at $(1,1,1)$ and apply any nonempty sequence of reflections without identical consecutive indices. After the first step there is exactly one negative coefficient, at the most recent index, and both positive coefficients are strictly larger in magnitude. If the negative coefficient is $-a$ and the next chosen positive one is $b>a$, the new negative is $-b$ and the old negative becomes $2b-a>b$. The other positive coefficient also exceeds $b$ after the step. Induction proves that no reduced nonempty word fixes $H$.

Consequently this subgroup is $C_2\ast C_2\ast C_2$ and preserves the two curves separately. Each involution negates the residue two-form by exchanging roots in a quadratic equation. The symplectic subgroup is the kernel of word parity, free on $\tau_2\tau_1,\tau_3\tau_1$ by free-product normal form. At rank five the rational span condition on $M$ is automatic, by orthogonality to $C,D$. The deck involutions are rational, so the full stabilizer at rank five is unchanged by extensions of the ground field.

Both bullet hypotheses hold on a nonempty parameter open with fixed conics. For finiteness, a line in direction $x$ with $y,z$ finite and nonzero imposes three independent affine conditions on $R$, by the monomials $y^2z,xyz,x^2y$. There are only two parameters for these lines. A line with $y$ or $z$ zero or infinite meets one of the excluded edges away from the vertices, where the equation cannot vanish. For example, if $y=0$ and $z\ne0$, set $x=0$, and if $y=z=0$ use any finite nonzero $x$. Inversion gives the other cases. The existence of a line is closed by projectivity of its parameter space. The other projections are identical in this respect.

For ambient symmetries fixing the vertices individually one excludes finitely many proper eigenspaces of the cubic system as in §5 of the fixed-conic paper. For a symmetry interchanging the vertices, each coordinate becomes a scalar divided by a permuted coordinate. Comparing pure-square coefficients between the quadratic parts at the two vertices determines the ratios of the three scalars up to finitely many choices. Explicitly, after inversion the coefficients at zero are proportional to those at infinity divided by the respective squared scalars, up to permutation. The cubic must again be an eigenvector. On exponents the substitution is a permutation followed by $\alpha\mapsto(2,2,2)-\alpha$. It cannot fix every permutation of $(2,1,0)$, since that would require a fixed permutation swapping the locations of $2$ and $0$ for every such triple while fixing the location of $1$. This excludes another finite union of proper eigenspaces.

## 5. One integral cubic for finitely many pairs

Take the intersection of the good parameter opens above for the finite list, retaining only smooth resolved K3 families. This intersection is nonempty since the parameter space is irreducible. By §2, every family has geometric generic rank five. By [Maulik–Poonen, Definition 8.1 and Theorem 8.3](https://arxiv.org/pdf/0907.4781#page=19), its Picard jumping locus is sparse.

Here is the passage from sparsity to an estimate. Shrink the base so the generically finite dominant irreducible cover witnessing sparsity is finite étale surjective. At a rational jumping parameter its fibre has more than one closed point. Thus its geometric fibre has a nonempty proper Galois-invariant subset. The finite étale scheme of nonempty proper subsets of the fibres consequently has a rational point above this parameter. Every connected component of that scheme has degree at least two, since the original cover is connected and its arithmetic monodromy is transitive. A component that is not geometrically integral has no rational point, by smoothness and conjugacy of geometric components. This puts the rational jumping parameters in a thin set. The omitted proper closed subsets are thin as well.

Taking the finite union of these thin sets and invoking [Cohen's bound, Serre, Theorem 3.4.4](https://indico.math.cnrs.fr/event/11410/attachments/4760/7351/SerreTopicsGaloisTheory.pdf#page=44) in dimension seven gives the claimed $O(B^{13/2}\log B)$ estimate. Each fixed congruence coset has order $B^7$ points in the box. This proves simultaneous density one.

Finally enumerate the integral cubic coefficients subject to any prescribed compatible congruences. On each pair one can test for additional singularities, whole coordinate lines and unwanted ambient symmetries by polynomial elimination over an algebraic closure. For the last test the only possibilities are permutations and scalings, with or without simultaneous inversion, and equality of defining equations up to a nonzero factor. Once the open conditions hold, resolving the two vertices gives a projective K3 surface by explicit blowup. Use [Poonen–Testa–van Luijk, Theorem 8.38](https://arxiv.org/pdf/1210.3720#page=20) to determine the geometric Néron–Severi rank unconditionally. Stop when every rank is five. The density result proves termination and removes the need for unspecified specializations in the fixed-conic construction.
