# Algebraic dependence and Turing degrees of fractional Haemers bounds

## Main results

Fix an acceptable enumeration $(W_e)_{e\ge0}$ of the computably enumerable (c.e.) subsets of the nonnegative integers. Let $H(G)$ be the fractional Haemers bound over **any field of characteristic zero**. This is the infimum of $\operatorname{rank}(M)/r$ for block matrices indexed by the vertices of a finite simple graph, with diagonal blocks $I_r$ and zero blocks at every distinct nonadjacent pair, for integers $r>0$. Let $\mathcal C$ be the field of computable real numbers. Write $w_e$ for the indicator sequence of $W_e$.

**Theorem 1.** There is a computable sequence of finite simple graphs $G_e$ with the following properties.

1. $H(G_e)$ has precisely the Turing degree of $W_e$. These exhaust the degrees of all finite graph values of $H$. The independence number, Shannon capacity and Lovász number of $G_e$ coincide at a computable positive integer.
2. For each finite list of indices $E$,
   $$
   \begin{aligned}
   \operatorname{trdeg}_{\mathbb Q}\mathbb Q(H(G_e):e\in E)
     &=\dim_{\mathbb Q}\langle w_e:e\in E\rangle \pmod{\text{finitely supported sequences}},\\
   \operatorname{trdeg}_{\mathcal C}\mathcal C(H(G_e):e\in E)
     &=\dim_{\mathbb Q}\langle w_e:e\in E\rangle \pmod{\text{computable sequences}} .
   \end{aligned}
   $$
   The right sides mean dimensions of the images in the indicated quotients of rational sequences. In particular, in every nonzero c.e. degree there are infinitely many values algebraically independent over **all** computable reals. One can choose these families jointly independent across the different nonzero c.e. degrees.
3. The same assertions about degrees and algebraic dependence hold for the optimal constants of a computable sequence of single linear inequalities for rank distances, even on real orthogonal projections of rank half their order.

**Theorem 2.** Under computable many-one reductions the following problems on finite graphs are complete at the indicated levels.

| Question | Level |
|---|---|
| $H(G)=H(F)$ | $\Pi^0_2$ |
| $H(G)>H(F)$ | $\Sigma^0_2$ |
| Is $H(G)$ computable? | $\Sigma^0_3$ |
| Are $H(G),H(F)$ algebraically dependent over $\mathbb Q$? | $\Sigma^0_3$ |
| Are they algebraically dependent over $\mathcal C$? | $\Sigma^0_3$ |

In every two-graph lower bound both values individually have degree $\mathbf 0'$. The two graphs can have a common, explicitly given integer for all six independence, Shannon and Lovász numbers.

**Dependencies.** These are extensions of Grenfell's one-graph theorem [G], using the multiplication-table gap and the proof of its printer construction, including the external inputs [F] and [A]. We give the changes needed for a synchronized, parameterized family. The distance result uses [D]. These are informal proofs relying on the cited preprints. As in the clarification in [G], fix once and for all a sufficiently large repetition parameter in the external reduction. Existence of such a fixed integer suffices for computability of the maps below. No numerical choice of that integer or explicit size of the graphs is asserted.

## 1. A common sequence of digit positions

There exist fixed integers $R\ge2$, $B=16R$, a positive rational $c=1/(1024R)$, a computable sequence of integers $0<h_0<h_1<\cdots$ with $h_{n+1}/h_n\to\infty$, and computable integers $A_e$ such that
$$
 H(G_e)=A_e-c x_e,\qquad
 x_e=\sum_{n\ge e} w_e(n) B^{-h_n}. \tag{1}
$$
The cutoff $n\ge e$ makes the scheduling problem finite at each tick. An independent application of [G, Theorem 1] to each row would not give the common clock needed in (1).

Here are the details. Use [G, Proposition 2] with machine-input pairs testing $n\in W_i$. The table producer always terminates. Its finite table has an invertible complex solution with labels $0,1$ prescribed to be $I,-I$ in the affirmative case. Otherwise every assignment respecting those prescriptions violates a multiplication relation in normalized rank by more than $10^{-36}$. We use the same producer for every row.

Modify the local program of [G, §3.1] as follows. An extra read-only track is marked on the plane with first spatial coordinate $e$. Stage $n$ prints the tables for all $(i,n)$ with $0\le i\le n$, one after another, using the same work and erasure lists independently of this track. There is a separate, initially empty, selected table track. Reset the selection flags at the beginning of each stage. Before printing each table, visit position $i$ on the first axis and copy the mark there into one auxiliary bit. For each triple in the list visit its site, and set its selected data bit to one if the auxiliary bit is set. Carry a separate bit recording whether any row was selected. On return to the origin after all lists, issue a one-tick output if and only if some row was selected. Then visit all the same lists again to erase the selected track. Unselected writes are idle writes of the same duration. Neither auxiliary bit nor selected data ever changes the trajectory, work tape or timing of the controlling head. Successive lists can be recomputed for erasure. On the selected track there is only the table for $(e,n)$ if $e\le n$, and otherwise nothing. The clock tick $h_n$ is the potential output tick even if the output bit is off. As in [G], only the table at a tick with output on can yield a reward. It is permissible to have partially written data at all other times.

For clarity, timing can be made sufficiently sparse without any time bound on producing tables. On an independent track let a marker move outward along the first axis one cell every two ticks from time zero. Start the first stage after a fixed delay. Between stages $n$ and $n+1$ perform $n+1$ successive waits at the origin. In each wait send a pulse at speed one along the axis until it meets the marker and returns at speed one. Meeting can be detected by coincidence of the two tracks. A pulse sent at time $t\ge4$ travels at least $\lfloor t/2\rfloor$ steps outward, so each wait multiplies elapsed time by at least $3/2$. All control overhead only increases that bound. Every wait ends and all tick positions are computable. All tracks have fixed finite alphabets. On a box through time $h$ the origin and printed data agree with the unbounded calculation, since all moving signals start at the origin and move at speed at most one. The read-only mark is static and can also be tested directly where visited.

The only new spatial predicate required in [G, §3.3] is the mark. Use its affine zero test
$$
 Z(C_{x_1}-e I)
$$
from [G, (11)] in the initial indicators of the extra track. The track then copies itself. If needed explicitly impose commutation of this test with every counter, as for the coordinate tests. On every cell the test has the indicated scalar reading up to rank error at most the defect, uniformly in $e$, by [G, Lemma 6]. Indeed on a zero eigenvalue use the equation for the partial inverse, and elsewhere use the equation for right annihilation by the affine expression. The location of the mark has no influence before it is read. At $e=0$ the origin and the mark simply occur together. The number of terms and factor occurrences in the expanded local rules can be bounded by one integer $\ell$ independent of $e$, since $e$ occurs as a scalar, and the rank cost of scalar multiplication is at most one times the original rank cost.

To spell out the application of [G], use its eight counters, masks, shifts and table equations unchanged with this local rule. Take $R=32\ell$. For level $h$ the dimension of the base space differs from $2^{-8}16^{-h}N$ by at most $200\delta$, with $N$ the matrix order and $\delta$ the maximum unnormalized equation defect. The reading estimate of [G, Lemma 7] applies to the expanded rules including the mark. The proof of Lemma 8 there bounds the available rank by the base dimension times $b_h$, plus $O((h+1)^2\ell^h)\delta$, where $b_{h_n}=1$ exactly for $n\ge e$ with $n\in W_e$, and all other bits are zero. Indeed an off signal has only the propagated local error, and an on signal at an unsuccessful row uses precisely the negative table gap above. Equation (16) there therefore gives
$$
 R d_h\le 2^{-8}16^{-h}N b_h+d_{h+1}+O((h+1)^2\ell^h)\delta
$$
for the ranks selected at successive bases. Discounting by $R^{-h-1}$ gives the output bound $2^{-8}x_eN/R+O(\delta)$ with an effective constant, using the explicit error estimates of [G, §§4–5]. In the finite cutoff models of §5.2 take the mark to be its actual scalar on each cell. On successful levels use any exact table solution, and on all other levels choose the zero table corner. This is allowed even at incomplete writes. The same backward dimension recurrence realizes normalized output tending to $2^{-8}x_e/R$ with vanishing relative defect. No decision about success is part of the graph construction.

In particular we have exactly the two hypotheses used by the four-corner, event and penalty steps of [G, §§6.1–6.2]. They yield an effectively constructed graph $J_e$ with
$$
 s(J_e)=a_e+c x_e \tag{2}
$$
for a computable integer $a_e$, where $s(J)$ is the supremum of the sum of ranks divided by ambient dimension over idempotents annihilating each other in both orders on edges. The factor $1/4$ is the four-corner loss. In the notation of [G], $a_e=Mp_0$. The penalty and graph size may depend on the row. The equal-rank layer identity [A, Theorem 8.2] gives a graph of value $2|V(J_e)|-s(J_e)$. The integer padding in §4 below proves (1). The characteristic-zero transfer from complex matrices uses polynomial rank factorizations, the weak Nullstellensatz and restriction of scalars from a number field to $\mathbb Q$, as in [G, §6.3]. It also applies to any prescribed finite tuple of idempotent ranks, hence to (2).

## 2. Algebraic dependence from the first discrepant column

The degree assertion follows by reading the digits in (1). After each position the tail is at most $1/(B-1)$ of its unit, so a fixed precision margin suffices even for a terminating expansion. The missing finite prefix can be hardwired for each fixed $e$. Conversely the set computes the sum by the geometric tail bound. For every finite graph the strict upper rational cut of its value is c.e. by enumeration of rational fitting matrices, using the characteristic-zero transfer. This cut computes the value. If the value is irrational the reverse holds by approximation, and if rational both degrees are zero.

A rational linear combination of the indicator sequences with finite support gives a rational combination of the corresponding sums with rational value. A combination whose digit sequence is computable similarly gives computable value. Finite omissions do not matter. Choosing a basis in each quotient therefore proves the upper bounds. For the reverse bounds take an independent sublist, writing $x=(x_1,\ldots,x_k)$ for its sums, and $v_n$ for the simultaneous binary digit column including the initial omissions.

**Over the rationals.** Suppose a nonzero polynomial $P$ of least degree $D$ with integer coefficients vanishes at $x$. Put $x^{[n]}=\sum_{j\le n}v_jB^{-h_j}$. Lipschitz continuity on the unit cube gives
$$
 |P(x^{[n]})|=O(B^{-h_{n+1}}).
$$
A nonzero such value has magnitude at least $B^{-D h_n}$. Thus $P(x^{[n]})=0$ for all sufficiently large $n$. Subtract consecutive identities and divide by $B^{-h_n}$. Along any subsequence where $v_n=v$ is constant this gives $\nabla P(x)\cdot v=0$ in the limit. The infinitely recurring columns span $\mathbb Q^k$, since otherwise a nonzero rational functional kills all but finitely many columns. Hence all first derivatives vanish at $x$, contradicting minimality in characteristic zero.

**Over computable reals.** Now let a nonzero polynomial $P$ of least degree over $\mathcal C$ vanish at $x$. Let $V$ be the real subspace of directions $v$ for which $\partial_v P$ is identically zero. It is proper. In such directions $P$ is constant on each parallel line.

Take simultaneous rational stage approximations $x(s)$ using the c.e. enumerations through stage $s$ and positions through $s$. The discrepancies $u_{s,n}=v_n-v_n(s)$ belong to a fixed finite set of integral columns. Whenever there is a first $j$ with $u_{s,j}\notin V$, discard all earlier discrepancies in evaluating $P(x(s))$. Since $j$ tends to infinity along these stages, Taylor expansion and increasing gaps give
$$
 P(x(s))=-B^{-h_j}\nabla P(x)\cdot u_{s,j}+o(B^{-h_j}).
$$
The displayed derivative is nonzero by minimality, as the direction is integral and outside $V$. Its magnitude has a positive lower bound on the finite set of possibilities.

The rational span of the integral difference columns in $V$ is proper. Choose a nonzero integer row $b$ annihilating this span. Its first possible nonzero contribution occurs no earlier than $j$, so for some integer $K>0$ and all sufficiently late stages
$$
 |b\cdot(x-x(s))|\le K|P(x(s))|.
$$
If no such $j$ exists both sides vanish. Thus $b\cdot x$ is computable. Hardwire $K$ and the initial stage, and for error $\epsilon$ dovetail the tests for any later stage with $|P(x(s))|<\epsilon/K$. The strict tests are semidecidable and convergence ensures success.

This computes the bounded signed integer digits $b\cdot v_n$ after hardwiring a finite prefix. Indeed for each remaining $n$ the tail after $n$ has magnitude less than $B^{-h_n}/4$ by the increasing gaps and the bound $\|b\|_1$. Subtract the known prefix, scale by $B^{h_n}$ and round with approximation error below $1/8$. This contradicts independence modulo computable sequences. The formulas for $H$ follow by the separate invertible rational affine changes in (1).

Choose one representative set for each nonzero c.e. degree. Place infinitely many copies of each on distinct infinite computable columns of a computable partition of the integers, with zeros elsewhere. The assignment of distinct columns need not be effective across degrees. Every nontrivial finite rational combination restricts on a participating column to a nonzero multiple of a noncomputable set. The second formula gives joint independence.

## 3. Single sharp rank-distance inequalities

Write $J=J_e$ with vertex set $[n]$ and neighborhoods $N_i$. For subspace ranks $r(S)=\dim\sum_{i\in S}U_i$ set
$$
 F(r)=\sum_i\big(r(N_i\cup\{i\})-r(N_i)\big).
$$
The best constant in $F(r)\le t r([n])$ is $s(J)$. Indeed take in each $U_i$ a complement of its intersection with the sum of the neighboring spaces. Project onto this complement with kernel containing that sum, working in the total span. This yields a packing of total rank $F(r)$. Conversely images in an idempotent packing meet the neighboring sums trivially. Using their span as denominator can only increase the ratio.

For matrices indexed by subsets of $[n]$ put $d(A,B)=\operatorname{rank}(M_A-M_B)$, $r_d(A)=d(\emptyset,A)$ and $[A,B,C]=d(A,B)+d(B,C)-d(A,C)$. Put
$$
 \Delta(d)=\sum_{A,B\subseteq[n]}
 \big([A,U,B]+[\emptyset,A,U]+[\emptyset,B,U]\big),
 \qquad U=A\cup B
$$
with $U$ interpreted separately in each summand. The least $t$ such that
$$
 F(r_d)-3n\Delta(d)\le t\,d(\emptyset,[n])
$$
for all matrix sizes is $a_e+c x_e$. Apply [D, Theorem 11] to $s(J)r([n])-F(r)$. Its coefficient norm is at most $s(J)+2n\le3n$. The reverse bound follows on the face $\Delta=0$, which recovers all linear ranks up to scaling and limits. This holds even for half-rank real orthogonal projections by the same theorem. Equations (1) and (2) are related by invertible rational affine changes, completing Theorem 1 subject to the padding below.

## 4. Padding

The bound adds on disjoint unions by block diagonality and takes the maximum on joins by placing the two factorizations in the larger ambient space after equalizing block sizes by repetition. For any finite list of graphs on at most $v$ vertices each, replace each $W$ by
$$
 (W\sqcup 10v\,C_5)\vee I_{24v},
$$
where $I_k$ is edgeless. This adds $25v$ to every value since $H(C_5)=5/2$. All three classical numbers equal $24v$ by the independent set and the Lovász upper bound since $v+10v\sqrt5<24v$. This is [G, §6.4] with a common size bound, and proves the padding used in (1).

## 5. Proof of Theorem 2

Use uniform decreasing rational approximations from the strict upper cuts. Strict comparison is $\Sigma^0_2$ by a positive rational margin holding eventually, and equality is $\Pi^0_2$. For computability guess a program, require totality, and require for every precision $k$ and every stage bound some later approximation within $2^{-k}$ of the program output at $k$. These requirements after guessing are $\Pi^0_2$. Passing to the limit suffices, and a computable limit permits strict slack. For dependence guess a nonzero polynomial and require its evaluation along the approximations to come arbitrarily close to zero at arbitrarily late stages. For computable coefficients guess finitely many programs giving fast Cauchy names. Totality and pairwise consistency at prescribed precision are $\Pi^0_2$, and nonvanishing of some coefficient has a finite witness. Evaluate along the converging names. These tests give the claimed upper bounds.

Use the standard completeness of the c.e. index sets ALL at $\Pi^0_2$, COF and REC at $\Sigma^0_3$ [S], for sets equal to the whole domain, cofinite and computable, respectively. Theorem 1 immediately reduces REC to computability.

For comparison fix a halting set $K$. Given $e$ prepare two c.e. rows with indices $f,g$ that both suppress all positions below $L=\max(f,g)$. Above and including $L$ give both rows bits $1_K(j)$ at even positions $2j$. At odd positions $2\langle i,j\rangle+1$ put one on the reference row and $1_{W_e}(i)$ on the test row, using a computable pairing bijection. The simultaneous parameterized recursion theorem supplies the indices effectively. Explicitly use the ordinary parameterized fixed-point theorem on one master enumerator of tagged pairs. From its own index the master computes the two section indices by specialization, hence their maximum, before emitting either row. This avoids needing any missing halting bits.

The two sums in (1) agree precisely when $W_e$ is the entire domain, since each missing membership removes infinitely many odd digits. Otherwise the test sum is smaller. Equalize the integer offsets $A_f,A_g$ by adding isolated vertices and use the common padding. The test graph has the larger value precisely on the complement of ALL.

For dependence keep the shared even bits and omit synchronization, since finite changes disappear in both quotient spaces. Over $\mathbb Q$ take all odd bits one in the reference row and $1_{W_e}(j)$ in the test row at $2j+1$. A rational combination with finite support must have coefficients summing to zero by the even bits. A nonzero such combination exists exactly when $W_e$ is cofinite. Over $\mathcal C$ take zero odd bits in the reference row and $1_{W_e}(j)$ in the test row. A computable combination again has coefficients summing to zero by noncomputability of the even bits. Dependence is now equivalent to membership in REC. Both rows in every pair reduction have degree $\mathbf 0'$ by the even positions. Common padding preserves dependence. This completes the proof.

## References

- [G] M. Grenfell, [A finite graph with a noncomputable fractional Haemers bound](https://hexagonmath.org/2701.00550v1), especially Proposition 2 and §§3–6. See the [scope clarification](https://github.com/macklpgr/fractional-haemers/tree/v1.0.1).
- [D] M. Grenfell, [Graph distances and matrix rank](https://hexagonmath.org/2701.00552v1), §9.
- [A] D. Ganz, [Real algebraic closure and universality of fractional graph ranks](https://hexagonmath.org/2612.09426v1), §§8–13.
- [F] H. Fu, N. Yu, X. Zhang and T. Zhao, [LIN-MIP* = RE](https://arxiv.org/abs/2612.47621), Theorem 1. See also B. Bachner, [Non-linear-sofic groups exist](https://arxiv.org/abs/2612.48686), for the method used in [G, §2].
- [S] R. I. Soare, *Recursively Enumerable Sets and Degrees*, Springer, 1987, on the recursion theorem and complete index sets.
