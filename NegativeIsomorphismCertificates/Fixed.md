# Three equivalent tests on individual objects

Fix the [three comparison problems](../IsomorphismWorlds/Degrees.md) $G,T,S$ in that order. We give three languages of single objects. For each language the entire question is whether a particular permutation action is trivial. In the tensor cases the objects can have nonsplit centroid and nilpotents, and the action is on **geometric** summands, even though the automorphisms are rational.

* $R_G$ consists of nonempty finite simple graphs on which every automorphism preserves each connected component setwise.
* $R_T$ consists of concise dense trilinear forms over explicit finite fields on which every ordinary rational automorphism fixes every geometric primitive idempotent of the centroid.
* $R_S$ uses the same inputs and the same idempotents. Use only rational automorphisms preserving a volume on each **rational** block in each slot, as specified below.

Reject malformed inputs and objects outside the indicated input classes. Conciseness means injectivity in each slot as a map to bilinear forms, testable by linear algebra.

**Theorem.** For each $X\in\{G,T,S\}$,
$$
 X\in\mathsf{coUP}\quad\Longleftrightarrow\quad R_X\in\mathsf{UP}.
$$
For the reverse implication it suffices to have a promise verifier on two connected graph components or on tensors whose centroid is the split algebra $k\times k$. The two tensor summands can both be cubes of the same size with scalar pairwise adjoints, absolutely indecomposable and with every contraction singular. The **same tensor** realizes the two negative bits for $T,S$. In particular $R_S\in\mathsf{UP}$ is necessary and sufficient for simultaneous unrestricted $\mathsf{coUP}$ membership of all three comparisons.

## 1. Blocks and their volumes

In the centroid of a form $A$ a triple $a$ of endomorphisms satisfies
$$
 A(a_1x,y,z)=A(x,a_2y,z)=A(x,y,a_3z).
$$
For concise forms this is a commutative unital algebra with componentwise composition. For example transfer the two factors of $a_1 b_1$ successively to distinct other slots. The result is unchanged if one starts with $b_1 a_1$, so conciseness gives commutativity. Transferring both to a common slot now gives closure under multiplication. Each projection to a slot is faithful by conciseness. These equations commute with extension of the field.

Rational primitive idempotents $e$ give a direct sum decomposition, with block $A_e$ on the images $V_{i,e}$ of the three projectors. Mixed entries vanish by transferring an idempotent between unequal blocks. A rational automorphism conjugates the centroid to itself, hence permutes rational blocks. In each $V_{i,e}$ take the nonzero top exterior vector obtained by wedging the ordered reduced echelon basis in the input coordinates. This convention supplies all volumes without extra input. Require a map taking $e$ to $f$ to send this vector to the corresponding vector for $f$, independently in each slot. These are group conditions by composition. In the indicated block bases the restricted maps have determinant one.

This requirement matters. For example two one-dimensional forms with different nonzero coefficients are ordinarily equivalent and cannot be compared with determinant one. In odd characteristic, take their direct sum. Interchanging them by an ordinary comparison and its inverse has determinant $-1$ in each slot. More generally on two equal **even** slot dimensions the same construction always has determinant $+1$ in that slot regardless of the determinant of the comparison. Hence a determinant on a direct sum cannot impose the required individual conditions. A concrete example in even dimensions is given in Section 4.

For the relation between rational and geometric blocks, write $C$ for the centroid and $J$ for its radical. The algebra $C/J$ is a product of finite extension fields. For an integer $s$ with $q^s\ge\dim C$, the image of $q^s$-powering in $C$ is a subalgebra $E$ mapping isomorphically to $C/J$. Indeed this power kills the nilpotent radical and induces an automorphism of the quotient. It is $k$-linear, so its image is obtainable by powering a basis. Idempotents lie in $E$, and the same reasoning after extension shows that geometric idempotents come from $E\otimes_k\bar k$. This recovers the [centroid field decomposition](../FrobeniusActionsAndTensorComparison/Centroid.md).

The number of rational primitive idempotents is the dimension of the $q$-power fixed space in $E$. Guess that many distinct nonzero orthogonal idempotents summing to one, sorted in fixed coordinates. Each takes a disjoint nonempty set of field factors, so the list is unique. For each $e$ let $d_e=\dim_k eE$. Above $e$ there are $d_e$ geometric primitive idempotents, indexed by embeddings of $eE$. If an automorphism fixes $e$, it acts on the field by a power of $q$-Frobenius, which acts faithfully on this set of embeddings. Thus geometric triviality requires both no rational block permutation and no nonidentity field action inside a fixed block.

## 2. Proof from unique negatives

For graphs, test every unordered pair of distinct connected components for nonisomorphism. An isomorphism between two components gives a swap by using the inverse in the other direction. If there is no such pair then every component is fixed.

For tensors first perform the unique decomposition above. Require negative proofs for comparison of every pair of rational blocks of matching format, in their indicated bases, using $T$ or $S$ respectively. Any such comparison would extend by its inverse and identities on all other blocks to a forbidden swap. Conversely any nontrivial block permutation restricts to a comparison of such a pair.

For each block and $0<h<d_e$, ask for an automorphism of the block with the required determinants, if any, and with
$$
 g_i a_i=(a^{q^h})_i g_i
 \qquad (i=1,2,3,\quad a\text{ in a fixed basis of }eE).
$$
An automorphism of a block alone extends by the identity, so excluding all these tests finishes the verification. We explain why these are comparison queries of the **same** type as the original ones.

Use the [cube construction, equation (1) and the proof of Theorem 1](../TensorDeterminantsOnCubes/Cycles.md) on the block with its three original names and with the indicated endomorphisms as additional named tensors, changed on the target by the Frobenius prescription. Give the original names the weights of that theorem and all auxiliary names weight zero. More explicitly, for dimensions $n_i$ let $l=\operatorname{lcm}_i n_i$. The weights are the columns of a unimodular matrix $P$ with column sums $l/n_i$. Choose the cube side $N$ divisible by $l$ as in the construction. Its determinants are exactly
$$
 (t_i^N)_i\ P(\det g),\qquad \prod_i t_i=1
$$
in multiplicative notation. The named system includes the original form and the endomorphism equations. For the ordinary action no condition remains. For the special-linear action write $s=P^{-1}t$ multiplicatively. Then $\prod_i s_i^{l/n_i}=1$. Multiplying $g_i$ by $s_i^{N/n_i}$ preserves the form and **every intertwining equation**, and changes the determinant triple by $(s_i^N)_i$. Thus determinant one on the cube yields determinant one on each corrected block map. The converse takes all $t_i=1$. This justifies the use of a single special-linear comparison per Frobenius test even at variable characteristic.

There are polynomially many negative questions. Their unique proofs concatenate in fixed order with the unique decomposition record. No positive comparison proof is used. An empty list of tests contributes one empty suffix after any required decomposition record. This proves the forward implications on the total languages.

## 3. Proof from fixed components

Given two graphs, first make each connected by adding a vertex of a fresh color adjacent to all old vertices, then remove colors by the three rigid pendant paths of [Complete, Section 4](Complete.md). The two connected results are isomorphic exactly when the original graphs are. Their disjoint union belongs to $R_G$ exactly on negative inputs.

Given two tensors of the same format, apply [Theorem 1 of the cube construction](../TensorDeterminantsOnCubes/Cycles.md) to obtain $U,V$ and output the single tensor $U\oplus V$ in consecutive block coordinates. Both decisions are preserved by this one construction. Each summand has scalar centroid over every extension. The sum has centroid exactly $k\times k$. Indeed every centroid element commutes with its two block projectors, hence preserves the blocks and restricts to a centroid element on each. Conversely either scalar can be chosen independently. The volume bases are the displayed coordinate bases. A nontrivial permutation in the ordinary action is now equivalent to an ordinary comparison, and one in the volume-preserving action is equivalent to a special-linear comparison. In either case one comparison suffices because its inverse realizes the return map. This gives the promise reductions, with mismatches and invalid inputs handled directly.

For comparison, the same argument works with the action on **rational** primitive idempotents alone, by omitting the internal field tests in Section 2. It also works for the action on **all** idempotents after scalar extension, since these are sums of geometric primitive ones.

## 4. The difference of the two tensor languages

We always have $R_T\subseteq R_S$. The inclusion can be strict even for two equal even-dimensional cubes. Start over a finite field of size greater than two, with two different nonzero one-dimensional coefficients. In the cube construction take $P=I$ and the side divisible by two, using the freedom to choose $m=2$ in equation (1). The scalar correction above still works because $l=1$. The outputs are ordinarily isomorphic and special-linearly inequivalent. Their sum lies in $R_S\setminus R_T$, yet the ordinary interchange built from any comparison and its inverse is special-linear on the three **whole** spaces. This verifies the distinction between the two determinant conventions.

There is a further unambiguous consequence. Assume only $T\in\mathsf{UP}\cap\mathsf{coUP}$. Then
$$
 S\in\mathsf{coUP}\quad\Longleftrightarrow\quad
 R_S\setminus R_T\in\mathsf{UP}.
$$
In fact the reverse implication needs just $T\in\mathsf{coUP}$ and the verifier on the split two-block promise. On an input pair use one branch proving ordinary nonisomorphism and a second proving membership of the sum of Section 3 in the difference. The alternatives are disjoint and exhaust special-linear negatives. For the forward direction use the proof for $R_S$ above, followed by certification of failure of $R_T$. With both answers for $T$ unambiguous, replay all the ordinary tests of Section 2 with their answer certificates and require at least one positive. This avoids choosing a particular moved idempotent, which could have many witnesses.

## 5. Consequence for the simultaneous profiles

The [531 profiles](../IsomorphismWorlds/Profiles.md) use $v$ for the length of the initial segment in $\mathsf{coUP}$. The theorem identifies this cut with the initial segment of $R_G,R_T,R_S$ in $\mathsf{UP}$. In particular all one-object tests in [Multiplicity, part 1](Multiplicity.md) have the status of the first bit. The following counts follow by grouping the profiles in the cited table.

| Fixed-component languages in $\mathsf{UP}$ | $v$ | Abstract profiles |
| --- | --- | --- |
| None | 0 | 240 |
| $R_G$ only | 1 | 180 |
| $R_G,R_T$ only | 2 | 88 |
| All three | 3 | 23 |

For instance a proof of unique certification of $R_S$ on just the two-block promise would leave only the last row. In contrast, a proof for $R_G$ would leave all three nonempty rows. These counts concern logical compatibility in the indicated projection. They are neither probabilities nor proofs of which outcome holds.
