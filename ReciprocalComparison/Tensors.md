# Reciprocal certificates from actions on tensor endomorphism algebras

Let $T_0,T_1$ be dense trilinear forms on three named spaces over an explicit finite field $k=\mathbb F_q$, with binary prime and polynomial basis. Write $N$ for bit length. Use either ordinary isomorphism or determinant one in all three spaces. The choice applies to both self-comparisons and comparisons between the two forms.

We give a sufficient condition for **unique verification of the exact number of isomorphisms**, including zero. The condition involves orbits in a linear representation built from the adjoint algebras. It allows large orbits on every original space, even on projective lines, and a superpolynomial number of distinct actions in the new representation.

**Theorem.** Fix a polynomial orbit bound $B$ and an integer degree bound $D\ge 3$. The domain in §2 and each of its intersections with the two answers belong to $\mathsf{UP}$. On the domain the comparison belongs to promise $\mathsf{UP}\cap\mathsf{coUP}$, and a unique polynomial-time transcript returns the number of actual maps. Each of the two total answer languages admits a symmetric verifier in which every member has one distinct partner and the partner operation is an involution. No group, generators, orbit descriptions or witnesses of inequivalence are supplied with a pair.

We combine the [three-adjoint counting theorem](../TensorAmbiguityAndWidths/Dimension.md), the [paired line argument](../NegativeIsomorphismCertificates/Lines.md) and the [reciprocal construction](../IsomorphismClassMap/Witnesses.md). We first identify exactly which actions on endomorphism spaces admit the fixed-record counting procedure. This avoids choosing a lift of an action through a large tensor stabilizer.

## 1. The representation and the count over one action

Write a comparison as $T'(f_1x_1,f_2x_2,f_3x_3)=T(x_1,x_2,x_3)$. For now the tensors are concise, meaning the three argument radicals vanish. For the cyclically oriented pairs $i\to j$ use
$$
 A_{ij}=\{(a,b)\in \operatorname{End}(V_i)\times
 \operatorname{End}(V_j)^{\mathrm{op}}:
 T(\ldots,ax_i,\ldots,x_j,\ldots)=T(\ldots,x_i,\ldots,bx_j,\ldots)\}.
$$
Denote the radical by $J_{ij}$ and the quotient by $S_{ij}$. Both actions of $A_{ij}$ are faithful by concision. The incoming and outgoing actions on each $V_i$ commute since one can move the operators to two different arguments and use concision again. In the notation $A,B'$ for the outgoing and incoming algebras at this slot, take the filtration
$$
 V_i^h=\sum_{u+v=h}J_A^u V_i J_{B'}^v,\qquad
 M_{ih}=V_i^h/V_i^{h+1}.
$$
Each grade is a bimodule over $S_A,S_{B'}$. Use the following space with named summands,
$$
 \mathcal E(T)=
 \bigoplus_{i\to j} Z(S_{ij})\ \oplus\
 \bigoplus_{i,h}\operatorname{End}_{S_A,S_{B'}}(M_{ih}).
$$
The last summands consist of linear maps commuting with both actions. Use only nonzero grades. All dimensions are polynomial. Bases are fixed by linear algebra and the uniquely specified algebra coordinates of [Dimension, §5](../TensorAmbiguityAndWidths/Dimension.md).

A tensor comparison induces a linear isomorphism $\rho(f):\mathcal E(T)\to\mathcal E(T')$ by simultaneous conjugation on each adjoint pair and conjugation on the grades. This is compatible with composition. In particular it is available also for a map that interchanges two objects.

**Lemma.** Given a proposed matrix for $\rho(f)$, the number of actual comparisons inducing it has one polynomial-time verifiable answer, including zero, for either determinant convention.

**Proof.** We use [Dimension, Theorem 2 and §§2–5](../TensorAmbiguityAndWidths/Dimension.md) as a mathematical input. For a fixed record consisting of the center isomorphisms and the projective multiplicity maps after normalization, that theorem counts all lifts with a unique transcript. Its use here includes the radical, scalar and determinant calculations over explicit finite fields. We verify that the matrix of $\rho$ specifies precisely such a record, and that invalid matrices can be discarded.

Check summands and center isomorphisms. For two matched simple factors $M_a(E),M_b(F)$ the tensor product of their centers splits as a product of fields. Over one field $L$ of this product a nonzero grade part has the form
$$
 L^{ab}\otimes_L L^m.
$$
Its endomorphisms commuting with the two algebras are $I\otimes M_m(L)$, by commuting with matrix units. There is one such factor for each occupied part. The identifications of the fields, the matched parts and their standard natural factors are prescribed by the center data and fixed matrix coordinates. Check that all dimensions and incidences match.

For an actual comparison, the induced matrix algebra isomorphisms on the $S_{ij}$ can be changed to the fixed entrywise field maps by composing with source adjoint units. Indeed the remaining automorphisms over a fixed center are inner, and units lift through the radical. A unit $(a,b)$ acts by $a$ and $b^{-1}$ on its two slots, trivially on the third. The different pairs commute. Their actions on $\mathcal E$ are trivial by the center and commutant definitions. The normalization here is for the ordinary action. The fixed-record theorem accounts for the determinants of the correcting units, so the normalized map itself need not have determinant one.

After these identifications the map on a part has the form $I\otimes C$ with $C\in \mathrm{GL}_m(L)$. On the associated commutant it is $U\mapsto CUC^{-1}$. Thus the projective class of $C$ is exactly the datum of this conjugation. For the converse check the prescribed field action and solve $CU=\phi(U)C$ on matrix units for the proposed linear action $\phi$ after field identification. Require a one-dimensional solution space with invertible generator, normalize its first nonzero entry to one, and check the action on the full $k$-basis. Necessity follows because the commutant of all matrix units consists of scalars. These tests include $m=1$. The recovered record determines all proposed summands, and every lift of it realizes precisely the proposed action. The fixed-record count proves the lemma.

## 2. Paired orbits and the domain

Let $H$ consist of an orientation $\sigma\in S_2$ and independent comparisons from each $T_b$ to $T_{\sigma(b)}$ under the given restrictions. Compose along the objects. The action on their two spaces $\mathcal E_b$ includes the orientation, even when the spaces have identical coordinates. An exchange exists precisely on a positive pair.

Use an ordered basis of each $\mathcal E_b$, with a fixed choice of order. For definiteness start with the three centers in cyclic order, listing their primitive idempotents before extending them to bases by vectors supported on single factors. In each remaining summand use bases on the individual matrix factors described in §1. Use fixed deterministic orders throughout. Pad the shorter list by zeros. At position $i$ let $P_i$ consist of one vector on each side, **unordered** as a pair with side tags, so an exchange can preserve it. Record an image pair in order of the output tags. Let $H_i$ fix the first $i$ pairs and put
$$
 H_0=H,\qquad \mathcal O_i=H_{i-1}P_i .
$$
The last position is $t$. A full image sequence with orientation specifies both linear maps on the bases. For any such sequence, test the padding and apply the lemma twice, multiplying the counts. This is the exact number of lifts in $H$. Its positivity also gives the action on every pair of vectors, without any choice of lift.

The domain requires at every step $|\mathcal O_i|\le B(N)$ and that the exclusion test in §3 succeed for the actual list. In particular there is no bound on $\prod_i|\mathcal O_i|$. No size condition on the algebras, field degrees, or original point orbits is needed beyond the input convention. If every multiplicity $m$ in §1 is one, the orbit size condition is automatic for a sufficiently large polynomial. In fact any single basis entry then lies in one field factor. Its image is determined by the target factor and one of at most the field degree many field isomorphisms. The pair adds at most a product of two such bounds and a choice of orientation. The exclusion test remains a separate condition.

## 3. Excluding missing actions

For each of the two orientations separately test whether an element fixing $P_1,\ldots,P_{i-1}$ could send $P_i$ outside a supplied list. We use two sound checks in fixed order. Each orientation must be excluded by at least one check. They prove coverage only. Realizability of the listed entries is checked separately.

**Finite choices on centers.** Use this check when all occupied multiplicities are one on both objects. For each source center factor keep all candidate maps to target center factors of the same named pair, matrix size and field degree. For each grade part keep possible maps on its commutant field to target parts of the same slot and grade and with matching natural dimensions. Use the prescribed orientation. All such field maps can be listed with unique arithmetic by [Dimension, §5](../TensorAmbiguityAndWidths/Dimension.md). For example take a tower of generators for the field, extending embeddings by the sorted roots of each successive minimal polynomial. The partial embedding count is bounded by the field degree.

Retain the following necessary unary and binary constraints.

* Every previous pin has its prescribed image. Its nonzero entries are supported on single factors, so this filters individual choices. A zero that must map to a nonzero entry, or conversely, excludes this orientation.
* Distinct factors of the same named summand must have distinct target factors.
* Each grade part has two incident center factors. A choice on its field must respect the incident factor choices and their embeddings into the field. This is a separate binary constraint with each incident factor. It follows by conjugating the two central actions on the part.

Iteratively delete a choice having no compatible choice across any one of its constraints, until stable. No genuine comparison is removed. An empty choice set excludes this orientation. Otherwise use the remaining choices on the two current entries, independently and in output order, to list a superset of their possible images. Zero entries contribute only zero. Containment in the supplied list certifies coverage for this orientation.

**Polynomial equations.** If needed, introduce both tensor maps and their inverse matrices for this orientation. Use the comparison equations, the inverse identities and, when required, determinant one by division-free circuits with gate equations as in [Lines, §2](../NegativeIsomorphismCertificates/Lines.md). Include variables for the matrices of $\rho$ and force their action on the basis by the conjugation formulas of §1. Explicitly lift a basis element of an adjoint center to its adjoint algebra, conjugate its two entries and set their residue equal to the proposed combination of target center basis elements. Require preservation of each filtration step by linear inclusion equations, excluding incompatible dimensions. In fixed splittings the grade maps and their inverses are diagonal blocks of the maps and inverses. Conjugate each commutant basis element with these blocks and equate to the proposed target combination. Membership modulo a radical uses linear quotient coordinates. These are polynomially many equations of bounded degree.

Impose the preceding pair images. Write $Y$ for the current pair image in output coordinates. For each proposed member $W$ of the list add a separate variable covector $\lambda_W$ with equation
$$
\lambda_W(Y-W)=1.
$$
If a genuine omitted image exists, all these equations have simultaneous solutions. Require the constant one to lie in the span of the monomial multiples of the equations of total degree at most $D$, with right sides moved to the left. This is a polynomial-size linear test for fixed $D$ and proves exclusion. Completeness for arbitrary instances is not assumed.

## 4. Unique verification

Guess sorted lists of distinct images of lengths at most $B(N)$, using canonical coordinates. For each entry $W$ of list $i$, guess a full image sequence and orientation for a purported $u_{i,W}\in H_{i-1}$ sending $P_i$ to $W$. Check the pins and positivity by §1 on both source objects. These checks force every record to be realized by an actual element, with its action on the two spaces completely specified. The omission tests of §3 force the lists to be precisely the true orbits.

Use the suffix minimization of [Lines, §5](../NegativeIsomorphismCertificates/Lines.md) on these actions. In detail, order remaining pair images lexicographically, then orientations with identity first. Starting with $v=u_{i,W}$, the possible realizations are $vH_i$. At step $j>i$ with remaining coset $vH_{j-1}$ the next possibilities are exactly $v\mathcal O_j$. Choose the least and let $W'$ be its unique preimage in $\mathcal O_j$. Replace $v$ by $v u_{j,W'}$. This leaves exactly the coset $vH_j$ realizing the chosen prefix, by the definition of a point stabilizer. At the end determine whether $H_t$ permits exchange by the terminal count on fixed pairs. Thus the least possible orientation is known too. Require the guessed suffix and orientation to equal this minimum.

Only linear actions and tag permutations are composed, so the minimization is independent of any lifts. Its result is forced by the true cosets even before the other entries have been minimized. This gives one simultaneous choice for all records. Use unique arithmetic transcripts in a fixed order with forced padding. There is exactly one transcript on the domain and none off it.

Sum the two terminal counts for fixed pairs over the orientations to obtain $|H_t|$. Then
$$
|H|=|H_t|\prod_{i=1}^t|\mathcal O_i|.
$$
There is an exchange precisely when some chosen representative or $H_t$ permits it, by successive coset decomposition. Return zero otherwise. If there are $h>0$ maps between the inputs, each self-group also has size $h$, by translation by any one map. Each orientation in $H$ then contributes $h^2$ elements. The answer is the integer square root of $|H|/2$.

**Input conventions.** Include directly decided format and radical mismatches and zero tensors in the domain, with known counts. A self-comparison of the zero tensor has all triples in the indicated product of groups. On matching nonzero inputs factor out the argument radicals before applying the test. If a slot has radical dimension $r>0$ and quotient dimension $s$, drop its determinant condition on the quotient. An invertible radical map can correct the determinant and the shear is arbitrary. Multiply the quotient count by $q^{rs}|\mathrm{SL}_r(k)|$ there for the special-linear problem or by $q^{rs}|\mathrm{GL}_r(k)|$ in the ordinary case. Keep unchanged coordinates in slots with zero radical. This follows also from [Dimension, final section](../TensorAmbiguityAndWidths/Dimension.md). To fix an easy subfamily for §6, include all pairs with matching concise dimensions $(1,1,1)$ directly. Over nonzero scalar forms this needs just one scalar product equation, with forced factors equal to one for slots retaining a determinant condition. If any factors are free the count is $(q-1)^{u-1}$ for $u>0$ free factors, before the radical corrections.

## 5. A family with factorially many actions on both answers

Take $k=\mathbb F_4$, an even $d\ge2$ prime to three and $s$ blocks. In each of the three arguments take a direct sum of $s$ copies of $M_d(k)$. For nonzero weights $\alpha_j$ use
$$
T_\alpha(X,Y,Z)=\sum_{j=1}^s \alpha_j\operatorname{tr}(X_jY_jZ_j).
$$
The forms are concise by the nondegenerate trace pairing. For each pair the adjoint algebra has one full matrix factor per block. Testing inputs supported in different blocks against a third input in either block forces all off-diagonal entries of adjoint maps to vanish. Within one block the first pair gives $a(X)Y=Xb(Y)$ by the trace pairing. Setting the inputs in turn to the identity gives right and left multiplication by one common matrix. The other pairs follow by cyclicity. The radical is zero. Each grade part has multiplicity one, with the two incident factors having the same block index. Thus the representation consists of three split centers and three split commutants, all copies of $k^s$. Their factor permutations agree across the connected cycle of incidences.

Every block permutation occurs in each self-group, even with determinant one. Apply the same permutation $\pi$ in all three slots and scale the outgoing $X_j$ by $\alpha_j/\alpha_{\pi(j)}$. The product of these scalings is one, and a block permutation has determinant one since $d^2$ is even. Thus at the first center the paired lists consist of all pairs of unused factors, independently on the two sides. Their sizes are $(s-i+1)^2$ for $1\le i\le s$. All later lists are singletons. Here order the split factors on both objects by their identical action matrices. The adjoint algebras and incidence identifications in these coordinates do not depend on the weights. Then every previous pin is the same on the two objects in this order. The finite check of §3 removes used factors and propagates the completed matching to the other summands along the incidence cycle. It proves coverage with $B(N)\ge s^2$, without a polynomial contradiction calculation.

For ordinary comparison every weight change is possible. For special-linear comparison from $T_\alpha$ to $T_\beta$ a necessary identity is
$$
\left(\prod_j\alpha_j/\prod_j\beta_j\right)^{d^2}=1.
$$
Indeed there is an ordinary comparison scaling the first argument blockwise by the weight ratios. Every ordinary self-map has product of its three determinants one. To see this, remove its permutation using the displayed self-maps. Since the centers are now fixed, remove the inner matrix algebra automorphisms by adjoint units as in §1. Each such unit acts by right multiplication and inverse left multiplication in adjacent slots, giving product of determinants one. The remaining bimodule maps are block scalars with product one on each block by the trilinear identity. This proves the assertion. As $k^\times$ has order three, the identity forces the product of the weights to agree, and then the direct scaling already works in the special-linear problem.

Consequently changing just one weight gives special-linear negatives with exactly the same paired orbit lists as the positive self-pairs. Each self-group has $s!$ different actions on the representation. In contrast, in any original slot even the projective orbit of a nonzero matrix unit under determinant-one adjoint units contains at least $(4^d-1)/3$ lines. Indeed the adjacent special-linear matrix group can move its nonzero column or row to any nonzero vector by basis completion. Both $d$ and $s$ may grow. Thus short lists in the representation coexist with long orbits on the original coordinate lines.

## 6. Reciprocal witnesses

For the total language of domain members with positive count, the transcript checked against positivity is a UP verifier. The zero-count language on the same domain has the analogous verifier. Each language admits a polynomial-time recognizable encoding of all binary strings with an easy unique witness. Use the tensor vector $(1,u,0)$ in format $1\times1\times(|u|+2)$ for the payload $u$ over any fixed allowed field. Compare it with itself for the positive language and with the zero vector for the negative language. The conventions of §4 decide both families directly.

Apply the one-color construction of [Witnesses, §§1 and 3](../IsomorphismClassMap/Witnesses.md) separately to these two verifiers, using degree one on the corresponding easy encodings. It gives a symmetric irreflexive polynomial-time relation of degree one on members and zero elsewhere. Thus each member has a unique partner in the same answer language, and the partner map is a fixed-point-free involution. Its single edge represents the verified answer. The number of actual tensor maps is given by §4 and may be much larger.

The orbit and exclusion conditions are sufficient. In particular no bound on the orbit sizes in this representation has been proved for general tensors. The reciprocal conclusion here applies to the stated domains.
