# Sixteen independently prescribed Turing degrees on one graph

For a finite nonempty simple graph $X$, put a projection $P_v$ at each vertex with $P_vP_w=0$ on edges. Use normalized trace $\tau$. Write
$$
 p(X)=\sup\sum_v\tau(P_v),\qquad
 R(X)=1/\sup\min_v\tau(P_v).
$$
The four subscripts used for each quantity refer to the following models.

* $\mathbb Q$ uses rational orthogonal projections with the standard form in any finite dimension.
* $q$ uses complex orthogonal projections in any finite dimension.
* $a$ uses tracial ultraproducts of complex matrix algebras.
* $c$ uses arbitrary finite von Neumann algebras with faithful normal tracial state.

Thus $R_q$ is projective rank and $R_c$ is tracial rank. See [Paulsen et al.](https://arxiv.org/abs/1407.6918) and [Gribling, de Laat and Laurent](https://arxiv.org/abs/1708.09696) for background on the parameters. A real has the Turing degree of its rational lower cut, equivalently for an individual real the information needed to approximate it to any requested accuracy. A c.e. degree is the degree of a computably enumerable set.

**Theorem.** For any sixteen c.e. degrees, with repetitions allowed, there exists one finite graph $G$, both connected and with connected complement, on which the following sixteen entries have exactly those degrees in the prescribed order.
$$
 \left(p_j(G),\ R_j(G),\ p_j(\overline G),\ R_j(\overline G)\right)_
 {j=\mathbb Q,q,a,c}.
$$
Each $R$ can equivalently be read as the exponential growth rate of the corresponding projection colouring number of OR powers. In particular, a *single fixed* tracial rank can have any c.e. degree even with all fifteen other readings computable. All twelve entries outside model $a$ necessarily have c.e. degrees on arbitrary finite graphs.

**Corollary.** There is one such graph for which the sixteen real numbers are algebraically independent over the rationals. In fact none can be computed from the other fifteen together.

For completeness construct sixteen c.e. sets $W_j$ meeting all requirements
$$
 W_j\ne\Phi_e^{\bigoplus_{i\ne j} W_i}
$$
for partial oracle programs, identifying sets with characteristic functions. Give the pairs $(j,e)$ a priority order of type $\omega$. On initialization choose a globally fresh witness above all higher restraints and outside the current sets. Wait for convergence on that witness with the current other sets as oracles. Upon convergence, restrain all the other sets through the queried positions, enumerate the witness into $W_j$ if the answer was zero, and otherwise leave it out. Cancel all lower priority witnesses and restraints on acting. This is an enumerable construction by finite-stage dovetailing with growing time allowances, retaining all past enumerations and never reusing witnesses. Each requirement is cancelled only finitely often by induction on its priority, since between cancellations it acts at most once. After its last initialization, either it acts with a preserved disagreement or the limiting oracle computation diverges, since any true convergence would stabilize on finitely many queries. Applying the theorem gives the asserted nonreducibilities. If there were an algebraic dependence, take a minimal dependent subset. Each member would be a root of a nonzero polynomial with coefficients computable in the others. Fix a rational isolating interval and the multiplicity of this particular root. Differentiating one fewer time than its multiplicity gives a simple root, computable by searching for arbitrarily short sign-changing brackets inside a sufficiently small fixed interval. This contradicts nonreducibility.

The proof uses the previous [three-score theorem](../BoundaryProfilesAndQueries/Limits.md) (L) and the finite register construction in [Every upper semicomputable real as a projective rank up to integer translation](../CommonKnowledge/Ranks.md) (Rk). We use L only with left-c.e. inputs. For the unrestricted tracial coordinate we give a separate coding argument. It takes the synchronous form of [Lin's commuting-game theorem](https://arxiv.org/abs/2510.07162) as input. There is no assumed matrix approximation of arbitrary tracial solutions.

## 1. The four models

One may work in factors for $c$. Every tracial algebra embeds trace-preservingly in a finite factor, for example by taking its free product with a diffuse free group factor. Alternatively, for finitely many projections use their separably generated algebra and its tracial free product with two diffuse abelian algebras. In $a$ one may amplify to matrix orders tending to infinity. These ultraproducts are factors. One quick proof is that a central element must asymptotically commute in normalized Hilbert–Schmidt norm with every sequence of unitaries, hence is asymptotically scalar by averaging over matrix conjugations. Projections lift by spectral rounding, so normalized nonzero corners are again matrix ultraproducts. Finite tensor products of represented families can be used in $a$ by taking matrix tensor products with independent ultrafilter indices and the product ultrafilter. This preserves traces on simple tensors and all finite algebraic relations. The other models also permit tensor products and normalized corners. For a rational subspace diagonalize its positive form over the rationals and repeat it four times. For each positive rational diagonal coefficient $d$, four copies of $(d)$ are isometric to the standard form by the quaternion four-square identity. Thus normalization on a rational subspace preserves the model after amplification.

The $a$ packing number equals the limiting score of L. Indeed operator errors going to zero give exact ultraproduct packings. Conversely lift a packing and fix $\epsilon>0$. Inside each lifted range remove the spectral portions of $P_vP_wP_v$ above $\epsilon^2$ for every neighbour, taking the intersection of the remaining spaces. The lost normalized dimension is at most the sum of $\|P_wP_v\|_2^2/\epsilon^2$ using normalized norms, hence vanishes along the ultrafilter. The new edge norms are at most $\epsilon$.

The finite $p$ values are left-c.e. by enumeration over the rationals and real closed field decision over the complex numbers. The finite $R$ values are right-c.e. by the same argument. In model $c$ both the sum and minimum trace suprema are right-c.e. Indeed use moments of words in self-adjoint projection letters through successively increasing lengths, bounding all absolute moments by one. Require normalization, traciality, adjoints, the defining relations in all word contexts within the cutoff, and positivity on squares of polynomials up to half the cutoff. These are finite real semialgebraic constraints. Maxima of the objectives decrease to the true optima by diagonal compactness and the tracial GNS construction. In the latter, left multiplication by each letter is a contraction by idempotence and positivity of the complementary projection. Pass to the von Neumann closure with its faithful trace. Taking reciprocals gives the assertion for $R_c$. Each one-sided computable real has c.e. degree.

Write $\sqcup$ for disjoint union and $\vee$ for complete join. In every model
$$
 p(X\sqcup Y)=p(X)+p(Y),\quad p(X\vee Y)=\max(p(X),p(Y)),
$$
$$
 R(X\sqcup Y)=\max(R(X),R(Y)),\quad R(X\vee Y)=R(X)+R(Y).
$$
Disjoint families may be placed on different tensor factors. Across a join their spans are orthogonal, so normalize separately on the two spans. For the rank upper bound use direct sums with rational weights approaching those proportional to the two rank values. Rational weights can be implemented by repetition in a common amplification.

## 2. One finite tracial packing carrying a prescribed c.e. degree

Fix a c.e. set $W$. By the synchronous game reduction in [Arulseelan and Manzoor, Fact 3.2](https://arxiv.org/pdf/2508.21709#page=4), citing Lin, take a computable sequence of finite games indexed by $i\ge1$. For $i\notin W$ there are projection partitions $P_{u,a}$ with $P_{u,a}P_{v,b}=0$ on every rejecting answer pair of positive question probability, in some tracial algebra. For $i\in W$ every such family of partitions has total rejection probability at least $1/2$, with pair probabilities $\tau(P_{u,a}P_{v,b})$. Indeed the synchronous supremum is attained by compactness of tracial states, and in a faithful trace zero pair probability gives zero product. Apply the reduction to machines waiting for $i$ to appear.

Use a fixed program writing these tables in order, including all questions, answers and rejected incidences. Let $s_i\ge1$ be its strictly increasing completion times, counting output symbols in the time. Set
$$
 m_i=2^{s_i},\qquad x=\sum_{i\notin W}4^{-m_i}.
$$
This right-c.e. real has exactly the degree of $W$. Given the earlier digits, the tail beyond $m_i$ is at most a third of the possible digit contribution there, giving a separated comparison. Conversely the series has an effective tail estimate given the bits.

### 2.1. Local tests on digit signs

Write $r(A)=\tau(\operatorname{supp}|A|)$, using ambient trace even on subspaces. At every position $m$ use a unitary sign letter with square tested equal to one and positive event $B_m=(1+s)/2$. At nonprinting positions require $B_m=0$. At $m=m_i$ use fresh answer signs with square tests and events $P_{u,a}$. Require that the events in a question partition $B_m$ and that all rejecting products vanish. For a bounded-size format impose pairwise orthogonality within each question, inclusion in $B_m$, and successive partial sums by fresh sign events. Each addition is a Boolean table on three commuting projections with the two inputs exclusive. A zero product of projections is also a commuting table forbidding simultaneous truth. No commutation between answers of unrelated questions is imposed.

At precision $m$ all tests have bounded size, their number is polynomial in $1+\log(m+1)$, and the names and test descriptions can be obtained from binary indices in polynomial time in that length. To detect a print, check for a power of two and simulate the fixed program for $\log_2 m$ steps if applicable. Any finite list can be satisfied with scalar digits of $x$, by tensoring the finitely many required tracial solutions and putting all other events equal to zero.

Suppose individual residual ranks at $m$ are at most $e_m$. Changing each unitary sign to a reflection on the complement of the kernel of its square defect costs at most $e_m$. Bounded expressions then have errors $O(e_m)$. With $d$ the trace of the containing space, we have
$$
 r(B_m)\le d\,[m=m_i\text{ for some }i\notin W]+
 C(1+\log(m+1))^k e_m. \tag{1}
$$
For the only difficult case $i\in W$, write $B$ for the repaired digit projection. In each question replace each answer range by its intersection with $B$ and with the kernels of all **original repaired** earlier answers of that question. The loss per answer is at most $O((1+h)e_m)$ for $h$ answers, by stacking the forbidden products and the leakage out of $B$. The partial sum equations bound the defect of the original sum from $B$ by $O((1+h)e_m)$. Thus filling the remaining complement in $B$ into the last answer costs $O((1+h)^2e_m)$. Rejecting products now have at most this order of rank error. Each product probability in ambient trace is bounded by that rank since $\tau(PQ)=\|PQ\|_2^2$. Sum over the table, then use the soundness bound with trace normalized on $B$ if nonzero. This proves (1), enlarging constants to include the initial repairs. In particular no error exponent below one is needed.

### 2.2. One finite list of comparisons

We detail the adaptation of Rk, §§3–5, and L, §2. This step uses their shift, counter and three-update construction only. The indexed arithmetic soundness lemma of Rk is unnecessary for this coordinate.

Use the same address, counter and initialization equations as Rk, §§3–4, with a single digit readout. More explicitly, the address words are
$$
 w_j=(T^jD_*T^{-j}X_*)^2,\qquad V_*TV_*^{-1}=T^2 .
$$
Place digit $m$ at $4(m-1)+1$ and other letters at injectively tuple-coded positive multiples of four. All addresses at precision $m$ have polynomial bit length in $1+\log(m+1)$. The two checking updates choose a binary proposal of a position and test, verify its syntax and assemble the bounded list of addressed words on a report state. Invalid proposals make no report. Use a separate state for each of the finitely many Boolean test types. Rk, §3 supplies paths of length at most $C(1+\log(m+1))^k$ to every test. Its binary stacks store powers of a shift, doubling by conjugation, reading parity by a sign and testing zero by the square of a product of two signs. Its static counter relations and finite approximate counter models are unchanged. In particular there is no numerical comparison of traces inside this program.

In the notation of Rk, (6)–(7), use the root $F$, tails $T_b$ for $b=0,1,*$, the four ranges $Q_{b,l}$ per tail, and the copied tuple $\mathbf Y$ of static data, state and registers. Initialize $W_*=I$, $Z=TD_*T^{-1}$ at the root. Each checking update sets the flag $W_*$ to zero and resets $Z$ to its initial value. The star update resets the checking program, preserves the flag and conjugates $Z$ by $T^4$. Use the single output
$$
 E=\tfrac12(I+(ZX_*)^2)W_*.
$$
As there, require the tuple to commute with the root and tail partition. Copy four times off each tail by the partial maps $U_{b,l}=u_{b,l}T_b$ with unitary $u_{b,l}$, range $Q_{b,l}$, requiring
$$
 \sum_l U_{b,l} Y U_{b,l}^*=f_{b,Y}(\mathbf Y)
$$
for each entry and the corresponding update. Impose the initial values on the root.

We recall why residual rank at most $\eta$ for this fixed list implies
$$
 r(E)\le x+C'\eta. \tag{2}
$$
The calculation is valid in any finite factor. As in L, §2, repair the fixed partitions by intersections and filling, at cost $O(\eta)$. The row of the four partial maps identifies four copies of the tail with the whole space up to rank $O(\eta)$ in the two inverse identities. Indeed the cross products are small by the prescribed disjoint ranges and the range sum differs from identity by rank $O(\eta)$. Thus every tail, and hence the root, has trace $1/4+O(\eta)$. On a polynomial $p$ of expression size $s$, block diagonalization and insertion of these inverse identities at each multiplication give
$$
 r(p(\mathbf Y))=r(Fp(\mathbf Y)F)+
 \tfrac14\sum_b r((p\circ f_b)(\mathbf Y))+O(s\eta).
$$
This uses support-rank subadditivity, the product bound by either factor and unnormalized matrix trace for the four copies. After $\ell$ specified substitutions each tested residual therefore has rank at most $C_0^{\ell+1}\eta$ since expression size grows at most exponentially. On the root compress the static unitaries once, extending isometries on the kernels of their leakages by comparison of equal-trace complements. This changes each compression by rank $O(\eta)$. The same holds for static signs by square repair. Root initialization and the counter estimates of Rk, §3 and L, §2 then give for the local tests on these common letters
$$
 e_m=C_1\exp(C_1(1+\log(m+1))^k)\eta.
$$
Indeed intended shift exponents are at most exponential in path length, the zero and parity tests cost at most quadratic in the exponents times the static error, and each transition multiplies previous errors by at most its fixed expression size. These estimates use only multiplication, adjoints and subadditivity of support rank.

For the output, after $\ell$ star substitutions the expression has $T^{4\ell}ZT^{-4\ell}$ in place of $Z$, of linear length. Both checking substitutions kill it. Its root compression agrees with digit event $B_{\ell+1}$ up to rank $O((1+\ell)\eta)$. Iteration gives
$$
 r(E)=4\sum_{m\ge1}4^{-m}r(B_m)+O(\eta).
$$
Apply (1) with $d=r(F)$. The sum of the discounted errors converges since $(1+\log(m+1))^k=o(m)$. This proves (2).

For the converse we need exact comparisons in some tracial algebra. The finite prescriptions of §2.1 can use nonmatrix algebras. Here are two details important for extending Rk's witnesses.

1. Use an odd cyclic tensor array of length exceeding every addressed site of the finite prescription, with each site a two-by-two amplification of the common tracial algebra. Set $D_*=\bigotimes_j\operatorname{diag}(s_j,I)$ for the prescribed reflections and fill unused sites with identity. Let $X_*$ interchange the summands at zero. Implement cyclic translation of sites $j\mapsto j-1$ and doubling $j\mapsto 2j$ by unitaries of the finite permutation group acting on this tensor algebra. One can work explicitly with diagonal copies labelled by group elements $g$, putting $g^{-1}(A)$ at block $g$ and using left regular permutations for the group. This preserves trace and implements the automorphisms, regardless of whether they are inner originally. Squaring in $w_j$ cancels every other site and leaves $\operatorname{diag}(s_j,s_j)$ at zero. In particular all prescribed relations hold on one common data site.
2. Use the depth-$s$ trees of Rk, Lemma 4, with $4^{s-t}$ copies per node at depth $t$, covering every report reached and the first $s+1$ digits. Use the intended register contents at each node, tensoring with the independent finite counter models. Each copying permutation matches the four copies of a child to distinct parent copies as in that lemma. For each fixed $s$ the errors outside the last level tend to zero with the static counter errors, by the path estimates above. The last level has weight $O((3/4)^s)$. Root weight tends to $1/4$, and the true flag is precisely on the all-star path. Hence the output trace tends to $x$.

Use word comparisons with sign masks as in Rk, §5. To make explicit their scope, each register update compares the transported word with its prescribed word on the intersection of the range mask and a branch mask. State updates compare unions of transported masks with Boolean expressions. Initialization compares words on $F$. On a report state identify each addressed word with a named sign on that state, making the sign identity off it in the witnesses. Impose the Boolean table there, requiring commutation only of its inputs and the state. For an unconditional square test just require the identification on that state. The same identification on the flag gives the output event. These comparisons imply the polynomial equations used above by expanding the masks and replacing factors from the right. They also hold up to vanishing rank in the witnesses. The control and copying masks are coordinate projections, and the new answer masks commute exactly where a report requires it. They need no common diagonal form across reports.

All unitaries here can be specified by words of fixed length in reflections. In the witnesses the shift powers, permutations for copying and the static counter permutations are products of two reflections, by reversing each cycle. Keep registers for the bounded list of address powers separately, forming the addressed words in the report expressions themselves. Thus no register needs to accumulate an unbounded product of arbitrary tracial letters. Piecewise choices at the intended nodes use block sums of the two reflections with identity padding. The other static letters are reflections or fixed products thereof. Taking a tracial ultraproduct along the trees gives an exact system of these comparisons with trace $x$ at the output, since every residual is uniformly norm bounded and its support rank tends to zero.

### 2.3. From comparisons to packing

Use the restricted word and conjugacy eliminations of [Finite-rank oscillations, §3](../MeasurementExtremaAndRankProfiles/rank.md), omitting its separate multiplicity requirement. We give the justification of both directions for tracial witnesses. Boolean tables on commuting signs specify allowed joint sign patterns. For a sign $u$ commuting with a mask $A$, its controlled sign $Au+I-A$ is obtained by a Boolean table.

To compare a word $w$ with identity on $A$, double using auxiliary signs $z,f$ commuting with the base signs, with $fzf=-z$. Put $B=(I+z)/2$, replace the letters of $w$ by their $B$-controlled signs, and conjugate $f$ by the resulting word to obtain $D$. Require $D$ to commute with $A$ and its $A$-controlled version to equal that of $f$. Since the new word is $Bw+I-B$, applying the equality on $I-B$ gives $wf(I-B)A=f(I-B)A$. Conjugation by $f$ and the two complementary sectors give $wA=A$. Conversely duplicate the old signs and take $z$ diagonal with opposite signs and $f$ the swap. Since unitary $w$ fixing $A$ also has $w^{-1}A=A$, this implements the comparison. Global equalities take $A=I$.

The remaining conjugacies reduce to commuting tables by the two doublings in the conjugacy elimination of the cited §3. These are algebraic identities in signs and block matrices. In particular the intermediate signs for $x$ are $\operatorname{diag}(x,I)$ and $\operatorname{diag}(I,x)$ exchanged by a common swap, and the last doubling uses the six commuting products there. This works unchanged over any tracial algebra, preserving all base traces. Conversely the deductions use only finitely many additions, products and substitutions, hence remain valid modulo rank $O(\delta)$ if the finitely many table equations hold to rank $\delta$.

Take a binary clique per sign and an allowed-row clique per table. Join each row to the opposite side of each sign it declares. For any packing let $\Delta$ be the sum of the clique trace deficits. Recover each sign from its positive projection. The true negative projection differs from the assigned negative vertex by rank at most $\Delta$. On a row each sign therefore acts with its indicated value up to rank $\Delta$. Summing over the rows, whose sum misses identity by rank at most $\Delta$, shows that all Boolean equations and required commutations hold to rank $O(\Delta)$. Thus (2) bounds the positive output trace by $x+C''\Delta$. Conversely an exact system fills all cliques by spectral projections and their commuting products.

Replace every vertex by $K$ independent twins, with all edges between the two classes over each old edge, and give the positive output one additional twin. Take any integer $K>C''$. Selecting a largest-trace twin above each vertex gives an upper bound $K(b-\Delta)+x+C''\Delta$ where $b$ counts cliques. The exact lifted witness attains $Kb+x$ by repeating projections. This finishes the construction of a graph $D$ with
$$
 p_c(D)=Kb+x. \tag{3}
$$

## 3. Four degrees on the same packing, then on the same rank

There exists a graph $Z$ with $p_c(Z)=b_0$ integral and $p_a(Z)<b_0$. Indeed take the games of §2 for a noncomputable c.e. set. For each game use one clique per question, with rejected incidences as edges. Same-question distinct answers are already adjacent and any forbidden answer paired with itself is deleted. Perfect tracial strategies fill all cliques. If every perfect instance had $a$ packing number equal to its number of questions, each would admit finite matrix partitions with success above $1/2$. To see this, take ultraproducts of near-full packings, flattening iterated matrix ultraproducts by the product ultrafilter. The resulting full cliques lift to matrix partitions by lifting their projections successively in the remaining corner and taking the last complement. Rejected products have vanishing normalized squared Hilbert–Schmidt norms, so the rejection probability tends to zero. Existence of a matrix strategy of this type above $1/2$ is enumerable by order and real closed field decision. It never occurs on a negative instance. This would enumerate the complement of the chosen set, a contradiction.

Now prescribe the first three degrees by L, part 1. For each use a left-c.e. base-four series with digits zero or one coding its enumerable set, and add distinct increasing integers to order the three inputs. This gives a graph $H$ with the desired degrees for $p_{\mathbb Q},p_q,p_a$. Independently take $D$ of (3) for the last degree. Compare $H$ padded by $t$ isolated vertices with $D$ padded by $k$ disjoint copies of $Z$. Write $\delta=b_0-p_a(Z)>0$. Choose $k$ large and $t=\lfloor k(b_0-\delta/2)\rfloor$. Then the first side wins strictly for all three matrix readings, and the second wins strictly for $c$. Complete join selects precisely those readings. Padding added only integers to the selected values.

To convert four packing degrees to four rank degrees use [NuShen, One Missing Dimension, Appendix A](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Graph-Theory/One-Missing-Dimension/paper.pdf) in the following form. For $H$ on $n$ vertices let $F(H)$ have a clique $b_i$, a copy $x_i$ of $H$, edges $b_ix_j$ for $i\ne j$, and one more vertex adjacent precisely to all $x_i$. In all four models,
$$
 R(F(H))=n+1/p(H). \tag{4}
$$
For the upper bound use a packing of total trace $t$ in a space of trace one. Append $n$ private blocks of trace $t$ each as the clique. Put at $x_i$ its old projection and enough of block $i$ to bring its trace up to $t$. The unused private pieces together have trace $t$ for the last vertex. In finite dimensions use dimensions divided by the original order. In diffuse factors use a sufficiently large matrix amplification with unnormalized trace and restrict to the indicated corner before normalizing.

Conversely reduce all vertex traces to the same positive value $h$ by taking subprojections. In the rational case choose rational subspaces of the smallest dimension. Let $M$ be the complement of the clique, of trace $m=1-nh$. Put $U_i=X_i\wedge M$ for the projections $X_i$ at the copy and let $S$ be their $U_i$-span. Starting with $S$, adjoining each $X_i$ increases trace by $h-\tau(U_i)$. Indeed the previous span is perpendicular to $b_i$ while $X_i$ is perpendicular to all other clique members. Use the projection dimension identity for meets and joins. The resulting span is perpendicular to the last vertex. Thus
$$
 \sum_i\tau(U_i)+m-\tau(S)\ge h.
$$
In particular $m>0$. Add $M-S$ to any one $U_i$. This gives a packing in $M$ of normalized score at least $h/m$, proving (4). The rational corner convention of §1 applies. A positive real and its reciprocal up to integer translation have the same degree.

## 4. Separating packing and complementary rank

Group the readings into two vectors
$$
 A(X)=(p_j(X),R_j(\overline X))_j,\qquad B(X)=A(\overline X).
$$
Disjoint union adds $A$ and takes coordinatewise maximum of $B$, with the operations reversed for complete join.

The pentagon has $A$ entries $(2,5/2)$ in every model. Indeed if $P_i$ are cyclically indexed then $P_0\wedge P_2$ has trace at least $\tau(P_0)+\tau(P_1)+\tau(P_2)-1$ and is perpendicular to both $P_3,P_4$, themselves perpendicular. This bounds total trace by two, attained on a stable pair. The five translates of that pair as diagonal coordinates give minimum trace $2/5$, and the complement is a pentagon.

Given any desired eight degrees for $A$, take $U$ realizing the four packing degrees and $V$ whose complement realizes the four rank degrees by (4). Join the following two graphs completely.

* The first is $U$ with $\lfloor9k/4\rfloor$ isolated vertices added.
* The second is $V$ with $k$ disjoint pentagons added.

For all sufficiently large $k$ the first side wins every packing and the second every complementary rank. The winning values have only rational translations. To this join append by disjoint union a clique of size $M$ greater than every current $B$ entry. This adds one to all $A$ entries and sets every $B$ entry to $M$. Further isolated vertices raise $A$ without affecting $B$.

Construct such an $X$ with the desired $A$ degrees and independently a $Y$ by complementing the construction for the desired $B$ degrees. Thus $B(X)$ and $A(Y)$ are constant integer vectors. Increase $A(X)$ by isolates until it dominates $A(Y)$. Substitute $X,Y$ at the first two vertices of a four-vertex path in order, leaving the last two singletons. Consecutive parts have all crossing edges and there are no others. Call the result $G$. Both it and its complement are connected since both quotient paths are connected. We have exactly
$$
 A(G)=A(X)+\mathbf 1,\qquad B(G)=B(X)+B(Y).
$$
For the first equality the first and third parts give the lower bound. Ignoring the middle edge of the path gives the upper bound by two disjoint joins. Here deleting edges can only increase each $A$ entry. For the second equality use the first two parts for the lower bound. Completing all edges between the odd and even parts gives an upper bound, since adding edges only increases $B$. Each side is a disjoint union with a singleton. These identities prove the degree assertion.

## 5. Reading the ranks as rates

Let $\chi_j(X)$ be the least number of colours in a projection colouring in model $j$. Each vertex has a partition of identity into colour projections, with equal colours perpendicular across edges. For the OR product, where adjacency in either coordinate suffices,
$$
 \lim_{s\to\infty}\chi_j(X^{\mathrm{OR}\,s})^{1/s}=R_j(X).
$$
For clarity we include the argument of [Ganz, §§3–5](https://hexagonmath.org/2612.13569v1) with the field and ultraproduct details.

Ranks multiply under OR. Tensor packings give one inequality. For the reverse, if all traces on $X\ \mathrm{OR}\ Y$ are at least $h$, the span in each fibre over $X$ has trace at least $hR_j(Y)$ by normalizing on it. Those spans pack $X$. A colouring with $b$ colours gives minimum packing trace $1/b$ by taking the direct sum over its colour columns.

For the upper bound take a packing with minimum trace $t>0$ on $N$ vertices. In $\ell=\lceil\log(2N)/t\rceil$ tensor copies use the first occurrence of the vertex projection as colour. At slot $k$ this means its complement in earlier slots, the projection in slot $k$ and identities thereafter. Equal slots are orthogonal across edges. The residual projection at each vertex has trace at most $(1-t)^\ell$, so the span of all residuals has trace at most $1/2$. Split the vertices into balanced halves and place the two residual spans orthogonally by separate unitary conjugations of the halves. This uses projection comparison in the factors, or ordinary dimension in matrices. Over the rationals first repeat the entire construction four times so that the span and its complement have standard orthogonal bases by §1.

Give the partial colours disjoint labels on opposite halves. On the residuals tensor with colourings of the induced halves using common labels and a common auxiliary space, possible by tensoring their spaces. Across halves the residuals are perpendicular. Repeating down to singletons uses at most $1+2\ell\lceil\log_2 N\rceil$ colours. Apply this to the powers with minimum trace at least $1/(2R_j(X)^s)$. The multiplicative overhead is polynomial in $s$, proving the limit.

Thus prescribing the degrees concerns actual limiting values on fixed graphs. The construction does not classify the full spectrum of model $a$, decide the upper-comparison question of Boundary Domains II, or provide an effective choice of every padding constant from arbitrary names. The proofs are informal and depend on the cited research inputs.
