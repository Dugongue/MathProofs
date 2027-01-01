# Repeated components, zero sums and the number of comparison witnesses

When two lists of connected graphs agree up to isomorphism and reordering, a bijection of the lists can have factorial ambiguity even for rigid components. We count **partitions** of the occurrences instead. The bound uses the dimension of a space of balanced subsets, with a subtraction for an entire reference partition. We also give a related test for hidden vertex orbits in connected graphs. No primitivity assumption is used.

All graphs are explicit, with colors allowed. Logs are binary, $n$ is the total number of vertices of the two inputs, and $B_j$ is the number of partitions of a labeled $j$-element set, with $B_0=1$. All nondeterministic choices have fixed unique encodings, with a canonical order on lists of blocks, unused entries padded uniquely and malformed data rejected.

## 1. A counting lemma for minimal zero sums

Let $I$ be a finite set of indices with nonzero signed integer weights $w_i$ totaling zero. Repetitions have distinct indices. Call a subset balanced if its weights sum to zero. An atom is a nonempty balanced subset containing no smaller nonempty balanced subset. Write
$$
 W=\operatorname{span}_{\mathbb Q}\{\mathbf 1_A:A\subseteq I\text{ balanced}\}.
$$
An atom partition exists by successively removing atoms. Fix any such partition $\mathcal R$ and set
$$
 d=\dim W-|\mathcal R|\ge 0 .
$$
The inequality holds because the block indicators have disjoint supports. A partition with the largest number of blocks gives the best bound below. We do not need to find such a partition.

**Theorem 1.** There are at most $B_{2d}$ atom partitions. There is exactly one if and only if $d=0$.

**Proof.** On $W$ take all differences $z_i-z_j$ with $i,j$ in one block of $\mathcal R$. Their common kernel consists of precisely the vectors constant on each reference block, the span of the reference indicators. Choose $d$ differences spanning the same space of functionals. Let $E$ be the set of their endpoints, so $|E|\le 2d$.

The values of the chosen differences on an atom indicator recover the atom unless it is a reference block. Indeed, zero values imply a union of reference blocks, and an atom of this form must be one block. In the other case it cannot contain any whole reference block. Thus its indicator has minimum zero on **each** reference block. The differences determine the vector up to an additive constant on each reference block, and these minima remove every such freedom.

Restrict an arbitrary atom partition to $E$, discarding empty intersections. For each resulting part we know all chosen differences of the corresponding block indicator. Every nonreference block meets $E$, and all such blocks are thereby recovered. The remaining indices have to be covered by reference blocks. This proves injectivity into partitions of $E$. Conversely, if there is only one atom partition, every balanced subset is a union of its blocks. To see this, partition the subset and its complement into atoms. Hence $\dim W=|\mathcal R|$. $\square$

This uses the setting of [unique factorization of indexed multisets](https://arxiv.org/abs/1301.1401). Integer zero sums here can equally be taken in a finite cyclic group of order greater than $\sum_i |w_i|$. The argument uses rational spans of indicators and applies unchanged to signed vectors, with balance interpreted coordinatewise.

### Effective choices

With unary weights the rank is polynomial-time computable. Scan the indices and retain, at each reachable partial sum, a basis chosen from the vectors $(1,\mathbf 1_A)$ of subsets reaching that sum, using the coordinates already scanned. For each new weight the two moves append zero or copy the leading coordinate as the new coordinate, both linear maps. Take the union of the incoming basis lists and reduce to a basis again. Induction gives the claimed span at each sum. At the end project the zero-sum list off its leading coordinate to get a spanning list for $W$.

There are polynomially many sums. The retained vectors have binary entries, so exact elimination has polynomial bit cost by the minor bounds. The same method works for a fixed number of coordinates of polynomial total absolute weight. Ordinary subset sum with a size coordinate tests atom minimality, and can recover a smallest-cardinality nonempty balanced subset by deterministic backtracking. Repeating gives one reference partition in polynomial time. In particular uniqueness is decidable in this model.

### Size of the bound

For growing $k$ put $m=k2^k$. Take $m$ indices of each weight $1,-1$ and $m/k$ of each weight $k,-k$. Pairing opposite equal magnitudes gives a maximum-length atom partition, since there are no zero weights. The span has codimension one. Indeed a functional annihilating every balanced indicator must have opposite values on opposite pairs, constant within each weight. The balanced sets joining $k$ units to one opposite heavy weight force proportionality to the weight vector. Hence $d=m+m/k-1$.

Assign the positive units in groups of $k$ to the labeled negative heavy indices and do the reverse independently. Each group together with its heavy index is an atom, giving at least
$$
 \left(\frac{m!}{(k!)^{m/k}}\right)^2
$$
partitions. By the elementary factorial estimate the logarithm is $2d\log d-2d\log\log d+O(d)$. This is within an additive $O(d)$ of $\log B_{2d}$. Indeed the exponential generating function $\exp(e^x-1)$ for $B_j$ follows by expanding in the number of blocks. Its nonnegative coefficients give $B_j\le j!\exp(e^x-1)/x^j$ for $x>0$, and one can take $x=\ln j$ for $j\ge 2$. This tests the counting lemma, with no lower bound asserted for GI.


## 2. Comparing lists without matching the copies

Take the connected components of $X$ and $Y$. By a deterministic polynomial-time rule group them into indexed packets of mutually isomorphic copies. One can always use singleton packets, or group identical encodings after relabeling each component by the inherited input order. More generally one may combine by any verified isomorphisms, including across the two lists. Give a packet weight
$$
 w_i=\#\{\text{copies from }X\}-\#\{\text{copies from }Y\}
$$
and retain one representative. Drop zero weights. This loses no information about the difference in the multiplicities of any isomorphism type. The absolute weights sum to at most $n$.

Guess an atom partition of these weights. Require that in each block all representatives are isomorphic, comparing the first to each of the others in order. Use a polynomial-time positive verifier for these comparisons. There are no choices of bijections of copies. This accepts precisely isomorphic pairs whenever the component verifiers are correct on all the tests used. Indeed each accepted block cancels its own multiplicities. Conversely on positive pairs each hidden type has total weight zero and can be partitioned separately. Minimality of a proposed block tests subsets of that block alone.

**Theorem 2.** Suppose on the promised inputs the component comparisons have one accepting word on positives and none on negatives. In particular this holds for rigid components by guessing a map. For a positive pair and each true type $T$ let $F_T$ count the atom partitions restricted to its indices, and take $d_T$ from Theorem 1 on the same indices. The exact number of accepting words is
$$
 \prod_T F_T\ \le\ \prod_T B_{2d_T}\ \le\ B_{2D},
 \qquad D=\sum_T d_T.
$$
The first bound follows from the lemma. For the second take a disjoint union of the sets being partitioned. The exact product holds since the choices on distinct types are independent. A type with no remaining indices contributes a factor of one.

The same upper bounds hold with types replaced by any coarser grouping, for example buckets by order and degree sequence. Indeed every accepting partition still respects the buckets and its individual blocks are still atoms. Thus a polynomial-time upper bound of this form is available using the deterministic choices in Section 1, even using just one bucket. Such a bound applies on positives, where every bucket is balanced. The hidden-type estimate and each computable estimate are separate bounds.

Using $B_j\le j^j$ for $j\ge1$, we obtain the following promise results.

* Zero total defect gives UP.
* Total defect $O(\log n/\log\log n)$ gives FewP.
* Polylogarithmic total defect gives quasipolynomial ambiguity.

One can also charge $\sum_T d_T\log(2+d_T)$ instead of $D\log(2+D)$. For example $O(\log n)$ types of bounded positive defect and arbitrarily many types of zero defect suffice for FewP.

**Example.** Within each true type take $b$ verified source packets of size $a$ and $a$ target packets of size $b$, with $a,b$ coprime. Any nonempty balanced selection must use them all, since $ai=bj$ forces $b\mid i$ and $a\mid j$. Each type can use its own parameters. There is exactly one accepting word regardless of the number of types and packets, although the usual matching would have $(ab)!$ choices on this type alone. Conversely if two lists each contain $m$ singleton packets for one rigid type, every atom is a matched pair and the verifier has $m!$ choices. A large number of copies alone yields no such compression.

### Internal automorphisms

The theorem includes, for example, components whose full group is recoverable by a unique positive certificate on every component, since one may require the isomorphism to be lexicographically first modulo that group. For the standard permutation operations and a two-sided subgroup comparison test see [the pinning and subgroup argument](../GraphPinsAndAmbiguity/History.md). One may compute all uniquely certified component groups once before choosing packets.

For a general component verifier the same procedure is still valid. Conditional on each successful atom partition, charge the product of the positive witness counts only on the chosen comparison edges. If $r_T>0$ packets of type $T$ survive and each such edge has at most $h_T\ge1$ positive words, the extra factor for this type is at most $h_T^{r_T-1}$. Indeed the trees of comparisons form a forest on the packets. A sharper choice, when subgroups are supplied deterministically on all representatives, is to compare from the representative with largest available subgroup in each block. Choose ties deterministically. Requiring the least map modulo that subgroup costs its index per edge, since all objects in a successful block have the same automorphism order. Thus even with large internal groups the charge can be independent of the original number of repeated copies.

The proof also applies to components hanging from a distinguished fixed boundary. Delete an ordered boundary matched pointwise to a given target boundary. Check the induced boundary graph and add to each remaining vertex its adjacency vector to the ordered boundary, retaining all old colors. An isomorphism preserving the boundary corresponds exactly to an isomorphism of the resulting colored lists, by checking the three kinds of vertex pairs. In particular the construction need not start with disconnected inputs.


## 3. Small cells and comparisons that may be coupled

With edges between parts, an arithmetically possible split can be incompatible with the graph. Here is a variant testing only splits realized by actual comparisons. It applies, in particular, to pairs with small hidden vertex orbits and no restrictions on the coupling between orbits.

Compute arbitrary subgroups $A\le\operatorname{Aut}(X)$ and $B\le\operatorname{Aut}(Y)$ by deterministic polynomial-time rules. Use a disjoint index set for their point orbits, with weights the positive sizes on the source and the negative sizes on the target. A balanced block now names a source vertex set and an equally large target vertex set, each a union of the indicated orbits.

Fix a polynomial-time computable positive integer $w$ for which the largest-color-multiplicity bound in [Babai, Corollary 1.1.4](https://arxiv.org/pdf/1512.03547#page=5) gives polynomial time on inputs of this size. For example take any fixed power of $\log(n+2)$ or $2^{\lfloor(\log(n+2))^\delta\rfloor}$ with sufficiently small fixed positive rational $\delta$. Call a balanced partition feasible if its blocks have at most $w$ vertices per side and a single isomorphism carries every named set to its counterpart. The positive promise is existence of a feasible partition. This always holds if each true source orbit has size at most $w$, by pairing true orbits via any isomorphism. With trivial subgroups any isomorphism gives a partition with one vertex per side in every block.

Guess just the partition. Check feasibility by adding matched colors for the named sets while retaining all input colors. This is a deterministic bounded-multiplicity decision test. Use two further deterministic tests.

1. Let $K$ be the source automorphism group preserving every named set. Require $K$ to be transitive on every source set in the partition. To test a point image add matching pins in a self-comparison and repeat the same decision test. This never increases color multiplicity.
2. In each block compute the rank of the balanced indicators of its subsets by Section 1. For any fixed positive integer $c$, whenever the rank is at most $c\log(n+2)$, test all proper balanced splits into two parts. Reject if the resulting partition is feasible for any such split. The witnessing isomorphism may change while preserving all other assignments. For larger ranks omit the second test on that block.

For the second test choose as many coordinates as the rank so that restriction to them is injective on the span, by choosing independent rows of a basis matrix. Try every binary assignment there and recover its unique vector in the span. Keep only actual indicators giving proper balanced splits. This costs polynomial time.

A feasible partition admitting no proper feasible refinement always passes. Indeed if $f$ witnesses feasibility, $K$ contains both $A$ and $f^{-1}Bf$. Therefore each $K$-orbit is a union of $A$-orbits and its image under $f$ is a union of $B$-orbits. A cell with multiple $K$-orbits would split feasibly. The second test holds by definition. Finiteness gives such a partition whenever any is feasible, so completeness follows. Every negative input has zero accepting paths. At width $O(\log n)$, taking $c$ large enough checks every proper split, and only partitions with no proper feasible refinement pass. Indeed a proper refinement implies a feasible single split by retaining one of its new blocks and combining the others inside the original cell.

### A subspace bound

Let $\mathcal P$ be any nonempty family of partitions of a nonempty finite index set. Let $W$ be a rational vector space containing every block indicator, $m=\min_{\Pi\in\mathcal P}|\Pi|$, and $d=\dim W-m$. Then
$$
                  |\mathcal P|\le m^{2d}B_{4d}.
$$
To prove this fix a partition $\mathcal R$ attaining $m$. For any $\Pi\in\mathcal P$ let $\Lambda$ be the finest common coarsening of $\Pi,\mathcal R$, with $\ell$ blocks. The two spaces of block-constant vectors have intersection precisely the $\Lambda$-constant vectors, since equality propagates along the equivalences generated by the two partitions. Hence
$$
 |\Pi|+m-\ell\le m+d,\qquad m-\ell\le|\Pi|-\ell\le d.
$$
One can specify $\Lambda$ by $d$ ordered pairs of reference blocks, taking the equivalence closure and padding by identical pairs. This costs at most $m^{2d}$ possibilities.

The nonsingle merges in $\Lambda$ use at most $2d$ reference blocks. In addition mark in advance every reference block $R$ supporting a vector of $W$ that vanishes off $R$ and is nonconstant on $R$. There are at most $d$ such blocks because the selected vectors are independent modulo the reference space by their disjoint supports. If an unmerged reference block splits under $\Pi$, one of its proper subblock indicators marks it in this rule.

Let $U$ be the union of the marked and merged reference blocks. Outside $U$ the partition is unchanged. On $U$ the image of $W$ under restriction has dimension at most $3d+d$, since the restricted reference space has dimension at most $3d$. Fix at most $4d$ coordinates giving an injective evaluation on that image, by selecting independent rows of a basis matrix. Every block of $\Pi$ inside $U$ meets those coordinates, and its intersection with them recovers its entire indicator. Thus the induced partition there costs at most $B_{4d}$ possibilities. This proves the bound.


**Theorem 3.** On a promised positive input the comparison verifier of Section 3 has at most
$$
               \prod_O m_O^{2d_O} B_{4d_O}
$$
accepting words, with the following parameters. For a true source orbit $O$ let $O'$ be its target image, independent of the chosen isomorphism since two comparisons differ by a source automorphism. Consider the family of restrictions of all surviving partitions to the indices inside $O,O'$. Let $m_O$ be the minimum number of blocks of these restrictions. Let $d_O$ be the dimension of the rational span of their block indicators minus $m_O$. One can replace that span by any larger space, for example the span of all balanced subsets on the indices in question.

**Proof.** Each block of a surviving partition lies over one true orbit pair by transitivity of $K$ on its source vertices and feasibility of its target assignment.
Apply the subspace bound separately on each pair. The choices may be coupled, but their tuple specifies the original partition. $\square$

In particular, when the true orbit sizes are at most $w$, both $m_O$ and $d_O$ are at most $2w$. With $D=\sum_O d_O$ the ambiguity is $2^{O(D\log(w+2))}$. Zero gives UP, $D\log(w+2)=O(\log n)$ gives FewP, and polylogarithmic $D$ gives quasipolynomial ambiguity. For polylogarithmic $w$ the FewP test allows $D=O(\log n/\log\log n)$. Even with unrestricted orbit sizes under the feasibility promise, bounded $D$ gives FewP and polylogarithmic $D$ gives quasipolynomial ambiguity.

As an entirely computable bound one may apply the subspace argument once globally, with the span of all balanced subsets and $m$ bounded below by $\lceil |V(X)|/w\rceil$. Use $n$ as an upper bound on $m$ in the base of the power, and the span dimension minus that lower bound as an upper bound on $d$ in both factors. Empty graphs are decided directly.


**A size test with no rank calculations.** Suppose on each true orbit pair the subgroup orbits have uniform sizes $a_O$ on the left and $b_O$ on the right, and
$$
               \operatorname{lcm}(a_O,b_O)=|O|\le w.
$$
Then every nonempty balanced block within the pair has its full size. The verifier is unambiguous. Each of the two available subgroups may split every true orbit. For example take a chain of named layers of $ab$ vertices with consecutive layers joined by identity matchings, and add one universally adjacent vertex of a new color to make the graph connected. Take $a,b>1$ coprime, use identical copies of this graph and take subgroups generated by simultaneous cyclic shifts by $b$ and by $a$ in the respective copies. The full action permutes the $ab$ columns simultaneously. There may be arbitrarily many layers, chosen so that $ab\le w$. This illustrates the difference from bounding the number of split orbits on the [two sides](../GraphPinsAndAmbiguity/Few.md). The example is easy to compare directly.

None of these results gives a general bound of polylogarithmic size on the dimensions after subtraction. In particular arbitrary hidden repetitions of a rigid component need not be accompanied by verified large packets.
