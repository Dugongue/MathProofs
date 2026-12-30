# Passing from a square-zero recursion to ordinary flags

We work over a fixed finite field $K=\mathbf F_q$ with deterministic polynomial-time many-one reductions. A named comparison consists of invertible linear maps carrying bounded-order tensors to their targets, with duals allowed. Use the packing of [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md). The question is [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

We give a dimension reduction for every fixed finite field and identify what geometric data can be retained from a completed sequence of literal markings. These are sufficient conditions. They do not produce a successful sequence on arbitrary inputs.

## 1. Total dimension with separate determinant weights

Let $L$ be input length. Keep a fixed number $k$ of simultaneous products of powers of determinants. The measured spaces $V_i$ have weights $w_i\in(\mathbb Z/(q-1))^k$. Write $\delta$ for the prescribed vector of products. Ordinary special-linear comparison starts with $k=3$, the three unit weight vectors and all products equal to one. Sum the dimensions of the measured spaces of nonzero weight, counting each once. Call the sum $s$. Measurements may use copies tied by inclusions, quotients and direct sums. Retain the original system.

At a branch prescribe a pair of nilpotents $N_i,N_i'$ of the same Jordan type at the two ends of each measured space and require $g_iN_i=N_i'g_i$. Permit zero. For length $j$ with $a_{ij}$ blocks put
$$
 Q_{ij}=\ker N_i^j/(\ker N_i^{j-1}+N_i\ker N_i^{j+1}).
$$
Use the analogous target quotient, and write $L_{ij}$ for the map on it. Choose Jordan bases $P_i,P'_i$ and the corresponding bases on the quotients from chain generators. As in [Reading the last determinant through a nilpotent matrix of index three](ThreeStepOrientation.md),
$$
 \det g_i=(\det P'_i/\det P_i)\prod_j(\det L_{ij})^j .
$$
Indeed in $\ker N_i^a/\ker N_i^{a-1}$ the descending filtration by images of $N_i^b\ker N_i^{a+b}$ has successive factors identified by $N_i^b$ with $Q_{i,a+b}$. Each length $j$ occurs $j$ times.

Divide $\delta$ componentwise by the product of the known frame ratios with weights $w_i$. Give $Q_{ij}$ weight $jw_i$, drop zero weights from measurement and merge equal weights by direct sum. Then
$$
          s'=\sum_{i,j\,\mid\, jw_i\ne0}a_{ij}.
$$
For square-zero marks,
$$
                 s'\le s-\sum_i\operatorname{rank} N_i .
$$
There is no need to implement a square as an inverse outside the four-element field. A doubled weight on one small role costs just that role's dimension. At most $(q-1)^k-1$ roles are measured after merging, at any depth.

Optionally merge weights also up to sign and Frobenius. Dualizing a space inverts its determinant. A coefficient $p$-power twist raises its determinant to $p$, the characteristic. These are ordinary attachments via the dual pairing and pure basis powers in the symmetric $p$-th power. Adjust weights inversely.

**Criterion.** Suppose a deterministic polynomial-time rule at every resulting node with $s>C\log(L+2)$ supplies at most $B$ children with $s'\le(1-\eta)s$, for fixed $B,C$ and $0<\eta<1$. At least one child of each positive node must be positive. It suffices to require coverage only for a specified witness property, provided every positive root has such a witness and at least one child retains such a witness whenever the parent has one. Use explicit polynomial size data in the original length at each node. Then there is a deterministic polynomial-time many-one reduction to ordinary TI.

Indeed keep only ordinary constraints until the terminal measurements. The new subquotients are obtained by linear algebra and linear arrows. The depth is logarithmic, so the number of paths is polynomial. At the end the graded exterior algebra forces the action on the top line of each remaining role. Products and duals of lines with specified vectors realize the prescriptions. Each passing path gives a true comparison by the formula. Coverage gives the converse. Disjoin over complete paths once as in [Determinants from small flag layers with arbitrary stabilizers](Decompositions.md). Pack once at the end. Auxiliary spaces from packing never enter a rank estimate.

## 2. A completed square-zero path needs only flags

Suppose $q$ is even with $q>2$ and use only literal square-zero operators in Section 1. No nonzero weight disappears by doubling. For one path ending with dimension at most $w$, one can construct paired flags on the **original measured spaces** with layer dimensions at most $w$ such that every comparison following that path transports the flags. No involutivity assumption is needed.

Start with trivial flags on the terminal spaces. Work backwards. For a direct sum used in merging, intersect each step with each named summand separately. Delete repetitions. The resulting layers inject into the previous layers, so the dimension bound persists. The merged comparison is block diagonal, so these flags are transported. For a dual use annihilators in reverse order, and for a twist use inverse field transport.

On a parent space with square-zero operator $N$ use
$$
                  0\le I=\operatorname{im}N\le W=\ker N\le V .
$$
The two measured children before merging were $W/I$ and $V/W$. Pull their flags back to refine the top two intervals. Use the isomorphism $N:V/W\to I$ to refine the bottom interval with the same widths. The intertwining equation proves transport. If the two endpoints give different dimensions at any step of the construction, discard the impossible path. Each flag has at most the dimension of its space in strict steps.

**Consequence.** For a polynomial family of completed candidate paths, one can forget the operators after propagating the flags. Test the original system with each paired flag and the original determinant prescriptions. Use inclusions and projections for the quotients, exterior products there, and the ratio of frame determinants from concatenating quotient basis lifts. This is polynomial when $w=O(\log L)$. A true witness passing an old path passes its flag test. Any new witness is still a valid original comparison with the right determinants. The construction needs to cover only one witness on each positive input.

## 3. A stronger consequence when all original roles are filtered

Assume all the original roles have paired flags of width $w=O(\sqrt{\log(L+2)})$. This includes ordinary three-tensor inputs with such flags in all three modes, with or without duals and twists. In this range one can find an actual comparison satisfying the prescriptions in deterministic polynomial time without an oracle.

In adapted bases use the product $P$ of block upper triangular groups. Correct for both endpoint frame determinants. Elementary operations within diagonal blocks and off-diagonal transvections generate $P$ by elimination.

**Keeping lists short.** Take a subgroup chain in $P$ first killing diagonal blocks one by one, each of order at most $q^{w^2}$. Then clear entries by increasing superdiagonal distance, one at a time. Earlier vanishing entries ensure each coordinate is additive when cleared. This gives polynomial length and indices with efficient coset tests.

Maintain one representative per reached left coset at each level, including identity. Sift an element by matching its coset, multiplying on the left by the inverse representative and continuing downwards. For a missing coset insert the remaining element at that level. First sift all input generators.

At each level, multiply every representative on the left by each stored element of that or deeper levels and their inverses. Sift the product from the current level down. Repeat all checks after any insertion. Only polynomially many insertions are possible. All entries belong to the input subgroup and they generate it because each input was sifted. At termination the representatives cover their orbit under the generators at that level. If $x$ moves a representative $r$ to the coset with representative $t$, the element $t^{-1}xr$ is generated by the deeper entries by the sift. These elements generate the stabilizer of the identity coset, by inserting representatives between consecutive letters of any word in the stabilizer. This proves the chain assertion inductively and provides polynomial-size generators after every subsequent operation.

For any homomorphism to a group of polynomial order, list the image and a lift of each element by closing under generators. The same representative argument yields generators of its kernel. This also works one coordinate at a time for a homomorphism to a large additive space over the prime field. Shorten lists between coordinates. Initial determinant requirements are homomorphism fibers into $(K^\times)^k$, so start with one representative and a subgroup acting on the left, or reject.

**Matching the tensors.** Order the blocks of each tensor in reverse lexicographic order of constituent block indices, reversing the order of the indices of dual factors before doing so. An upper triangular action then makes a new block depend only on itself and earlier blocks. Concatenate the orders across tensors. Keep a current transported source and a subgroup $H$ preserving the matched target prefix. On the next block, with this prefix fixed, its action is affine and its linear part is a product action of at most $d$ diagonal blocks with possible twists and duals. Here $d$ is a fixed order bound. The linear image therefore has size at most $q^{dw^2}$, polynomial even when the number of possible block tensors is much larger.

List the linear image and find generators of its kernel. On this kernel translations form a homomorphism to the additive block space. Compute its image, lifts by prime-field linear combinations of generator values using the corresponding products, and generators for zero translation as above. For each lift of a linear part, test whether a translation after it can take the current block to the desired one. If none can, reject. Use one successful product to update the transported source and witness. To update the subgroup, repeat the translation tests from the desired block to itself. The returned products together with the zero-translation kernel generate its stabilizer, since any two solutions of the same linear part differ by an element of that kernel. Shorten the list and continue. This proves the algorithm.

**Implication for selection.** Over even fields of size greater than two as in Section 2, on all three original modes a polynomial list of literal square-zero paths reaching this smaller width with positive coverage would already yield polynomial-time search on positive inputs and polynomial-time rejection on negative inputs. Conversely a polynomial-time search algorithm with rejection supplies such a path directly. Along a known comparison choose maximum-rank square-zero operators in arbitrary coordinates, transport them to the target, and continue with the known induced maps until reaching the small cutoff. The number of weights is constant and the total dimension at most halves up to a constant additive term. Take the cutoff at least $(q-1)^k$ to handle singleton spaces. Thus reaching this range on every mode would have consequences stronger than the desired many-one reduction.

The conclusion does not apply automatically to a single measured mode while two other modes remain unrestricted. It also need not apply to implicit orbits of marks as in [Selecting square-zero markings from a whole orbit](Selection.md). There the map on a second copy need only agree in determinant with the original map. A flag on that copy need not pull back to a literal flag on the original space. Likewise a length-three block over the four-element field disappears from measurement entirely and can retain an unbounded multiplicity. These distinctions explain why the two other approaches are worth retaining.
