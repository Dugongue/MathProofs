# Three coordinates suffice for projective rank hardness

With two nonzero coordinates per vector, even arbitrary complex amplitudes give exactly fractional coloring. With exactly three, one fixed real orthogonal matrix of order four already gives the full $\Pi^0_2$ hardness of equality at any fixed rational complementary Lovász number above two. The same graphs work with a finite alphabet of Gaussian rationals.

The proof changes the multiplication checks in a construction of Fu, Qin, Xu and Yao. All multiplication squares now have an identity on the same side. A common change of coordinates then makes the honest strategies sparse. A final rotation across three color copies makes every support the same size. To justify the change we give a dimension-independent error estimate recovering one tuple of unitaries from all the modified checks together.

## 1. The threshold

For a nonempty finite simple graph $G$, assign $r$ orthonormal vectors in dimension $D$ to each vertex. Across an edge the two families must be mutually orthogonal. Write $\xi_f(G)$ for the infimum of $D/r$ and $\xi_{\le s}(G)$ for the infimum with at most $s$ nonzero coordinates per vector. The ambient basis is common to all vertices. We allow complex entries. An alphabet restriction requires every entry to belong to the specified set.

**Theorem 1.** For every $G$,

$$
\xi_{\le 2}(G)=\chi_f(G)
$$

with attainment, where $\chi_f$ is fractional chromatic number. For the next support size consider the alphabets

$$
\begin{aligned}
S&=\{0,\pm1,\pm1/\sqrt2,\pm1/2\},\\
T&=\{0,\pm1,\pm1/2\}\cup
\{(\pm1\pm i)/2\},
\end{aligned}
$$

with independent signs. Fix a rational $q>2$. For every enumerable $A$ and $\Pi^0_2$ set $B$ with $A\subseteq B\subseteq\mathbb N$ there is an effective sequence $G_n$ such that

$$
\vartheta(\overline{G_n})=q,\qquad
\alpha(\overline{G_n})=\lfloor q\rfloor .
$$

The following table holds **simultaneously** for unrestricted projective rank, a support bound of three, and **exactly three** nonzero coordinates with either alphabet.

| Property of $G_n$ | Exactly when |
| --- | --- |
| There is a representation with $D/r=q$ | $n\in A$ |
| The infimum of $D/r$ is $q$ | $n\in B$ |

Even for the alphabet witnesses at each vertex, the coordinates can be partitioned into blocks of four, each using a subset of an orthonormal basis obeying the same alphabet and support restrictions. The partition may depend on the vertex. In the real version every block can be a signed row and column permutation of the single matrix (4) in §6. Every vector has squared magnitudes $1/2,1/4,1/4$. In the Gaussian rational version the irrational entries of the block template are replaced by Gaussian rationals, up to the signs and phases specified below.

In particular equality is $\Pi^0_2$-complete, even on the given promise with no attainment at $q$. Here $\Pi^0_2$ means a universal followed by an existential number quantifier applied to a decidable predicate. Take $A$ empty and $B$ the totality predicate for hardness. In the other direction test at every precision $1/k$ for the existence of dimensions with a representation of ratio less than $q+1/k$. Fixed dimensions give a real closed field question. The Lovász lower bound follows by using the rank-$r$ projections divided by $\sqrt r$ as vectors with handle $I/\sqrt D$ in the real trace inner product. The same lower bound and a single existential search give enumerable-completeness of attainment on the promise that the infimum is $q$, by taking $B=\mathbb N$.

**Proof for two coordinates.** Choose a uniformly random axis $j$. A vector supported at $j$ alone is selected. For every coordinate pair $\{j,k\}$ use a common fair random choice of one of two opposite half-open semicircles. Select a vector supported on the pair if the phase of its coordinate ratio, in a fixed order, belongs to that semicircle. Ignore all other vectors. Orthogonal vectors cannot both be selected. If their supports meet only at $j$ they cannot be orthogonal, and if both supports are the same pair their coordinate ratios have opposite phases by orthogonality. Each vector is selected with probability $1/D$. Thus the selected vertices form an independent set and each vertex is selected with probability $r/D$. This gives a fractional coloring of cost $D/r$. Conversely clear denominators in an optimal rational fractional coloring and use the coordinate vectors indexed by occurrences of independent sets, thinning to equal sizes. To require exactly two entries, replace each axis by a pair of axes and each selected axis by both columns of a normalized two-by-two Hadamard matrix on its pair. The ratio is unchanged. This proves the first assertion.

## 2. The input from unitary matrix tests

We use [Fu, Qin, Xu and Yao, *MIP⁎ = RE and MIP⁎₀ = Π⁰₂ without recursive compression*, arXiv:2612.47651v1](https://arxiv.org/abs/2612.47651) at the level of their matrix tests. We specify the input so the modification of their game is explicit.

Take a finite list of unitary symbols, with inverses interpreted as adjoints. The tests are word equalities and predicates $F$ on bits read from words $W_1,\ldots,W_k$. With normalized matrix trace $\tau$ and $\|M\|_2^2=\tau(M^*M)$, define the errors as $\|U-V\|_2^2$ for an equality and

$$
\sum_{\beta:F(\beta)=0}
\left\|\prod_{j=1}^k
  \frac{I+(-1)^{\beta_j}W_j}{2}\right\|_2^2
\tag{1}
$$

for a predicate, multiplying in the indicated order.

The following consequences of the preprint will be used for each fixed program. There are two effective finite test lists, one for halting on empty input, the other for totality.

* On an affirmative instance there are finite real signed permutation matrices satisfying all word equalities exactly, with every queried word diagonal with entries $\pm1$. The predicate errors are zero for the halting list and tend to zero along a sequence for the totality list.
* If along any sequence of finite-dimensional unitary assignments all errors tend to zero, the corresponding predicate on the program holds.

Here and below a queried word means one used for a bit in (1). To see these consequences, take all positive-weight tests of [Definition 8.13, equations (177)–(184)](https://arxiv.org/pdf/2612.47651v1#page=74), for the halting and prefix constructions of §§9.1–9.4. In particular the address operators in (172) are included among the symbols. For completeness use Corollary 5.24 and Theorem 8.14(i) as in the proof of Theorem 8.18. In [Appendix A.6, equations (233)–(235)](https://arxiv.org/pdf/2612.47651v1#page=93) choose the orthonormal basis $(\delta_v-\delta_{-v})/\sqrt2$ of odd functions, with one representative of each nonzero pair. Linear substitutions act by signed permutations and the remaining sampling maps permute copies. Equation (190) gives diagonality of all queried words. The honest tables have exact structural relations. In the totality case the extra prefix test has failure tending to zero by [§9.4](https://arxiv.org/pdf/2612.47651v1#page=83). For a fixed instance every test in the support has fixed positive weight.

Conversely vanishing errors give the hypotheses of Theorem 8.14(ii). Its conclusion and Corollary 5.24 give tables with vanishing average failure, just as in [the soundness proof of Theorem 8.18](https://arxiv.org/pdf/2612.47651v1#page=80) after obtaining the unitary models. Sections 9.3–9.4 then give halting or certified prefixes of unbounded length respectively. Thus we do not need to assume soundness of a changed game as an external result.

## 3. Checks with one fixed side

We describe synchronous projection equations. Each question has a partition of identity into answer projections. Certain pairs of answers are forbidden, meaning zero product of their projections. A single-answer prohibition can be imposed against all answers to another question. For a matrix assignment with exact partitions the loss of a check is the sum of $\tau(PQ)$ on its forbidden pairs, or the trace of its forbidden answers for a single-question check. This is nonnegative since $\tau(PQ)=\|PQ\|_2^2$ for projections.

A reflection is a self-adjoint unitary. Use one binary sign question for each named reflection, which is the difference of the two projections. A context is a joint question reporting signs for a list of reflections. Its marginal signs must match the individual questions. The joint answer projections give commuting reflections. The following magic square is the one used in [Fu et al., §7.2](https://arxiv.org/pdf/2612.47651v1#page=61).

$$
\begin{array}{ccc|c}
a&b&e&+\\
c&d&f&+\\
g&h&i&+\\ \hline
+&+&-&
\end{array}
$$

Use row and column contexts with just the answers of the specified parity. Each square uses fresh auxiliary entries $e,f,g,h,i$. The exact conditions on the first four entries are that $a,d$ anticommute, $b,c$ anticommute, and all other distinct pairs commute. Indeed $e=ab,f=cd,g=ac,h=bd$ and $gh=-ef$ give $cb=-bc$. The commutation of $ab$ and $cd$ then gives $ad=-da$. Conversely the displayed formulas with $i=gh$ complete the square.

Write $X,Z$ for the coordinate swap and the diagonal $(1,-1)$ on two coordinates. First impose a square

$$
(a,b,c,d)=(X_1,X_2,Z_2,Z_1).
$$

In the intended model these act on two binary coordinates indexed by $(u,v)$ in that order, followed by a data space. Write $X_1$ also for the horizontal encoding of the identity. For each symbol $s$, including named inverses and intermediate products, introduce $H_s$ and impose a square

$$
(H_s,X_2,Z_2,Z_1).
$$

Its intended action from $(0,v)$ to $(1,v)$ is $U_s$ on the data and in reverse $U_s^*$. Denote this reflection by $H(U_s)$.

For each symbol $s$ introduce **one** further reflection $B_s$. In every use it belongs to a square

$$
(A,Z_2,B_s,Z_1),
\tag{2}
$$

with $A$ fresh. The intended actions of $A,B_s$ are horizontal and vertical, with forward maps shown below and reverse maps their adjoints.

$$
\begin{array}{ccc}
(0,1)&\xrightarrow{\ H_1'\ }&(1,1)\\
\uparrow I &&\uparrow V_s\\
(0,0)&\xrightarrow{\ H_0'\ }&(1,0)
\end{array}
$$

Impose the following comparisons.

* On the second row, whenever $Z_1$ reports $+1$, the answer for $B_s$ must equal the individual $X_2$ answer. This fixes the left side.
* On the first row, when $Z_2$ indicates $v$, the answer for $A$ must equal the specified individual horizontal answer for that side $H_v'$.

Use one square (2) for each $s$ with bottom and top specified by $X_1,H_s$. Then for a required product $U_sU_t=U_w$ use (2) again with bottom and top specified by $H_t,H_w$. Commutation of $A$ and $B_s$ gives

$$
V_s H_0'=H_1'.
\tag{3}
$$

The first square identifies the right side with $U_s$. The product squares reuse that very same $B_s$. In particular no copy of a vertical data unitary is needed on the left.

Use $H_{1}=X_1$ for the empty word, with $1$ denoting the identity symbol. Use products for the formal inverse checks $U_sU_{s^{-1}}=I$ and for successive prefixes of each requested word. For a word equality compare the corresponding horizontal answers. For a predicate use a context with $X_1$ and the horizontal answers of the queried words. If the signs are $x,h_1,\ldots,h_k$, require $F(\beta)=1$ where $(-1)^{\beta_j}=xh_j$. Each individual sign, including the calibrating signs, is shared across all contexts in which it occurs. Equal-question answers must agree. No other constraints are imposed.

## 4. Dimension-independent recovery

**Lemma 2.** Suppose all the checks of §3 have loss at most $\epsilon$ in a finite matrix assignment with exact partitions and normalized trace. Then there is one tuple of unitaries satisfying each test of §2 with error at most $C\epsilon$. The constant depends only on the maximal word length and predicate arity, independently of dimension and of the number of checks.

**Proof.** Write $\simeq$ for an error of $O(\sqrt\epsilon)$ in normalized Hilbert–Schmidt norm. For bounded products of contractions, errors add by telescoping. Passing to any one of four equal diagonal or off-diagonal blocks with its own normalized norm costs at most a factor two.

**Square equations.** Two tested signs of disagreement probability $p$ differ by $2\sqrt p$ in norm, by expanding their squared difference under the trace. Consequently the marginal sign of a context can be replaced by its named individual sign up to $\simeq$. The row and column product identities and commutations hold up to $\simeq$. The derivation of the two anticommutations in §3 uses only a bounded number of products and cancellations by reflections, so both hold up to $\simeq$ as well.

**Calibration.** We include the rounding argument, following the two-qubit identification in [Fu et al., Appendix B.1](https://arxiv.org/pdf/2612.47651v1#page=94). Tensor everything with $I_4$ so the dimension is $4d$, leaving losses unchanged. Replace $Z_1,Z_2$ by their commuting marginal signs in the calibration square's second row. Let $P_{uv}$ be their joint projections, with bits indicating negative signs. The approximate relations imply

$$
X_1^u X_2^v P_{00} X_2^v X_1^u \simeq P_{uv}.
$$

For projections $P,Q$ the absolute difference of normalized ranks is at most $\|P-Q\|_2^2$, by the bound $\tau(PQ)\le\min(\tau(P),\tau(Q))$. Thus $\tau(P_{00})=1/4+O(\epsilon)$. Add or remove dimensions to obtain a rank-$d$ projection $P\simeq P_{00}$. From four copies of its range form the square map $W$ with columns of blocks $X_1^uX_2^v|_{\operatorname{ran}P}$. Then $WW^*\simeq I$ by the previous display. A singular value decomposition gives a unitary $L\simeq W$ since $|t-1|\le|t^2-1|$ for $t\ge0$.

The map $W$ intertwines the standard binary flips with the given $X_j$ up to $\simeq$ by approximate commutation of the flips. It intertwines the standard diagonal signs with the $Z_j$ up to $\simeq$ by the approximate anticommutations and $Z_jP\simeq P$. Replacing $W$ by $L$ gives the same conclusions. In this one coordinate system replace the four calibration operators by the exact standard ones.

**Extracting the horizontal symbols.** The square for $H_s$ says it approximately anticommutes with $Z_1$ and commutes with $Z_2,X_2$. Project it onto the corresponding exact symmetry space by successively applying

$$
M\longmapsto (M+\sigma RMR)/2,\qquad
(R,\sigma)=(Z_1,-1),(Z_2,1),(X_2,1).
$$

These maps commute since the conjugations commute. They preserve self-adjointness and the operator norm bound one, with combined change $\simeq0$. The resulting matrix is off-diagonal in $u$, diagonal in $v$, with identical forward blocks $Y_s$ for the two $v$ values. Its square is $\simeq I$, so $Y_s^*Y_s\simeq I$. Round $Y_s$ by singular values to a unitary $U_s$ with $H_s\simeq H(U_s)$. This choice is made once per symbol.

**Shared vertical edges.** The square (2) makes $B_s$ approximately commute with $Z_1$ and anticommute with $Z_2$. The same projection and polar rounding, here using just two conjugations, give one vertical reflection with unitaries $V_{s,0},V_{s,1}$, independent of the occurrence of $s$. Similarly each fresh $A$ gives two horizontal unitaries $H_0',H_1'$ by the reverse choice of commutation signs.

For a conditional comparison, let $M$ be the sign in the row context, $Q$ the context projection onto the specified control bit, and $N$ the individual sign being compared. Since $M,Q$ commute, the loss is exactly

$$
\frac14\|(M-N)Q\|_2^2 .
$$

Indeed split $Q$ by the two values of $M$ and use the opposite sign projections of $N$. All three factors can therefore be replaced by their rounded versions with $\simeq0$ error in the product. The second-row check gives $V_{s,0}\simeq I$ and the first-row checks identify $H_v'$ up to $\simeq$ with the specified data unitaries. The approximate commutation $B_s A\simeq A B_s$ on the block from $(0,0)$ to $(1,1)$ gives

$$
V_{s,1}H_0'\simeq H_1' V_{s,0}\simeq H_1'.
$$

With the identifying square this yields $V_{s,1}\simeq U_s$. Substituting the same $V_{s,1}$ into every product square gives $U_sU_t\simeq U_w$. In particular the extracted inverse symbols are close to the actual adjoints. Induction on prefixes now identifies every word symbol with its word evaluated in the **common** generating tuple, with a factor depending only on length. Comparing individual horizontal signs gives the desired word equality estimates.

**Predicates.** Let $M_0,M_1,\ldots,M_k$ be the commuting signs in the predicate context. With $W_j$ the actual evaluated words, the decoded signs satisfy

$$
M_0M_j\simeq X_1 H(W_j).
$$

The right side is block diagonal, with $W_j$ on the $u=0$ side and $W_j^*$ on the other. For each forbidden answer $\beta$, the joint projection

$$
\prod_j \frac{I+(-1)^{\beta_j}M_0M_j}{2}
$$

has squared norm at most $\epsilon$. Substitute the block-diagonal operators by telescoping the product, then restrict to $(0,0)$. This bounds the corresponding summand of (1) by $O(\epsilon)$. Summing uses at most $2^k$ terms. This finishes the proof. The estimate uses maximum check loss, with no assertion of a uniform comparison with average loss over arbitrarily many checks.

## 5. One change of coordinates

**Lemma 3.** For the affirmative matrix models in §2 there are exact partitions for all questions of §3. All checks except the predicate evaluations have zero loss, and the predicate losses are the errors (1). After a common orthogonal change of coordinates every question separately is measured in an orthonormal basis with entries in $S$ and at most three nonzero entries per vector. The same statement holds with $T$ after a further common unitary change and individual column phases. For either choice the full basis splits over disjoint coordinate blocks of size four.

**Proof.** Start with the two binary coordinates and the data basis of §2. Use the prescribed signed permutation matrices, exact word products, $H_s=H(U_s)$ and vertical $B_s$ with left side $I$ and right side $U_s$. In (2) use the specified horizontal maps for $A$. Relation (3) makes $A$ and $B_s$ commute, by checking the four blocks, using the adjoints for reversed paths. All magic squares can therefore be completed by the product formulas of §3. Every entry is a signed permutation. For each predicate the words $W_j$ are diagonal signs, so $H(W_j)=X_1\otimes W_j$ with the unchanged second coordinate suppressed. They commute with $X_1$ and each other. Their decoded signs act by the queried data signs, giving (1) exactly. Use the joint spectral measurements for every context.

Here is the common change of coordinates. For each data basis label $z$ apply

$$
\frac1{\sqrt2}
\begin{pmatrix}1&1\\1&-1\end{pmatrix}
$$

to the two axes $(0,0,z),(0,1,z)$ and leave every axis with $u=1$ unchanged. Call the first set of axes left and the second right.

To check the effect on all questions, first consider (2). The underlying permutations of $A,B_s$ are commuting involutions flipping the respective bits. Their orbits have exactly four axes, one for each bit pair. The two left axes have **the same data label** because $V_{s,0}=I$. Hence the common change acts within each orbit. Every other reflection of this square preserves these orbits, being a product of the two flips and diagonal signs. The same argument works for the horizontal encoding square using $H_s,X_2$, and for calibration using $X_1,X_2$. In bit contexts the words are diagonal signs on the data, so one can use the four axes of each data label. This covers individual questions as well, by using any square containing that reflection. Deterministic answers can use the coordinate basis.

Within each such four-axis block, the commuting reflections of the question have underlying permutations in the group of translations of the two bits. Subdivide into their coordinate orbits. On each orbit a joint eigenvector is determined by one coordinate, since the signed permutations are transitive there. The real joint spectral theorem therefore supplies a basis of vectors of equal absolute entries on their respective orbits and zero elsewhere. Orbit sizes are $1,2,4$. Degeneracies between different orbits require no mixing.

* A four-axis vector has entries $\pm1/2$. Its two left entries combine to one nonzero entry $\pm1/\sqrt2$, leaving both right entries unchanged.
* A pair with one axis on each side becomes two left entries $\pm1/2$ and one right entry $\pm1/\sqrt2$. A left pair alone becomes a singleton. A right pair is unchanged.
* A singleton stays single or becomes a left pair.

This proves the $S$ assertion. For $T$, multiply every left axis by $\zeta=(1+i)/\sqrt2$. In the first case this already gives Gaussian rational entries. In the mixed pair case additionally multiply the column by $\bar\zeta$. For singletons or pairs on one side choose a column phase making the nonzero entries real units for singletons and signed multiples of $(1+i)/2$ for pairs. Only the row operation acts on the spaces, and it is common to all questions. Individual column phases leave every answer projection unchanged. This proves the lemma.

## 6. Passage to graphs

We give details of the transfer to explain why the simultaneous support bound survives. We use the graph constructions of [Projective rank with four coordinates per vector, §§4–6](../Clockless/Rank.md), with the two games replaced by the projection equations of §3.

Call a tracial solution matrix approximable when the generator moments are limits of normalized matrix moments. As in [the three models in §3 of that proof](../Clockless/Rank.md), this is equivalent to having matrix partitions with every forbidden overlap tending to zero. To obtain a tracial solution pass to subsequential word moments. In the other direction round each approximate partition in the complement of the preceding choices and use the final complement for the last answer. Approximate idempotence and orthogonality make each normalized Hilbert–Schmidt change tend to zero. Since each game is a fixed finite list of checks, every check loss then tends to zero. Lemma 2 and §2 give the required negative cases. Lemma 3 gives finite solutions on halting and matrix approximations on totality, with an exact basis of the specified type at each question. We may use the real witnesses first and track their common left and right axes.

**The predicates.** For the totality list use the fixed point from [§4 of the earlier proof](../Clockless/Rank.md). More explicitly, take a program $e$ total exactly when $n\in B$. Form a self-referential index $a$ whose program on $j$ halts if either the search for nonexistence of an unrestricted tracial solution to its own totality equations succeeds, or $e(j)$ halts and the finite-solution search has not succeeded within its first $j$ steps. Both searches are effective. Finite solutions use real closed fields in successive dimensions. Absence of a trace uses failure of a finite positive tracial moment test, by compactness and trace completion as in [Limits, §4](../UniversalSampling/Limits.md). The parameter recursion theorem gives $a$ uniformly. The first search cannot succeed, since totality would give a matrix-approximable solution. The second cannot succeed either, since a finite solution implies totality whereas success would preclude halting on all sufficiently large inputs. The program is therefore total precisely on $B$.

Pair this game with the halting list for a machine halting exactly on $A$. Ask a pair of questions and require the two answers to choose the same game and pass its rule. The sum of answer projections for the first choice is a common projection across questions, since each sum annihilates the complement of every other. It commutes with all answers. In any nonzero choice corner, fixing the unused question gives a solution of the chosen game. Matrix approximability survives passage to such corners, by rounding the unit and compressing in the approximants, since the relative dimension tends to a positive trace. Conversely one may choose either game throughout. Hence the finite, matrix-approximable and unrestricted tracial predicates are respectively $A,B,\mathbb N$. The special witnesses choose a single branch and keep the bases of Lemma 3.

**Three colors.** Use the separation of interior and endpoint answer labels in [§5 of the earlier proof](../Clockless/Rank.md) before applying [Harris, Theorems 4.5–4.6](https://arxiv.org/pdf/2305.18116#page=15). Each original answer gets an interior label. For each answer introduce a binary question with endpoint labels checking whether that answer was given. An original prohibition becomes a conflict of an interior answer with the yes indicator of the other answer. Force unused labels to zero. The indicator questions use the very same projections and their complements. On distinct questions all conflicts between labels of the same kind now involve a zero projection. In the forward coloring formulas of Harris, every array combining different questions therefore either has one of the two projections zero, or is replaced by a direct edge between the two designated vertices. In the latter case the only possible overlap is the original forbidden overlap.

It follows that each vertex of the resulting graph $H$ has an exact three-color partition using subsets of a single question basis, with same-color edge overlaps tending to zero on $B$ and identically zero on $A$. The converse homomorphism recovers a game solution in a nonzero unital subalgebra generated within the algebra of the coloring. The relevant unit and generators are polynomials in the coloring projections, so the same corner argument applies. Thus $H$ has the stated three predicates for quantum three-colorings.

**The rational threshold.** Take the graph $G_n=G(H)$ from [Radius, §4](../UnlabelledSampling/Radius.md). We recall the construction. Write $q=N/m$ with $m\ge2$ and $N\ge2m+2$ by scaling. Start with the disjointness graph on $m$-subsets of $[N]$. Let $X$ have the color triangles of $H$ and corresponding colors adjacent across edges of $H$. For each triple $J\subset[N]$ add a separate collection

$$
U_{v,P},\ W_{v,Q},\qquad v\in V(X),\quad
P,Q\subset[N]\setminus J,\quad |P|=m-1,\quad |Q|=m-2 .
$$

Join each to the original sets disjoint from $J\cup P$ or $J\cup Q$ respectively. Within the collection join $U_{v,P}$ to $W_{v,Q}$ for disjoint $P,Q$, and $U_{v,P}$ to $U_{w,P'}$ for disjoint $P,P'$ when $vw$ is an edge of $X$. These are all additions.

By the vector lemma and projection transfer in that reference the unrestricted coloring gives the two graph invariants of Theorem 1. In each of the three models, projections on $G_n$ of traces at least $1/q$ with edge products zero recover a coloring of $H$. Thus an ordinary finite representation at ratio $q$ implies $n\in A$, and even a sequence with ratio tending to $q$ implies $n\in B$ by taking limiting normalized word moments.

For the forward realization take $N$ coordinate spaces of size $d$, the dimension of the color partitions. Each original set selects its corresponding spaces. For $v=(x,c)$ use the direct sum of the three cyclic shifts of the color-$c$ projection at $x$ in the three spaces of $J$. This has rank $d$. For $U$ add the spaces of $P$. For $W$ take the complement of the direct sum within $J$ and add the spaces of $Q$. All ranks are $md$ in dimension $D=Nd$. Edge overlaps vanish except possibly those inherited from the same-color tests, and those tend to zero. The only operations on bases were direct sums, choice of subsets and taking complementary subsets. Use the same left and right labels in every coordinate copy. Full and empty spaces may use any basis.

**Making every support exactly three.** At this point some columns in Lemma 3 still have just one or two entries. The cyclic shifts supply precisely the multiplicities that let us eliminate those columns. We work with whole bases for each vertex, tracking both the selected and unselected columns.

Before the change of coordinates in Lemma 3 the underlying permutations in each question act on each four-axis block by a subgroup of the translation group of the two bits. The subgroup is fixed throughout that block. If it is transitive, the rotated vectors all have one left entry of modulus $1/\sqrt2$ and two right entries of modulus $1/2$. If the subgroup is generated by a translation flipping the first bit, both orbits are mixed pairs. The same conclusion then holds with left and right interchanged.

The two remaining subgroups are trivial or generated by the vertical flip. In the trivial case the rotated basis consists of two singletons on the right and two vectors on the left pair, each of modulus $1/\sqrt2$ there. In the vertical case the two sides are exchanged. This description applies to all three outcomes at a color vertex together, since the three projections partition one question basis. For a constant partition use the unrotated singleton basis followed by the common change of coordinates.

For a given original block consider its three copies in the cyclic sum. Each basis column occurs exactly once among the selected columns and twice among the unselected ones. In a block of the last two kinds this gives equal numbers of singletons and pair vectors within each part separately. Biject them within each part. For every matched singleton $s$ and pair vector $p$ replace them by

$$
(s+p)/\sqrt2,\qquad(s-p)/\sqrt2 .
$$

This changes neither projection. Both new columns have exactly three entries, with the larger entry on the singleton side. Moreover, each two-axis support of the old basis carries two columns. Group this support with the two distinct singleton axes assigned to those columns, even if the columns belonged to different parts. These groups partition the axes into blocks of four, each with two axes on each side. The same construction applies to the complementary projection by exchanging the parts. In a full or empty coordinate space just start with this four-axis pattern on arbitrary groups of two left and two right axes.

In fact every real block obtained this way, including the blocks that already had three entries per vector, is up to signed row and column permutations the single matrix

$$
C=\frac{1}{2}
\begin{pmatrix}
\sqrt2&-\sqrt2&0&0\\
0&0&\sqrt2&-\sqrt2\\
1&1&1&1\\
1&1&-1&-1
\end{pmatrix}.
\tag{4}
$$

Indeed each of the two axes carrying entries of larger modulus must occur twice by the row norms. Make those entries positive by column signs. Orthogonality forces the two remaining entries to be opposite as a pair between columns with the same large axis. Between the two groups these sign pairs are orthogonal, giving (4) after sign changes. The large axes of each block are both left or both right. Thus the common row rephasing of Lemma 3 still gives the Gaussian rational version, with large entries $(\pm 1\pm i)/2$ and smaller ones $\pm1/2$.

**Exact edges.** For each edge with projections $P,Q$, write $\mathcal U,\mathcal V$ for the chosen real orthonormal families. Since each column has support size exactly three and entries in the fixed finite set $S$, there is a positive absolute lower bound on any nonzero absolute inner product. But

$$
\sum_{u\in\mathcal U,\ v\in\mathcal V}
|\langle u,v\rangle|^2=\operatorname{Tr}(PQ)=o(D).
$$

Delete both participants of every nonzero pair on every edge. There are $o(D)$ deletions, since the graph is fixed. Thin to a common rank. This preserves the subsets of the original bases and gives exact orthogonality with ratios tending to $q$. On $A$ no thinning is required. The common rephasing from Lemma 3 gives the $T$ version as well. This proves Theorem 1.

## 7. An integer formulation valid in every characteristic above three

There is a version with no square roots and a single list of permitted column patterns for all these fields. In each coordinate space mark axes as left or right, common to the entire graph. Give them diagonal weights $2$ and $1$ respectively. Use the resulting symmetric bilinear form. Require pairwise orthogonal columns at a vertex and orthogonality across edges. The allowed nonzero entries of a column, with arbitrary independent signs, are given by this table.

| Left entries | Right entries |
| --- | --- |
| $1$ | $1,1$ |
| $1,1$ | $2$ |

Then the table of Theorem 1 holds simultaneously over all fields of characteristic zero or greater than three, with the **same graphs and identical feasible pairs of dimensions and ranks** for this rule.

Indeed, multiply all left rows of the real construction by $1/\sqrt2$. This is an isometry for the new weighted form. Scale each column separately to the displayed pattern, which is possible by the two orientations of (4). Conversely any such real representation gives an unrestricted orthogonal representation by rescaling rows and normalizing columns. It remains to check reduction to other fields. Column squared lengths belong to $\{4,8\}$. By real Cauchy–Schwarz a product involving no column of squared length eight has absolute value at most four. A product involving such a column is even by its left weights and its right coefficient two, and has absolute value at most eight. None of the possible nonzero integers vanishes in the stated characteristics. Hence orthogonality and independence of each orthogonal family are unchanged. This conclusion concerns the specified patterns and form only.
