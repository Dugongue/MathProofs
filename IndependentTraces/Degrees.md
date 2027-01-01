# The exact degree spectrum of projective rank on a fixed four-axis basis

A finite graph can store an arbitrary computably enumerable set in its projective rank, with **no increase of Turing degree**. A single uniform construction can also make all the resulting irrational ranks algebraically independent. This holds even for infinitely many copies of the same set.

Write $\xi_f(G)$ for the infimum of $D/r$ over assignments of $r>0$ orthonormal columns in dimension $D$ to each vertex of a nonempty finite graph, with orthogonality across edges. A **block basis** is an orthogonal direct sum on coordinate blocks of signed row and column permutations of

$$
C=\frac{1}{2}\begin{pmatrix}
\sqrt{2}&-\sqrt{2}&0&0\\
0&0&\sqrt{2}&-\sqrt{2}\\
1&1&1&1\\
1&1&-1&-1
\end{pmatrix}.
$$

Each vertex may choose its own blocks but uses the same ambient coordinates.

**Theorem.** Let $(W_i)_{i\ge0}$ be any uniformly computably enumerable family of subsets of the natural numbers. Fix a computable bijection $m\mapsto(i_m,j_m)$ from the positive integers to pairs of natural numbers. There exist an integer $c\ge3$, a common computable strictly increasing sequence of positive integers $t_m$ with $t_{m+1}/t_m\to\infty$, and computable sequences of graphs $G_i$ and integers $N_i$ such that

$$
\xi_f(G_i)=N_i-(1-1/c)\sum_{m\,\colon\, i_m=i,\ j_m\in W_i} c^{-t_m}.
\tag{1}
$$

The value is unchanged by any one of the following restrictions.

* At each vertex select a subset of a block basis.
* Each column has exactly three nonzero entries, two in $\{\pm1/2\}$ and one in $\{(\pm1\pm\mathrm i)/2\}$.
* Each column has exactly four nonzero entries, all in $\{\pm1/2\}$.

The numbers in (1) have precisely the degrees of the corresponding $W_i$. They are rational for finite $W_i$. The subfamily with $W_i$ infinite consists of algebraically independent Liouville numbers. For any prescribed integer $h\ge1$ we can simultaneously require the fractional Haemers bound of $\overline{G_i}$ in characteristic two to be at least $N_i+h$.

Consequently, for ordinary projective rank and for each of the three restrictions, the degrees of individual graph values are **exactly the computably enumerable degrees**, and the set of finite graphs whose value is a computable real is $\Sigma^0_3$-complete. Hardness persists on a family with all values transcendental and algebraically independent.

**Sharp rational sparsity.** On these same graphs rational real columns of support at most three give exactly the fractional chromatic number, at least $N_i+h$. In fact a rational unit column of this sparsity has odd least common denominator and exactly one odd numerator by reduction of the squared norm modulo four. Its reduction modulo two is an axis, and orthogonal columns reduce to different axes. This gives coordinate representations at the same dimensions, which yield fractional coloring by taking one independent set per axis with weight $1/r$. Conversely clear denominators in a fractional coloring. Coordinate representations supply idempotents in characteristic two, proving the lower bound. Thus allowing just one further coordinate, even requiring all four magnitudes equal, realizes the entire degree spectrum.

The main issue in (1) is extracting a clean bit. A discounted sum of game values could retain information about optimal strategies on negative instances. We use a switch for each game, and a separate equation forcing the discounted mass of *all* its failed checks to be small. A uniform soundness gap then removes every contribution from negative instances in the limit. The switches must survive the restriction to block bases.

## 1. A list of sign tests for one bit

Use the halting games of [Fu, Qin, Xu and Yao, Theorem 9.1](https://arxiv.org/pdf/2612.47651v1#page=82). A nonhalting instance has entangled value at most $1-\gamma$ for an absolute $\gamma>0$. We retain the individual reflection labels of the game, sharing each label across its contexts. In the following list $A$ denotes the unitary assigned to such a label, and $S$ is one more unitary. Define $P=(I+S)/2$. All ranks below are unnormalized.

Include as tests, with desired value zero,

$$
S^2-I,\qquad A^2-I,\qquad [S,A],\qquad [A,B]
$$

for every label and every pair in a common context as appropriate. For the remaining tests multiply the indicated expression on the **right** by $P$.

1. For a square line of parity $\epsilon$ use the product of its three labels minus $\epsilon I$.
2. For direct comparisons use $A-H$. For a comparison conditioned on the sign $\epsilon$ of a control $Z$ use $(A-H)(I+\epsilon Z)/2$.
3. In a predicate context $(M_0,M_1,\ldots,M_k)$ use, for each forbidden bit string $\beta$, the expression

$$
   \prod_{j=1}^k \frac{I+(-1)^{\beta_j}M_0M_j}{2}
$$

   where the division by two applies to each factor.

These are a bounded collection of **forms** of tests, with arbitrarily many instances. For the precise checks see [§§7.2–7.4, especially Lemma 7.10 and Definitions 7.12 and 7.14](https://arxiv.org/pdf/2612.47651v1#page=61). Joint answers are compared with the individual labels, the conditional comparisons use $Z_1$ or $Z_2$, and predicate answers decode by (151). Synchrony and dummy acceptance require no additional relations. The context size has an absolute bound.

**Claim.** There is an absolute constant $a$ such that whenever the machine does not halt,

$$
\operatorname{rank} P\le a\max_{\text{tests }M}\operatorname{rank} M .
\tag{2}
$$

On every instance setting all labels to identity and $S=-I$ passes every test. On a halting instance there is a finite real signed permutation assignment passing every test with $S=I$, with diagonal controls $Z_1,Z_2$ and diagonal products $M_0M_j$ for every predicate context.

**Proof.** For the last assertion use the strategy of §§9.2 and 7.5 of the cited paper. As explained in [Three coordinates suffice, §2](../Instant/Rank.md), in the odd-function basis of Appendix A.6, (233)–(235), the unitary matrices are signed permutations and (190) gives diagonal signs for queried words. The two-qubit extensions (139), (140), (144) and square products are signed permutations. Equation (153) identifies the decoded products with the queried signs repeated on the qubit copies. The perfect strategy gives all the asserted identities.

Let the maximum test rank be $e$. The unitary $S$ restricts to an involution on $\ker(S^2-I)$, and extending this restriction by identity changes rank distance by at most $e$. Thus $P$ is within rank $e$ of an orthogonal projection $P'$ of rank $d$. Each label commutes with $P'$ up to rank $3e$. Replace all labels by their block diagonals relative to $P'$, at cost $O(e)$ per label. By telescoping, on the $d$-dimensional block all tested relations hold without the switch factors up to rank $O(e)$. Each compressed label differs from its adjoint by rank $O(e)$, since $A-A^*=(A^2-I)A^*$. Take its Hermitian part, then keep it on the kernel of its square defect and extend by identity. This gives one reflection per label still satisfying the relations to rank $O(e)$.

Use these reflections for individual questions. In each context take the ordered products of their sign projections, one product per joint answer. Modulo errors of rank $O(e)$ these are self-adjoint mutually annihilating idempotents summing to identity, by commuting factors and using the binary partitions. Wrong parity products have rank $O(e)$ by multiplying the line equation by the product. Discard them. The remaining products can be changed by rank $O(e)$ into an actual orthogonal partition. Indeed take Hermitian parts and round on the kernel of the idempotence defect as above, extending by zero. In succession intersect each image with the kernels of the earlier projections. Each intersection costs $O(e)$ dimensions by the pairwise product bounds. Add the remaining complement of dimension $O(e)$ to one allowed answer.

All rejected pairs now have product rank $O(e)$. Marginal consistency follows by multiplying by the opposite sign projection. For a conditional comparison an offending joint product $J$ satisfies $AJ=\lambda J$ and $ZJ=\epsilon J$ to this accuracy, so $HJ=\lambda J+O(e)$ in rank distance. Direct comparison is the same without the control. Each forbidden predicate answer has small rank by multiplying its tested expression by the joint product. These estimates have absolute constants since each argument involves boundedly many factors and answers. For $d>0$ use the maximally entangled strategy with these partitions and their transposes. For projections $U,V$, $\operatorname{Tr}(UV)\le\operatorname{rank}(UV)$, so the total loss is at most $O(e)/d$ by averaging over checks. The gap implies $d=O(e)$, also true for $d=0$. This proves (2). $\square$

## 2. One fixed schedule and two reports

We adapt the address, counter and copying arguments of [Universal, §§3–8](../RankHigh/Universal.md), using orthogonal or unitary matrices as in [Positive, §3](../RankHigh/Positive.md). Here are the details of the modifications.

In group $m$ take the game for the machine that waits for $j_m$ in $W_{i_m}$. Use fresh addresses for its individual labels and switch. With four fixed reflections, two having product $T_*$ and the others denoted by $D_*,X_*$, address $j$ means

$$
w_j=(T_*^j D_* T_*^{-j} X_*)^2 .
$$

Any finite prefix of addresses can simultaneously realize prescribed signed permutation reflections $s_j$ up to a common amplification. First bring their dimensions to a common multiple by repetition. Use a cyclic tensor product of sites, each the direct sum of two copies of this common space. Let $T_*$ shift site $j$ to $j-1$, factoring the permutation into two reflections by cycle reversal. Take $D_*=\bigotimes_j\operatorname{diag}(s_j,I)$ and $X_*$ the summand swap on site zero. Squaring cancels the other sites and leaves $\operatorname{diag}(s_j,s_j)$ on the common site zero. In particular all prescribed diagonal products stay diagonal. On arbitrary inputs the words need only be unitary, which accounts for the square tests in §1.

A finite control program takes a counter initially equal to $i$. It generates the successive groups, writing words in a fixed finite number of registers by resetting to identity or appending one letter at a time. The first report $g$ gives each test of §1 one step of its own. The second report $q$ gives $P$ at one subsequent step $t_m$ if $i=i_m$. All unspecified reports are zero. In particular $g$ runs for **all** groups. Finite counters with increment and conditional decrement suffice since two stacks with digits in a fixed base are implemented by multiplication and division with remainder using scratch counters, as in Universal, §4.

The step counts are independent of $i$. To compare $i$ with $i_m$, take exactly $i_m$ rounds of conditional decrement, saving successful decrements on a scratch counter and recording any underflow in the control. Test for zero after these rounds, restoring a decrement if the test made one. Restore the saved units in exactly $i_m$ more rounds by conditional transfers. Equalize the finitely many branch lengths by idle states. All other processing, including writing the switch word, is independent of this bit. Use an initial idle step. To arrange lacunarity, keep a positive unary budget which counts ordinary steps with constant overhead and, after report $m$, replace its value $b$ by $(m+2)b$. This can take between $b(m+2)$ and a constant times $b(m+2)$ steps by adding $m+2$ units per consumed unit with a restored multiplier counter. Allow ordinary steps for increasing the multiplier. Thus elapsed time at each report is bounded by a fixed multiple of the budget there, by geometric growth between reports. The next pause proves the claimed ratio. These operations require no answers to membership questions.

## 3. A finite system with the desired readout

Use the counter of Universal, §5. Its static letters are reflections $A,B$ and unitaries $L,R,V$. With $A_n=L^nAL^{-n}$ impose

$$
AB=-BA,\quad [A_1,B]=[R,L^2]=[R,B]=[V,A]=[V,B]=0,
\quad RA_1R^{-1}=A_3,\quad VLV^{-1}=L^2 .
$$

If each relation has residual rank at most $\eta$, the test

$$
Z(C')=(I-(C' A (C')^{-1} B)^2)/2
$$

at $C'=L^n$ differs from $[n=0]I$ by rank $O((n+1)^2\eta)$. This is the estimate there obtained by advancing odd indices by two using $R$ and doubling by $V$. The finite models there have vanishing relative defect, with $L,R,V$ permutations of the sector indices, $A$ a bit flip and $B$ a diagonal bit phase. In particular $(L^n A L^{-n} B)^2$ is a diagonal sign **even on the boundary**, since the sector permutations always preserve the strings of bits.

Take a tuple $\mathbf Y$ of these static operators and the four address reflections, one unitary per counter and word register, and one event (orthogonal projection) per control state. Include adjoints. The initial tuple $\mathbf Y^0$ retains the static data and initializes the counters at identity except for the input $L^i$, the words at identity and the states at their scalar initial values. Define the polynomial update $f$ as follows.

* Keep static data. Form branch events from source states and, for a conditional test, the factor $Z(C')$ or $I-Z(C')$ of the tested counter. New state events are sums over incoming branches.
* On each branch use the prescribed counter update $L^\Delta C'$ with $\Delta=0,\pm1$, or register update by copying, appending or resetting. Multiply each branch result by its event on the **right** and sum. Use adjoints for inverse entries.
* Each report is its state polynomial times its state event on the right, summed over report states.

The reports are observations of the tuple. They are not fed back into the update.

Introduce a root event $F$, tail $T=I-F$, a partition $Q_1,\ldots,Q_c$ and partial maps $U_j=u_jT$ with the $u_j$ unitary and $U_jU_j^*=Q_j$. For each tuple entry $Y$ require

$$
[F,Y]=0,\qquad YF=Y^0F,\qquad
\Phi(Y):=\sum_j U_j Y U_j^*=f_Y(\mathbf Y).
$$

Finally impose $g(\mathbf Y)=0$ and $E=q(\mathbf Y)$ for a new event $E$. Require the state partition and include adjoints throughout.

Write $d$ for rank, $D$ for dimension, and suppose all residuals have rank at most $\eta$. We record the discounted identity for either report $p=g,q$. There is a choice of $c$ independent of $i$ such that

$$
d(p(\mathbf Y))=\sum_{t\ge0} c^{-t}d(p_t^F)+O_i(\eta),
\qquad d(F)=(1-1/c)D+O_i(\eta).
\tag{3}
$$

Here $p_t^F$ is the actual scheduled report on the root with the same four repaired address reflections at all times.

For clarity, the row of $U_j$ and its adjoint are inverse between $c$ tails and the whole space up to rank $O_c(\eta)$, by inserting the range projections in cross terms. Hence $d(\Phi(M))=c\,d(TMT)+O_c(\eta)$ by multiplication in both directions. Taking $M=I$ proves the dimension assertion. For any expression $b$ with $\ell$ nodes the two diagonal blocks split its rank up to $O_c(\ell\eta)$, since replacement by block diagonals costs $O(\eta)$ per leaf. On the root one may substitute the initial data to the same accuracy, with constants allowed to depend on $i$. Also

$$
d\big(\Phi(b(\mathbf Y))-b(f(\mathbf Y))\big)=O_c(\ell\eta).
$$

Indeed on block diagonals $\Phi$ respects products up to rank $O_c(\eta)$ per multiplication by the row identities. It respects addition and its value at identity differs from identity by rank $O_c(\eta)$. Apply the coordinate equations at the leaves.

Use $b=p\circ f^t$. Its node count is at most $O(B_0^t)$ for a fixed $B_0>1$ independent of $i,c$. Evaluating the iterated update on the initial tuple gives the intended report up to rank $O_i(B_0^t\eta)$ after enlarging $B_0$. Indeed each intended counter has value at most $i+t$ at time $t$, so the one-step errors are $O((i+t+1)^2\eta)$ by the counter bound. Each application of $f$ multiplies previous errors by at most its maximum expression size. On the root the compressed address reflections can be repaired by retaining each on the kernel of its square defect and extending by identity, at cost $O(\eta)$ since the off-diagonal blocks have rank $O(\eta)$. Actual register words at time $t$ have length at most $t$, so their replacement costs are covered by the same exponential bound. Thus with $r_t=d((p\circ f^t)(\mathbf Y))$ we have

$$
r_t=d(p_t^F)+c^{-1}r_{t+1}+O_{i,c}(B_0^t\eta).
$$

Choose $c>B_0$ with $c\ge3$. Iteration gives (3) since $r_t\le D$.

Let $\lambda_i$ denote the subtracted series including its prefactor in (1). By (3) for $g$, the entire sum of discounted test ranks is $O_i(\eta)$. On a negative group (2) bounds its switch rank by $a$ times the largest test rank in that group. Every such test has weight at least $c^{-t_m}$ and the groups are disjoint. Thus the total discounted negative contribution to $q$ is $O_i(\eta)$. Each affirmative contribution is at most $d(F)c^{-t_m}$. Applying (3) to $q$ gives

$$
d(E)\le D\lambda_i+O_i(\eta).
\tag{4}
$$

For the reverse direction take levels $0\le t<k$ with $c^{k-1-t}$ copies of a common space at level $t$. Use the address models of §2 for all groups touched, with the switch on exactly for affirmative groups, tensoring with a common counter model of arbitrarily small relative defect for this finite horizon. Put the intended configuration on each level. The maps $U_j$ identify each tail copy with one of its $c$ predecessors by identity, extending the partial permutations to permutations $u_j$. The range partition misses the last level, of relative size tending to zero. Take $F$ to be level zero. Set $E$ to the actual report projection level by level. All equations hold to relative rank error tending to zero by taking the counter accuracy sufficiently high for each horizon. Since level $t$ has weight $(1-1/c)c^{-t}/(1-c^{-k})$, the normalized readout tends to $\lambda_i$. Choosing the switches here is an existence argument on a finite prefix. The presentation itself never uses these choices.

## 4. Retaining the column restriction

We apply [Algebraically independent ranks from one three-entry pattern, §§4–7](../AllOrders/Ranks.md), denoted by R. We detail the interface since a general polynomial equation on unitaries need not give sparse witnesses.

The checks of R, §4 impose word multiplication on unitaries, Boolean relations on commuting sign masks and comparisons $uP=vP$ on a mask $P$. They also read a specified mask as a binary question. In the fourfold model a word $w$ gives a horizontal reflection $H_w$ with forward block $w$ and backward block $w^*$. A sign mask is decoded by comparing the horizontal reflection with the empty-word flip $X_1$. A masked comparison checks $H_{v^{-1}u}$ against $X_1$ on that mask. The square with a shared right vertical edge forces multiplication and has identity on its left edge, as proved there. All the decoded matrices occur repeated on four blocks. A constant sign $-I$ can be imposed by a mask forced to be negative everywhere.

Here is a finite list of these checks giving our equations.

* Name masks for root, ranges, states and readout. For every counter name the sign $(C' A(C')^{-1}B)^2$ by word equality, so its negative event is precisely the zero test. Require the masks used together to commute and impose the indicated partitions. The static equations are word equalities. Require $u_j T u_j^*=Q_j$ by mask equality. Root initialization compares words on the root, or checks state bits there. Root commutation is invariance of its mask under each unitary, and ordinary commutation for state events.
* In each update, either side for a unitary is a sum of words on disjoint input masks. On the copying side use the ranges $Q_j$ and the words $u_j Y u_j^*$, since the tuple commutes with the tail. On the update side use the branch partition. Compare the words on every intersection. For a state use the unions of the corresponding transported masks, since $U_j Y U_j^*$ is the transport of the intersection with the tail. Adjoints follow by reversal.
* At a report state name the switch sign on that state by comparison with its register word restricted to the state event. Do likewise for the control $Z$ of a conditional comparison and for each decoded product $M_0M_j$ of a predicate. These names are separate auxiliary signs, required to commute with the state and with one another there, and may be identity off that state. In the finite models they are diagonal signs by §1. The unguarded tests now compare words on the state. The other tests compare words on its intersection with the positive switch and any specified control outcome, or prohibit a Boolean pattern there. The reward is the union of the positive switch events in reward states. These checks imply the two report equations because each named word agrees on the state with a sign preserving it, so it can be replaced starting at the rightmost factor of any mask product.

The named masks and their needed transports can all be chosen diagonal in the finite models. The sign for a counter is diagonal even when its test gives the wrong answer. All unitaries used as words are signed permutations. For fixed horizon the branch choices are correct off a vanishing fraction of coordinates as the counter accuracy increases. The time maps agree exactly below the last level. Thus every Boolean requirement and word comparison holds off a fraction tending to zero as the horizon increases and errors decrease. Equivalently, for signed permutations, agreement on a coordinate mask to rank error $e$ implies disagreement on at most $2e$ axes there. Indeed each nonzero difference column has at most two entries and each row meets at most two such columns, so a basis of the row space covers all but the zero columns with at most two axes per basis row. In particular the conditional comparison with $H_{v^{-1}u}$ works on the good axes, where both $v^{-1}u$ and its inverse fix those axes. Word products in the auxiliary squares are always formed exactly. This yields the fourfold projection models with all conflict products of rank $o(D)$ as required by R, §6.

For the upper bound form the graph of answer events with edges for conflicts and distinct answers of a question. For an orthogonal packing write $\Delta$ for the sum of the rank deficits of the $b$ question partitions. By R, §§4–5 all the decoded equations have residual ranks $O_i(\Delta)$ in the whole dimension. Indeed they are exact in the free algebra modulo the question and conflict relations with reversal as adjoint. Each resulting identity is a finite sum of multiples of the relations, whose evaluated ranks are bounded by $\Delta$. The same argument applies to the unitary and projection identities. One may make each decoded unitary exact by singular value decomposition, changing only directions with singular value different from one. Each projection or reflection is made exact by taking the Hermitian part and rounding on the exceptional eigenspaces as in §1. These repairs cost $O_i(\Delta)$ per entry and preserve the order of all residual bounds. By (4) the extra readout answer therefore has rank at most $D\lambda_i+K_i\Delta$. In characteristic two already the parity square gives $D\le K'_i\Delta$ for arbitrary idempotent packings by R, §5.

All constants here admit computable majorants in $i$. Finite relation identities can be obtained by exhaustive enumeration of finite polynomial derivations. The estimates in (3) use only expression sizes, polynomial counter bounds and geometric sums. The absolute integer majorizing the constant in (2) may be fixed once for the entire family by the uniform gap theorem. This proves existence of a computable family without specifying that absolute integer numerically. No instance-dependent soundness constants need to be found.

Choose an integer $K\ge\max(K_i,(h+1)K'_i)$. Give each event $K$ independent copies per partition occurrence, with one additional copy of the readout answer. Join all copies above each edge. For this graph $H$ selecting a maximum-rank copy per event bounds the sum of ranks by $K(bD-\Delta)$ plus the readout rank. The orthogonal packing supremum after division by dimension is therefore at most $Kb+\lambda_i$ and the characteristic-two supremum at most $Kb-h$.

For equality in the orthogonal case use R, §6. Its common rotation on the two left axes of each fourfold block gives full bases of the types there, since the left vertical edges are identity and every mask context uses diagonal signs. On each conflict delete the columns participating in nonzero cross inner products. The finite entry alphabet and bounded support give a fixed positive minimum magnitude when nonzero, while the sum of squared magnitudes is bounded by the product rank $o(D)$. Thus only $o(D)$ columns per vertex are lost. The resulting packings attain $Kb+\lambda_i$ in the limit.

With $n=|V(H)|$ take the layer graph of R, §7, with $n$ anchors and $n$ layers, and set $N_i=2n-Kb$. Its equal-rank infimum is $2n$ minus the packing supremum in each model. The block completion there applies to precisely the retained subsets of full bases above and gives both the real block and Gaussian rational versions. This proves (1) and the characteristic-two assertion. For the four-entry assertion realify each Gaussian rational column into two orthonormal real columns. Each small real entry contributes one entry and the large complex entry contributes two, all of magnitude $1/2$. This doubles both dimensions and ranks.

## 5. Degrees and independence

Knowledge of $W_i$ computes (1) by a geometric tail bound. Conversely subtract the already decoded terms of the series and remove the prefactor. At the next position $t_m$ for index $i$, absence leaves at most $c^{-t_m}/(c-1)$ and presence gives at least $c^{-t_m}$. This positive separation computes each bit from a Cauchy name. Every graph value in any of the four models is upper semicomputable, by testing fixed dimensions using real closed fields or finite enumeration and taking successive minima, starting with a coordinate coloring amplified to whole blocks if needed. Its strict upper rational cut is enumerable. Irrational values compute this cut, and rational values have degree zero. This proves the spectrum assertion.

For independence discard the integer shifts and rational factors and consider finitely many infinite series $x_1,\ldots,x_s$ from distinct indices. Let $x^{(m)}$ be their truncations through position $t_m$. If there is a nonzero rational polynomial relation take an integral one $P$ of least total degree $d$. Then

$$
|P(x^{(m)})|=O_P(c^{-t_{m+1}}).
$$

Its denominator divides $c^{dt_m}$, so it vanishes for every sufficiently large $m$. Each coordinate $j$ changes alone infinitely often. Subtract consecutive polynomial values across those changes and divide by the increment. Passing to the limit gives $\partial_jP(x)=0$ for each $j$, contrary to minimality since at least one derivative is a nonzero polynomial. This also proves irrationality, and the same truncation bound gives the Liouville property.

Finally let $u_s\downarrow x$ be the uniform rational approximation of a graph value from above. Computability is equivalent to the existence of a program giving, on each $k$, a rational $y_k$ satisfying

$$
(\forall s)\ y_k\le u_s,\qquad
(\exists t)\ u_t<y_k+2^{-k}.
$$

This is $\Sigma^0_3$ by quantifying the program first, then $k,s$, then the halting and approximation witnesses.

For the converse take any predicate $\exists l\,\forall j\,\exists k\,R(i,l,j,k)$ with decidable $R$. For each $l$ track the length of the verified initial segment of $j$ at stage $s$, bounding lengths and witnesses by $s$. This nondecreasing length grows without bound exactly for a successful $l$. Build an enumerable set with one live marker for each $n\le s$ until machine $n$ halts on empty input. At each stage create new markers as needed, retire halting markers and move a live marker $n$ whenever any length for $l\le n$ grows. Use fresh distinct numbers larger than the stage, enumerate abandoned numbers, and enumerate all numbers up to the stage except live markers.

A successful $l$ leaves at most $l$ permanent omissions, hence a computable set. Otherwise every nonhalting marker eventually stops moving. With the set as oracle decide halting of $n$ by waiting for a halt or for a live position of its marker outside the final set. The latter position can never be abandoned. This gives a noncomputable set. Replacing each resulting set $W$ by $2W\cup(2\mathbb N+1)$ makes it infinite without changing its degree. Apply (1) to this uniform family for the asserted many-one hardness, including the independence promise.
