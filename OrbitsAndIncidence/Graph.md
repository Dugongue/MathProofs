# Arbitrary finite-to-commuting colouring ratios on complementary graphs

All graphs are finite, simple and nonempty. Write $X\vee Y$ for the OR product, in which an edge in either coordinate suffices, and $X\boxtimes Y$ for the strong product. Colouring rates below are multiplicative bases, without logarithms,

$$
 C_s(X)=\lim_{n\to\infty}\chi_s(X^{\vee n})^{1/n},
 \qquad s=q,*,qc ,
$$

for finite-dimensional quantum, finite-dimensional entanglement-assisted and synchronous commuting colourings, respectively. Put

$$
 R(X)=\frac{C_q(X)}{C_{qc}(X)}=\frac{C_*(X)}{C_{qc}(X)} .
$$

A right-c.e. real is a limit of a computable decreasing sequence of rational upper bounds, allowing repetitions.

**Theorem.** The exact range of $(R(G),R(\overline G))$ is the Cartesian square of the set of right-c.e. reals in $[1,\infty)$.

In fact, prescribe a finite nonempty list of such pairs $(a_i,b_i)$, with repetitions allowed, and an integer $d\ge0$. There are graphs $G_i$ of the same order and a single integer $M$ with the following properties.

* Both $G_i$ and $\overline G_i$ have diameter two after every deletion of at most $d$ vertices.
* Take **any word** of length $n\ge1$ in the graphs $G_i,\overline G_i$. To each letter attach the weight $a_i,b_i$, respectively. Write $P$ for the product of the weights, $X$ for the OR product of the letters and $Y$ for their strong product. Then
  $$
  \omega(X)=C_{qc}(X)=M^n,\qquad C_q(X)=C_*(X)=M^nP.
  $$
* The ordinary, quantum and entanglement-assisted independence numbers of $Y$, all three corresponding Shannon capacities, its Lovász number and its ordinary and fractional Haemers bounds over **every field** all equal $M^n$.

There is a second prescription, in which the two entries are arbitrary nonnegative right-c.e. reals. One can prescribe them as the two **differences** $C_q-C_{qc}$ on $G_i,\overline G_i$. In the OR formula replace $M^nP$ by the product of $M$ plus the respective entry at each letter. All other conclusions are unchanged. These are separate constructions. Both work uniformly for uniformly given finite lists with supplied rational upper bounds.

Thus even complete knowledge of those transmission parameters at all mixed lengths, in both directions, can leave the two exponential losses independently prescribable. The assertion is about rates. It requires no one-shot ordering of the assisted and commuting models.

## 1. Inputs and their roles

For projections $P_v$ with $P_vP_w=0$ on edges of $X$, minimize $1/\min_v\tau(P_v)$. In full complex matrix algebras with normalized trace this gives projective rank $p(X)=\xi_f(X)$. In finite von Neumann algebras with faithful normal tracial state it gives tracial rank $t(X)=\xi_{\rm tr}(X)$. We use two prior results.

1. The [colouring rate theorem, Theorems 1 and 3](../SpectralRatesAndRankTables/Spectrum.md) gives $C_q=C_*=p$ and $C_{qc}=t$. See also the [preprint on the greatest spectral points](https://hexagonmath.org/abs/2612.13569v1). The supremal spectral interpretation uses the conventions of [Li and Zuiddam](https://arxiv.org/abs/1810.00744). For tracial rank and commuting colouring see [Paulsen, Severini, Stahlke, Todorov and Winter](https://arxiv.org/abs/1407.6918).
2. Apply the [uniform gap construction, Section 2](../CommonKnowledge/Gaps.md) to one fixed universal sequence $(y_e)$ of right-c.e. numbers in $[0,1]$. For every index $e$ it gives a finite graph $H_e$ and a positive integer $k_e$, both computable from $e$, such that
   $$
   \omega(H_e)=k_e,\qquad p(H_e)=k_e+y_e. \tag{1}
   $$
   Here universality means taking all programs enumerating rational bounds, clipping to $[0,1]$, starting from one and taking the running minimum. A program producing no bound is allowed. The sequence is uniformly right-c.e. by bounded simulation. The input (1) uses the [arithmetic rank theorem](../CommonKnowledge/Ranks.md), including its indexed tests based on [Fu, Qin, Xu and Yao](https://arxiv.org/abs/2612.47651v1). The computability-degree result alone would not supply (1). The proof below uses the informal proof of (1) as a lemma.

The point of taking just one universal sequence is that the total functions $e\mapsto(H_e,k_e)$ are fixed **before** selecting any self-referential programs. In particular the integer shifts can be used inside those programs. We need no bound on their rate of growth.

The graph operations used below are recalled here. Write $+$ for disjoint union and $\ast$ for join, which includes all edges between the two summands. Each of $\omega,t,p$ takes the maximum on $+$ and adds on $\ast$. Both ranks multiply on $\vee$. For the ranks use independent tensor factors for disjoint union and OR upper bounds. A join uses direct sums with trace weights proportional to the two approximating ranks, with rational approximation and repetition in matrices. Conversely, if all vertex projections have trace at least $u$, the projection onto the closed span of a module's ranges has trace at least $u$ times the module rank by normalizing the trace in that corner. The two supports in a join are orthogonal. In an OR product the supports over the first-coordinate vertices pack the first graph, giving multiplicativity. For the clique number on OR products, products of cliques give the lower bound, which is all that will be used. The matching upper bound in our applications follows from $\omega\le t$.

## 2. A test that forces the commuting value

For rational $q\ge1$ the strict inequality $t(H)>q$ is enumerable uniformly in $H,q$. We give the argument since the direction of this test matters.

Test the tracial projection equations at trace at least $1/q$ by successive moment truncations. At level $m$ use complex moments of all words of length at most $2m$ in one self-adjoint generator per vertex. Impose the unit moment one, absolute values at most one, cyclicity, conjugation under reversal and all idempotence and edge-zero equations multiplied on either side by words within the length limit. Require the vertex bounds and positivity of the matrix of moments of $u^*v$ for words of length at most $m$. Each finite feasibility question is decidable over real closed fields. Any solution in a tracial algebra passes. The same is true at an infimum by finite-dimensional compactness of each truncation.

If all levels pass, a diagonal limit gives a positive tracial functional with the stated relations. In the Hilbert space obtained by quotienting null vectors and completing, left and right multiplication by a generator are contractions since the generator is a self-adjoint idempotent modulo the relations. The left von Neumann algebra has a normal tracial vector state by cyclicity and bounded strong approximation. Its trace vector is separating because right word vectors are dense and right multiplications commute with the left algebra. This gives a tracial solution. Hence some truncation fails exactly for the stated strict excess.

In particular $t$ is lower semicomputable. The parameter $p$ is upper semicomputable by testing fixed dimensions and ranks over real closed fields. Since $1\le t\le p$, both $p/t$ and $p-t$ have the claimed upper semicomputability. This proves the necessity in the theorem.

Suppose a finite tuple of indices $e_j$ has yet to be chosen. Let $z_j(\mathbf e)$ be any uniformly right-c.e. values in $[0,1]$ depending on the entire tuple, in particular on the graphs and shifts in (1). We can select the tuple so that

$$
 t(H_{e_j})=\omega(H_{e_j})=k_{e_j},\qquad
 p(H_{e_j})=k_{e_j}+z_j(\mathbf e).
 \tag{2}
$$

Indeed, program $j$ enumerates bounds for $z_j(\mathbf e)$ and in parallel runs the strict excess test for $t(H_{e_j})>k_{e_j}$. If the test succeeds it emits the bound zero. Use the simultaneous recursion theorem to give the programs their indices. Explicitly, for program index $u$ let $s_j(u)$ index the no-input program running program $u$ with inputs $(u,j)$. Choose a single program of index $v$ that on $(u,j)$ follows the above rule with tuple $(s_l(u))_l$. Now take $e_j=s_j(v)$. Specialization and this choice of $v$ are uniform in the input data.

Success of any test would give $y_{e_j}=0$, forcing $t(H_{e_j})\le p(H_{e_j})=k_{e_j}$ by (1), a contradiction. No test succeeds, proving (2). This argument extends the strict-feasibility device in [the four-coordinate construction, Section 4](../Clockless/Rank.md) from a yes/no threshold to a value that also depends on the eventual size of the graph. The choices of $z_j$ will be given by explicit bounds below.

## 3. Ensuring small fitting ranks

Write $h_F(Y)$ for the least rank over a field $F$ of a matrix indexed by the vertices, equal to one on the diagonal and zero at distinct nonadjacent pairs. Write $s_F(X)=h_F(\overline X)$. This last parameter is submultiplicative on OR products by tensoring fitting matrices. It adds on joins by block diagonality and takes the maximum on disjoint unions. For the latter upper bound place row-column factorizations in the same space, padding by zeros. Every $s_F$ dominates $\omega$.

We use the Schläfli construction of [the amplification argument, Section 3](../SpectralRatesAndRankTables/Activation.md), in a form that needs no extra odd cycle. There is a fixed graph $L$ with

$$
 t(L)=p(L)=9,\qquad s_F(L)\le7\quad\text{for every }F. \tag{3}
$$

Take the 27 vectors
$$
 e_i,\qquad 2e_0-\sum_{j\ne i,\ j\ge1}e_j,\qquad
 e_0-e_i-e_j\quad(i<j)
$$
with indices from one through six, and pairing $\operatorname{diag}(1,-1,\ldots,-1)$. Let $D$ join pairs of distinct vectors with pairing one, and put $L=\overline D$. All other off-diagonal pairings vanish. Thus the negative Gram matrix fits $D$ over every field, giving the bound seven.

For detail, a first-type vertex $i$ meets the second-type vertices with other indices and the pairs containing $i$. The same description holds interchanging the first two types, and two pairs meet if disjoint. Each vertex has degree ten and each edge lies in exactly one triangle. The triangles are given by a first and a second index together with their pair, or by a partition into three pairs. Thus there are 45 triangles with each vertex in five. Assign the corresponding five coordinate axes to each vertex to get $p(L)\le9$.

Let $A$ be the adjacency matrix of $D$. Since $I-A$ has rank at most seven, twenty eigenvalues can be listed as one. Along with the eigenvalue ten on constants this leaves six with sum $-30$ and squared sum $150$, by the traces of $A,A^2$. They are all $-5$. Hence $(I+A_L/2)/27$ is positive semidefinite with trace one, zero on edges of $D$ and entry sum nine. This gives $\vartheta(D)\ge9$ by the primal formula for the Lovász number. Conversely $\vartheta(\overline X)\le t(X)$ for any graph $X$. Use trace-normalized unit vectors $P_v/\sqrt{\tau(P_v)}$ in the real trace Hilbert space with handle $I$ and the [handle formula](https://doi.org/10.1109/TIT.1979.1055985). Only the finite span of those vectors and the handle is needed. This proves (3).

For any $H,k$ of (2) choose an integer $r\ge1$ large enough that $|H|7^r\le k9^r$. Put $K=k9^r$ and

$$
 U=(H\vee L^{\vee r})+K_K ,
$$

where $K_m$ denotes the complete graph on $m$ vertices. Then

$$
 \omega(U)=t(U)=s_F(U)=K,\qquad p(U)=K(1+z/k).
 \tag{4}
$$

Indeed $s_F(H)\le |H|$, so the complete component attains the upper bound. The same component attains the tracial bound. In particular the quotient is unchanged. All graph choices through this step are computable even for an arbitrary tuple of indices before the fixed point is selected. Only the conclusions in (4) require (2).

## 4. Fixing the scale before asking for the digits

Use two indices for each pair, marked $A,B$. For now all indices are arbitrary. Write $j$ for a general index position and use subscripts $j$ on $k,H,U,K,z$. Choose a common positive integer $C$ bounding the prescribed ratios, or bounding one plus all prescribed differences. Choose $n_j\ge 2k_j C$ and set

$$
 V_j=U_j^{\vee n_j},\qquad D_j=K_j^{n_j}.
$$

By (4), the three values $\omega,t,s_F$ on $V_j$ will be $D_j$, whereas its projective rank will be $D_j(1+z_j/k_j)^{n_j}$. All such clique lower bounds follow by taking product cliques.

Let $T=\max_j |V_j|$. Choose $h\ge \max(d+1,8(T+1))$ and choose a common integer $M$ large enough that

$$
 M\ge 16(T+6h+2+\max_j D_j).
$$

For every position of each respective type, set

$$
 w_A=M-3h,\qquad w_B=M-T-5h .
$$

Write $w_j-1=l_jD_j+u_j$ with $0\le u_j<D_j$. Thus $l_jD_j\ge M/2$. Let $E_T$ denote an edgeless graph of order $T$. Form $J_j$ by joining $l_j$ copies of $V_j$, one clique of order $u_j$ if positive, and $E_T$. The last summand costs one in rank. In the complementary graph the many copies are disjoint, so no matter how large $l_j$ is the single $K_T$ dominates them all. It follows that on choosing the fixed point,

$$
\begin{aligned}
 \omega(J_j)=t(J_j)=s_F(J_j)&=w_j,\\
 p(J_j)&=w_j+l_j D_j\big((1+z_j/k_j)^{n_j}-1\big),\\
 \omega(\overline J_j)=t(\overline J_j)=s_F(\overline J_j)
   =p(\overline J_j)&=T.
\end{aligned}\tag{5}
$$

For the requested ratio $c_j$ set $g_j=M(c_j-1)$, or for a requested difference set $g_j$ equal to that difference. In both cases $0\le g_j\le MC$. Now give the programs of Section 2 the target

$$
 z_j=k_j\left[\left(1+\frac{g_j}{l_jD_j}\right)^{1/n_j}-1\right].
 \tag{6}
$$

Every integer on the right has been chosen from the tuple and supplied bounds alone. The expression is uniformly right-c.e. by monotonicity, using rational upper approximations for roots. Bernoulli's inequality gives

$$
 (1+1/k_j)^{n_j}\ge1+n_j/k_j\ge1+2C\ge1+g_j/(l_jD_j),
$$

so $0\le z_j\le1$ as required. Select the fixed point. Equations (5) and (6) now give precisely $p(J_j)=w_j+g_j$. Neither the shifts from (1) nor the multiplicities have to be predicted from a precision estimate for any real.

## 5. Making the two sides coexist

We use substitution in a split graph, with independent part $P$ and clique part $Q$. Each index is replaced by a graph called a module, with all possible cross edges for adjacent indices and none otherwise. For each of $\omega,t,p,s_F$, the value on the substitution is the **maximum clique weight** of the index graph with the module values as weights.

For $\omega$ this is direct. For each other parameter the join lower bound gives one direction. For the matrix rank model choose module representations close to optimal, trim to common rank within each module and equalize ranks across modules by repetition. Give clique modules disjoint coordinate slots in a space of dimension the maximum clique sum of the chosen dimensions. Each independent module can use as many slots as needed outside its clique neighbours, since it forms a clique together with those neighbours. Independent modules impose no conditions on each other. Taking infima gives the claim. For $s_F$ use the same slots with the row and column vectors of fitting factorizations, imposing zeros across adjacent modules in the index graph.

For $t$, choose the tracial module representations with costs strictly below rational upper approximations to the weights. Take a common denominator and assign slots for those rational weights as above. Use a matrix algebra on the slots tensored with all module algebras. In the diagonal blocks of the slots assigned to a module put its tracial projections in the appropriate tensor factor, zero elsewhere. If the maximum rational clique sum is $W$, every trace is at least $1/W$. Passing to the limit proves the rule. The complement of the index graph is also split, with the roles exchanged.

Take the seven nonzero vectors of $\mathbb F_2^3$ as points and the nonzero parts of its two-dimensional subspaces as lines. Distinct points lie together on a line, each line contains three points, each point lies on three lines and two different lines intersect in one point. Make the points independent and the lines a clique, with incidence for the cross edges. For each pair use modules as follows.

* At two different points place $J_A$ and $\overline J_B$, respectively.
* At each other point place $E_h$.
* At each line place $K_h$.

For $\omega,t,s_F$ the first point and its three incident lines have weight $w_A+3h=M$. Other points have weights at most $T$, and all lines together have weight $7h$. For $p$ only the first point's weight changes, giving $M+g_A$.

In the complement the clique of points has total weight $T+w_B+5h=M$ for $\omega,t,s_F$, and $M+g_B$ for $p$. Including a line instead requires omitting three incident points, each of weight at least one, to add just one. Thus these are the complementary values.

To equalize orders, first take the largest order obtained. Each $J_j$ has at most $MT+M+T$ vertices, since $l_j\le M$. Hence the shortfall in any graph is at most $2(MT+M+T)$. At one ordinary point replace $E_h$ by the disjoint union of $h$ cliques each of size between one and $M-3h$. This makes available every integer increase from zero through $h(M-3h-1)$, enough by the choices of $h,M$. The maximum point weight there is at most $M-3h$ in the original graph, and the complementary module still has all four weights equal to $h$. The calculations are unchanged.

Every module has more than $d$ vertices. In the index graph two points have a common incident line, and a nonincident point and line have a common neighbour among the lines. In its complement two lines have a point outside their union, and an incident point and line have a common neighbour among the points. In both orientations each module has a neighbouring module. Thus after the allowed deletions every pair has distance at most two, even within a module. Nonadjacent modules still exist in either direction.

## 6. All mixed products

For each letter the four values $\omega,t,p,s_F$ have now been determined on both sides. On an OR word, the product cliques, the multiplication rules for $p,t$ and the submultiplicative upper bound for $s_F$ prove the colouring formulas and give $s_F(X)=M^n$. Since the complementary letters occur as well, this gives $h_F(Y)=M^n$ by taking the OR product of the complementary letters. Also

$$
 M^n\le\alpha(Y)=\omega(\overline Y)
 \le\vartheta(Y)\le t(\overline Y)=M^n .
$$

The fractional Haemers bound lies between independence and the ordinary bound by restriction to independent sets and use of block size one. The assisted independence number is at most the Lovász number by [Beigi's bound](https://arxiv.org/abs/1002.2488). The projective quantum model lies between the ordinary and assisted ones. All these bounds apply to every strong power by repeating the word, proving the capacity assertions as well.

In particular, if $a$ and $b$ are prescribed ratios, the rate loss on a word with $u$ copies of $G$ and $v$ copies of $\overline G$ is exactly $a^u b^v$. The same numbers also describe the ratios of maximal spectral values on the complementary strong products by the rate theorem cited in Section 1. Even the question whether the finite rate on **both** sides equals the commuting one is $\Pi^0_2$-complete. Indeed, equality to one for a right-c.e. ratio bounded below by one is a universal precision test followed by existential approximation. Conversely for a decidable relation $Q(i,l,m)$ prescribe

$$
 a_i=1+\sum_{l\ge0:\ \forall m\,\neg Q(i,l,m)}2^{-l-1},\qquad b_i=1.
$$

Enumerating the excluded terms gives uniform decreasing bounds. Apply the theorem to a singleton list for each $i$. Equality on both sides holds exactly when $\forall l\,\exists m\,Q(i,l,m)$, even with $M$ supplied. The coding changes no transmission value relative to this known integer.

The proof is informal. The arithmetic input (1) is the only graph-value realization theorem used. All uses of the split substitution and Schläfli construction, adapted from [the complementary amplification proof](../SpectralRatesAndRankTables/Activation.md), have been detailed here because integer offsets and the choice of multiplicities affect exact values.
