# Determinant constraints from the three adjoint algebras

## 1. Results

Fix a finite field $k=\mathbb F_q$ and put $m=q-1$. Use a trilinear form $T$ on $U_1,U_2,U_3$. A transporter from $T$ to $T'$ is a triple of invertible maps $g_i$ satisfying
$$
                   T'(g_1 x,g_2 y,g_3 z)=T(x,y,z).
$$
Write $\delta(g)=(\det g_i)_i\in D=(k^\times)^3$. All determinants are relative to the given bases. Passing between natural and dual actions inverts the corresponding determinants, with no change to the determinant-one question. Ordinary TI asks for any transporter, and special-linear TI asks for one with $\delta(g)=1$.

We give informal deterministic polynomial-time reductions from raw tensors. The criterion uses the three algebras of adjoint pairs, computed by linear equations. Each algebra acts on two spaces. On the third space the corresponding group of corrections acts trivially. Simultaneous use of all three corrections gives the following test, specified precisely in Sections 2 and 3.

* On each mode compute a filtration whose successive quotients are modules over the tensor product of the two incident semisimple algebras. Their simple blocks are matrix algebras over finite extensions. Write $h$ for a matrix size and $b$ for the multiplicity of its column module in that layer. The size $h$ is the **product** of two incident matrix sizes.
* Compute $L\le D$ realized by the three groups of corrections. Let $w_i$ be the order in $D/L$ of a generator of the $i$-th coordinate group. Retain a multiplicity $b$ on mode $i$ only if $w_i\nmid h$.

**Theorem 1.** If all retained multiplicities are at most $C\log_2(N+2)$ for a fixed $C$ and input length $N$, the full determinant set of the transporter is computable with polynomially many ordinary TI decision queries over $k$. Neither the discarded multiplicities nor the extension degrees need be logarithmic. If no multiplicities are retained, each prescribed determinant comparison reduces to **one** ordinary TI comparison over $k$, even with unrestricted permutations and field automorphisms of the simple factors. This latter class is already ordinary-TI hard under polynomial-time many-one reductions.

The no-retention class includes every tensor obtained by tensoring an arbitrary concise tensor with the trilinear matrix multiplication tensor of size $t$, for $m\mid t^2$, and then applying arbitrary independent changes of bases. The algorithm needs no such decomposition. Section 6 proves cancellation and hardness.

The results apply to a testable class. They do not settle special-linear decision for general tensors. In particular, when all three algebras are scalars and the correction subgroup leaves all three coordinate orders nontrivial, the multiplicities in this test are the original mode dimensions.

We give the construction for concise forms, meaning each mode has zero contraction kernel. To handle an arbitrary form compare the three kernel dimensions first. If they agree, take the concise quotient and split off the kernels in chosen bases. Every quotient comparison lifts with arbitrary invertible kernel maps. Thus any positive-dimensional kernel frees its determinant coordinate completely. Include that coordinate group in $L$ for the quotient test, accounting for the known basis changes when returning determinants. A zero form is handled directly.

For background on adjoint rings and their normalizers see [Groups acting on tensor products](https://arxiv.org/abs/1210.0827). We use standard deterministic finite-dimensional algebra algorithms over a fixed finite field to compute Jacobson radicals and explicit decompositions of semisimple quotients, as in [the finite-algebra decomposition algorithm, Theorem 18](https://arxiv.org/pdf/1708.03495). Our determinant calculations and the simultaneous use of the three rings are given below.

## 2. Three commuting actions

Direct the edges of the triangle of modes cyclically. For an edge $e:i\to j$ let $R_e$ consist of pairs $(P,Q)\in\operatorname{End}_k U_i\times(\operatorname{End}_k U_j)^{\rm op}$ for which applying $P$ in slot $i$ gives the same value of $T$ as applying $Q$ in slot $j$, on every input. This is a unital algebra under
$$
                  (P,Q)(P',Q')=(PP',Q'Q).
$$
Its two actions are faithful by concision. A unit acts by $P$ on $U_i$, by $Q^{-1}$ on $U_j$ and by identity on the remaining space. This is an automorphism of $T$.

The actions of two different incident algebras commute on their common space. Indeed, moving each operator to its other slot shows that the two orders of application have the same contraction with every pair of inputs on the other two slots, since the moved operators are on distinct slots. Concision gives equality. In particular a unit correction from one edge induces the identity automorphism on the other two adjoint algebras. On its own algebra it induces inner conjugation, with the inverse on the head compensating for opposite multiplication.

Any transporter $g$ induces algebra isomorphisms
$$
 \theta_e:R_e\longrightarrow R'_e,\qquad
 (P,Q)\longmapsto(g_i P g_i^{-1},g_j Q g_j^{-1}).
$$
They identify radicals $J_e$ and induce isomorphisms of
$$
 S_e=R_e/J_e=\prod_{\alpha}\operatorname{Mat}_{a_{e\alpha}}(E_{e\alpha})
$$
with the respective target quotients. These can permute factors of the same type and induce $k$-field isomorphisms on their centers.

Fix any such matching and field maps arising from a transporter. In the chosen matrix coordinates the induced isomorphisms of simple algebras can be made entrywise field maps **all at once** by postcomposing the transporter with unit corrections on the target. To see this, remove the field map and use that a linear automorphism of a full matrix algebra fixing the center is inner. Indeed apply the transported first column of matrix units to a nonzero vector in the image of the transported first diagonal idempotent. The resulting basis implements the automorphism. The needed units of each $S'_e$ lift to units of $R'_e$, since the radical is nilpotent. Apply the three corrections independently by commutation. We call a transporter with these prescribed entrywise maps normalized for the given matching. No choice of a transporter is needed by the algorithm to impose normalization.

### Computing the subgroup of corrections

For a factor $\alpha$ of $S_e$, let $c_{e\alpha i}$ and $c_{e\alpha j}$ count its simple constituents on $U_i$ and $U_j$, respectively, using the opposite action on $U_j$. These counts are obtained by taking the layers of the radical powers for this single edge. On each layer divide the dimension of the corresponding central summand over $k$ by $a_{e\alpha}[E_{e\alpha} : k]$. Sum over layers. A unit with component $A$ in this one factor and identity elsewhere has determinant tuple supported on $i,j$ with entries
$$
 \left(u^{c_{e\alpha i}},u^{-c_{e\alpha j}}\right),\qquad
 u=N_{E_{e\alpha}/k}(\det_{E_{e\alpha}} A).
$$
Indeed on the simple modules its action is by $A$ or by the inverse transpose, and determinants multiply along a filtration. The determinant over $k$ of an invertible matrix over $E$ is the norm of its $E$-determinant, by elementary and diagonal matrices. Units reducing to identity act trivially on all these layers. Every $u\in k^\times$ occurs, by cyclicity of the field multiplicative groups and the finite-field norm formula. It follows that the tuples just given generate the full image of the three groups of corrections, denoted by $L$ for concise tensors. This is a constant-size calculation for fixed $q$. For ordinarily isomorphic forms the subgroups agree. The determinant image for any given center matching is a union of full $L$-cosets, because all these corrections preserve the matching.

## 3. The two incident algebras on one mode

At vertex $i$ write $e$ for the outgoing edge, $f$ for the incoming one. Act on $U_i$ by
$$
 R_e\otimes_k R_f^{\rm op},\qquad
 I=J_e\otimes R_f^{\rm op}+R_e\otimes J_f^{\rm op}.
$$
This action exists by commutation. The ideal $I$ is nilpotent by expanding its powers. Use the filtration $U_i\supseteq IU_i\supseteq I^2U_i\supseteq\cdots$ and its successive quotients. On them the action factors through $S_e\otimes_k S_f^{\rm op}$.

For a pair of simple factors of sizes $a,a'$ and fields $E,E'$ the corresponding product algebra is
$$
    \operatorname{Mat}_{aa'}(E\otimes_k E').
$$
Here transpose identifies the opposite matrix algebra with an ordinary one. The coefficient ring is a product of finite fields. Indeed present one field by an irreducible polynomial over $k$, then factor it over the other field. All factors are separable. The resulting simple summands are $\operatorname{Mat}_h(F)$ with $h=aa'$, as claimed. Use the usual ordered matrix units from the two factors and the primitive idempotents of $E\otimes E'$.

Each such summand on a layer is a direct sum of $b$ copies of $F^h$. More explicitly let $B$ be the image of the first diagonal unit there. Then $b=\dim_F B$, and the first column of matrix units identifies the whole summand with $h$ copies of $B$. Zero summands can be skipped. Use these bases in every layer, choose orderings, then lift and concatenate them to a basis adapted to the filtration. Write $P_i$ for the matrix of this basis in the input basis, and $P'_i$ for the target version. None of these choices uses a transporter.

A full center matching on the edges determines the matching of all these summands. Indeed its field maps act on the tensor product of the two centers and hence on the primitive idempotents and component fields. The normalized matching preserves the matrix-unit indices. In particular the action on each nonzero $B$ is semilinear over a **known** field map $\sigma:F\to F'$ and the whole block acts by $h$ copies of that map on $B$. Write it in the selected bases as $v\mapsto D_B\sigma(v)$, where $\sigma$ acts entrywise. Then its contribution to the $k$-determinant of the layer is
$$
 \left((\det_k \sigma)^b N_{F'/k}(\det_{F'}D_B)\right)^h . \tag{2}
$$
Here $\det_k\sigma$ uses the selected field bases. Permuting entire blocks also gives the sign of the induced permutation of the $k$-basis positions. Equivalently compute this one known sign by matching the ordered coordinates inside corresponding blocks. Multiplying these signs and (2) over layers, and then multiplying by $\det P'_i/\det P_i$, gives the actual mode determinant. Off-diagonal filtration terms do not enter.

In $D/L$ a scalar contribution in coordinate $i$ raised to power $h$ disappears whenever $w_i\mid h$. Thus only the retained $B$ need a determinant calculation. In the special case of no retained multiplicities even the signs can be ignored. In characteristic two they are trivial. Otherwise, when $w_i$ is odd, $-1$ acts trivially in this coordinate of the quotient. When $w_i$ is even all block dimensions $hb[F : k]$ are even, and interchanging two such blocks has sign one. Every factor in (2) disappears, regardless of the field matching.

Consequently with no retained multiplicities an ordinary isomorphism implies that the full determinant set is the single coset
$$
                \left(\det P'_i/\det P_i\right)_{i=1}^3 L. \tag{3}
$$
In fact each normalized transporter has this class, and corrections realize the entire coset. This proves the many-one reduction in this case. If the requested determinant tuple fails (3), output a fixed ordinary no instance. Otherwise use the original ordinary comparison. In the event of nonisomorphism there are no determinants to test, so the procedure is sound without knowing a transporter in advance.

## 4. Ordinary queries for a fixed matching

A system of polynomially many named spaces, vectors, linear maps and bilinear maps over $k$ can be included in an ordinary TI query. We give the packing details because the number of auxiliary spaces matters here. Turn each space occurrence in a map into its own copy, with a linear identity link to the underlying space. Take their direct sum with all underlying spaces. Use a pinned coordinate algebra $k^s$ acting on this sum by projections, one coordinate per summand. Its basis can be pinned by its first vector and a shift sending each basis vector to the next and the last to zero. Thus the summands are distinguished. Put all links into a single linear map adding the occurrence copies into their underlying summands. Restriction to each copy enforces the required identification. Bundle the other linear maps into a single map on the occurrence sums and bundle the bilinear maps likewise with all cross terms zero. Bundle marked vectors on separate copies. A trilinear form itself can be treated as a bilinear map to a dual with an evaluation pairing to a pinned line. There is now a constant number of tensors of orders at most three. By [the fixed-system reduction, Theorem 4.1](https://arxiv.org/pdf/2306.03135) one ordinary TI comparison over $k$ suffices, in polynomial time.

Keep the original form in every such system. Include each $R_e$ with its two bilinear actions, and $R_e\to S_e$ as a quotient map. The maps on these algebras are forced to be those induced by $g$, by faithfulness and surjectivity. Conversely any transporter extends. Linear inclusions and projections likewise enforce the induced maps along the filtrations of Section 3.

**Partial center matching.** For each edge, expose the primitive central idempotents in $S_e$. For each field degree $d$, use one common irreducible polynomial of degree $d$ over $k$ for all the centers of this degree in the comparison. At each corresponding factor expose also all its roots in that field as central elements supported on that factor. Use a nonzero root, so the degree-one polynomial is chosen with nonzero constant term. Idempotents and roots can be taken as separate types of indices even when the vectors coincide. Every transporter gives a bijection of the resulting lists. It determines the center maps since a root generates its field. Any partial specification of the bijection is enforced by marking each indicated source vector against the indicated target vector in its own copy of $S_e$. Use like types on the same edge, matching field degrees and matrix sizes.

Here are details on these finite-field operations if field degrees are large. A degree-$d$ field contains elements of every degree dividing $d$, by the fixed fields of powers of Frobenius. For each maximal prime power $s$ dividing $d$, say $s=\ell^j$, take a vector fixed by the $s$-th power of $q$-Frobenius outside the space fixed by its $(s/\ell)$-th power. Their sum over the distinct primes generates the field over $k$. For each maximal proper subfield just one summand is outside it. Compute its minimal polynomial by linear dependence. In any other such field the polynomial splits with distinct roots. In the quotient by this polynomial over that field the fixed space of $q$-Frobenius consists of all $k$-valued functions on the roots. Its basis separates roots, so successive gcds with basis polynomials minus constants from $k$ split off all linear factors. The fields in Section 3 can also be computed by applying the algebra decomposition algorithm to $E\otimes_k E'$ over the fixed base. All dimensions are polynomial, and there is no need to list a large extension field.

**Full matching.** When the whole matching is specified, compute the corresponding algebra maps given by entrywise field transport in the chosen coordinates. Mark a basis of each $S_e$ against its image. This imposes normalization as in Section 2. Only matchings already known to arise will be needed. For each nonzero multiplicity space $B$ include its linear inclusion in its layer, paired with the corresponding inclusion in the target. These spaces have the semilinear maps of Section 3.

For each retained space of dimension $b$ over $F$, identify the target field with $F$ by the prescribed $\sigma$. In these coordinates the induced linear matrix on $B$ is $\sigma^{-1}(D_B)$, with the same norm of its determinant. Pin $F$ pointwise as a $k$-space by a basis shift and first vector and use the module action to specify its scalar structure. Include the successive exterior powers over $F$ with the bilinear maps given by wedging a vector with an element of the preceding power. They force the induced actions because their values span. For $b=1$ the original space is the top line. In general the top exterior line, based by the ordered exterior product, has the determinant multiplier. Turn that multiplier into its field norm using copies of $F$ with bilinear multiplication, one step per binary addition-chain step for
$$
                        (q^{[F : k]}-1)/(q-1).
$$
At each step the multiplication from the preceding two spaces onto the new one forces the product of the two multipliers. The last multiplier belongs to $k^\times$, so use the inclusion of a $k$-line by sending its basis to $1$ in that last space. The exterior spaces cost $[F : k]2^b$ in total dimension, and the chain has polynomial length. All maps are linear or bilinear over $k$.

Multiply the resulting $k$-line multipliers, with repetitions according to the powers in (2), by bilinear products of lines separately in each mode. An empty product uses a pinned line. A specified product value is imposed by marking the basis vector against that multiple in the target. Test the constant number of triples in $D$. For each success include the known basis, sign and field factors from (2), omit the unknown factors in ignored positions, and take the full $L$-coset. This gives exactly the determinant image **for this matching**, including the effects of undoing normalization. Indeed an omitted term is trivial in $D/L$, and every $L$-correction preserves the matching.

## 5. Combining all center matchings

Reject ordinary nonisomorphism first. Complete a partial matching known to occur by trying every possible image of the next index, retaining one successful choice. This supplies the matching $\pi_0$ of one cross comparison. No transporter matrices are required.

On the source against itself, consider the permutation group induced by the automorphisms on the exposed lists. Order the indices. At each step fix the preceding indices, and for the next index find a full matching for each possible image attained by an automorphism, using the partial comparison tests. These permutations together generate the group. At each step they supply representatives for the cosets of the next point stabilizer inside the current one, and the final pointwise stabilizer in the permutation group is trivial.

Apply the full-matching test to this list of self matchings and also to the identity matching. The resulting determinant sets generate the whole self determinant subgroup. For any actual automorphism, express its induced permutation as a word in the generators. Choose any lifts of those generators. Dividing by the corresponding product of lifts gives an automorphism with identity matching, covered by the identity test. Conversely all recorded determinants occur. Finally take any determinant from the full-matching test for $\pi_0$ and multiply it by this subgroup. This is the complete cross determinant set by the transporter coset identity.

All lists, radical layers and matrix algebras have polynomial dimension and are computed by finite algebra calculations and linear algebra. The exterior step is polynomial under the bound of Theorem 1. The number of comparisons is polynomial even if the number of possible matchings is exponential. This proves the Turing assertion.

## 6. An unrestricted ordinary TI problem inside the no-retention class

Let $t\ge1$ be fixed and write $W_e=k^t$ for each edge. On
$$
             \widehat U_i=U_i\otimes W_e\otimes W_f^*
$$
with $e$ outgoing and $f$ incoming, define $\widehat T$ by the original form times the three evaluations between $W_e$ at its tail and $W_e^*$ at its head. This is tensoring by the trilinear matrix multiplication form, since the three cyclic evaluations on rank-one matrices give the trace of their product. The new form is concise for concise $T$. Its individual flattenings are tensor products of injective flattenings, up to permutations of tensor factors.

**Cancellation.** For any two concise forms of the same format,
$$
                    \widehat T\simeq\widehat T'\quad\Longleftrightarrow\quad T\simeq T'
$$
under ordinary comparison. We prove this using all three adjoint algebras, including their radicals.

For every edge $e$,
$$
                        R_e(\widehat T)\simeq \operatorname{Mat}_t(R_e(T)). \tag{4}
$$
Indeed the evident actions of the full matrix algebra on the $W$-factor and its transpose on the paired dual belong to the adjoint pairs for that edge. At each endpoint an adjoint for $e$ must commute with the full matrix algebra on the **other** incident factor, by Section 2. Commutation with all its matrix units forces identity on that factor tensored with an operator on the remaining two. Write the latter at the tail as a block matrix $(P_{ab})$ on copies of $U_i$ and the head operator as $(Q_{ab})$ on copies of $U_j$, in the paired standard bases. Testing the defining equation on tail basis vector $b$ and head dual basis vector $a$, with the other two evaluations set to one, says exactly $(P_{ab},Q_{ba})\in R_e(T)$. The converse follows by multilinearity. This correspondence respects multiplication by the opposite convention at the head, proving (4).

In each algebra (4) select the corner idempotent $p_e$ with the identity in position $(1,1)$ and zero elsewhere. At every mode restrict to the intersection of the images of the two incident idempotents, using their respective actions. These are the original $U_i$ with both incident factors restricted to their first basis lines. The restricted form is $T$ in these bases.

Suppose a transporter of the enlarged tensors is given. It sends $p_e$ to an idempotent of the target algebra of rank exactly $1/t$ of the full matrix size in **every** simple factor of the semisimple quotient. Indeed the radical of the matrix ring consists of matrices over the original radical, by nilpotence and the semisimple quotient. Thus each simple matrix size is multiplied by $t$, and the fraction is preserved by every factor permutation and field isomorphism. The target corner has those same ranks. An invertible change of basis in each factor conjugates one idempotent to the other, by matching the image and kernel. Lift this unit as in Section 2. To complete conjugation when two idempotents $p,p'$ agree modulo the radical, the element
$$
                     p'p+(1-p')(1-p)
$$
is a unit congruent to one and intertwines $p$ with $p'$. By commutation the three target corrections can be made simultaneously. The corrected transporter preserves the chosen corners and restricts to a transporter of the original forms. Conversely a transporter extends by tensoring its three maps with identities. This proves cancellation.

Finally choose $t$ with $m\mid t^2$. By (4) each incident product $h$ is divisible by $t^2$, so there are no retained multiplicities. The extension of any original transporter has determinant $(\det g_i)^{t^2}=1$ in each mode. Hence ordinary TI reduces to special-linear TI on this class by one transformation. For arbitrary inputs first remove contraction kernels as in Section 1. In the trivial yes and no cases one can use enlarged copies of fixed concise examples. For example two equal copies give yes, and for no take the trilinear multiplication forms of $k\times k$ and $k[\varepsilon]/(\varepsilon^2)$, using a dual output slot. Their first-mode slice determinants are respectively $xy$ and $x^2$ in the natural bases, which cannot be related by an invertible linear substitution and nonzero scalar. Both are concise by the unit. This completes the hardness assertion and the proof of Theorem 1.

## 7. Rectangular enlargement and individual prime components

There is an exact determinant formula for three independent enlargement sizes. In Section 6 take $W_e=k^{t_e}$ with any positive integer $t_e$ on each edge. At vertex $i$ let $d_i=t_e t_f$ for its two incident edges. Let $\mathcal C(T,T')$ be the original set of determinant triples and let $\widehat L$ be the correction subgroup for the enlarged target. Then
$$
 \mathcal C(\widehat T,\widehat T')
    =\widehat L\cdot
     \{(x_i^{d_i})_i : x\in\mathcal C(T,T')\}. \tag{5}
$$
For each factor $\alpha$ on $e:i\to j$, the generator formula for $\widehat L$ uses
$$
 \left(u^{(d_i/t_e)c_{e\alpha i}},
       u^{-(d_j/t_e)c_{e\alpha j}}\right)
$$
in the two indicated coordinates. Here the $c$ are the counts on the original target. Indeed (4) holds separately with each $t_e$. For this edge alone the simple column module dimension is multiplied by $t_e$ and the entire isotypical layer dimension on mode $i$ by $d_i$. Equivalently the extra incident factor repeats each enlarged simple constituent $d_i/t_e$ times. This proves the generator formula.

To prove (5), perform simultaneous conjugation as in Section 6, now matching the entire systems of standard $t_e$-by-$t_e$ matrix units in the edge algebras. In each simple factor modulo the radical, any two such systems are conjugate by an invertible matrix. Choose a basis of the first diagonal image and use the first column of units to transport it to the other diagonal images. The two resulting bases give the conjugation. Lift the conjugating unit. For matrix units $p_{ab},q_{ab}$ now agreeing modulo the radical, put
$$
                         u=\sum_a q_{a1}p_{1a}.
$$
Then $u$ is congruent to one modulo the radical and satisfies $u p_{bc}=q_{bc}u$ by the matrix-unit relations. As before this simultaneous adjustment uses genuine unit corrections.

The corrected mode maps now intertwine all matrix units on both incident factors, including the transposed actions on duals. Consequently each is $g_i$ tensored with two identities. This follows first by the diagonal units, which force separate blocks, then by the off-diagonal units, which identify all those blocks. Restriction to the corner gives an original transporter $g$, and its enlargement has determinant $(\det g_i)^{d_i}$ on each mode. This proves one inclusion in (5). Conversely every original transporter extends, and postcomposition by all unit corrections realizes the other inclusion.

**Prime selection.** For a set $\mathcal P$ of primes dividing $m$, let $m_{\mathcal P}$ denote the product of the corresponding full prime powers in $m$. Put $t=m/m_{\mathcal P}$ and take all three $t_e=t$. For a subset $C\subseteq D$ write $C^a=\{x^a:x\in C\}$ with simultaneous powering. Then
$$
                \mathcal C(\widehat T,\widehat T')
                   = \mathcal C(T,T')^{t^2}. \tag{6}
$$
Indeed $\widehat L=L^t$, which equals $L^{t^2}$ since the exponent divides $m$ and the two powers have the same gcd with $m$. The original determinant set is stable under $L$, so this extra factor in (5) changes nothing. The power $t^2$ kills exactly the prime components outside $\mathcal P$ and is invertible on the others. Thus the ordinary special-linear test on the enlarged pair tests the simultaneous vanishing of exactly the selected prime components of the original determinant triple. A prescribed triple can be tested instead by a diagonal change of the original target.

In particular for fixed $q>2$ the unrestricted special-linear decision problem is equivalent under a constant number of nonadaptive queries to the separate single-prime tests on these enlarged inputs. To see sufficiency, a nonempty transporter determinant set is a coset of its self determinant subgroup. In a finite abelian group each primary projection is a power map, by the Chinese remainder theorem, so the subgroup and its coset are products of their primary projections. Hence success for every prime implies simultaneous success. The empty set fails every test. These prime tests still impose special-linear conditions. Formula (6) isolates the remaining prime parts and does not turn them into ordinary TI queries on general inputs.
