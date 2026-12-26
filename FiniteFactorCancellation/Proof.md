# Finite-factor cancellation on sparse languages and a space bound for arbitrary languages

Fix $d\ge1$. Write $dA$ for $d$ tagged copies of a language $A$ of finite binary strings. A p-equipollence is a bijection computed in polynomial time in both directions on the indicated inputs. In [Open Question 4.38](https://arxiv.org/pdf/2301.07123#page=21) Grochow asks whether a p-equipollence $dA\to dB$ always implies one from $A$ to $B$. The unary predecessor-count argument of [Nerode and Remmel, Theorem 10](https://doi.org/10.1090/conm/106/1057825) motivates the following results.

**Theorem 1.** Given a p-equipollence $dA\to dB$ for arbitrary languages, there is a bijection $A\to B$ with polynomially bounded output length and polynomial work space in both directions. These algorithms need no decision procedures for $A$ or $B$. They take polynomial time if either language is sparse, meaning that the number of words through length $n$ is polynomially bounded. More generally the time bound holds under the local size condition of Section 2, allowing exponentially dense languages and infinite components. In particular $\mathsf P=\mathsf{PSPACE}$ implies an affirmative answer to Question 4.38 for all languages.

**Theorem 2.** For fixed $d$, cancellation for all languages is equivalent to cancellation for languages decidable with the halting set as oracle. Only the languages are allowed this oracle. The p-equipollences in both statements are ordinary polynomial-time computations. Both statements are equivalent to a uniform pairing property on implicitly given graphs described in Section 3.

These statements leave unconditional polynomial-time cancellation for unrestricted languages open.

## 1. Matching in consecutive bands

Tag the two sides separately. At each left vertex $a$ and right vertex $b$ put $d$ numbered ports. The given bijection and inverse pair the left ports with right ports. This gives an undirected bipartite multigraph regular of degree $d$, with polynomial-time neighbour and reverse-port computations. Each connected component is to be paired internally, but the pairs need not be edges.

Use vertex size $2+|x|$ and choose $c\ge2$ so that adjacent sizes are bounded by the $c$th power of one another. Put $t_0=2$, $t_{j+1}=t_j^c$. Band zero consists of sizes at most $t_0$. Band $j>0$ consists of sizes in $(t_{j-1},t_j]$. Edges never skip a band. Let $G_j$ be the finite induced graph through band $j$, taking $G_{-1}$ empty.

Inductively, in every component $C$ of $G_j$ leave precisely the absolute difference of its two side counts unmatched, all on its larger side and all in band $j$. We require them to be the last that many vertices of that side in the band, in length-lexicographic order.

To do this, call the components $D$ of $G_{j-1}$ inside $C$ its children. If $D$ has left excess $e>0$, at least $de$ edges leave its left side, since internal edges consume equal numbers of ports of each side. They all end at new right vertices of $C$ in band $j$. Summing over all such children, and counting at most $d$ edges per new right vertex, shows there are enough new right vertices to match all the old unmatched left vertices. The other direction is identical.

On each side match the old unmatched vertices in sorted order to an initial segment of the opposite new list. Then pair the two remaining new lists from their beginnings until one is exhausted. The unmatched suffix is exactly as specified. This also initializes the induction in band zero. Every vertex is matched by the end of the next band. A component that stops growing has zero excess, by the same port count.

## 2. Computing a partner

For a vertex $x$ in band $j$, one needs only its component in $G_{j+1}$. Within it first test whether $x$ is in the unmatched suffix of its component of $G_j$. If so, compute its pair at stage $j+1$. Otherwise compute its pair at stage $j$. To compute a pairing at stage $i$ in a component, the old unmatched lists can be read directly from side counts and suffixes in the children at stage $i-1$. No earlier matching decisions are needed. In particular the number of nested component queries is bounded independently of $j$. Sorted pairing uses just counting, ordinal positions and selection by position.

The size limit $t_{j+1}$ is at most $(2+|x|)^{c^2}$, including band zero. Thus the entire computation takes polynomial time if the component of $x$ in $G_{j+1}$ has polynomially many **vertices** as a function of $2+|x|$, uniformly over designated vertices. One can explore that component explicitly from $x$ with the port algorithms, discarding neighbours above the cutoff. All reached vertices are designated. This proves the stated local condition. Sparsity of one language implies sparsity of the other by the length bounds in both directions and injectivity on tagged copies. Consequently it suffices for the local condition. As an example beyond sparsity, take distinct shared word prefixes $u$ with a self-delimiting encoding and for each prefix a double ray indexed by integers with signed unary encoding. Even positions are left vertices, odd positions right vertices, with edges between consecutive integers. The port rules are polynomial time, components are infinite, and the prefix cutoff sees only linearly many positions of any one ray. Allowing all binary prefixes gives exponential density.

For the general space bound, clock both port algorithms by fixed polynomial bounds, treating failed computations as missing edges. On the full universe of side-tagged words retain an edge just when both port replies certify one another. No edge of a designated vertex is lost and no edge joins it to a nondesignated vertex. Therefore the components used by the algorithm are unchanged even though the ambient universe is decidable without either language.

At the cutoff all vertex names have polynomial length in the initial input and there are at most exponentially many. Connectivity in each required induced graph uses polynomial space. For example, to test paths of length at most $2^h$, enumerate possible middle vertices and test the two halves recursively, starting at $h$ equal to a polynomial upper bound on the bit length of the vertex count. The base tests equality or adjacency. This stores only polynomially many names. Enumerating words in order with these tests permits counting and selection with polynomial space by recomputation. All the counts have polynomial bit length. Use default outputs on inconsistencies outside the intended inputs. This yields total polynomial-space routines with polynomial output bounds. Under $\mathsf P=\mathsf{PSPACE}$ their output lengths and bits can therefore be computed in polynomial time. This proves Theorem 1.

## 3. Reducing the quantifier over languages

Consider any polynomial-time port table on the two copies of the binary word universe, with $d$ ports per vertex. Replies may be missing. Retain only reciprocal edges as above. Call a component full if every vertex in it has all $d$ ports matched. The uniform pairing property for this table is the existence of two polynomial-time routines restricting on **every** full component to inverse bijections between its left and right sides, staying within that component. The same pair of routines must work for all the full components at once.

If every such table has the property, take the reciprocal table of any given p-equipollence of tagged languages. Its designated vertices constitute a union of full components. The routines therefore restrict to the required p-equipollence of the original languages.

Conversely suppose some table lacks the property. We build a single pair of languages witnessing failure of cancellation. Take disjoint copies of the table indexed by natural numbers $e$, encoding vertices by a self-delimiting index and a word. Enumerate all pairs of polynomially clocked routines on these encoded words, including a default failure symbol. In any fixed copy test pair $e$. There is a full component on which it fails. Otherwise wrapping the input with the constant copy index and stripping that index from the output gives the forbidden uniform pairing property for the original table.

A failure is witnessed at a vertex $v$ of a full component by one of the following defects.

* The routine for its side produces no valid word on the opposite side in the same copy.
* The output lies outside its connected component.
* The opposite routine does not return the initial input.

If none occurs at any vertex of any full component, the two routines are inverse bijections there. For a specified vertex, a halting oracle can test fullness of its component, since a path to a missing port can be searched for, and can test connectivity by path search. The remaining tests are computable. At stage $e$ take the least still undecided copy. Using the oracle pick its first witnessing vertex in a fixed effective order of type $\omega$. In the ordinary case retain precisely its component and discard the rest of the copy. This defeats a missing or malformed output, a wrong round trip, or an output in a different component of this copy.

There is a precaution for a valid output in a different copy. If the output copy is undecided, discard that entire copy permanently and retain the witness component as usual. If the output copy was decided and the output was discarded, again retain the witness component. If the output is already retained but the opposite routine does not return the witness, retain the component as well. Finally, if the output is already retained and the opposite routine returns the witness, discard the entire witness copy. The opposite routine now fails on that retained output. Thus in all cases failure is permanent.

Each stage decides at least the least undecided copy, so deciding a word with the halting oracle requires only finitely many stages followed by a connectivity test when applicable. Ordinary polynomial-time port computations, with the index copied unchanged, give a bijection between the $d$-fold tags of the two resulting languages with ordinary polynomial-time inverse. No pair of the enumerated routines gives an equipollence of the untagged languages. This proves Theorem 2.

The reduction distinguishes an algorithm that works on each separate pair of languages from one that works simultaneously on the full components of a table. It also shows that to settle cancellation affirmatively it suffices to handle pairs decidable in the halting set, allowing the polynomial-time maps to depend on the pair.

