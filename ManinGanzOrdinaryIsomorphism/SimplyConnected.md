# A projective line of simply connected varieties of Kodaira dimension zero

*Strengthening of [the ordinary isomorphism theorem](Ordinary.md), using the same group construction. Research draft for independent verification.*

## 1. Statement

**Theorem.** There is a smooth projective morphism over $\mathbb P^1_{\mathbb Q}$ whose fibres are geometrically integral, with the following properties.

* The complex fibres are simply connected, mutually diffeomorphic and birational to a fixed product of K3 surfaces. They have Kodaira dimension zero.
* Ordinary isomorphism on rational parameters is a universal computably enumerable equivalence relation, and comparison with one fixed fibre is c.e.-complete. The answers agree over every characteristic-zero field.
* The family is obtained from a constant smooth projective family by blowing up a single moving smooth center. The centers are mutually isomorphic over $\mathbb Q$ at rational parameters.

Thus the base and total space are projective. The fibres are blowups, so no triviality of their canonical bundles is asserted. We give the geometric changes in detail.

## 2. Using a K3 surface for the levels

In [the geometric construction, §§1–3](OrbitSurfaces.md) replace the elliptic curve $B$ by a smooth quartic K3 surface $T$ over $\mathbb Q$ with trivial geometric automorphism group and dense rational points. Such a surface is given by [van Luijk, Theorem 1.6](https://pub.math.leidenuniv.nl/~luijkrmvan/ps/trivautoms.pdf#page=1). Its geometric automorphism group stays trivial over algebraically closed extensions, for example by spreading out the graph and inverse of a hypothetical nonidentity automorphism. It cannot be geometrically isomorphic to any of the surfaces $S_i$, each of which has nontrivial deck involutions.

Use distinct rational points of $T$ for the levels. Use all the original centers, including the single-curve marks. At each small diagonal the normal bundle now has a trivial summand of rank two coming from the tangent space at the chosen level. In a fixed rational basis replace the quadric by
$$
 \omega_i(v,w)=t_1^2+t_2^2 .
$$
This is smooth by nondegeneracy, and its preservation under simultaneous action on the three copies and identity on $T$ again forces preservation of $\omega_i$ by taking $(t_1,t_2)=(1,0)$. Conversely a symplectic action preserves the equation.

**Recovery of the product.** Put $Z=Y\times T$, with $Y=\prod_i S_i^3$ as in the geometric construction. Any isomorphism of two models induces a birational self-map of $Z$. Every such birational map is a regular product automorphism up to permutations of isomorphic factors. Here is a proof of this last assertion.

Pass to an algebraically closed field of characteristic zero. A birational map acts invertibly on regular two-forms by pullback, since the map to a proper variety is defined in codimension one and forms on the smooth source extend over codimension two. The global two-forms have a basis of volume forms from the individual factors. The nonzero forms with square zero are precisely their individual nonzero multiples, by the direct sum decomposition of four-forms. Thus the pullback permutes these lines.

On a dense open where the map is an isomorphism, the kernels of those forms are the tangent spaces to the fibres of the respective projections. Each projected map therefore has differential zero along all but one factor. It depends rationally on just that factor. For instance on the geometric generic fibre of its corresponding source projection the map has zero differential and hence is constant by characteristic zero. The generic fibre is geometrically integral, so this constant descends to its field of definition. Applying the argument to the inverse gives birational maps of K3 surfaces on the factors. These are regular isomorphisms by uniqueness of smooth minimal models of surfaces of nonnegative Kodaira dimension, as also used for the deck maps in [the surface construction](https://github.com/Dugongue/MathProofs/blob/2c146951dbace5a1f57dcb38ebdf4e86eeda1e39/ManinGanzProjectiveOrbits/NextStabilizer.md).

In particular $T$ is preserved and acted on trivially. The induced map on $Z$ is regular over the original field by descent. The isomorphism upstairs commutes with this product map and the blowdowns by separatedness. The loci downstairs with positive-dimensional fibre recover the first centers separately at the distinct levels. Thus the marks exclude permutations, the diagonals identify the actions on repeated factors, and the second centers are recovered by applying the same argument to the first blowup. This proves the entire label test of the geometric construction with $T$ in place of $B$, including the converse by functoriality. The dimension is now $6m+2$ for $m$ vertices.

## 3. Moving just one point in one surface coordinate

Use the finite system of [the ordinary isomorphism theorem, §§2–5](Ordinary.md) with the input label pinned to the identity. Omit the final variable edge. The possible values of the output label are exactly the normal subgroup $N$ of $F=\langle x,z\rangle$ with universal quotient word problem. The resulting variety $W$ is fixed.

At a fresh rational level of $T$ prescribe a point $p$ of the output curve on the first copy of its K3 surface, leaving all other surface factors free. Blow up this center. It is a product of the other K3 factors, disjoint from every earlier modification. As $p$ varies, the centers form a smooth closed family over the parametrizing $\mathbb P^1$, so the relative blowup is smooth and projective there. Recovery of the new center by §2 shows that the resulting fibres satisfy
$$
 X_p\simeq X_q\quad\Longleftrightarrow\quad q=n(p)\text{ for some }n\in N.
$$
Conversely every such $n$ has a solution of the fixed system and the corresponding automorphism lifts. The essential point is that one rational point has trivial stabilizer in $F$.

Use the concrete matrices of [the group paper, §2](OrbitGroups.md). The subgroup generated by $a,b$ lies in the level-two subgroup of $\mathrm{PSL}_2(\mathbb Z)$. There the stabilizer of $1$ is generated by $ab$. Indeed conjugate the stabilizer of infinity to that of $1$ by the integral matrix with rows $(1,0),(1,1)$. Conjugation takes translation by two to $(ab)^{-1}$ projectively, and the level-two subgroup is normal. Odd powers of $ab$ are outside $L$ by parity of the exponent of $a$. We have $(ab)^2=yzx$, so every nonidentity even power has nonzero $y$ exponent in the basis of $L$. Thus $F=\langle x,z\rangle$ meets that stabilizer trivially.

Take the word inputs $u_i$ of the ordinary isomorphism theorem and use the rational parameters $u_i(1)$. By freeness at $1$,
$$
 X_{u_i(1)}\simeq X_{u_j(1)}
 \quad\Longleftrightarrow\quad u_j u_i^{-1}\in N.
$$
This gives universality. Taking the parameter $1$ as reference tests the word problem in the quotient. The computably enumerable upper bound follows by enumerating $N$. These isomorphism tests are unchanged over any extension of $\mathbb Q$ because all the allowed label actions lift rationally. Even the set of parameters geometrically isomorphic to the reference is exactly the countable orbit $N(1)$, with no new nonrational parameters.

Products of complex K3 surfaces are simply connected and have trivial canonical bundle. Smooth blowups in codimension at least two preserve simple connectivity. Indeed loops upstairs can be displaced from the exceptional divisor, and downstairs disks bounding their images can be made disjoint from the center by transversality. The plurigenera are unchanged by pullback and extension across codimension two downstairs. Thus the Kodaira dimension remains zero. Proper smooth local triviality over the connected complex projective line gives the common diffeomorphism type.

## 4. A fixed automorphism group

For the fixed $W$ before the last blowup the family of centers at the unused level is invariant under the whole automorphism group by §2. The image on its parameter line is exactly $N$. This also gives a fixed smooth simply connected projective variety with an undecidable orbit problem on the indicated smooth subvarieties. The center has positive dimension, so the orbit statement here concerns subvarieties of $W$.

The group of geometric automorphisms of $W$ cannot be finitely generated. Otherwise its image $N$ would be finitely generated in a free group, where subgroup membership for a fixed finitely generated subgroup is decidable. For completeness, label a finite bouquet of subdivided circles by its generators, include the reverse edges with inverse labels, and fold edges with equal label and common source until deterministic. Each fold preserves the loop subgroup because any needed change between identified vertices can be made before folding along a path with freely trivial label. The resulting finite graph tests reduced words by reading from the basepoint and checking return there. This contradicts the complete membership test for $N$.
