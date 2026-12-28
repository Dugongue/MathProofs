# A chain of oriented gates in alternating-symmetric circuits

## Result

Let $S_n$ permute the input symbols, with each symbol fixed by the pointwise stabilizer of some set of fewer than $n/3$ letters. A circuit is a directed acyclic graph with a designated output. Each noninput gate applies a prescribed operation to a multiset of pairs consisting of a wire label and a child value. Multiplicities, arbitrary fixed labels, unrestricted fan-in and arbitrary value sets are allowed. This includes ordered ports by using distinct labels. An even permutation must lift to a circuit automorphism carrying input symbols accordingly and preserving the output, operations and wire labels. There is no uniqueness or composition requirement on the lifts.

**Theorem.** If the output function fails to be $S_n$-invariant, the circuit has at least
$$
                         (1-o(1))\,2^n
$$
distinct formal gate expressions. In fact, for every fixed $C$, if the number of distinct expressions is at most $C2^n$, there is a path of length $\Omega(\sqrt{n\log n})$ through gates whose orbits have sizes at least $2\binom nk$ at successive levels $k$ immediately below the middle. The conclusion holds on any $S_n$-stable promise domain.

In particular determinant over every field of characteristic different from two requires this many gates under **even row permutations alone**, even just on permutation matrices. The inputs $x_{ij}$ have singleton row supports and a row transposition negates the determinant of the identity. The Boolean predicate of evenness on permutation matrices has the same bound. With unrestricted gate values the bound is asymptotically tight for every $A_n$-invariant but non-$S_n$-invariant function of $n$ ordered-alphabet inputs.

[Dawar and Wilsenach, Theorem 19](https://drops.dagstuhl.de/storage/00lipics/lipics-vol215-itcs2022/LIPIcs.ITCS.2022.52/LIPIcs.ITCS.2022.52.pdf#page=13) exclude subexponential size for determinant over characteristic zero under independent alternating row and column actions. The one-sided action matters here. Simultaneous row and column permutation preserves determinant even for odd permutations, so the argument gives no lower bound in that model. See also [Symmetric Arithmetic Circuits](https://theoryofcomputing.org/articles/v021a014/).

The alternating quotient obstruction for binary structures counts points required to exclude odd permutations. For acyclic computation we can count many disjoint orbits. The argument uses the direction of information flow and does not require a faithful action on the given gate occurrences.

## 1. Subgroups in the central range

Put $h=\lfloor n/2\rfloor$ and $w=\lfloor\sqrt{n\log n}/5\rfloor$, with natural logarithms. Fix $C$. For sufficiently large $n$, fix any $b$ with $h-w\le b\le h$. If $H\le A_n$ has index at most $C2^n$, one of the following holds.

1. $H$ contains the alternating group on a set of at least $n-b+2$ letters, fixing the rest.
2. $H$ contains the product of the alternating groups on two complementary blocks each of size at least $b$.
3. $H$ preserves a partition with parts of sizes $b-1,n-b+1$ and contains the product of their alternating groups.

**Proof.** Uniformly for $h-w-1\le j\le h$ we have
$$
                  \binom nj\ge 2^n n^{-3/4}
$$
for large $n$. Indeed Stirling's formula gives logarithm $n\log 2-\tfrac12\log n-2(n/2-j)^2/n+O(1)$ in this range.

If $H$ has an invariant subset of size $j$ between $b-1$ and $h$, its index in the corresponding product of symmetric groups is at most $2C n^{3/4}$. The action of each alternating factor on the cosets is trivial by simplicity and the order comparison with the symmetric group of degree $2C n^{3/4}$ rounded up. Hence the product of the two alternating groups lies in $H$, as desired.

If no orbit has more than $h$ points, and the preceding case does not apply, the largest orbit has size at most $h-1$. The product of the factorials of the orbit lengths is at most $(h-1)!^2(n-2h+2)!$ by transferring units to larger parts until full. This gives index in $A_n$ greater than $C2^n$ by Stirling's formula.

Suppose the largest orbit has length $t>h$, and put $j=n-t$. We may assume $j\le b-2$. Let $P$ be the transitive group induced on this orbit. For $1\le j\le h$ the index of $P$ in $S_t$ is at most $2C2^n/\binom nj$, which is
$$
                       o\left(\binom t{\lfloor t/2\rfloor}\right).
$$
Indeed $\binom nj/2^j$ is log-concave in $j$ and its minimum on this interval is at least $n/2$ for large $n$. By the small-index theorem [Dixon and Mortimer, Theorem 5.2A](https://doi.org/10.1007/978-1-4612-0731-3) applied to $P\cap A_t$ at the middle index, $P$ contains $A_t$. The equal-block exception has index half the middle coefficient and is excluded. In the ordinary case a nonempty support of size below $t/2$ would be preserved by $P$ since its complement is the unique largest orbit of the normal subgroup $P\cap A_t$, contradicting transitivity. The preimage of $A_t$ in $H$ induces all of $A_t$ even after fixing the remaining $j$ letters pointwise. Otherwise this pointwise kernel has trivial image by simplicity and the quotient inside $S_j$ would surject onto $A_t$, impossible by order. This gives case 1.

Finally suppose $H$ is transitive on all $n$ letters. A primitive group other than $A_n$ is excluded by Bochert's index bound $\lfloor(n+1)/2\rfloor!$ in $S_n$ for primitive groups not containing $A_n$ [Dixon and Mortimer, Section 3.3](https://doi.org/10.1007/978-1-4612-0731-3). For an imprimitive group with $q$ blocks of size $a=n/q\ge2$, the index in $S_n$ is at least $n!/((a!)^q q!)$. For fixed $q\ge3$ its logarithm is $n\log q+O_q(\log n)$. For growing $q$ the logarithm is at least $(n-q)\log q-n$ by elementary factorial bounds. Both exceed $\log(2C2^n)$ eventually. For $q=2$ the subgroup fixing both blocks has index at most two in $H$. Apply the invariant subset argument with $2C$ to that subgroup. This gives case 2. $\square$

## 2. Propagation down the circuit

Unfold a gate formally as its operation and the multiset of labeled child expressions, recursively, with symbols at the leaves. The set of distinct expressions occurring in the circuit is closed under renaming by $A_n$, by the lift assumption. Renaming by $S_n$ is defined on the ambient space of expressions, whether or not the result occurs in the circuit. The output expression is fixed by $A_n$. If it were fixed by any odd permutation its evaluation would be invariant under $S_n$.

Call a set $B$ a witness for an expression if the alternating group on $B$ fixes it and the symmetric group on $B$ does not. Start with the whole set witnessing the output. Suppose there are at most $C2^n$ expressions.

For each $b=h,h-1,\ldots,h-w$ start at a gate with a witness of size at least $b$. Descend to a child with any such witness whenever possible. A leaf has no such witness. Indeed two letters of the witness are outside its input support, and their transposition together with the alternating group on the witness generates its symmetric group. Stop at a gate with witness $B$ of size at least $b$ and no child having a witness of size at least $b$.

There must be a child expression $e$ fixed by **no** odd permutation supported in $B$. Otherwise the orbit of each child under the alternating group on $B$ coincides with its symmetric orbit. Multiplicities for each wire label are constant on the alternating orbits, so the whole gate is symmetrically fixed, a contradiction.

Apply Section 1 to the stabilizer $H$ of $e$ in $A_n$. In case 1 the large alternating block acts symmetrically on $e$, in the sense that all permutations of that block fix $e$, by absence of large witnesses. Its intersection with $B$ has at least two letters, impossible. In case 2 both blocks act symmetrically and one meets $B$ in at least two letters, again impossible.

Thus case 3 holds. Write $U$ for the smaller block. The larger block acts symmetrically. The smaller one cannot do so, since otherwise some transposition in $B$ fixes $e$. Hence $U$ is a witness of size $b-1$ for $e$. Moreover $H$ equals the product of the alternating groups. An element of $H$ odd on both blocks could be multiplied by the inverse of its larger-block permutation, giving an odd symmetry on $U$. Consequently the orbit of $e$ has size exactly
$$
                         2\binom n{b-1}.
$$
Continue at this child with the next value of $b$. The descents concatenate into a path. Its selected orbits are disjoint by their different sizes. Summing gives
$$
                  2\sum_{j=h-w-1}^{h-1}\binom nj=(1-o(1))2^n,
$$
by symmetry, the central coefficient estimate and the variance $n/4$ of the binomial distribution. Taking $C=1$ suffices for the size conclusion since larger circuits already meet it. This proves the theorem.

## 3. Matching upper bound with unrestricted gate values

Read the input as a bijection from the letters to $[n]$, supplied by one value per letter or obtained by a labeled row gate on a permutation matrix. An orientation of a subset means an ordering modulo even reordering. For each subset of size $2$ through $\lceil n/2\rceil$ use two gates, one per orientation. A gate returns the set of values on the subset together with the sign of their ordering in its orientation relative to increasing order.

At size two use the two ordered ports of the orientation. At larger sizes take the unordered collection of all immediate deletions. Orient each deletion by choosing a representative of the parent orientation ending in the deleted letter and then dropping that letter. Such representatives exist since at least two other letters remain, and they induce the same child orientation. From the union of the child sets recover the parent set. Select the child missing its largest value. Its sign is exactly the desired sign, since putting the largest value last creates no inversions. The rule commutes with all renamings of letters. Outside the promise use any fixed symmetric default on malformed collections.

Fix the standard orientation on all letters. For every ordered pair of complementary oriented subsets of sizes $\lfloor n/2\rfloor,\lceil n/2\rceil$ whose concatenation has this orientation, use one combining gate. Multiply the two signs and the sign of the shuffle sorting the concatenated increasing value lists. This is the sign of the input permutation. A symmetric output gate checks positivity of the results. Every even permutation preserves the selected family of pairs and transports all gates with their wire labels.

For arbitrary input letters taking values in a totally ordered alphabet, return a multiset instead of a set and use sign zero whenever any value repeats. At subset size $j>2$ the sum of the child multisets counts each occurrence exactly $j-1$ times, so division of multiplicities recovers the parent multiset. On distinct values the same largest-value rule applies. At the final combination add the two multisets and check for repetitions before computing any sign. The resulting multiset and sign classify the input up to even permutations. Indeed with a repetition a transposition of equal entries corrects either parity, and without one the sign determines the parity of the unique comparison. The output gate can therefore compute any prescribed invariant function. This also applies to fixed-length rows as alphabet symbols after collecting the entries with ordered ports.

The subset gates number $(1+o(1))2^n$. The combining gates number at most $2\binom n{\lfloor n/2\rfloor}=o(2^n)$. This gives the promised matching bound. It counts gates with multiset-valued outputs and unrestricted multiset operations. It does not give the same upper bound for ordinary Boolean or arithmetic gates.
