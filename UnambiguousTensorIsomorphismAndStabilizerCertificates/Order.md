# One stabilizer order can encode either answer

Let $\mathrm{TI}$ mean ordinary dense three-tensor isomorphism over explicitly presented finite fields. Stabilizer orders in this note count rational points. Define $\mathrm{Square}_{G}$ to ask whether the order of the stabilizer of one tensor under $G$ is a square. Define $\mathrm{Power}_{G}$ similarly using $m^a$ for integers $m\ge1$, $a\ge2$.

**Theorem 6.** For either the ordinary or the special-linear action on a single concise three-tensor, each of $\mathrm{TI}$ and its complement reduces by a polynomial-time many-one reduction to each of the following predicates and to its complement.

* $\mathrm{Square}_{G}$.
* $\mathrm{Power}_{G}$.
* Odd valuation of the order at any one fixed prime.

The output field is the input field. With fixed characteristic, the ordinary stabilizer can be restricted to have just the two scalar connected directions and a constant group of components. The special-linear stabilizer can be restricted to a finite étale group scheme. The input comparison in this theorem is ordinary in all cases.

In particular a UP verifier even for the affirmative square-order predicate alone would put ordinary TI in $\mathrm{UP}\cap\mathrm{coUP}$. Seeking a total unambiguous order algorithm has a stronger consequence than the desired one-sided TI upper bound. This implication uses no general theorem selecting optimal group certificates.

## 1. A cyclic symmetry

Work first with named spaces and bilinear maps. Take ordinary inputs $x,y$ of the same format and write $h_x,h_y$ for their orders, $\epsilon=[x\simeq y]$. Let $\ell$ be prime. Use the algebra $A=k^\ell$ with coordinatewise multiplication and the named linear map cyclically shifting its coordinates. Its automorphisms form the cyclic group of order $\ell$, since they permute primitive idempotents and centralize the cycle. This works also for $\ell=p$.

For each mode use the direct sum of $\ell$ copies, with the componentwise $A$-module structure marked. Regard the tensor as a bilinear map from the first two dual modes to the third mode, which preserves the comparison group via inverse transpose on the first two. Name a bilinear map on the direct sums having $\ell-1$ copies of $x$ and one copy of $y$ on diagonal blocks, and zero on mixed inputs. An automorphism over the identity of $A$ is precisely a choice of block automorphisms. Over a nonidentity shift all required block comparisons exist exactly when $x\simeq y$. The order is
$$
                        h_x^{\ell-1} h_y \ell^\epsilon .
$$

Use in parallel a separately named duplicate in which the first idempotent is marked. Its order is $h_x^{\ell-1}h_y$. Optionally include a separate shifted algebra with no modules, contributing $\ell^e$ for a chosen $e\in\{0,1\}$. Linear maps and vectors are encoded with an additional fixed unit line carrying its multiplication. Names prevent interchange of the systems and the shared unit has no automorphisms. The resulting order is
$$
                         (h_x^{\ell-1}h_y)^2\ell^{\epsilon+e}.
                         \tag{1}
$$

There is a useful converse in the marked setting. For any such system with a designated shifted algebra, let $J$ be its group and $K$ the subgroup fixing the first idempotent. Then $[J:K]$ is $1$ or $\ell$. The parity of $v_\ell(|J||K|)$ is exactly the existence of an automorphism taking the first idempotent to the second. That is an ordinary comparison with one vector marked differently on the two sides. The forward construction before duplication proves the converse reduction. Thus this paired valuation question is equivalent to TI, using the ordinary compilation below. No recovery of an arbitrary stabilizer order from comparison decisions is used.

## 2. Keeping the extra factors square

Here are the details for using the [single-tensor construction, Sections 2–6](../DisconnectedStabilizersAndTensorComparison/matrix.md). Its named input is precisely a list of bilinear maps, with a multiplicative unit line. For unrestricted characteristic omit its Frobenius marking. For fixed characteristic one can include that marking on every original type by the degree-$p$ symmetric quotients and the cyclic chain of length $[k : \mathbb F_p]$. It forces the original entries to satisfy $z^q=z$ and has unique auxiliary lifts. In either case the rational order of the table is (1). Finally adjoin a fresh dual and evaluation to the unit for every nonunit type. These additions have unique lifts as well.

Use the rigid bipartite graph, multiplication rectangles, identification links and synchronized anchor scalars of that construction. The block recovery proof there is for arbitrary named tables. Two independent scalars $\alpha,\beta$ multiply the first two maps, and the third is the inverse transpose of the induced slice-space map. We need a different choice of the dimensions and determinant corrections.

* Use equal numbers of each type and its fresh dual on each side, after allocating all multiplication occurrences. This cancels every normalized determinant contribution on the first two sides.
* On the slice space an ordinary vertex contributes its type determinant squared, a link contributes the type determinant once, and a multiplication variable with input types $i,j$ contributes $\chi_i^{\dim V_j}\chi_j^{\dim V_i}$, where $\chi$ is the type determinant. The anchored synchronization and padding variables have normalized determinant one. Add duplicate links on the appropriate member of each dual pair to cancel its remaining exponent. These multiplicities are polynomial and no character orders have to be found.
* Choose the side dimensions both $D$, with slice dimension $10D$. Choose $D$ polynomially large and prime to $p$, for instance one of two consecutive integers above $10^6(C_0+11)$ where $C_0$ bounds the allocations as in Section 6 of the construction. The numbers of graph vertices on the two sides are $D$ minus the respective sums of ordinary dimension excesses. Their difference is at most $C_0$. The same cycle, chord and extra vertices have the required rigidity, and there are ample anchors. If $N_0$ is the smaller vertex count, the unpadded slice dimension is below $4N_0$, while $10D<\lfloor N_0/25\rfloor^2$ for these choices. The paired padding positions therefore realize the exact dimension. In particular the dimensions here require no dependence on a degree-$p$ construction in variable characteristic.

The ordinary group order acquires $(q-1)^2$. For the special group every normalized table automorphism already has all three determinants one. The remaining conditions are $\alpha^D=\beta^D=(\alpha\beta)^{10D}=1$. These contribute $\gcd(D,q-1)^2$. Both multipliers are squares. With Frobenius marking the table group is constant and the special scalar kernel is finite étale since $p\nmid D$. The cited construction proves conciseness, including for zero input tensors.

## 3. Reading the bit

For a fixed $\ell$, parity at $\ell$ is $\epsilon+e\bmod 2$, and squareness is equivalent to this parity being zero. Both choices of $e$ are available. For the perfect-power assertion choose $\ell$ avoiding the product of the three ambient general linear orders and $q-1$. Its bit length as a product is polynomial in the dense input length. There are no more distinct prime divisors than that bit length. Testing the first one more than this many primes for divisibility gives a polynomially bounded choice by standard prime bounds, without factoring the product. Both $h_x$ and $h_y$ divide the ambient order. The valuation at this prime is therefore exactly $\epsilon+e$. The odd case has valuation one, excluding every perfect power. The even case is a square. This completes the reductions. Malformed encodings or mismatched formats can be mapped by the known answer to fixed cases of the construction.

## 4. Geometric information that does suffice

For comparison with the order obstruction, return to a general ordinary tensor tuple satisfying [Theorem 1](Tori.md). Allow repeated weights and nonreductive $C$. Use its recovered torus $T$, the block scalars $D_0$, and $B=D_0\cap\mathcal H$. Suppose **every geometric component meets $B$**. This is independent of the selected torus by conjugacy. There can be arbitrarily many components.

On geometric points $B\cap C=T$. Indeed it lies in $Z_C(T)$, a connected nilpotent group which over the closure is the product of its maximal torus with a unipotent group. Its semisimple points belong to $T$. The converse inclusion holds by definition. Hence for $Q=q^j$
$$
  |\mathcal H(\mathbb F_Q)|=|C(\mathbb F_Q)|
               \frac{|B(\mathbb F_Q)|}{|T(\mathbb F_Q)|}.
  \tag{2}
$$
Each stable component has a rational representative in $B$ by Lang on $T$. Each then contributes a coset of $C(\mathbb F_Q)$ to the left side. For instance the meeting condition holds when the weight spaces are lines and every component has a representative centralizing $T$.

Compute the numerator of the ratio by appending the rows $Qe_i-e_{\sigma^j i}$ to the support rows, where $\sigma$ is Frobenius on blocks. The order of the resulting finite lattice quotient is exactly the number of solutions over $\Omega$, since modulo $p$ the appended rows form an invertible matrix. For the denominator first saturate the support row lattice, then append the same rows. This retains the power action on scalar roots of unity as well as the permutation of blocks.

**Corollary 7, using the prior full-order theorem.** Under (1) of the torus theorem and the meeting condition on positive instances, comparison has a UP verifier, also with additional determinant constraints. For this corollary use the [full-order certificate, Theorems 1 and 3](../UnambiguousTensorComparison/counting.md) with its frame dependencies and the [determinant transfer](../DisconnectedStabilizersAndTensorComparison/counting.md). Apply the order calculation to the ordinary stabilizer before adding determinant conditions.

Indeed with $d=\dim C$, for $Q\ge 8\max(1,n)$ the connected-group bounds there give the interval
$$
 Q^d(1-1/Q)^n\ \le |C(\mathbb F_Q)|\le\
 Q^d(1+1/Q)^n/(1-n/Q).
$$
The endpoint ratio is below two. Multiply the interval by the known ratio in (2). Among the divisor records exactly the unique full order can pass on promised positives. Take polynomially many distinct prime degrees $j$ large enough for the interval and with product exceeding the ambient base group order. Frobenius acting on the extension group gives the base order modulo each $j$ by orbit counting. Reconstruct the base order by the Chinese remainder theorem, then run the full comparison and determinant tests. Require an actual feasible comparison at the last step. Thus errors outside the promises cannot turn a negative into a positive. This part depends on earlier research proofs. The square-order reductions in Sections 1–3 are independent of the full-order theorem.

## 5. One base permutation order for all large prime extensions

There is a second application of the full-order and determinant theorems in Section 4. Assume the **ordinary source** satisfies the hypotheses of [Theorem 2](Permutation.md) on positives. Let $\mathcal R$ be its colored relational structure before the conversion to a simple graph, with the Frobenius relation $\tau$ included. Suppose its automorphism order can be obtained by a unique transcript. Then the original comparison with **any simultaneous determinant products** has a UP verifier on that family.

Indeed, before imposing $\tau$, the positive permutations represent the geometric components bijectively. On them Frobenius acts by conjugation by $\tau$. For every prime $j>n$ the permutation $\tau$ and its power $\tau^j$ generate the same cyclic group, since $\tau$ acts on at most $n$ lines. The sets fixed under Frobenius and its $j$th power are identical. Thus for all prime degrees used above the exact rational component multiplier is the single number $|\operatorname{Aut}(\mathcal R)|$. Use it in place of the ratio in (2). The prime-extension descent and determinant argument is unchanged.

This applies without a new order assumption if $\operatorname{Aut}(\mathcal R)$ satisfies [Theorem 4](Trees.md), since its proof obtains the whole group unambiguously. More generally, if GI belongs to $\mathrm{UP}\cap\mathrm{coUP}$, graph individualization gives a unique calculation of this permutation order. Fix the vertices successively, querying for each possible image of the next vertex by giving corresponding vertices fresh matching colors. Multiply the orbit sizes. Each query is a single graph question by the incidence construction, and each answer has one verifiable transcript. This proves the conditional UP claim for both ordinary and special-linear comparison here. It makes explicit where a certificate for negative graph answers would be used.

Conversely graph isomorphism reduces even to the special-linear version on the promised ordinary family, allowing nonconcise inputs. Take the tensor of Section 5 of Theorem 2 and pad each of its three modes by a single unused coordinate. The original concise spaces are recovered as the mode supports, equivalently the images of the three corresponding contraction maps. Every comparison preserves them. Every comparison of the original tensors extends to determinant one by choosing the inverse determinant on each new quotient. The ordinary stabilizer acquires an independent multiplicative group per quotient and the unrestricted off-diagonal blocks from those quotients into the supports. This is a smooth extension by a connected group. A maximal torus is obtained by adjoining the three independent diagonal scalars to the old one. The weights remain distinct within each mode and the support rows just acquire zero columns. The construction respects the hypotheses and explains why removing the reductivity requirement in Theorem 2 is useful.
