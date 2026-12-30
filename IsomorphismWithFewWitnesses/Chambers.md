# Few witnesses from Frobenius-stable chambers

This written argument extends the [solvable identity component theorem](Tensors.md) to some nonsolvable groups. It uses the earlier proofs on [maximal tori](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md) and [root directions](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Reflections.md). The alignment argument extends the [comparison of weight lines](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Permutation.md) to weight spaces of arbitrary dimensions. Here the remaining comparison on these spaces uses the solvable theorem. No assumption on generation of the support relations is needed.

## 1. The hypothesis on the selected tori

Use the explicit finite fields and dense tensor systems of [Section 1 of the solvable theorem](Tensors.md), including dual spaces. We may impose products of powers of determinants with specified nonzero targets. Write $\theta$ for the list of these characters, with the trivial map allowed. On each side distinguish two stabilizers over the algebraic closure.

* The **ordinary** stabilizer $G$ ignores all determinant conditions. Write $C=G^\circ$.
* The **constrained** stabilizer is $H=(G\cap\ker\theta)_{\rm red}$. Write $D=H^\circ$.

Let $F$ denote the Frobenius of the ground field $k$. For each ordinary stabilizer use the specific rational maximal torus $T\le C$ selected by the earlier maximal torus theorem. The roots refer to the reductive quotient $C/R_u(C)$, with its maximal torus identified with $T$. A chamber is given by a choice of positive roots induced by a linear functional nonzero on every root. Frobenius acts here by its finite Galois action on the character lattice.

**Theorem.** Fix a polynomial $B$ in the explicit input length. Assume on both sides that $G$ is smooth and that the selected torus admits a Frobenius-stable chamber. Suppose the source satisfies

$$
b_F=|(H/D)^F|\le B.
$$

There is a uniform polynomial-time verifier with between one and $b_F$ accepting words on positive instances and none on negative instances. In particular this gives FewP under the promises, and UP for $b_F=1$. It also suffices that the hypotheses hold on positives, since acceptance includes a feasible lift for the original comparison.

For ordinary comparison $H=G$. For special-linear comparison take one determinant per named space. In the latter case smoothness still concerns the **ordinary** scheme, and the bound on components concerns the **constrained** group. The chamber condition holds if both selected tori are split, and is automatic for an empty root system. It concerns the actual choices of tori made by the procedure. Existence of some suitable pair of tori would not suffice.

## 2. Choosing the chambers and testing their images

The [torus theorem, Sections 3–5](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md) with local exponent bound one gives the projectors onto the geometric weight spaces in each named space, the weights in an integral basis and the Galois permutation. We use its unique arithmetic transcripts. The weights span the character space over the rationals since the representation of $T$ on the sum of the named spaces is faithful. Thus their permutation determines the linear Galois action. We record each weight once per space in which it occurs, with the dimension of the corresponding weight space.

Use [Section 4 of the root direction proof](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Reflections.md) to find the root lines. Every root occurs as a difference of weights within one named space. Indeed the differential to the smooth reductive quotient is onto and taking torus weight spaces is exact. The Lie algebra of $C$ embeds in the product of the endomorphism spaces. The earlier test detects which of the polynomially many candidate lines are root lines by testing the connected centralizer of a codimension-one torus for solvability. This needs only the directions, including in small characteristic.

A stable chamber contains an invariant rational functional. Start with a rational functional in the chamber and average over the finite Galois action, using convexity and strict positivity on the chosen roots. To find one without enumerating that action, take a basis $f_1,\ldots,f_r$ of its fixed subspace in the rational dual by linear equations. If there are $s>0$ root lines, reject if $r=0$ or if a line annihilates all these functionals. Otherwise try

$$
\lambda=\sum_{i=1}^r t^{i-1}f_i,\qquad 0\le t\le s(r-1)
$$

for integer $t$ in increasing order. Each line rules out at most $r-1$ values. Choose the first functional nonzero on every line. When $s=0$ take the empty positive system. Write $\Phi^+$ for the resulting set of oriented root rays.

Guess a bijection $\pi$ of the two lists of weight spaces. Require it to preserve names and dimensions, commute with the two Galois permutations and induce an invertible rational linear map of character spaces sending each source weight to its proposed target weight. Solve on a fixed independent sublist, then check every weight. Require this map to take the source oriented root rays bijectively onto the target oriented root rays. This uses only rational linear algebra of polynomial bit length. No guessed representative of the Weyl group is used.

The test on rays checks the signs required below. We do not infer an isomorphism of root data merely from proportional vectors. At the next step we require an actual tensor comparison matching the prescribed projectors. As shown there, such a comparison necessarily conjugates the maximal tori and induces the true identification of root systems.

## 3. Imposing the bijection over the ground field

On each named space take the $k$-algebra of matrices which become independent scalars on its geometric weight spaces. Its extension to the algebraic closure is the span of their projectors. A Frobenius-equivariant bijection of these projectors gives a $k$-isomorphism of the two algebras. Add a fixed basis of the source algebra and the corresponding target matrices as paired endomorphism tensors, using one primal and one dual slot. Matching these tensors is equivalent to carrying each weight space to its prescribed image.

For an orbit of projectors of length $j$, take a first projector $P$ in fixed field coordinates and use the sums

$$
\sum_{i=0}^{j-1} F^i(aP)
$$

as $a$ runs over a fixed $k$-basis of the degree-$j$ extension of $k$. Their coefficients at $P$ show independence, and every invariant linear combination on this orbit is of this form. Use the matching projector with the same coefficients on the other side. Each $j$ is bounded by the dimension of the named space. The [field conventions](../FiniteFieldTensorEPAudit/circuits.md) suffice without a common splitting field.

For a geometric comparison $g$ matching the projectors, $gT_xg^{-1}$ lies in the target ordinary stabilizer and acts by scalars on its weight spaces. In that group the reduced identity component of the intersection with the block scalar torus is exactly $T_y$ by maximality. Thus $gT_xg^{-1}=T_y$, using equality of ranks or the inverse comparison. Conjugation identifies the reductive quotients and their actual root systems. Its induced transport of characters is the map tested in Section 2 since all weights agree and span. Conversely an aligned comparison induces its unique weight-space bijection.

The homogeneous group of the marked system, after reduction, is $Z_H(T)$. Indeed preserving all the separate weight spaces is precisely commuting with $T$. Its identity component is $Z_D(T)$. The latter is connected since a torus acting on a connected smooth affine group has connected fixed subgroup. Here $T$ normalizes $D$ since the determinant characters are invariant under conjugation. Equivalently use the centralizer of $T$ in $D\rtimes T$. The group $Z_D(T)$ is solvable, being contained in the centralizer of a maximal torus in $C$. Its image in the reductive quotient of $C$ lies in the image torus and its kernel is unipotent. The map

$$
Z_H(T)/Z_D(T)\ \longrightarrow\ H/D
$$

is injective and Frobenius equivariant, so the source has at most $b_F$ fixed components. For these centralizer and conjugacy facts see [Milne, Algebraic Groups, Chapters 13 and 17](https://www.jmilne.org/math/Books/iAG2017.pdf).

One can obtain the needed reduced dimension even if the determinant equations produce an inseparable kernel. The ordinary marked stabilizer $Z_G(T)$ is smooth by the smooth fixed-point theorem for tori, so linearization gives $\dim Z_C(T)$. The connected solvable group $Z_C(T)$ is the product of $T$ and its unipotent radical, and the latter has trivial image under every determinant character. Consequently

$$
\dim Z_D(T)=\dim Z_C(T)-\dim\theta(T).
$$

Indeed $Z_D(T)$ is the reduced identity component of the kernel of $\theta$ on $Z_C(T)$. For the second term take the rational rank of the characters obtained by summing the weights with their dimensions on each named space and combining those sums with the prescribed integer exponents. This rank computes the image dimension even when some exponents vanish in the ground field.

Apply [the solvable comparison verifier](Tensors.md) to the marked systems with this dimension and a monotone polynomial majorant of the original component bound. Its accepted words index classes of rational comparisons modulo a source subgroup containing $Z_D(T)(k)$. This last point is needed to bound the sum of the counts over different guesses of $\pi$.

## 4. One alignment per rational component

We verify that the alignment loses no rational comparisons at the level of components. Work first over the algebraic closure. For either side one has

$$
C=DT.
$$

In fact the image of $T$ in $C/R_u(C)$ is a maximal torus. The reductive quotient is generated by that torus and its root subgroups. Its derived group is the image of the connected derived subgroup of $C$. The latter and $R_u(C)$ lie in $D$ since characters kill both. This proves the equality on geometric points.

The nonempty geometric set of constrained comparisons is a translate of $H_x$, so each of its components is a right $D_x$-coset and also a left $D_y$-coset. Every such component contains a map aligning $T_x$ with $T_y$. Indeed ordinary torus conjugacy in $C_y$ gives a correcting element, and the equality $C_y=T_y D_y$ allows the left torus factor to be omitted.

The normalizer $N_{C_y}(T_y)$ acts on chambers through the Weyl group of the reductive quotient, with kernel $Z_{C_y}(T_y)$. To see surjectivity, lift a normalizer element from the reductive quotient. The two resulting tori in the preimage of the quotient torus are conjugate inside that connected solvable preimage, so one can correct the lift without changing its Weyl class. The kernel statement follows because the torus maps isomorphically to its image. The Weyl group acts simply transitively on chambers by [Milne, Chapters 17 and 21 and Proposition C.10](https://www.jmilne.org/math/Books/iAG2017.pdf). The factorization $C_y=D_y T_y$ shows that $N_{D_y}(T_y)$ realizes the same Weyl group.

Thus in each component the aligned comparisons carrying the chosen chamber to the chosen chamber form exactly one left $Z_{D_y}(T_y)$-coset, equivalently one right $Z_{D_x}(T_x)$-coset. In particular they induce a single bijection of weight spaces. If the component is Frobenius stable then so is this coset, since the two tori and the two chambers are stable. By [Lang's theorem](https://www.jmilne.org/math/Books/iAG2017.pdf#page=396) the coset has a rational point. Its bijection therefore commutes with Frobenius, as required.

On a positive input a rational comparison identifies the Frobenius-stable comparison components with $(H_x/D_x)^F$. Each such component supplies an admissible bijection and a rational marked comparison. For that bijection all its rational aligned maps in this component differ on the right by $Z_{D_x}(T_x)(k)$, so they yield a single accepting word of the solvable procedure. Different components may even give the same word. No word is accepted without a rational comparison. This proves the asserted total bound across all bijections. In particular, bounding the number of components does not require bounding the order of the Weyl group or enumerating its elements.
