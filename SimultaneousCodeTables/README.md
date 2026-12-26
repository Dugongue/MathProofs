# Simultaneous code canonization by shared random levels

Consider a family of nonzero linear codes on $s$ positions, of dimensions $r_1,\ldots,r_m$. Equivalence permits one common permutation of positions and a permutation of the codes, with any specified colors preserved.

**Theorem 1.** Canonical forms, witnesses and full automorphism generators for this problem can be obtained deterministically in time
$$
 2^{O(s+\sum_i r_i)}\,\operatorname{poly}(L),
$$
where $L$ is the input length. The same statement holds for a separate explicitly based finite field per code, with field labels respected. For codes of common length $s$ one may replace each $r_i$ in the bound by $\min(r_i,s-r_i)$ if one adds $m$ to the exponent, and then also allow zero codes.

The coordinate information set method for one code is familiar from [Code Equivalence and Group Isomorphism](https://people.cs.uchicago.edu/~laci/papers/soda11.pdf). Independent enumeration on a family could cost $\prod_i\binom{s}{r_i}$. For instance $m$ codes of dimension $m$ on $s=m^2$ positions would give a logarithmic loss in the exponent. We use one set of levels on positions for all codes. Although ties at a level are frequent, the total number of tied candidates needing consideration is small for some assignment of levels. The proof uses a sampling argument related to [Karger's work on sampling for matroids](https://people.csail.mit.edu/karger/Papers/matroid.pdf). No randomness is needed in the algorithm.

The same method works for additive subgroups with arbitrary cyclic lengths, multiple coordinate slots per position and a different alphabet at every incidence. In this case a cyclic summand of order $p^j$ in a subgroup costs only $O(\log(1+j))$ in the exponent. Section 6 applies both results to full isomorphism cosets of nonsplit group extensions.

## 1. A simultaneous sampling lemma

Let $D$ be a set of $s$ positions. For each of finitely many matroids on subsets of $D$ we want a basis. Add loops outside the given subset. Write $R$ for the sum of their ranks.

Give each $x\in D$ a nonnegative integer level $a_x$. Higher levels come first. For each matroid $M$ the candidates at level $j$ are the elements there outside the closure of $\{x:a_x>j\}$ in $M$. Let $K$ count all candidates with multiplicity over matroids.

**Lemma 2.** Some level assignment satisfies
$$
 \sum_{x\in D} a_x + K\le s+2R.
$$
The condition is invariant under simultaneous relabeling. All assignments meeting it can be tried within $2^{O(s+R)}$ times polynomial work and rank tests. For each one, all bases obtained greedily in the level order, with independent tie choices for the different matroids, can be tried within the same bound.

*Proof.* Take independent uniform numbers on $(0,1]$ and give level $j$ to a number in $(2^{-j-1},2^{-j}]$. The expected sum of levels is $s$.

For one matroid let $f(t)$ be the expected rank of an independent sample at rate $t$. By differentiating the multilinear expectation on the diagonal,
$$
 f'(t)=\sum_{x\in D}\Pr\{x\text{ is outside the closure of the rate-}t
          \text{ sample on }D\setminus\{x\}\}.
$$
Each summand is nonincreasing by coupling and monotonicity of closure. At level $j$ put $t=2^{-j-1}$. The expected candidate count is $tf'(t)$ since membership in that level has probability $t$ independently of the other positions. Thus
$$
 \sum_{j\ge0}2^{-j-1}f'(2^{-j-1})
 \le 2\sum_{j\ge0}\int_{2^{-j-2}}^{2^{-j-1}} f'(u)\,du
 \le 2\operatorname{rank} M .
$$
Summing gives existence with the stated bound. Dependence of candidate counts across matroids causes no problem.

Enumerate nonnegative vectors of sum at most $s+2R$ by compositions, at most $\binom{2s+2R}{s}$ vectors, and check the bound. Only candidates can appear in a greedy basis. Try all subsets of the $K$ occurrences and verify independence and that the selected elements in each prefix of whole levels span the prefix. These conditions are sufficient, since the selected elements can be placed first within every tie. $\square$

A useful extension is a list of slots ordered by fixed labels within each matroid, with at most one element per position in each slot. Give priority first to the slot, then to the common levels. For each slot contract all earlier slots and restrict to that slot. These matroids are on subsets of $D$, and their ranks telescope to the original rank. Lemma 2 therefore applies without paying for the number of slots in its exponent. In the linear case contraction just takes the images modulo the span of all earlier slots.

## 2. Proof for linear codes

For each code take the column matroid of any generator matrix of full row rank. Its greedy bases are coordinate information sets. Use Lemma 2 and mark a level assignment and one allowed basis per code. For each selected position there is a unique word of that code having value one there and zero at the other selected positions. These words recover the code independently of the input generator matrix.

Build a colored graph with vertices for positions carrying their levels and original colors, vertices for codes carrying their colors and fields, and one vertex per selected coordinate of each code. Join that vertex to its code and its selected position by distinguished incidences and record the entries of its word on all positions by labeled incidences. The graph preserves exactly the marked equivalences. In particular positions are shared and the same permutation must work for every code. The graph has size polynomial in $s+m+R$ after using colored subdivisions. Long labels are replaced by indices into a sorted dictionary retained with the canonical code.

Use [Babai's graph canonization theorem](https://par.nsf.gov/servlets/purl/10179675). The graph cost is quasipolynomial in $s+m+R$, hence within the stated exponential. Graph witnesses and generators can be recovered by successive individualizations and point stabilizer transversals. Minimize the canonical graph code over the marked trials. Reading the recorded words in canonical vertex order gives a representative and a witness. Every equivalence transports a valid marking to a valid marking, so all isomorphisms to the selected marked output are accounted for by the winning trials and their marked groups. Translating the union of those cosets by the inverse of one witness gives automorphism generators. For nonzero codes $m\le R$. To use the smaller dimension replace a code by its ordinary dual if strictly smaller, retaining a flag and taking the dual back at reconstruction. This is equivariant for position permutations. This proves Theorem 1. $\square$


## 3. Additive alphabets

At incidence $(i,x)$ of a code and position give a based finite abelian group $M_{ix}$ as an ordered list of cyclic prime powers with their standard generators. The code $C_i$ is an additive subgroup of $\bigoplus_x M_{ix}$ specified by generators. A permitted pair of permutations of codes and positions must transport these lists literally. Entries use explicit integer moduli, including prime and exponent data. Write
$$
 C_i\simeq\bigoplus_{p,j} (\mathbb Z/p^j)^{d_{ipj}},
 \qquad W=\sum_{i,p,j} d_{ipj}\log_2(1+j).
$$

**Theorem 3.** The simultaneous additive problem has deterministic canonization, witnesses and automorphism generators in time
$$
 2^{O(s+m+W)}\,\operatorname{poly}(L).
$$
One may use the smaller weight separately for each primary code and its annihilator in the based dual. An auxiliary colored graph on the position and code vertices and any further vertices is allowed, with the additional factor of quasipolynomial time in its size plus $s+m+W$.

We first prove the assertion as stated with primary codes. Dual coordinates use the pairing $uv/p^b$ modulo one on a cyclic slot of order $p^b$. The annihilator is involutive under this identification, so the same flag argument as in Theorem 1 applies. In weight comparisons one can use integer products of the factors $1+j$.

All additive linear algebra here has polynomial bit cost. Work prime by prime using a common modulus of the largest exponent. In presentations, pivot on an entry of smallest valuation and normalize the unit. Its divisibility permits clearing the row and column, then one continues on the remaining matrix. Including relations as unknown columns gives solutions and kernel generators modulo the presentations. In particular subgroup presentations, cyclic lengths, intersections, annihilators and preimages used below are obtainable in this way. The largest cyclic exponent index is bounded by the written bit length of a modulus.

## 4. Nested information sets and unique lifts

Fix one primary code $C$ in an ambient direct sum of cyclic $p$-groups. In the order-$p$ subgroup of the ambient use the coordinate $p^{b-1}e$ for the cyclic generator $e$ of order $p^b$. The spaces
$$
 D_t=(p^t C)[p],\qquad t=0,1,\ldots,
$$
are nested decreasing $\mathbb F_p$-spaces. A slot for a position is its local index in the ordered primary list. Use the slot priority followed by the shared levels of Section 1.

On each $D_t$ select a greedy basis of coordinate functionals with a **common** refinement of ties for this primary code. The resulting sets $B_t$ are nested. Indeed a coordinate in the span of earlier functionals on a larger space remains in their span on every smaller space. Thus each selected coordinate $\nu$ at $t=0$ has a lifetime $j_\nu\ge1$, belonging to $B_t$ exactly for $t<j_\nu$. The number of lifetimes $j$ is the number of cyclic summands of length $j$ in $C$, by the difference of successive dimensions of $D_t$.

For the algorithm it suffices to allow all nested sets which are bases at their respective times and which use only candidates at time zero. This invariant family contains the choices above. A simultaneous refinement need not be checked.

For each selected $\nu$, put $j=j_\nu$ and start with the unique vector in $D_{j-1}$ giving the standard unit column at $\nu$ on $B_{j-1}$. Lift through the maps
$$
 p^t C \xrightarrow{\,p\,} p^{t+1}C,\qquad t=j-2,\ldots,0.
$$
At each step the possible lifts form a coset of $D_t$. In each coordinate of $B_t$ require the highest base-$p$ digit in its full ambient cyclic slot to be zero, using the standard integer representatives. Addition of an order-$p$ element changes that digit by its residue and leaves all lower digits unchanged. The basis condition therefore gives a unique lift. Call the final element $y_\nu$.

**Lemma 4.** The $y_\nu$ give a direct cyclic decomposition of $C$, equivariantly for permutations preserving the marking.

*Proof.* Each has order $p^{j_\nu}$. The vectors $p^{j_\nu-1}y_\nu$ are independent. In a relation take the largest lifetime present and restrict to the coordinates of that lifetime. Vectors of smaller lifetime vanish there by nesting and the defining unit columns. The vectors of that largest lifetime are distinguished by those coordinates, proving independence by descent. The map from the abstract sum of cyclic groups taking the generators to the $y_\nu$ is thus injective on its order-$p$ subgroup, so injective everywhere. The lifetime multiplicities give the correct group order. Every operation on the chosen sets was uniquely specified in local coordinates. $\square$

## 5. Counting the marked trials

Apply Lemma 2 just to $D_0$ for each primary code, with the slot contractions. The total rank $R=\sum_{i,p,j}d_{ipj}$ is at most $W$. The sum of levels and the number $K$ of candidate occurrences are at most $s+2R$ for a retained assignment. No new candidates need to be enumerated on later layers.

Give each candidate either lifetime zero, meaning unused, or a positive lifetime $j$. Across all candidates the desired sum of $\log_2(1+j)$ is $W$. The number of possibilities of cost at most $W$ is bounded by
$$
 2^{2W}\left(\sum_{j\ge0}(1+j)^{-2}\right)^K\le 2^{2W+K}.
$$
Indeed weight each assignment by the product of the inverse squares. One can enumerate prefixes under the product budget $\prod(1+j)\le 2^W$, bounding each choice also by its ambient maximum exponent. Each retained prefix extends by zeros within budget, so this takes at most the same exponential times polynomial work. Check the nested basis conditions by linear algebra. By the common refinement argument there is always at least one valid trial.

Encode the marked instance as in Section 2, with one generator vertex for each positive lifetime, incident to its primary code's parent code and selected position and labeled by prime, slot and lifetime. Store its entire $y_\nu$ as one ordered entry list per position on the corresponding incidences. Store the ambient lists, including any dual flags, by colors and labeled incidences. There is no need for a vertex per digit, slot or primary component. Lemma 4 recovers each primary code, and for a fixed marking every entry is equivariant. The graph therefore classifies marked instances exactly. If there is an auxiliary graph include it on the same vertices with distinguished incidence kinds. The graph size is polynomial in $s+m+R$ plus the auxiliary graph size after long labels are put into a joint dictionary. Minimize and recover generators as in Section 2. This proves Theorem 3. $\square$


## 6. Extension isomorphism without an external support restriction

Let $G$ be a group of order $n$ with abelian solvable radical $V$ and quotient $Q=\prod_{x\in D} T_x$ a product of nonabelian simple groups. Use the cohomology images of [indecomposable coefficients](../IndecomposableImages/README.md). Specifically, for each distinct active indecomposable type $U$ in $X=V_p$ define
$$
 I_U=\{g_*c:g\in\operatorname{Hom}_Q(X,U)\}\le H^2(Q,U)
$$
for the projected extension class $c$. Active means $Q$ acts nontrivially. Let $A_U$ be the set of active simple factors on $U$ and put
$$
 P=\prod_{p,U,T}|\{x\in A_U:T_x\simeq T\}|!,
 \qquad W_G=\sum_{p,U} \operatorname{wt}(I_U),
$$
where $T$ ranges over simple factor types and $\operatorname{wt}$ uses the logarithmic lifetime weight of Theorem 3.

**Corollary 5.** Isomorphism of such tables, with witnesses and full automorphism generators, is obtainable in time
$$
 n^{O(1)}\left(P(G)\,2^{O(W_G)}+P(G')\,2^{O(W_{G'})}\right).
$$
In particular polynomial time holds if $\log P+W_G=O(\log n)$ on the class. There is no condition on local reconstructibility, the number of external factors with nonzero restrictions, or the dimensions of their individual cohomology groups.

*Proof.* Mark factor identifications, ordered active supports and trivial coefficient histories as in [local tests for cohomology images, Section 3](../LocalExtensionImages/README.md). This costs $P n^{O(1)}$ trials. There are $O(\log n)$ positions and types. Use one extra distinguished fixed position. For each $U$ encode $I_U$ by its restriction to the active product at this distinguished position and its individual restrictions to all remaining factors at the corresponding positions. Put zero alphabets in the occupied active positions. This restriction map is injective by [the perfect complement lemma](../IndecomposableImages/README.md), so it preserves the weight.

Here is the choice of based coordinates for this application. For each marked comparison use shared representatives of the module types on their ordered active models, obtained by pairwise module isomorphism tests. Use the same additive cyclic coordinates for the cohomology on each such representative and each based factor model. Transport the subgroups by any chosen module identifications. Different identifications give exactly the same subgroup in the representative, because every coefficient automorphism preserves $I_U$ by postcomposition. Consequently the only remaining action on these data permutes codes and positions, preserving local lists and the module labels. Theorem 3 applies including the auxiliary graph of the marked quotient, support incidences, multiplicities and trivial coefficient histories. The auxiliary size is polynomial in $\log n$, and its quasipolynomial overhead is polynomial in $n$.

For clarity about the two input costs, fix the quotient, support and history marks arbitrarily on the source and run over the target choices. Use Theorem 3 at each comparison to find the marked graph and additive code coset. Unequal parameters can be rejected in advance since they are intrinsic. The recovered simultaneous image matches are sufficient by [the unit correction and lift construction](../IndecomposableImages/README.md). Lifting projected generators, adjoining the coefficient and crossed homomorphism kernel, and combining the winning cosets as there gives the full result. Self-comparisons supply both automorphism groups. $\square$

One useful sufficient condition for the weight bound is that the active types receive no nonzero maps from inequivalent primary summand types and that
$$
 \log_p|\operatorname{End}_Q(U)|\le C\log_p|U|
$$
for a fixed constant $C$. Indeed $I_U$ is an additive image of $m_U$ copies of that endomorphism ring, with $m_U$ the multiplicity, and its weight is at most its additive length. Summing costs at most $C\log_2|V|$. In particular this handles the entire simultaneous binary code family of [the nonsplit group realization, Theorem 3](../LocalExtensionImages/README.md). Those groups have distinct active types on single factors with no maps between them and bounded size of each indecomposable. Equivalently, their images are precisely the given binary codes in fixed lines, so $W_G$ is the total code dimension. Thus unrestricted simultaneous codes in that realization admit polynomial-time group table isomorphism even when neither the codes nor their duals have bounded-weight generating sets.
