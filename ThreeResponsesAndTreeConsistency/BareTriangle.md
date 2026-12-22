# Three pairwise views suffice without any private address bits

Consider a DQBF in conjunctive normal form. The only existential bits are
$$
 A(X,Y),\quad B(Y,Z),\quad C(Z,X)
$$
where $X,Y,Z$ are disjoint equally long universal blocks. No other variables occur. In particular every universal bit is visible to exactly two responses. Satisfiability is NEXP-complete, and counting satisfying triples of functions is #EXP-complete under parsimonious reductions.

We prove a more general compilation lemma. Suppose each response in this display also sees its own private block of logarithmically many bits, seen by neither of the others. We can remove all three private blocks with polynomial growth and a bijection of satisfying function tuples. Applying this to the [three-response construction](Triangle.md) proves the assertions. We use ordinary clauses of unrestricted length throughout.

## Edge tables

Expand only the three private blocks, by enumerating their joint assignments. This produces polynomially many guarded clauses about named Boolean tables on the three pairs of blocks. Each expanded clause contains at most one table per pair after tautologies and repetitions are removed. Keep names for all private indices even if untested. The remaining universal literals can equivalently be regarded as a guard fixing certain address bits. A guard on any specified bits costs one extra literal per fixed bit when converted back to a clause.

Add the same number of tag bits to each address. For each pair of tag values a response supplies a whole edge table on the two original addresses. The aim is to place the three tables of a clause around a triangle of tags. Use fresh **high** tags at all three corners for each expanded clause. Mark its required edges as copies of the corresponding named tables. Also make one reference edge for each name with fresh high endpoints. Empty or unused edges need not carry data.

## Equality tests for transporting tables

Let the original address length be $n\ge1$. On each side reserve one low tag of each level $0,\ldots,n-1$. All other tags have level $n$. On a pair with at least one low endpoint require the response to indicate equality of the first $t$ address bits, where $t$ is the minimum of its two levels. We can also request full equality on designated high-high edges disjoint from all data edges.

Here is a CNF implementation. At level zero require one. At positive level $t$ forbid one on each bit mismatch through $t$. With the third tag set to the low tag of level $t-1$, require one if both other edges are one and the two endpoint bits at position $t$ agree. Split this last agreement into two guards. Both other edges compare exactly $t-1$ bits. If the first $t$ bits agree a suitable third address exists, so universal testing forces one. Conversely the two shorter equalities and the last-bit guard suffice. This inductively determines every comparison uniquely. The test uses all three responses, without extra variables.

## Transport

To identify two tables on $XY$ sharing the $Y$ tag, say at $(a,b)$ and $(a',b)$, take a fresh high tag $c$ on the $Z$ side. Designate $(c,a)$ and $(c,a')$ as full equality tests. In triangle $(a,b,c)$ require the $XY$ table to agree with the $YZ$ table whenever the $ZX$ comparison is true. Use the same condition in triangle $(a',b,c)$. These guarded equivalences are CNF. They identify the two tables pointwise: at addresses $x,y$ take $z=x$. Moreover the intervening $YZ$ table is uniquely forced everywhere, since every $z$ can be used as $x$. Conversely identical tables extend by copying.

Changing the other endpoint works by exchanging roles. To identify an occurrence with its reference change one endpoint at a time via the mixed pair of their tags. For each name use the same order of endpoint changes. Mixed edges are distinct since each occurrence has fresh corners and only one edge per pair of sides. They cannot be clause edges or reference edges. Every transport uses a fresh third tag, so its two comparison edges and intervening data edge cannot conflict with any previous role. The construction is symmetric in the three sides.

Enforce each original expanded clause on its assigned triangle, guarding by the three tags. Force all unassigned high-high pairs to zero, including unused binary tag codes. Take enough bits for the largest tag list on any side. Since the number of required tags is polynomial, the number of all codes is polynomial as well. Enumerating all pairs and their comparison conditions therefore has polynomial cost.

Reading reference edges recovers the expanded solution. Conversely all data, comparison, transport and unused edges have uniquely specified values from a solution. This proves the bijection and shows that the classification persists even with exactly two observations of every universal bit.
