# Many summands with small local actions

Let $n=p^d>1$. Consider finite simple graphs, allowing named vertex colors, with primitive affine full group $V\rtimes K$ on the vertices. Thus $V$ is the regular translation group of order $n$ and $K$ is irreducible over $\mathbb F_p$. A system is a direct sum of nonzero subspaces permuted by the given linear group. It is necessarily transitive on summands. In a system of length $t$ write $e=d/t$, $N=p^e$, and let $L$ be the linear group induced on the first summand by its setwise stabilizer.

**Theorem.** Fix positive integers $a,c$. Suppose $K$ admits a system with
$$
                  e\le at,\qquad |L|\le N^c,
                  \qquad L\text{ linearly primitive}.
$$
There is a unique successful polynomial-time transcript recovering the full group, its order and the translations. On two promised inputs the whole isomorphism coset, including emptiness, is recovered unambiguously. Thus comparison is in promise $\mathsf{UP}\cap\mathsf{coUP}$. The source promise alone suffices for positive comparison in promise $\mathsf{UP}$.

The system, the linear coordinates and the groups are all hidden. In particular this applies to monomial linear groups in every characteristic. More generally it applies if some system has bounded summand dimension, since a refinement of maximum length has linearly primitive local actions and $|\mathrm{GL}_e(p)|\le N^e$. There is no bound on the position group or the order of $K$. Section 4 reduces the required number of summands to logarithmic in the local dimension and gives a version with no relation between $e$ and $t$.

## 1. Permutations of the arguments of an explicit table

Let $A$ be an alphabet of size $N\ge2$. For two Boolean tables on $A^t$ one can find the entire set of position permutations carrying the first to the second in time polynomial in $N^t$. Here $\pi$ acts by $(\pi x)_{\pi(i)}=x_i$. The answer is either empty or one representative times the position stabilizer of the source table.

Use $h=\lceil\log_2 N\rceil$ bits to encode each letter injectively. For $t\le3$ try all permutations. Otherwise form a hypergraph with core vertices $(i,j,b)$ where $1\le i\le t$, $1\le j\le h$, and $b\in\{0,1\}$. Give these vertices colors $(j,b)$. Each row $i$ is an edge of size $2h$. For every word of table value one take the edge of size $th$ selecting the encoded bit in each slot of each row. The two sizes differ. Thus color-preserving comparisons are exactly the required row permutations. We can prescribe partial row matchings by adding the same distinct markers to the colors of corresponding rows on each side, with one default marker on the remaining rows.

There are $O(th)$ colors even with these constraints. To remove colors put singleton edges on exactly the core vertices. Add an auxiliary tree with three arms of lengths $1,2,k+3$ at its center for $k$ colors, represented by ordinary edges. Use a fixed injection of the colors into tree vertices, and join each core vertex by an ordinary edge to its color vertex. The auxiliary tree is rigid, and its vertices are distinguished from the core by absence of singleton edges. This also works when the row edges have size two.

Use [Luks, *Hypergraph isomorphism and structural equivalence of Boolean functions*](https://doi.org/10.1145/301250.301427), STOC 1999, pp. 652–658. The time is $2^{O(th)}=(N^t)^{O(1)}$. By testing extensions of a partial matching one row at a time one obtains a comparison when one exists. For the source table find one automorphism for each feasible next image at every prefix fixed pointwise. Successive cancellation shows that these generate the entire position stabilizer.

The same result holds for arbitrary named table values. Recode the union of the values into $O(t\log N)$ bits. Introduce a pair of core vertices for each output bit, with distinct new colors for both vertices in every pair. Use one edge per input word recording both its input bits and its output bits. The row edges remain shorter, and the added vertices are fixed individually. The asymptotic bound is unchanged.

## 2. Local maps and their order of composition

Identify all source summands with a common space $W=\mathbb F_p^e$ and all target summands with a second such space $W'$. A graph with known translations becomes an explicit Boolean table $f:W^t\to\{0,1\}$ recording adjacency to the origin. Indeed adjacency of $x,y$ is given by $f(y-x)$, and transitivity forces constant vertex color, which is checked separately. Write $g$ for the analogous target table.

For each $i$ suppose a list of at most $N^u$ possible linear bijections $W\to W'$ is given, where $u$ is fixed. The index $i$ refers to the **source** position, irrespective of its target position. For each tuple $b=(b_1,\ldots,b_t)$ from these lists form the block diagonal map $D_b$. A map $\pi D_b$ is a comparison precisely when
$$
                         g(\pi z)= f(D_b^{-1} z)
                 \qquad (z\in(W')^t).
$$
Apply Section 1 to $f\circ D_b^{-1}$ and $g$. There are at most $N^{ut}=n^u$ choices. In a nonempty trial write its answer as $\pi_0 R$ with $R$ stabilizing $f\circ D_b^{-1}$. The corresponding linear maps are
$$
                (\pi_0 D_b)\,(D_b^{-1} R D_b).
$$
Thus to require all preserving maps in such a trial to lie in a proposed subgroup, test membership of the representative and generators of the displayed **conjugated** group. For comparison between two graphs a single successful representative suffices when the full source group is already known.

This works for any fixed arity $s$ with explicitly listed relation tables. One may package all relations at once by allowing named output values and padding to the maximum arity, ignoring unused entries. Reorder the input tuple into one letter of $W^s$ at each position, using the same local map on all $s$ entries. The alphabet now has size $N^s$, so Section 1 still takes polynomial time in $n$. It is unnecessary to normalize the first argument of a tuple by a translation. Thus all recovery and comparison results below apply to these tables as well.

## 3. Forcing the full group

Use the single pair of canonical tables for a proposed primitive affine group $H$ of graph automorphisms and its normal regular elementary abelian subgroup, as in [Recovery, Section 1](../GraphPrimePowerActions/Recovery.md). On the affine promise the proposed translations equal $V$. Indeed they act by conjugation on $V$ with a nontrivial fixed element by orbit counting. This element belongs to the proposed translations since they are regular abelian and hence self-centralizing. The intersection is therefore nontrivial, normal in $H$, and transitive by primitivity, so the groups agree. Use deterministic origins and bases. Write $H=V\rtimes J$, with $J\le K$ irreducible.

List all systems of $J$ by the system enumeration in [SmallOrder](SmallOrder.md). For each eligible length choose one summand and identify the other summands with it by any deterministically chosen elements of $J$. The local images from the stabilizer of the first summand in $J$ need not be linearly primitive. Fix a basis on the first summand. In these coordinates list all possible linearly primitive groups of order at most $N^c$ on that summand by [Small, Section 3](../GraphPrimePowerActions/Small.md), followed by all changes of basis on that **one** summand. The list up to conjugacy costs $N^{O_c(1)}$ and the changes of basis cost at most
$$
                      p^{e^2}\le p^{aet}=n^a.
$$
No separate changes of basis are enumerated on the remaining summands.

For each listed group $L_0$ use Section 2 on the graph against itself with the list $L_0$ in every position. Require every preserving map in those trials to lie in $J$. This test is sound for the full proposal because every map being tested is linear. It is complete against any smaller proposal. In fact, take the promised system of $K$. It occurs among those of $J$. All transports chosen in $J$ belong to $K$, so if $k\in K$ sends position $i$ to position $j$, its local map in the chosen coordinates belongs to the actual $L$. It is obtained by composing the transport to $i$, then $k$, then the inverse transport from $j$. The actual $L$ occurs on the first summand list. Hence every $k\in K$ occurs in a tested trial and $K\le J$. All choices after the original canonical tables were deterministic. This proves uniqueness on the promise.

For comparison on promised inputs recover both groups. Test the degrees and colors, and use translations to arrange that a comparison fixes the chosen origins. Such a comparison is linear and conjugates the stabilizers because it transports the unique regular normal elementary abelian group. Try every pair of systems of matching eligible length and dimension, aligning each family internally by its own group transports. Require the local groups $L,L'$ to have orders at most $N^c$. Try all invertible $u:W\to W'$ with $uLu^{-1}=L'$, again at cost at most $n^a$ changes of basis. For each use $uL$ in every position of Section 2. Any genuine comparison transports the promised system to another eligible system. In aligned coordinates every component of that comparison conjugates $L$ onto $L'$, but two such components need not differ by an element of $L$ solely from this conjugation property. To see the stronger assertion, take the source group transport from the first summand to $i$ and conjugate it by the comparison. This is a target group transport between the image summands. In aligned target coordinates it acts there by an element of $L'$. Hence the component at $i$ differs from the first component $u$ by left multiplication by an element of $L'$, so belongs to $L'u=uL$. The trials therefore cover the entire comparison. A single success together with the full source group gives the required coset. If only the source is promised, instead guess a comparison and require it to be least modulo the recovered source group by stabilizer orbits.

For bounded summand dimension one can dispense with both the general system enumeration and the primitive local group list. List the $J$-orbits of spans of all $e$-tuples of vectors, stopping an orbit once its size exceeds $d$. Keep those forming systems. Each system arises from one span by irreducibility. Use $\mathrm{GL}_e(p)$ in each position of Section 2 since the product of list lengths is at most $n^e$. For monomial groups it suffices to take orbits of lines and lists of nonzero scalars.

## 4. Logarithmically many summands suffice

**Strengthening.** Retain the local hypotheses $|L|\le N^c$ and linear primitivity of $L$. Replace $e\le at$ in the theorem by
$$
                |L|^{\lceil\log_2(e+1)\rceil}\le n^a.       \tag{1}
$$
In particular $t\ge\delta\log_2(e+1)$ for any fixed $\delta>0$ is sufficient after choosing $a$ in terms of $c,\delta$. For arbitrary $t$ the guarantee also applies to $|L|\le N^{c/\lceil\log_2(e+1)\rceil}$.

**Lemma.** For any finite irreducible $A\le\mathrm{GL}(W)$ of dimension $e$ over $\mathbb F_p$, and any $0\ne v\in W$, there exist at most $4\lceil\log_2(e+1)\rceil$ elements of $A$ such that the subgroup they generate has $v$ as a cyclic vector. Given the table action they can be found deterministically in polynomial time in the table size and $N$.

**Proof.** At an intermediate step let $U$ be the span of the orbit of $v$ under the subgroup generated so far. Put $s=\dim U$. For a subspace $X$ define
$$
                    F(X)=\frac{1}{|A|}\sum_{g\in A}\dim(X\cap gU).
$$
This is $A$-invariant and supermodular, since $(X\cap gU)+(Y\cap gU)\subseteq(X+Y)\cap gU$ and intersection with $gU$ preserves intersections. Let $\lambda$ be the maximum of $F(X)/\dim X$ on nonzero subspaces. The function $F(X)-\lambda\dim X$ is nonpositive and supermodular, so the sum of two zeroes is a zero. The sum of all translates of a maximizing subspace is $W$ by irreducibility. Thus $\lambda=F(W)/e=s/e$, giving $F(U)\le s^2/e$.

Adjoin a $g$ attaining intersection dimension at most that average, found by inspecting the table. The new span contains $U+gU$, of dimension at least $2s-s^2/e$. When $s\le e/2$ the dimension grows by a factor of at least $3/2$. Subsequently the codimension is at least halved at every step, since the new codimension is at most $(e-s)^2/e$. Starting at $s=1$ gives the stated bound, including dimension one. $\square$

**Applying the lemma.** In Section 3 on any system let $A$ be the induced first summand group of $J$. It is irreducible since a proper nonzero invariant subspace would transport to a proper nonzero $J$-invariant direct sum. If $|A|>N^c$ skip this system. Otherwise list its elements. For any model $L_0$ of order at most $N^c$ satisfying (1), seek every linear change of basis $u$ with $u A u^{-1}\le L_0$. Take the lemma's short list $g_1,\ldots,g_k$. Try all images $h_i\in L_0$ of these elements, and the image $w$ of $v$. Solve
$$
                       ug_i=h_i u,\qquad uv=w.
$$
There is at most one solution since it is determined on the spanning orbit of $v$. Check invertibility and the full inclusion. The trial count is at most $N|L_0|^k\le N n^{4a}$. Use all $u^{-1}L_0u$ so obtained as the local lists for the self-comparison. The true local group occurs because it contains $A$ in aligned coordinates. For comparisons between recovered groups use the same search with $A=L$, $L_0=L'$ and require equality under conjugation. Thus the only costly basis search in Section 3 can be replaced in both uses, proving the strengthening. $\square$

The subgroup in the lemma need not be the entire input group. For example, for the full linear group a single cyclic basis permutation already suffices for a vector of that basis. The proof uses cyclicity solely to determine a linear map from its action on the chosen vector and the prescribed generator images.
