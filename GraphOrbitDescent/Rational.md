# Rational transport beyond the original small orbits

Use the notation of [Cells, Theorem 1](Cells.md). In particular $U$ acts faithfully on $\Omega$, $K\trianglelefteq U$ has orbits of size at most $t$ there, and $U/K\in\mathcal C_h(t)$. The subgroup and the action are supplied, $t\ge5$ and $h$ is fixed.

**Theorem 1.** Complete transport of vectors under **any** given rational representation of $U$ takes time
$$
                 2^{O_h(\log^2(t+2))}L^{O_h(1)}.
$$
The same holds for arbitrary explicitly listed families of such vectors, with colors and binary multiplicities, and therefore for families of subsets on any explicit permutation domain of $U$. The bit length $L$ includes the faithful cover and the representation or other action data.

In particular the small-orbit hypothesis concerns only the original domain. There is no requirement that $K$ have small orbits on the vectors, the subsets, or even the points on which the subsets are written.

## 1. A primitive linear bound

Throughout this section and the next, a section of a direct product of copies of $S_t$ means a quotient of a subgroup of that product. Every subgroup and quotient of a section is again such a section. Every chief factor in a section has conjugation image of order at most $t!$ by [Index, Section 1](Index.md). The exponent of a section divides $t!$. Write $c=t!$ and use binary logarithms.

**Lemma 2.** Suppose $J\le\operatorname{GL}_d(\mathbb C)$ is a finite section as above and is irreducible and linearly primitive. Thus it preserves no nontrivial direct sum decomposition by permuting its summands. Then
$$
                        |J|\le d^2 c^{1+3\log d}.
$$

**Proof.** Each abelian normal subgroup acts by scalars since its simultaneous eigenspaces are permuted. The scalar center $Z$ is cyclic of order at most $c$. Put $R=J/Z$. Let $\bar A$ be the product of all the abelian minimal normal subgroups of $R$ and let $A$ be its preimage in $J$. Distinct minimal normals commute, so $\bar A$ is abelian. Since $Z(A)$ is abelian and normal in $J$, we have $Z(A)=Z$.

Commutators give a nondegenerate pairing $\bar A\times\bar A\to\mathbb C^\times$. Indeed they are scalar, hence multiplicative in both variables, and triviality against all of $A$ means membership in $Z(A)$. Thus every character of $\bar A$ is realized by pairing with an element, since a finite abelian group has as many complex characters as elements. Representatives of distinct cosets in $A/Z$ are linearly independent matrices. They are simultaneous eigenvectors for conjugation by $A$ with distinct characters. In particular
$$
                  |\bar A|\le d^2,\qquad
                  C_R(\bar A)=\bar A\,(C_J(A)/Z).
$$
For the second assertion, a lift of an element centralizing $\bar A$ has scalar commutators with $A$ giving a character of $\bar A$. Correct by an element of $A$ realizing that character. The two displayed factors intersect trivially because $Z(A)=Z$.

Let $B_1,\ldots,B_s$ be all nonabelian minimal normal subgroups of $R$. Their preimages in $J$ commute with one another and with $A$. In fact the commutator with an element of another preimage or of $A$ defines a scalar character factoring through $B_i$, which is perfect by minimal normality and noncommutativity.

We have $2^s\le d$. To see this, restrict to the product of the commuting preimages. This product is normal in $J$, so its irreducible summands are all equivalent. Otherwise the isotypic spaces would give a decomposition permuted by $J$. Pull one such irreducible summand back to the external direct product. It is a tensor product of irreducibles of the individual factors. Indeed on restriction to the first factor its isotypic spaces are invariant under the other factors, leaving just one. The commuting factors then act on the multiplicity space by Schur's lemma, and induction gives the tensor assertion. Every individual dimension is at least two. A one-dimensional factor would make its entire preimage act by scalars on this summand and hence on all copies, contradicting $B_i\ne1$.

The subgroup $C_J(A)/Z$ is normal in $R$ and meets $\bar A$ trivially. Its intersection with all $C_R(B_i)$ is trivial. Otherwise this intersection contains a minimal normal subgroup of $R$ which is neither abelian nor capable of centralizing itself. Hence the joint centralizer of $\bar A$ and the $B_i$ in $R$ is exactly $\bar A$. To centralize $\bar A$ it suffices to centralize at most $\log|\bar A|$ abelian minimal normal subgroups, by choosing them until their product is $\bar A$. Each chosen minimal normal subgroup and each $B_i$ has conjugation image of order at most $c$. Thus
$$
                 [R : \bar A]\le c^{\log|\bar A|+s}\le c^{3\log d}.
$$
Multiplication by $|\bar A|$ and $|Z|$ gives Lemma 2. $\square$

## 2. The second Fitting term of an irreducible image

Let $F_2(H)$ be the preimage in $H$ of $F(H/F(H))$. Given an integer $D\ge1$, put
$$
  u=\lceil\log(2D)\rceil,\qquad v=\lceil\log(t!)\rceil,\qquad
  b=v\left(2u+(1+3u)v+\frac{u(u+1)}2\right).
$$

**Lemma 3.** If a section $H$ as above has a faithful irreducible complex representation of dimension $d\le D$, then
$$
                           \log[H:F_2(H)]\le b.
$$

**Proof.** Choose a system of direct summands permuted by $H$ of smallest positive summand dimension, allowing just one summand. The group acts transitively on the $m$ summands by irreducibility. The set stabilizer of one summand $W$ induces an irreducible primitive linear group $J$ there. A proper nonzero invariant subspace would transport to a proper invariant sum. A further permuted decomposition would transport to a finer system. Write $L$ for the kernel on the summand names and $Q=H/L$. By [Index, Theorem 1](Index.md), $[Q:F(Q)]\le c^{u(u+1)/2}$ since $m\le d$.

Take the portion
$$
                  1=L_0<L_1<\cdots<L_f=L
$$
of a chief series of $H$ through $L$. Project these terms to the action on $W$. Mark the steps where the projected subgroup increases strictly. There are at most $\log|J|$ of them. Let $C$ be the joint kernel in $H$ of conjugation on the **original** chief factors at the marked steps. Then $C$ is normal in $H$ and $[H:C]\le c^{\log|J|}$.

The image of $C\cap L$ on $W$ centralizes each factor of the projected series. For a marked step this follows by projecting the commutator inclusion, and unmarked steps have trivial projected factor. Intersect the projected series with this image to see it is nilpotent. By normality the same holds on every summand. Hence $C\cap L$ embeds in a product of nilpotent groups and lies in $F(H)$. This use of normality avoids paying an index for every summand.

Intersect $C$ with the preimage of $F(Q)$. The resulting normal subgroup modulo its intersection with $F(H)$ is nilpotent since its kernel on the summand names is already in $F(H)$. Thus it lies in $F_2(H)$. The two index bounds, with $\log|J|\le 2u+(1+3u)v$ by Lemma 2, prove the claim. $\square$

## 3. Rational summands

For the given rational representation of dimension $D$, assume $D\ge1$ and take the unital rational algebra $\mathcal A$ spanned by the matrices of $K$. It is semisimple by Maschke's theorem, as an image of the rational group algebra. Compute its primitive central idempotents. Their images in the representation form a direct sum permuted by $U$, since $K$ is normal.

Here are details on computing them in polynomial bit time. A basis of $\mathcal A$ is obtained by closing the span of the identity under multiplication by generator matrices of $K$. Basis words of length at most $D^2$ suffice. All group matrix heights are polynomial by [Sets, Section 1](../GraphOrbitExtensions/Sets.md). Solve the linear commutation equations to obtain a basis $z_1,\ldots,z_s$ of the center. Over $\mathbb C$ this center becomes $\mathbb C^s$ since scalar extension commutes with solving these equations and the complex algebra is a product of matrix algebras.

Try $z=\sum_i j^{i-1}z_i$ for integers $j$ between $1$ and $1+(s-1)\binom{s}{2}$. In the split center any two coordinates differ by a nonzero polynomial in $j$ of degree at most $s-1$. Thus some choice separates all coordinates, detected by linear independence of $1,z,\ldots,z^{s-1}$. Compute its degree-$s$ minimal polynomial and factor it over $\mathbb Q$ by [Lenstra, Lenstra and Lovász](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Lovasz/LovaszLenstraLenstrafactor.pdf). The factors are distinct. The Chinese remainder idempotents, computed by polynomial linear algebra modulo this polynomial and evaluated at $z$, are exactly the required idempotents. Only polynomial degrees, powers and rational linear systems of polynomial height occur.

For one resulting summand $W$, the image $K^W$ has a faithful irreducible complex representation of dimension at most $D$. Indeed in the split algebra each simple matrix factor corresponds to one constituent type present in the complexified module, possibly with multiplicity. The factors selected by this rational idempotent form one Galois orbit, since the coordinates of $z$ on them are the roots of one irreducible polynomial. For an element $k\in K$, acting trivially on a chosen factor's irreducible module is equivalent to the product of $k-1$ with that factor's central idempotent being zero in the split algebra, using the matrix of $k$. This equality is preserved under Galois conjugation since $k$ has rational entries. Thus every selected constituent has exactly the kernel of the action on $W$. No splitting field or choice of complex irreducible module has to be computed.

## 4. Comparing the components simultaneously

For a vector use the component obtained by each primitive central idempotent as the content of that summand's row. Include row names and zero vectors. The construction is equivariant, and the components together determine the original vector. The rows are fixed by $K$, though their contents need not be.

To compare two named entries, first move the source summand to the target by orbit traversal if possible. Pull the target back. At the source summand $W$ use the quotient
$$
              G=U_W/R_W,\qquad R_W=\ker(K\to\operatorname{GL}(W)).
$$
The denominator is normal in $U_W$. It is computable by [Kantor and Luks, P9(iii)](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). One may also reduce the matrices modulo polynomially many good primes as in [Comparison, Section 1](Comparison.md) and take successive linear kernels by [Ye, Proposition 2.12](https://hexagonmath.org/pdf/2701.00751v1). The rational matrix height bound in a basis of $W$ makes the joint kernel exact.

Now $J=K/R_W$ lies in $\widehat\Gamma_t$ and $G/J$ embeds in $U/K$. In fact $J$ is a section of a product of copies of $S_t$, by the original faithful action of $K$. By Section 3 and Lemma 3,
$$
                          \log[J:F_2(J)]\le b.
$$
Thus [Actions, Lemma 1](Actions.md), using [Automorphisms, Theorem 1](Automorphisms.md), gives
$$
                  G\in\mathcal C_{h+4}(w),\qquad
                  w=\lceil 4(t+b)^2\rceil .
$$

Apply [Comparison, Theorem 1](Comparison.md) to the rational action of $G$ on $W$ and lift through $R_W$. This gives each complete pairwise transporter. Its time is within the stated bound since $b$ is polynomial in $t$ and $\log(2D)$ and
$$
        \log^2(w+2)=O\big(\log^2(t+2)+\log(2D)\big).
$$
The bound on $[J:F_2(J)]$ is used only through its logarithm. No coset list of this index is made.

Encode all the named components in the two assignments by their pairwise transporter records as in [Tables, Section 2](Tables.md). Impose simultaneous transport by [Cells, Theorem 1, part 3](Cells.md), since $K$ fixes every row. This proves the vector assertion.

Every subgroup $B\le U$ satisfies the hypotheses with $B\cap K$ in place of $K$, obtainable by normal intersection. The family assertion therefore follows from [AllSets, Lemma 2](../GraphOrbitExtensions/AllSets.md) by doubling rational moments and compressing by Gram matrices. In particular no bound on the size of a family's saturation under $K$ is needed. $\square$
