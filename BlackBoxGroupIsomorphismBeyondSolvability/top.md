# Combining large projective factors with arbitrary small-index factors

## Theorems

Use unique polynomial-length element encodings and black-box operations. Assume either that the ordered generators generate the entire recognizable domain, or that the actual order of the **generated** group is supplied correctly and ambient elements are recognizable. No generating list for the radical, quotient description or field data are required. Let $B\ge2$ be charged in unary. For a group $G$ write $R=\operatorname{Rad}(G)$ and $J=G/R$. Use the following condition on the nonabelian simple components of $\operatorname{Soc}(J)$.

* Each has minimum proper subgroup index at most $B$, or is isomorphic to $\operatorname{PSL}_n(q)$ with $n\ge3$.

Call the factors of index above the bound the large components. The terminology concerns minimum index alone. Write $S$ for their product, $T$ for the product of the others. Both products are intrinsic.

**Theorem A.** The condition has a uniform signed recognition bit on the stated inputs. With no restriction on the radical, its order, the order of $G$, radical membership for an element in $G$, and the list of large component types are available by signed bits on the class. More precisely there is a signed sum of mass one producing radical generators and a quotient model with a short presentation, coordinates, and words for quotient elements. This last output need not be constant across the sum.

**Theorem B.** For groups passing this recognition test the following abstract isomorphism results hold.

1. There is a uniform $\mathrm{SPP}$ test if the primes in the two radicals are bounded by a fixed polynomial in the input size. The action and extension classes are unrestricted. In particular arbitrary radical-free groups of these types are covered, even with coupled outer actions on the two kinds of components.
2. With unrestricted radical primes there is an $\mathrm{SPP}/\mathrm{poly}$ test. Alternatively use uniform signed tests given the field lists for the radical layers in [the mixed theorem](mixed.md). The advice concerns only finite fields.
3. There is a uniform $\mathrm{SPP}$ test with unrestricted radical primes if the preimage of $S$ in $G$ has the form $RD$ where $D$ centralizes $R$ and is a central quotient of the corresponding product of special linear groups above $S$. This condition too can be tested on the class. The rest of $G$ can act on both $D$ and $R$. A direct product or a specified splitting is unnecessary.

4. There is also a uniform $\mathrm{SPP}$ test with unrestricted radical primes if every prime dividing $|J|$ on either side is polynomially bounded. This does not require the centralization in part 3.

The proofs use [intrinsic domains](layers.md), [the raw quotient construction and Hall argument](radical.md), [projective frames](socle.md), and [normalization of presentation lifts](operators.md). Here are the details, including how to handle the inner automorphisms and the generated-order variant.

## 1. The quotient model

Put $A=\operatorname{Aut}(S)$, $O=A/S$. Use the block models and ordered field choices of the projective frame proof, taking one sorted list of distinct parameters with multiplicities. Reject any proposed large component of minimum index at most $B$, by Lemma 1 of the intrinsic domain proof on its short simple presentation. The size bound used by that lemma applies whether or not the list of small-index maximal subgroups turns out empty. The outer group $O$ is a polynomial-degree permutation group with an efficient section into $A$. All empty products are trivial.

For the small components use the action on all minimum-index subgroups of each factor of $T$. Let $C$ be the permutation image of $J$ on this union $\Omega$. It contains the inner group $T$ and is a subgroup of $\operatorname{Aut}(T)$ by faithfulness of the automorphism action on the union. Indeed an automorphism acting trivially there centralizes the faithful inner action and hence is trivial. Thus $C$ has trivial radical and socle $T$. The map
$$
 J\ \longrightarrow\ A\times C
$$
is injective by triviality of the centralizer of $S\times T$. Its image contains $S\times T$. Consequently it is the **full preimage** of its projection to $O\times C$, including when the outer and permutation actions are coupled.

Guess the generator images $(x_i,d_i)$ in $A\times\operatorname{Sym}(\Omega)$. Check that the $d_i$ give the canonical ordered permutation tuple for their generated group $C$ on its intrinsic small-component domain, with the simple and centralizer checks of Section 2 of the raw proof. Use only its permutation checks at this step. Compute
$$
 P=\langle(\bar x_i,d_i)\rangle\le O\times C,\qquad
 J_*=\{(x,d)\in A\times C:(\bar x,d)\in P\}.
$$
Require $1\times T\le P$, using the recovered simple subgroups. Then $J_*$ has trivial radical and socle $S\times T$. Its action permutes the individual factors, the products on the orbits are minimal normal, and a normal subgroup disjoint from the product centralizes it and is trivial. To present $J_*$, lift permutation table generators for $P$ and adjoin the presentation of $S$. Include conjugation and the true corrections in $S$ to all permutation relators. The order bound $|P||S|$ proves exactness. Sifting and writing the remainder in $S$ by elementary matrices provides polynomial-length words. At this step there is no assumption that the proposed tuple generates $J_*$.

## 2. Certifying the model and its multiplicity

Guess elements in the recognized domain lifting the presentation generators $y$ of $J_*$. For the moment work in the group $L$ generated by these lifts and the original $g_i$. Form the normal closure $K$ in $L$ of the lifted relators and the discrepancies between $g_i$ and the specified words $w_i(y)$ for $(x_i,d_i)$. Test solvability and obtain generators by the normal closure construction in Section 2 of the raw proof. Equivalently, use a fixed queue, testing solvability after each proposed enlargement before continuing with solvable membership. Each such test is total on valid lists by the verified prime-series argument, and conjugation uses all the generators of $L$ and their inverses.

The presentation gives a surjection $J_*\to L/K$. Check a nonidentity element from each simple factor survives, by evaluating its word and testing nonmembership in $K$. This gives injectivity since any nontrivial normal kernel would contain a minimal normal subgroup. In particular $K=\operatorname{Rad}(L)$. In the whole-domain convention $L=G$. In the order convention require $|J_*||K|=|G|$. Since $G\le L$, this also forces $G=L$. Only now is generation by the proposed image tuple established. The same order check applies to the frame tests for a generated subgroup whenever the certified model supplies the order of the overgroup containing the input generators.

Apply the operator normalization to the chosen presentation, words $w_i$ and lifts. Require literal equality of the lifts with the normalized ones. By that proof there is exactly one surviving set of lifts for a true tuple. Every set of correct lifts gives the same kernel and generator images, so the normalization itself passes all the preceding tests.

For a fixed input passing the condition, the tuple $d_i$ is unique by ordered canonical numbering. All the $x_i$ together form one orbit of $A$ under simultaneous conjugation, because the two identifications of each large socle with the standard one differ by an automorphism. The stabilizer is trivial by containment of $S$ in the projected group. Conversely every such choice gives a model, and the orders and parameters are unique by the projective frame proof. The signed orbit normalization of Sections 5–7 there uses only the tuple in $A$, whose generated group contains $S$. It therefore gives total one, with the other permutation coordinates fixed. No guessed lifts supply additional multiplicity.

The procedure gives a signed distribution on truthful data with all incorrect auxiliary choices cancelling. In a fixed frame test membership in $R$ by the solvable coordinates. Determine the top image of any element of $G$ by guessing the unique model element whose word has the required coset. Read orders by multiplication. These invariant outputs survive signed filtering. The recognition sum is zero when no model passes. This proves Theorem A.

## 3. Comparisons modulo inner automorphisms

In two successful models match large types and small domain sizes. Write $\sigma$ for a bijection of the two small domains. Every quotient comparison is realized by conjugation by some $(a,\sigma)$ in these coordinates, with $a\in A$. Indeed restrict to the intrinsic simple factors and use that the quotient is faithfully represented by its conjugation on them. Conversely a pair carrying the two model groups onto one another gives an isomorphism. This is exactly the test
$$
 (\bar a,\sigma)P(\bar a,\sigma)^{-1}=P'
$$
in the permutation product with $O$. It follows from the full preimage description. For fixed $(\bar a,\sigma)$ choose one prescribed lift of $\bar a$. Every other choice differs by left multiplication by an element of $S$ in the target quotient. It lifts to **inner conjugation by an actual target element**. Hence all choices have the same liftability to an abstract group comparison.

For that fixed top comparison apply the simultaneous layer algorithm in Lemma 4 of the intrinsic domain proof. Its input is a concrete top map and presentation with word operations, which Section 1 supplies. At fixed tuple of maps on the abelian radical layers all remaining lift choices have solvable ambiguity. The joint test on layer maps uses the bounded-characteristic result in case 1 and the mixed theorem in case 2. We are testing ordinary abstract isomorphism, so no terminal constraint obstructs inner adjustment.

The accepting pairs in $O\times\operatorname{Sym}(\Omega)$ are empty or a coset. Before quotienting out the inner group this follows by inverse and composition of genuine comparisons with their realizing pairs. Project this coset. The freedom just proved means the fixed-lift test recognizes exactly that projection, even though the chosen section need not be a homomorphism. The permutation selector now gives a bit independent of both frames. Weighting by the two signed frame sums proves parts 1 and 2.

## 4. A normal product of central covers

We prove part 3. In a verified model put $V$ equal to the inverse image in $G$ of $S\times 1$. Take the last stable derived term of $V$ abstractly. If $V=RD$ as stated, this term is $D$ because $D$ is perfect and $V/D$ solvable. It is characteristic under comparison. Write $\widehat S$ for the product of special linear groups. For a fixed frame there is a **unique** map
$$
 \eta: \widehat S\longrightarrow V
$$
lifting the identified $S$ and centralizing $R$, whenever the condition holds. Existence follows by lifting all automorphisms of $S$ to $\widehat S$ as in Section 8 of the projective frame proof. Two such maps differ pointwise by elements of $Z(R)$, giving a homomorphism to this abelian group, trivial by perfectness. Guess the images of the standard generators and verify the relators, the quotient images and centralization on the available generators of $R$. These checks imply the condition, since the image projects onto $S$ with central kernel on the covering group and $V$ is generated by it and $R$. Thus the condition is testable.

Let $\rho:G\to A$ be the large-component action. Construct a subgroup $\Delta\le A$ as follows. In each factor take projective classes of $\operatorname{diag}(t,1,\ldots,1)$ where the order of $t$ is supported on primes dividing $\gcd(n,q-1)$. Include the field and graph operations and the permutations of equal factors. These operations preserve the selected diagonal product. Each relevant prime is at most $n$, so repeated small-degree root factorizations supply generators for the full primary cyclic groups. The determinant description gives
$$
 \Delta S=A,\qquad \Delta\cap S\text{ is a subgroup of the diagonal product}.
$$
The order of $\Delta$ may be exponential. All its prime divisors are polynomially bounded, and it is a generated solvable group extended by a polynomial-degree permutation group. Hence arbitrary coset tests in it have the signed selector. Membership and conversion use the same primary powers and projective coordinates.

Set $E=\rho^{-1}(\Delta)$. Then
$$
 G=DE,\qquad C_0=D\cap E=\eta(\widehat C),\qquad
 \widehat C=\{u\in\widehat S: \bar u\in\Delta\cap S\}.
$$
Here $\bar u$ denotes projection to $S$. Indeed $\rho$ maps $D$ onto $S$. Within $D$ the action is the natural projective quotient. The group $\widehat C$ is abelian and consists of diagonal matrices, generated by the individual scalar lists and determinant-one lifts of generators of $\Delta\cap S$. The latter are given by the $n$-th powers in each selected diagonal cyclic group, using degree-$n$ root tests for lifts. These data also give $C_0$ by generators. For each original $g_i$ choose a matching $\delta_i\in\Delta$ above its outer class, and multiply $g_i$ on the left by an element of $D$ mapping to $\delta_i\rho(g_i)^{-1}$. The resulting elements lie in $E$ and generate it together with $C_0$, since they generate modulo $D$ and $E/C_0=G/D$.

The quotient $E/C_0$ maps onto $P$ with kernel $RD/D$, a solvable group. The group $P$ lies in a polynomial-degree permutation group. Since $C_0$ is solvable and normal in $E$, the small-index theorem applies to $E$ with a polynomially increased bound, by the simple-section index lemma. The order of $E$ also follows from $|G|,|D|,|C_0|$, or membership in $E$ can be tested within $G$ by the quotient coordinates.

Use the natural action of $A$ on $\widehat S$ by lifting conjugation, graph, field and permutation operations. Scalar representatives have trivial conjugation, so these are actual automorphisms. They lift the action on $S$ uniquely by perfectness. For $e\in E$ we have
$$
 e\eta(u)e^{-1}=\eta(\widehat{\rho(e)}(u)).
$$
This follows from uniqueness after composing with the inverse lifted automorphism.

The exact comparison criterion is existence of $\delta\in\Delta$ and an isomorphism $f:E\to E'$ with
$$
 \rho' f=\delta\rho\delta^{-1}\ \text{ on }E,
 \qquad f\eta(u)=\eta'(\widehat\delta(u))\quad(u\in\widehat C).
 \tag{1}
$$
For necessity, compose a comparison with an inner automorphism from $D'$ so its action on $S$ lies in $\Delta$. It sends $E$ to $E'$ and uniqueness of the cover map gives the markings. Conversely (1) identifies the kernels of the two cover maps since these kernels lie in $\widehat C$. It induces an isomorphism on $D$ agreeing on $C_0$ with $f$. The conjugation identity ensures the two maps respect multiplication on $DE$ by moving $E$ past $D$. Agreement on the intersection gives well-definedness, and inverse maps give bijectivity.

To decide (1), run the Hall configuration of Sections 5–6 of the raw proof on $E,E'$, increasing the cutoff to include all primes of $\Delta$ and $\widehat C$. Write $N,L,T_0,U=NT_0$ for that configuration. The normal small-prime solvable group $C_0$ lies in $N$, while $\rho(L)=1$. Every inner adjustment by $e'\in E'$ preserves existence in (1), replacing $\delta$ by $\rho'(e')\delta$, by the conjugation identity. Hence it suffices to consider comparisons preserving the configuration. For fixed $\delta$ impose both equations on the small comparison $U\to U'$ by generator tests. They are then true on the assembled comparison, since $E=UL$ and $L'$ too is killed. At fixed $\delta$ the passing small comparisons admitting a large partner form a projected coset by inverse and composition, imposing (1) before projection. The usual large Hall test for the partner is unchanged. Thus we have a signed bit for each $\delta$. As $\delta$ varies the accepted set is again a projected coset, since pairs satisfying (1) and preserving the configurations compose and invert. Use the selector in $\Delta$. This proves part 3, including central products with arbitrary solvable groups.

## 5. Small primes in the top

For part 4 run the raw Hall proof on $G$, enlarging the cutoff by the bound on the primes of $J$. We explain why this does not call an arbitrary subgroup selector on $J$. For $N,L$ in the radical use $E=N_G(L)$. Compute $E\cap R$ by its test in $R$. For each given lift $g$ of a top generator find $n\in N$ with $ng\in E$. This is a coset test in $N$ and succeeds by conjugacy of complements to $N$ in $NL$. These lifts and $E\cap R$ generate $E$.

All groups in the complement construction now have explicit solvable kernels with known generators and quotient $J$ with its fixed presentation and word operations. For $E/L$ use kernel $(E\cap R)/L$. The affine lift construction through the layers of $L$ uses only this presentation. It gives a complement $T_0$, with $T_0\cap R$ obtained by lifting the kernel of $E/L\to J$. Thus $U=NT_0$ has radical $N(T_0\cap R)$ and top $J$. In the auxiliary semidirect products of Section 6 of the raw proof, the projections via $T_0$ have the same top $J$ with explicitly generated solvable kernels. Complement alignment is done in a solvable primary group. No arbitrary search inside $J$ is needed.

At fixed top comparison test the small comparison of $U,U'$ with the terminal Hall conditions, by simultaneous lifting and the bounded-characteristic matrix theorem. Adjustments aligning the Hall configurations come from the radicals and preserve that fixed top comparison. The resulting bit therefore tests liftability on the original groups. Use Section 3 to remove inner choices and project to a permutation coset. This proves part 4.

All these procedures have bounded nesting of signed constructions. Repeated affine lifts and presentation normalizations store actual generator images and bounded coordinates. Each independent frame sum is used once per side and the comparison answer is invariant on its truthful support. In particular no assertion about selecting a single arbitrary frame by a signed bit is required.
