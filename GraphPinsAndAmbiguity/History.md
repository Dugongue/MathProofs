# Short certificates for graph isomorphism via small permutation domains

Consider a vertex-colored structure on $n$ explicitly listed vertices, with an arbitrary table $A(x,y)$ of named colors on **ordered** pairs. Loops are allowed. Graphs are a special case. All logarithms below are binary. Polynomial costs refer to the full input length. The following gives the dependence of the [short-certificate argument](../IsomorphismAndArithmeticTests/Graphs.md) on the exponent in string isomorphism.

**Theorem.** Suppose string isomorphism on $N$ points under a permutation group given by generators takes deterministic time
$$
 2^{O((\log(N+2))^c)}
$$
times a polynomial in the description length, for a fixed positive integer $c$. For each fixed positive integer $a$, set
$$
 B_{a,c}(n)=1+n\,2^{-a(\log(n+1))^{1/c}} .
$$
For $c>1$ the following bounds hold uniformly over all pairs of structures as above.

* In polynomial time one can choose a list $P$ of source vertices, with $d=|P|\lceil\log(n+1)\rceil=O_{a,c}(B_{a,c}(n))$, and compute generators of $H=G_{(P)}$ for $G=\operatorname{Aut}(X)$. For every proposed image list in $Y$ one can compute the entire extension coset, possibly empty, in polynomial time.
* A polynomial-time verifier for comparison uses $d$ guessed bits. The accepting path count on positive inputs is exactly $[G:H]\le 2^d$. It is zero otherwise.
* Either decision uses at most $d+1$ adaptive smart Unique-SAT queries with at most one positive answer. The exact isomorphism count uses at most $2d+2$ smart queries. Either decision has a globally unambiguous alternating polynomial-time game with at most $d+2$ blocks.

For $c=1$ one can simply take $P$ empty by the next lemma. Constant-size inputs may always be handled directly.

**Two instantiations.** [Babai, Theorems 1.1.1 and 1.1.3 and Corollary 1.1.4](https://arxiv.org/pdf/1512.03547#page=5) gives the quasipolynomial dependence and explicitly isolates color multiplicity. The corrected algorithm as analyzed by [Helfgott, Bajpai and Dona, p. 38 and Appendix A](https://arxiv.org/pdf/1710.04574#page=38) permits $c=3$. Invoking the stronger string theorem stated in [Hajiaghayi and JafariRaviz, Theorem 1.3](https://arxiv.org/pdf/2611.01399#page=3) permits $c=2$. Indeed, for their degree parameter take $\max(2,N)$. The symmetric group on $N$ letters belongs to the indicated composition-factor class, and that class is subgroup closed. Their bound has constants independent of this parameter. The $c=2$ estimate rests on that preprint as an external theorem. The $c=3$ estimate is independent of it.

## A local use of string isomorphism

**Lemma.** Under the time hypothesis of the theorem, the full comparison coset of two colored tables of largest vertex color multiplicity $W$ takes time
$$
 2^{O((\log(W+2))^c)}
$$
times a polynomial in the input length.

**Proof.** Reject unequal color counts. Start with the coset $uK$ of all color-preserving bijections, with $K$ the product of symmetric groups on source color classes. Compose right to left. Process one ordered rectangle $C\times D$ of source colors at a time, including $C=D$. At each stage $uK$ consists of exactly the maps satisfying the preceding rectangles.

Write $\pi$ for restriction of the induced action of $K$ to $C\times D$. Compare the source entries with the target entries pulled back along $u$, under $\pi(K)$ on at most $W^2$ positions. The strings use jointly compressed symbols. A decision procedure suffices to find the entire string transporter. Prescribe images of points successively by adding distinct corresponding colors to the two strings, keeping the old colors as well. Try each image in turn. In self-comparison, find one map for each possible image fixing each preceding prefix. These maps generate by successive cancellation.

An empty answer ends the comparison. Otherwise write the answer as $\bar v L$ and lift $\bar v$ to $v\in K$. Replace $uK$ by $uv\,\pi^{-1}(L)$, taking the preimage **inside the current $K$**. Generate the preimage by lifts of the generators of $L$ and generators of $\ker\pi$. This equality follows by projecting a word in the lifts and canceling its projection. For lifting, work on the disjoint union of the vertices and rectangle positions under the simultaneous action. Prescribe every rectangle image by successive point stabilizers. The residual subgroup fixes all positions of the rectangle and gives the kernel. These operations, including reduction to polynomially many generators after each step, use the polynomial permutation-group algorithms of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). One can also reduce lists greedily by membership tests since each strict enlargement at least doubles group order. At most $n^2$ rectangles are processed. This proves the lemma.

This proof retains correlations between rectangles. The same argument applies to a string on a union of invariant domains of size at most $W$, even if the actions on the domains are coupled. For the general preimage operation see also [Hajiaghayi and JafariRaviz, Section 3.1](https://arxiv.org/pdf/2612.39483#page=7).

## Building the pin list

**First stage.** Fix integers $t,b\ge2$. Put $R_x(z)=(A(x,z),A(z,x))$. For each pair $x,x'$ whose rows differ at least $t$ times, retain the set of differing positions. If there are any sets remaining, some position hits at least a fraction $t/n$ of them, by averaging. Take a best position and discard the sets it hits until none remain. This uses $O(1+n\log(n+1)/t)$ positions by geometric decay from at most $n^2$ sets, and none for $t>n$. Call this ordered list $P_0$. Resolve ties by source order.

Give the pins distinct additional colors. Refine every vertex color by the histogram of two-sided colors to each current cell, retaining old colors. After $n$ rounds the partition is stable. In a cell $C$ all rows have pairwise distance less than $t$, because every pin is in a singleton cell. For each ordered rectangle $C\times D$ record the strict majority two-sided symbol, or record that none exists. Mark an unordered pair of distinct vertices exceptional if its symbol differs from the majority or there is none. Reversal exchanges the two entries of the symbol, so the mark is well-defined. Write $Z$ for the simple graph of marked pairs.

To bound degree, let $(p_i)$ be the symbol frequencies on $C\times D$, normalized to sum to one. For fixed $x\in C$, the row restricted to $D$ has those frequencies by stability. For fixed $z\in D$, the column restricted to $C$ has those same frequencies by stability and reversal. Therefore the expected number of disagreements on $D$ between $R_x$ and the row of a uniform $x'\in C$ is $|D|(1-\sum_i p_i^2)$. With a majority, at most $|D|(1-\max_i p_i)$ edges of $x$ to $D$ are marked. This is bounded by the expectation. Without a majority the expectation is at least $|D|/2$. Summing over $D$ proves
$$
 \deg_Z(x)<2t=:\Delta .
$$
Omitting loops from $Z$ only weakens the upper estimate.

Retain the majority table, the stable colors, all loops and the actual entries of the marked pairs. Give every other off-diagonal entry a fresh common default symbol. This encoding recovers the original table exactly. For a proposed pin assignment repeat refinement with matched pins, naming signatures jointly. Names created jointly do not change the source partition. Reject any mismatch of final cell counts or majority tables. Explicitly reject a target cell of row diameter at least $t$ or a target exception graph of degree at least $\Delta$. These last checks are safe because a genuine extension preserves all the tested quantities. An arbitrary proposed assignment need not come from a greedy selection in the target.

**Second stage.** In $Z$ set aside the union $U$ of components of size less than $b$. While a component of at least $b$ vertices remains, choose a center in one such component by source order. Remove the closed ball $D_i$ about that center in the current induced graph, at the first radius giving size at least $b$. Each preceding ball has fewer than $b$ vertices, so
$$
 b\le |D_i|\le b(1+\Delta).
$$
The list $P_1$ of centers has at most $n/b$ entries. In the target use the proposed center images in that order. Check availability, component size at least $b$, equality of the corresponding radii and ball sizes, and the stopping condition. An extension must carry each ball onto its counterpart by induction. The target does not make any tie-breaking choices.

Each component left outside $U$ has size less than $b$ and touches some removed set, since otherwise it belonged to $U$. Assign it to the first removed set that it touches. At most $\Delta|D_i|$ components can be assigned to $D_i$. Refine colors outside $U$ by the index $i$ of the set or assignment, and pin the centers by distinct extra colors. This gives maximum multiplicity at most
$$
 W=b(1+\Delta)(1+b\Delta).
$$
Every extension preserves the labels. Conversely the added pin colors force the desired images. Use the lemma on this part.

Within $U$, compare individual components by the lemma, including the retained colors. Match equal types and reject if any type count differs. Internal automorphisms and transpositions of equal-type components, using one comparison and its inverse, generate the whole source group on $U$ by taking the action on components and then its kernel. The two parts combine independently because all intervening modified entries are default. The same property permits arbitrary matching of equal types within $U$. This step avoids any multiplicity assumption on the number of small components. Pins in $P_0$ retain their prescribed colors, wherever they occur. In fact a vertex in a singleton cell is isolated in $Z$ by stability and reversal, so for $b\ge2$ the two pin lists are disjoint.

**Parameters.** For $c>1$ set $L=\lceil\log(n+1)\rceil$ and
$$
 b=t=2^{(a+2)\lceil L^{1/c}\rceil}.
$$
These integers use only integer root and bit-length operations. The lemma takes polynomial time since $\log(W+2)=O_{a,c}(L^{1/c})$. All other operations outside the lemma also take polynomial time. For $P=(P_0,P_1)$,
$$
 d\le O\left(L+\frac{nL^2}{2^{(a+2)\lceil L^{1/c}\rceil}}\right)
     =O_{a,c}(B_{a,c}(n)).
$$
Here $L^2=O_c(2^{2L^{1/c}})$, and $L=O_{a,c}(B_{a,c}(n))$ for $c>1$. The exponent of the verification polynomial may depend on the fixed $a,c$. This does not allow $a$ to grow with the input.

## Counting, queries and alternating games

Use identity pin images in a self-comparison to compute $H$. Guess the image list in $d$ bits, rejecting unused codes and noninjective assignments. Accept if an extension exists. For isomorphic structures the set of all maps is $fG$ for any one isomorphism $f$. Two maps agree on $P$ exactly when they belong to the same coset $f' H$. This proves the path count and $[G:H]\le n^{|P|}\le 2^d$.

**Smart queries.** A smart call to Unique-SAT asks a formula with zero or one satisfying assignments on the actual computation path. For every subgroup $H\le J\le G$ use a canonical table. In vertex order, for each vertex $x$ and possible image $y$, enter the least element of $J$ fixing earlier vertices and taking $x$ to $y$, with a blank if impossible. Compare permutations lexicographically by the full sequence of images. The table generates $J$ by successive cancellation. From any generating list one can recover the table in polynomial time by the permutation algorithms cited above. Least coset elements are found by choosing the least available next image through a point orbit and continuing with the corresponding point stabilizer.

Verify the table by regeneration from its entries, checking that the entries preserve $X$ and that their group contains $H$. Put
$$
 s(J)=\lfloor\log[J:H]\rfloor.
$$
This uses only orders and does not require normality. Every proper $J<G$ in range has $s(J)\le s(G)-1$ since $[G:J]\ge2$.

For each score from $d$ down to zero, ask for such a table together with an isomorphism $u$ which is least in $uJ$. Require fixed encodings including blanks and padding, and force each circuit wire by the gate equivalence. Thus satisfying assignments correspond bijectively to records. Stop on the first yes. If isomorphic, the first occupied score must have $J=G$, and the least comparison is unique. All earlier queries have no solutions. If nonisomorphic, all queries have no solutions. Either decision follows, including by reversing the final output. On success make $d+1$ further queries, one per binary digit of $[G:H]$, requiring the same uniquely determined record at the now known score and testing for a one in that digit. Multiply by $|H|$ for the count. On failure the count is zero.

**Alternation.** Permit a table alone or the previous record with a comparison. Add one to the score precisely in the latter case. The unique maximum record consists of the full table with the least comparison if one exists, and of the full table alone otherwise. To test any polynomial-time predicate of this maximum, have the first existential block supply a valid record satisfying the predicate. Thereafter require only validity and strictly higher score, alternating players. An invalid move loses immediately. Reaching the numerical cap $d+1$ wins immediately. Otherwise play continues. There are at most $d+2$ blocks including an eventual failed move, since a valid record at the cap ends play.

From any continuation below the actual maximum, the maximum is a winning move and every lower valid move loses to it. At the maximum there is no winning continuation. This gives uniqueness also after arbitrary earlier valid moves. The same reasoning handles the initial predicate and gives the desired decision. At an internal binary prefix of any block the winning whole records form a subset of the winning records of that block, so at most one bit can lead to victory. This proves global unambiguity and the theorem.

## Filtering both ends with no extra guessed bits

The following refinement applies to **any** polynomial-time procedure supplying generators of subgroups $K_X\le G$ and $K_Y\le G'=\operatorname{Aut}(Y)$. They need not be invariant under relabeling. Enlarge $K_X$ by adjoining the generators of $H$ above, and use the enlarged subgroup throughout. If desired, also enlarge $K_Y$ by the corresponding subgroup computed on $Y$. Write $\mathcal I=\operatorname{Iso}(X,Y)$.

**Proposition.** There is a verifier using the same $d$ bits whose positive path count is at most the smaller of the following two quantities.

1. The number of double cosets $|K_Y\backslash\mathcal I/K_X|$, in particular at most $\min([G:K_X],[G':K_Y])$.
2. The sum
$$
 \sum_{\substack{K_X\le J\le G,\ K_Y\le L\le G'\\
                  \exists u\in\mathcal I,\ uJu^{-1}=L}}
 [N_G(J):J].
$$
Here $N_G(J)$ consists of the elements of $G$ conjugating $J$ to itself. Neither bound needs to be computed by the verifier.

**Proof.** For the guessed pin images, reject an empty extension coset and otherwise compute its lexicographically least element $f$. Form
$$
 J_f=\langle K_X,f^{-1}K_Y f\rangle,\qquad L_f=fJ_f f^{-1}.
$$
Accept precisely if $f$ is the least element of $fJ_f$. This is a single ordinary coset test on generators. The least element of $\mathcal I$ is least in its pin fiber and in its enlarged coset, so a positive input always has a path. Each map determines its pin images and thus can account for at most one path.

If $f'=bfa$ with $b\in K_Y$ and $a\in K_X$, then
$$
 J_{f'}=a^{-1}J_fa=J_f,\qquad f'\in fJ_f.
$$
Consequently the least-element test accepts at most one representative per double coset. It need not accept one in every double coset.

For the second bound, group accepted maps by $(J_f,L_f)=(J,L)$. Given one such map $f$, every other one $f'$ in that group satisfies $f^{-1}f'\in N_G(J)$. Among all maps in $fN_G(J)$ the test for this pair can accept at most one per coset of $J$, proving the bound.

**Consequences.** If the numbers of overgroups on the two sides are at most $u$ and $v$, and the displayed normalizer indices are at most $r$, ambiguity is at most $uvr$. Thus polynomial bounds give polynomial ambiguity, and quasipolynomial bounds give quasipolynomial ambiguity. The verifier works on arbitrary inputs. The ambiguity guarantee uses the stated hypotheses on positives. For a language restricted to a polynomial-time recognizable domain one may first reject inputs outside that domain.

For example, suppose on positive inputs $K_X$ is maximal proper in $G$ and $|K_Y|\ge |K_X|$. Every $J_f=G$ gives at most one accepted map in total. A proper $J_f$ forces $J_f=K_X=f^{-1}K_Y f$, so these maps contribute at most $[N_G(K_X):K_X]$ more. If $K_X$ is nonnormal, maximality makes it self-normalizing, giving at most **two** paths. Strict inequality of orders leaves at most **one**. For the bare pointwise pin stabilizer, maximality already implies index at most $n$ by considering any moved pin. The two-sided test also allows larger computed subgroups, including setwise stabilizers whenever generators are available in polynomial time.

**Counting overgroups alone suffices.** For $n\ge2$ put $w=\min(u,v)$. For any pair $(J,L)$ in the sum, conjugation identifies $Q=N_G(J)/J$ with $N_{G'}(L)/L$. Hence $Q$ has at most $w$ subgroups by the subgroup correspondence on both sides. Each element of $Q$ lifts to a permutation on $n$ vertices. Every prime power dividing its order must therefore divide some cycle length of the lift and is at most $n$. If the element order has $k$ distinct prime divisors, its cyclic subgroup has at least $2^k$ subgroups, obtained by taking products of any subset of its Sylow subgroups. Hence $k\le\lfloor\log w\rfloor$ and the order is at most $n^{\lfloor\log w\rfloor}$. Covering $Q$ by all its cyclic subgroups gives
$$
 |Q|\le w n^{\lfloor\log w\rfloor},\qquad
 \#\text{accepting paths}\le uvw n^{\lfloor\log w\rfloor}.
$$
In particular **quasipolynomially many overgroups on each side give quasipolynomial ambiguity**, regardless of the subgroup indices. Polynomially many on each side and constantly many on one side give polynomial ambiguity.

More generally, suppose the interval of overgroups on one side has no collection ordered by inclusion like all subsets of an $(r+1)$-element set. The same Sylow products would give such a collection for $k\ge r+1$, lifted through the normalizer quotient. Thus the exponent $\lfloor\log w\rfloor$ can be replaced by $\min(r,\lfloor\log w\rfloor)$. This also gives polynomial ambiguity for polynomially many overgroups on both sides and fixed $r$.

**A separation of the counting bounds.** Take $X=Y=J(2m,2)$, the graph of two-element subsets of $[2m]$ joined when they meet in one element. For large $m$ its full group is $S_{2m}$ on the underlying symbols. Indeed pairwise intersecting edge families of size greater than three must have a common endpoint, so the maximum cliques are the stars. They can be recovered as the intersections of the closed neighborhoods of three edges through a common endpoint by trying all triangles and retaining the intersections of size $2m-1$. Every graph vertex is determined by its two incident stars. Thus one may order the symbols deterministically. The row distances for adjacent and disjoint pairs are $4m-4$ and $8m-16$, respectively, by counting common neighbors. For $c>1$ the threshold $t$ in the construction is $o(m)$. The first pins therefore distinguish all rows and $H=1$.

On the two sides choose stabilizers of two different perfect matchings on the symbols. They are generated by within-pair swaps and permutations of pairs. Each is maximal nonnormal. Adjoining any permutation outside one of them produces a transposition across two pairs by conjugation, hence all transpositions. Different matchings give different subgroups, as their within-pair transpositions differ.

Double cosets are indexed by partitions of $m$. Indeed the superposition of the transported first matching and the second matching consists of alternating even cycles, with common edges counted as doubled edges. The multiset of half-lengths classifies the superpositions up to color-preserving relabeling, and every partition occurs. This gives at least $2^{\lfloor\sqrt m\rfloor-1}$ double cosets by choosing any subset of $2,\ldots,\lfloor\sqrt m\rfloor$ and filling out the sum with ones. Yet the filter accepts exactly twice. The identity is globally least and generates the full join. The least map taking the first matching to the second passes the proper-join test. Maximality excludes all further acceptances. This separates the counting estimates even on a graph family with a direct polynomial-time comparison algorithm.

## Scope and precedents

**Input length.** For a pair of ordinary adjacency matrices of input length $M=\Theta(n^2)$, the guessed bits are
$$
 o\!\left(\frac{\sqrt M}{(\log M)^j}\right)
$$
for every fixed $j\ge0$, already with $c=3$. This answers the adjacency-matrix version of [Salamon's 2014 question on square-root nondeterminism and Grochow's discussion of the residual computation](https://cstheory.stackexchange.com/questions/21930/can-graph-isomorphism-be-decided-with-square-root-bounded-nondeterminism). For an edge list of length much less than $n^2$, the theorem still bounds guesses in terms of vertices. The same square-root conversion in terms of bits does not follow. The distinct [polylogarithmic nondeterminism question](https://mathoverflow.net/questions/253518/is-the-graph-isomorphism-problem-in-%CE%B2p-class) remains beyond this estimate. A quasipolynomial bound on accepting paths would itself impose no polylogarithmic limit on the total guesses.

**Individualization and degree.** [Babai and Luks, Sections 4.4 and 5](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf#page=10) give two close precedents. Their Proposition 4.4 presents Zemlyachenko's reduction to small color valence, a separate bound relative to each cell. Their Theorem 5.1 already uses individualization and edge refinement to reach multiplicity $O(n^{2/3})$ for connected graphs of degree $O(n^{2/3})$ in its stated range. The argument above needs a bound on total exceptional degree, a tunable multiplicity limit small enough for polynomial-time extension, and a way to handle arbitrarily many small components. These features are proved explicitly above. Merely inserting multiplicity $O(n^{2/3})$ into the quasipolynomial string bound would leave a superpolynomial upper estimate.

**Groups and ambiguity.** The double-coset formulation of isomorphism has a long history, including [Hoffmann, Section 3.1](https://doi.org/10.1016/0022-0000%2882%2990015-0). The filter above uses ordinary subgroup generation and ordinary coset minimization. It does not require an algorithm to minimize over a double coset. The qualitative smart reduction and globally unambiguous alternation are classical, see [Crasmaru, Glaßer, Regan and Sengupta, Theorem 2 and Corollary 3](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf#page=9). The quantitative argument counts levels above a computed subgroup.

**Recent bounds.** The general graph running times stated by [Chen and Li](https://arxiv.org/pdf/2612.35979#page=1) and [Hajiaghayi and JafariRaviz](https://arxiv.org/pdf/2612.39483#page=1) are below the quadratic-logarithmic exponent. The graph statements alone do not supply that speed for strings under the arbitrary projected groups in the lemma. The theorem here uses no such extrapolation. Its unrestricted bit estimate still allows more than quasipolynomially many accepting paths. The stronger ambiguity estimates require the subgroup hypotheses above. These comparisons establish the scope of the arguments without claiming priority.
