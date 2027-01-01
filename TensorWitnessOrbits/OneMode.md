# One label space and the Sylow subgroups of its projective action

Fix a finite field $k$ of characteristic $p$ and a constant $c\ge1$. Use dense three-tensors, with independent ordinary or special-linear basis changes on the three named spaces. The bounds below involve just **one chosen slot**, called the label space $V$. They permit arbitrarily large multiplicities and arbitrarily many parts. No flag or group generators are supplied with the tensors.

## 1. The group used in the bound

Use concise trilinear forms initially. Write $G$ for the ordinary stabilizer of $T$, $K_i$ for the kernel on slot $i$, and $D=K_1K_2K_3$. We use the inner groups of [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/1812.00275) as in [the three-adjoint construction, Sections 1 and 5](../TensorAmbiguityAndWidths/Dimension.md). We recall the data needed here.

Orient the pairs cyclically. The outgoing adjoint algebra $A$ at $V$ consists of pairs of operators on the two incident spaces whose insertion in the respective arguments gives equal forms. Multiply oppositely on the second space. Write $B$ for the incoming algebra. Conciseness makes the projections faithful, and the two actions on $V$ commute by moving each operator to the other end of its pair. Units act on each pair by the first operator and the inverse of the second. These actions give the two corresponding kernel groups. Put $J_A=\operatorname{rad} A$, $S_A=A/J_A$, and similarly for $B$. Form the descending filtration
$$
 V^h=\sum_{i+j=h}J_A^i V J_B^j .
$$
On a grade, the incident actions factor through $S_A,S_B$. For matched factors $M_a(E),M_b(F)$ and a field factor $L$ of $E\otimes_k F$, the associated summand is a sum of natural modules for $M_{ab}(L)$. Call a nonzero such summand a part, with multiplicity space $M=L^m$. Each grade is a direct sum of these parts. Use fixed coordinates from the cited construction, with its unique arithmetic transcripts.


Write $C$ for the kernel of $G$ on the two centers $Z(S_A), Z(S_B)$ and $H$ for its kernel on the two semisimple algebras. Set $b_V(T)=[G:C]$. Each $h\in H$ acts on a part by one matrix on $M$, repeated $ab$ times. Take the joint image
$$
 R=\operatorname{im}\left(H\longrightarrow
         \prod_{\dim_k M>c}\mathrm{PGL}_m(L)\right).
$$
Use precisely these large parts, even if some projective groups are trivial. Small parts require no Sylow data. Write $s(R)$ for the number of Sylow $p$-subgroups of $R$.

In fact $R$ is a quotient of $C/D$. Indeed $D\le C$ and $C=HD$, since the automorphisms fixing the centers are inner in each matrix factor and implementing units lift modulo the radical. The third kernel acts trivially at $V$. For any product of the kernel actions lying in $H$, the incident units reduce to central units, so act by scalars on each multiplicity space. Thus $H\cap D$ acts projectively trivially. In particular
$$
                      s(R)\le s(C/D)\le s(G/D)
$$
by the behavior of Sylows under quotients and intersection with normal subgroups.

## 2. Flag conditions and result

For a Sylow $P$ of $R$, on each large part lift its projective projection to a $p$-group $\widehat P$ in $\mathrm{GL}_m(L)$. This lift is unique. The kernel in the full inverse image consists of central scalars of order prime to $p$. A Sylow maps isomorphically onto the projection and together with the scalars generates the inverse image, hence is normal there. Put
$$
 J=\operatorname{span}_L\{g-1:g\in\widehat P\},
 \quad E_j=J^j M/J^{j+1}M,\quad W=J/J^2,
$$
where $J^0M=M$. The flag consists of the subspaces $J^jM$ down to zero. Indeed $\widehat P$ is simultaneously unitriangular by the fixed-vector argument on successive quotients, so $J$ is nilpotent. The lift acts trivially on all grades.


**Theorem.** Suppose on each large part at least one of the following conditions holds, measuring dimensions over $k$.

1. Every $E_j$ has dimension at most $c$.
2. Both $W$ and $E_0$ have dimension at most $c$.

It suffices to check one Sylow for this hypothesis, by conjugacy. On a positive pair the verifier below has exactly
$$
                       b_V^*(T)\,s(R)^2
$$
accepting words. Here $b_V^*$ is the number of distinct pairs of incident center isomorphisms induced by admissible comparisons. For ordinary comparison it is $b_V(T)$ and with determinant requirements it is at most $b_V(T)$. Negative pairs always have zero accepting words. On positives failing the flag conditions the verifier has zero accepting words.

This gives promise FewP when the displayed count is polynomially bounded on positives. With a polynomially enumerable covering list of possible center maps one can omit $b_V^*$ entirely. With that list and the flag conditions on **both** inputs, comparison and its complement both have verifiers with $s(R_T)s(R_{T'})$ words on their respective yes instances. In particular unique Sylows give promise $\mathsf{UP}\cap\mathsf{coUP}$ in this case.

The proof uses the [one-label bounded block theorem](../TensorDeterminantsBeyondTriangularLabels/Blocks.md), including its constructive output. Over fixed $k$, given a translate of any generated subgroup of block upper triangular matrices of bounded block dimension on **one** label space, it gives deterministic polynomial-time comparison with unrestricted other two maps, the attainable determinant triples, and in the self-comparison case generators of the ordinary label image. Write a trilinear form as a linear map from labels to rectangular matrices, dualizing the output space and inverting its determinant when translating conventions. The Sylow test below adapts [flag recovery](../UnambiguousTensorComparison/structure.md) and the [augmentation quotient argument](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Core.md).


## 3. Recognizing one tuple per Sylow

Guess one descending flag $F$ of $L$-spaces on each large part, with no repeated steps, using unique echelon encodings. Write $B_F$ for the stabilizer in $R$ of this tuple and $U_F$ for its subgroup acting on the grades of each part by a **common scalar for that part**. Projectively this is the strict kernel, a normal $p$-subgroup of $B_F$.

To compute $U_F$, run the one-label theorem on self-comparison. Require the label map to preserve $V^h$, and on its grades impose the repeated multiplicity action on every part. On small parts allow all $\mathrm{GL}_m(L)$. On large parts allow strictly unitriangular block actions relative to $F$, with identity diagonal blocks. Between filtration grades allow all shears.

These conditions really force membership in $H$ on genuine comparisons. The graded representation of each incident semisimple algebra is faithful. If a whole simple factor acted by zero, lifting its identity would give an operator strictly decreasing the filtration and thus nilpotent, impossible for a nonzero idempotent residue by faithfulness at $V$. The prescribed commutation on all grades therefore forces the induced semisimple automorphisms to be trivial. The converse graded description for $H$ follows by commuting with the matrix units.

The permitted label subgroup has explicit generators. Use elementary shears for the unrestricted blocks and $L$-elementary shears, repeated on the natural copies, for the strict blocks within a part. Enumerate each small factor separately. Refine the flag by ordering parts and natural copies separately, then splitting every identity block over $k$ into one-dimensional steps. The block dimensions are bounded. The resulting label image projects onto $U_F$. Indeed in the preimage of $U_F$ in $H$, the common scalars define a homomorphism to a product of field unit groups. Its kernel has index prime to $p$, so still surjects onto the $p$-group $U_F$. The computed strict actions on each part thus generate its unique linear $p$-lift.


Compute $J$ by closing generator differences under products and linear span. This suffices by $(gh-1)=(g-1)+(h-1)+(g-1)(h-1)$ and finiteness. Require that the resulting augmentation flags equal $F$ and enforce the two alternative size conditions part by part. We now have
$$
                         B_F=N_R(U_F).
$$
Indeed the normalizer transports the unique lifts and their flags, while the reverse inclusion follows by normality.

### Recovering the normalizer

For condition 1 allow the full flag group on $M$ in a second label call. For a part using condition 2, the induced tuple on its grades of any normalizing map belongs to an explicitly bounded group. Conjugation gives an invertible linear map on $W$, and the action on $M$ induces one on $E_0$. These maps determine all subsequent grade maps by the surjections
$$
                         W\otimes_L E_j\longrightarrow E_{j+1}
$$
from multiplication. Enumerate the boundedly many pairs and retain those respecting each kernel as the grade maps are propagated. Their resulting tuples form a group since composition and inversion preserve the defining diagrams. Permit precisely this group on the grades, together with all strict shears within the part. It contains all normalizer actions that can arise here. No claim that every tuple lifts to a tensor automorphism is needed.

This restriction still allows the one-label theorem. For each grade take a flag invariant under its bounded group of possible maps by repeatedly taking the span of the orbit of a nonzero vector in the remaining quotient. Each step has dimension at most the group order over $k$. Use block diagonal lifts of the enumerated tuples in a chosen splitting, repeated on natural copies, and the elementary shears already described. Use arbitrary small-part actions as before. Every actual label returned projects into $B_F$, and every element of $B_F$ occurs since the bounded tuples include all genuine actions.


Compute $[B_F:U_F]$ by taking the image on grade tuples on large parts modulo common scalars. First take the images on individual grades modulo scalars. Each target is bounded, using the enumerated group for condition 2. On the remaining kernel, take ratios to the first grade's scalar within each part. All these fields have bounded degree since $\dim_k E_0\le c$. The successive image sizes multiply to the index. At each step traverse the bounded target and use Schreier generators for the kernel, compressing lists by the bounded-block sifting of [the one-label theorem](../TensorDeterminantsBeyondTriangularLabels/Blocks.md) on the actual label matrices. Equivalently one can stop after the projective grade images for the divisibility test, as the ratio groups have order prime to $p$.

Require $p\nmid[B_F:U_F]$. If $U_F$ were properly contained in a Sylow, its normalizer in that Sylow would be strictly larger by the normalizer condition for finite $p$-groups, contradicting the test. Conversely every Sylow $P$ acts strictly in its lifted flags and hence equals the $p$-subgroup $U_F$ there. Its flags pass all tests when the size conditions hold. This proves the asserted bijection between successful tuples and Sylows.

## 4. Matching two verified tuples

Guess a pair of incident center maps by their unique matrices. Reject incompatible factors. Normalize the semisimple maps to the entrywise field maps in the matched matrix factors. This is possible by composition on the source with the two incident unit groups, as in Section 1. The resulting grade maps on $V$ are the fixed identifications of natural modules with the corresponding multiplicity maps, linear after the specified field identifications. Conversely the graded requirements force the normalized semisimple maps by faithfulness. Require the two verified flags to match on each large part.


Use the same label call as for the normalizer, now for comparison. A genuine normalized flag match conjugates the two groups $R$ by its multiplicity maps and transports their strict kernels. Thus all bounded-group restrictions from condition 2 apply across the match. Test the corresponding dimensions and propagate isomorphism pairs on $W,E_0$ between the two sides, using the given field map. If feasible the resulting tuples are a translate of the source tuple group by composition, so arbitrary chosen block lifts of one tuple and the source generators suffice. In condition 1 use any initial flag match. Allow the original filtration shears and the arbitrary small-part maps.

For prescribed determinants, accept if some returned determinant triple times an attainable triple of incident unit actions meets the requirements. These unit images are computable as in [the three-adjoint construction, Section 2](../TensorAmbiguityAndWidths/Dimension.md). In each factor $M_a(E)$ the determinant over $E$ is arbitrary, and its norm down to $k$ ranges over $k^\times$. It contributes powers of this norm with the total natural multiplicities at the two endpoints, inverting at the incoming end. Radical units have determinant one. Multiply the resulting subgroups inside the fixed finite group $(k^\times)^3$. These corrections are allowed to undo the normalization. Every successful test gives a genuine comparison.

Conversely, take an admissible comparison giving the guessed centers and normalize by the two incident groups. It takes the source Sylow to some target Sylow in the corresponding projective action. The determinant-one subgroup of target $H$ has index prime to $p$, so its image is normal of index prime to $p$ in target $R$. It contains all Sylows and conjugates them transitively. Composition with a member of this subgroup therefore realizes **any** desired target Sylow without changing the normalized determinants or semisimple identifications. The inverse of the original unit adjustment supplies a determinant correction. This proves success for every pair of verified tuples for each feasible center choice.


No lifts, propagation choices or determinant corrections are guessed. If a polynomial covering list of center maps is available, loop over it within the same word. On two-sided flag promises each pair of verified tuples now gives the correct decision, so one may also accept exactly the negative decision. A simple list tries all permutations and field identifications within each factor type when the product of their counts is polynomial. Nonconcise tensors reduce to their concise quotients by matching argument radicals and dropping determinant requirements at slots with nonzero radical, since any determinant can be corrected there. Decide the zero case directly. The bounds use the resulting concise action.

No upper bound on $[G:D]$ is needed. A projective image which is itself a $p$-group contributes only one Sylow regardless of its order. The hypotheses on its action remain essential to this argument. In particular a trivial projection to a large space need not supply any narrow flag. This does not establish unrestricted FewP.

