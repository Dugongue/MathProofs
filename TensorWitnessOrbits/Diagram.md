# Bounding tensor ambiguity by a Dynkin diagram action

This is an informal mathematical argument. It uses the canonical geometric flags and finite Lie frame procedures of [Certificates, Sections 1–6](../TensorAmbiguityAndWidths/Certificates.md) as research inputs, with the dependencies specified there. A separate multiplicity bound below uses [Widths, Theorem 1](../TensorAmbiguityAndWidths/Widths.md). No assumption about recognizing an optimum is used.

## 1. Result

Use dense three-tensors over an explicitly presented finite field $k=\mathbb F_q$ with three named modes. Allow ordinary comparison, determinant-one comparison, or a prescribed triple of nonzero determinants. All bounds are in the explicit bit length $N$. Write $\Omega$ for an algebraic closure. For the source let

* $G$ be the geometric reduction of the ordinary stabilizer, $C=G^\circ$, $U=R_u(C)$ and $R=C/U$.
* $S=R_{\rm der}$, a connected semisimple algebraic group, and $\Delta$ its absolute Dynkin diagram, including multiplicities of isomorphic components.
* $H$ be the geometric reduction of $G$ subject to the homogeneous determinant conditions. In ordinary comparison $H=G$.

Conjugation by $H(k)$ on $S$ acts on $\Delta$ through algebraic outer automorphisms. Let $c_\Delta$ be the order of its image. In particular $c_\Delta=1$ for an empty diagram. It is at most the number of Frobenius-fixed components of $H$, since $H^\circ$ acts by inner automorphisms.

Use the intrinsic flags $\Phi$ of Certificates, Section 4. On each named space they are the radical filtration for the span of the preimage of $S$ in $C$. The grades are semisimple $S$-modules over $\Omega$, with $U$ acting trivially. Keep separate all different grades and named spaces.

**Theorem 1.** Suppose the dimensions of the reduced ordinary identity components on the two sides have unique polynomially verifiable transcripts on positives. Smooth ordinary stabilizers suffice. Assume on positives either of the following conditions.

1. On every named grade, each geometric irreducible $S$-module occurs with multiplicity at most one.
2. For the semisimple algebra $B$ defined in Section 2, the maximum $w$ of $m[L:k]$ over its simple factors $M_m(L)$ satisfies $q^w\le (N+2)^a$ for a fixed $a$. With elementary enumeration in place of the sharp width theorem, impose $q^{w^2}\le (N+2)^a$.

Then there is a polynomial-time verifier with between one and $c_\Delta$ accepting words on positives, and none on negatives. Each factor size $m$ in condition 2 is a geometric constituent multiplicity as above, independently of the dimensions of the constituents. In condition 1 there is **no** field-size bound, even on the centers of the simple factors. A polynomial bound on $c_\Delta$ gives promise FewP. Trivial image gives promise UP.

A version using full $R$-multiplicities instead charges an additional permutation action on central characters. Section 5 gives exact comparison counts on a two-sided promise, in particular when the number of geometric simple factors of $S$ is bounded. All dimension and multiplicity bounds apply separately to the two systems. No generators, decomposition, component count or diagram action are supplied.

The mechanism is to accept an entire matrix algebra on each multiplicity space. After aligning rational Borels, the effect of every diagram-trivial comparison difference lies in the units of this algebra together with torus scalars. This includes discrete symmetries, with no order bound on the subgroup they generate.

## 2. The algebra on the refined grades

Here are the outputs used from Certificates. Perform its unique constructions with the same extension choices on both sides. They give the flags $\Phi$ and a refinement $\Xi$ on each side. In $C$ the stabilizer of $\Xi$ is a rational Borel $\mathcal B$. Its unipotent radical acts strictly on the refined flag. On each $\Phi$-grade the refinement is obtained by successive fixed spaces on quotients for that unipotent radical. One has the commutative reduced algebra $A$ on the refined grades whose scalar extension is the span of the geometric Borel action. Also, over a specified polynomial-degree extension $E=\mathbb F_Q$, one has generator matrices for a perfect central product $K$ on the coarse grades. This is the image of the rational points over $E$ of the simply connected cover of $S$. Its matrix span over $\Omega$ equals that of $S$ on those grades by the degree estimate in Certificates, Section 4.

Form the algebra $M$ over $k$ of endomorphisms of the coarse grades which preserve each named grade and commute geometrically with $S$. Compute it by commuting with the displayed generators of $K$ over $E$ and solving for entries in $k$. These linear conditions give the actual descended algebra since the geometric centralizer of $S$ here is Frobenius invariant. Every member preserves the refinement. Indeed the relevant unipotent action on a coarse grade factors through the positive unipotent subgroup of $S$, so a commuting endomorphism preserves all its successive fixed spaces. Write $\bar M$ for the induced algebra on the refined grades. Put
$$
                        B=\langle A,\bar M\rangle_k
$$
with ordinary associative algebra generation. All spaces are represented by echelon bases.

**Lemma.** $B$ is semisimple, and the matrix sizes of its simple factors are exactly the constituent multiplicities from Section 1, with possible repetitions and with Galois conjugates grouped together.

Over $\Omega$ a coarse grade is a sum of isotypic modules $L_\lambda\otimes W_\lambda$, where the $L_\lambda$ are pairwise inequivalent simples for $S$. Its commutant is the product of the full matrix algebras on the $W_\lambda$. Successive unipotent fixed spaces on quotients respect these sums and tensor multiplicities. Thus on the refined grades the whole commutant is still faithful. Choose a geometric maximal torus in the image of $\mathcal B$ in $R$. It is the product of the connected central torus and a maximal torus of $S$. The former acts in the commutant. The latter acts on the refined $L_\lambda$ factors and commutes with the commutant. These two torus actions generate $A_\Omega$ as an algebra because the unipotent radical acts strictly. Distinct characters on a torus are linearly independent as functions, so the second torus supplies its weight projectors. Together the algebras give one full matrix factor on $W_\lambda$ for each distinct weight of that torus on the refined $L_\lambda$ for the named grade. The weight multiplicity in $L_\lambda$ contributes repeated copies of the same matrix action. This proves the lemma by descent and the finite division ring theorem. $\square$

For calculation over $k$ use the [matrix algebra and field routines of Dimension, Section 5](../TensorAmbiguityAndWidths/Dimension.md). They use uniquely certified arithmetic. In particular a finite semisimple algebra is given in split matrix coordinates over its different field centers. Any algebra generator here acts block diagonally on the refined grades, so each of these grades can be decomposed separately into natural modules for the resulting factors.

## 3. Counting the words

Every rational comparison sends $\Phi$ to its counterpart since it induces isomorphisms on the characteristic groups used to define the radical filtrations. A rational comparison, if one exists, can be adjusted by the target constrained identity component to match $\Xi$ as well. This is the rational Borel argument in [Certificates, Section 7](../TensorAmbiguityAndWidths/Certificates.md).
In detail, the preimage of $S$ lies in the constrained identity component $D=H^\circ$. The group $D$ acts transitively on Borels of $C$ since $C=D\mathcal B$, and $D\cap\mathcal B$ is connected since its kernel over the central torus quotient is a Borel of the preimage of $S$. Thus Lang's theorem gives transitivity on the rational Borels by $D(k)$. Matching the Borels transports the refinement by its fixed-space definition. Conversely matching both flags conjugates their stabilizers in the identity components, hence matches the Borels.

Use adapted bases over $k$. Guess one echelon subspace of graded maps of the form
$$
                               gB
$$
for an invertible graded map $g$ from the source to the target. To extract a representative without ambiguity, require closure of the proposed subspace $L$ under right multiplication by $B$. For each matrix factor $M_m(F)$ with matrix units $e_{ij}$, take a fixed ordered $F$-basis $v_1,\ldots,v_m$ of $L e_{11}$, rejecting a wrong dimension. Take the sum over these factors of $\sum_i v_i e_{1i}$ as representative. Indeed for a genuine $gB$ the basis gives $m$ independent first columns in the corresponding factor after removing $g$ on the left. This makes the resulting matrix invertible. Check invertibility, the required grade blocks and exact equality of the proposed space with the representative times $B$.

Test whether the resulting coset $g B^\times$ admits a flag-preserving comparison lift with the given determinant conditions. In case 1 this uses the [scalar section calculation](../FiniteFieldTensorEPAudit/circuits.md) since $B$ is commutative reduced. In case 2 lift $g$ block diagonally and take as ambient subgroup the full strict flag kernel extended by the block diagonal action of $B^\times$.
The strictly triangular elementary generators and standard elementary and diagonal generators on each natural module, coupled across its repeated copies, are available explicitly. Field elements can be listed since $q^{[F:k]}\le q^w$. Each natural copy has $k$-dimension at most $w$. This is precisely the invariant block version of [Widths, Theorem 1](../TensorAmbiguityAndWidths/Widths.md), including its requirement to keep repeated actions coupled. Its sharp form uses [Qiao and Zhang, Theorem 8.10](https://arxiv.org/pdf/2612.33273#page=97). In either case one obtains the count of actual lifts in the coset, multiplying by the strict kernel order when the section gives the graded count. Correct prescribed determinants for the basis changes as in Certificates. Accept only for positive count.

On a positive instance let $H_\Xi$ denote the flag-preserving subgroup in $H$ and $\rho$ the action on refined grades. The set of aligned rational comparisons is a translate of $H_\Xi(k)$. Two realized spaces coincide exactly when the corresponding comparison difference belongs to
$$
                  J=\{h\in H_\Xi(k)\mid\rho(h)\in B^\times\}.
$$
This follows by multiplying through by one invertible representative. An invertible matrix in the unital algebra has its inverse there by Cayley–Hamilton. Consequently the number of accepting words is exactly $[H_\Xi(k):J]$ since all auxiliary data and the basis of the guessed space are forced. On negatives the lift test ensures soundness.

Consider $h\in H_\Xi(k)$ acting trivially on $\Delta$. Its action on $S$ is inner over $\Omega$. Indeed modulo conjugation an automorphism preserves a Borel and a maximal torus therein. Trivial diagram action then fixes the simple roots, which span the character space over the rationals. The scalar changes of simple root parameters are removed by a torus element over $\Omega$ via the isogeny to the simple-root coordinates. The resulting pinned automorphism is trivial by the [based root datum theorem, Milne, Section 23](https://www.jmilne.org/math/Books/iAG2017.pdf#page=509).

Because $h$ normalizes $\mathcal B$, the inner element preserves the corresponding Borel in $S$. It therefore belongs to that Borel and lifts geometrically to $b\in\mathcal B$. On the coarse grades $b^{-1}h$ commutes with $S$, and on the refined grades $b$ acts through $A_\Omega^\times$. Hence $\rho(h)\in B_\Omega^\times$ and thus in $B^\times$ by descent. This uses no rational lift of the inner automorphism. The kernel of diagram action is contained in $J$ on the flag stabilizer, which proves Theorem 1.

For instance if $S$ has $r$ geometric simple factors then $c_\Delta\le 6^r r!$ by the simple diagram list. Thus even $r=O(\log(N+2)/\log\log(N+3))$ suffices for a polynomial bound. More generally, one can use the order of the actual image, with no bound on $r$.

## 4. Separating central characters

On the coarse grades let $\mathcal Z$ be the finite set of distinct characters of the reduced connected center of $R$. Use the permutation action on this set induced by $H(k)$. Replace $M$ by the algebra of endomorphisms commuting with all of $R$ on each named grade. This is obtained by imposing, in addition, commutation with the central torus span on the coarse grades already computed in [Certificates, Section 3](../TensorAmbiguityAndWidths/Certificates.md). In the notation there it is the algebra recovered at the chosen extension, descended by linear equations.

With that change Theorem 1 holds using $R$-multiplicities, the correspondingly changed algebra $B$, and the order of the joint image on $(\Delta,\mathcal Z)$. Indeed the central torus acts semisimply on the $S$-multiplicity spaces. Splitting them by its characters gives the $R$-decomposition since $R$ is the product of the central torus and $S$ on geometric points. The algebra proof applies after this splitting.
In the last kernel argument $h$ now preserves every central weight space, and $b$ already commutes with the central torus on the coarse grades. Thus $b^{-1}h$ commutes with all of $R$ there. The same coset test gives the asserted bound. The two versions are separate verifiers.

## 5. Exact counts with boundedly many simple factors

**Theorem 2.** In the version of Theorem 1 using $S$-multiplicities, impose the dimension and multiplicity hypotheses on both systems, also on negatives. Assume that the number of geometric simple factors of $S$ on each side is bounded by a constant. Then the exact number of comparisons, including zero, has a total polynomial-time unambiguous computation on this promise. This yields both UP and coUP there. This result uses the finite model coordinates, outer representatives and Sylow selection of Certificates in addition to the coset verifier.

The issue is to produce a polynomial list of proposed subspaces containing all realized ones. We give the details because a bound on the number of accepting words alone would not provide such a list.

### 5.1. Choosing compatible finite frames

Use subscripts $X,Y$ for the two systems. Choose the same prime extension degree $m$ and $Q=q^m$ as in Certificates, with a common upper bound on all degrees in the two constructions. That proof takes $m$ larger than the number of simple factors and relatively prime to the orders of the diagram twists. For either system its framed group $K$ is the image of the finite simply connected factors $L_i$ with parameters $Q^{j_i}$ and twists $\gamma_i$. Here $j_i$ is the length of the corresponding orbit of geometric factors under $F^m$. Write $\Sigma$ for the selected Sylow subgroup of $K$ over $E$. On each supplied simple model use its positive Sylow subgroup.

We need frames $\theta_i:L_i\longrightarrow K_i$ sending positive Sylows to the selected ones. They need be canonical only for the individual input. The construction in [Certificates, Section 5](../TensorAmbiguityAndWidths/Certificates.md) provides these changes of frame explicitly.
For clarity, its preliminary outer changes have specified lifts. In the bounded-rank Lang step use the inverse Lang conjugator. In the classical descent step conjugate in the natural coordinates by the fixed basis change or isometry used to transport the standard flag. Such conjugation on the finite simple quotient has a unique lift to an automorphism of the simply connected model. It can be checked by supplying the uniquely determined outer coordinate and inner element of the simple quotient, testing on generators with the projective natural matrices and then using the specified lifts. This also handles an orthogonal isometry outside the connected group. The inputs here are the [frame and lifting calculation](../FiniteFieldTensorEPAudit/algebra.md) and the [classical projective coordinate test](../UnambiguousTensorComparison/algebra.md). No noncanonical permutation of the Sylows is guessed.

Enumerate all matches of isomorphic finite simple quotient factors and, per match, one representative of each outer class. Use the common model conventions of Certificates. If a match is impossible, omit it. Use the standard diagonal, field and graph representatives preserving the positive unipotent subgroup, lifted to $L_i$. These are available in the frame routines. In particular toral representatives preserve every root group, field automorphisms act on parameters and graph representatives carry positive root groups to positive ones, including the special graph cases. See [Broto, Møller and Oliver, Sections 3–4](https://arxiv.org/pdf/1601.04566#page=25). The outer list has polynomial size per simple quotient. The number of factors is bounded, so the total list is polynomial. A choice gives an isomorphism $\alpha$ of the products of simply connected models, carrying their positive groups to one another.

### 5.2. Building one candidate space

Write $\theta_X,\theta_Y$ for the products of the adapted frame maps. Over $E$ solve the linear equations on coarse graded maps $f$, respecting all named grades,
$$
                   f\theta_X(t)=\theta_Y(\alpha(t))f
$$
on product generators $t$. All solutions preserve the respective refinements since they intertwine the positive groups. Take the linear image on refined grades and multiply on the right by $B_X\otimes E$, taking the linear span. Call the resulting space $L_\alpha$.

Take the $k$-matrices in $L_\alpha$ by linear equations over $k$. Retain this candidate only if it passes the algebraic coset check of Section 3. Deduplicate the retained subspaces in echelon form. We show that every realized $gB_X$ occurs.

Fix an aligned rational comparison with coarse map $h$ and refined map $g$. Conjugation by $h$ matches the two groups $K$ because it matches the derived groups on the ordinary reductive quotients over $E$. It also matches their selected Sylows. Indeed the selected Sylow is the image of the rational points over $E$ of the chosen Borel unipotent radical by Certificates, Section 6, and the comparison matches these Borels. Pick $\alpha$ from the list representing its outer action. By the definition of the outer classes, composing the induced conjugation with an inner correction by $y\in K_Y$ realizes the action of $\alpha$ on all the simple quotients. This can be done simultaneously because $K_Y$ maps onto the full product of simple quotients. The two maps from the source model product to $K_Y$ now differ only by a central error, which is trivial by perfectness. Thus $f_0=yh$ solves the displayed equations.

Both the original and corrected conjugations match Sylows. Hence $y$ normalizes $\Sigma_Y$. Its action on the refined target grades belongs to $A_Y\otimes E$. Indeed the refinement is defined by the successive fixed spaces of $\Sigma_Y$, so $y$ preserves it. Lift $y$ to $C_Y(E)$, possible by Lang on the unipotent radical. This lift preserves the flags and hence belongs to the chosen Borel. Its refined action is therefore in the torus span.

The space of intertwining solutions is now exactly $f_0(M_X\otimes E)$ by invertibility of $f_0$ and the span equality for $K_X$. Thus $L_\alpha$ is the refined map of $f_0$ times $B_X\otimes E$. Since $g$ transports the torus spans, the left correction by $y$ does not change this space. We obtain $L_\alpha=g(B_X\otimes E)$, proving the claim.

### 5.3. Counting and removing the flags

For each distinct candidate use the lift count of Section 3. Distinct coset subspaces have disjoint invertible sets, since one common invertible would generate both. Summation gives the exact number of aligned rational comparisons. The number is zero precisely when there is no comparison.

To count all comparisons multiply by the number of rational Borels of $C_X$. Indeed $H_X(k)$ acts transitively on these Borels and the stabilizer of the selected one is exactly $(H_X)_\Xi(k)$ by the geometric flag construction. This multiplier is computable from the finite models. Passing to the reductive quotient and its derived simply connected cover preserves the variety of Borels. The orbit lengths $j_i$ of $F^m$ on absolute simple factors agree with those for $F$ since $m$ is a prime larger than their number. On each orbit the diagram twist of $F^{j_i}$ has $m$th power conjugate to $\gamma_i$. Hence its conjugacy class is determined since $m$ is prime to six and diagram automorphisms have orders dividing six. Use this twist $\eta_i$ and parameter $r_i=q^{j_i}$.

For each factor take the order of the corresponding finite simply connected group at $r_i$ divided by
$$
               r_i^{|\Phi_i^+|}\,|\det(r_i I-\eta_i)|,
$$
where $\Phi_i^+$ denotes the positive roots of the absolute factor and the determinant uses its character space. Multiply over the factors. These are the Borel indices by rational conjugacy, the order determinant on the maximal torus and the power of $r_i$ from the positive unipotent group. Use the ordinary simply connected group order formulas, valid also for the small field parameters where the abstract group need not be perfect. See [Steinberg's lectures, Sections 9–11](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf). Equivalently the size of a Borel orbit is the rational Bruhat sum over fixed Weyl group elements. The standard order products, determinants and indices have polynomial bit complexity. The type B and C coincidence in characteristic two does not change these indices.

All choices and all entries in the polynomial list have unique auxiliary transcripts by the specified input lemmas. The counting procedure is total on the two-sided promise and has a unique computation certificate even when the answer is zero. Filtering that certificate by the output gives both promise UP and promise coUP. The same proof works if the full list in Section 5.1 has polynomial size for another reason.

## 6. Scope of the restriction

The diagram bound concerns the image on the **connected semisimple quotient**. It makes no supposition that the full disconnected group is small or that the comparisons are few as matrices. Large multiplicities, however, can still violate the hypotheses. In the extreme case that the ordinary connected stabilizer consists only of scalar transformations, $S$ is trivial. The trivial constituent then has the full named dimension as its multiplicity. The diagram action alone gives no general algorithm in that case. This distinction is important in view of the [reduction to disconnected stabilizers](../DisconnectedStabilizersAndTensorComparison/matrix.md). The arguments here do not establish unrestricted FewP.
