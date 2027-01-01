# Which tracial limits can one observation realize?

For every finite graph, the limiting vectors of distances from a common center in the diameter tests below are **precisely the limits of normalized matrix ranks with overlaps on edges tending to zero**. Even an infinite-dimensional background and continuous mixtures give no other limiting profiles. The conversion preserves all moments of the distinguishing projections, with a dimension-independent error bound.

There is a sharp difference between these limits and arbitrary tracial representations. For every rational $q>2$ we construct a family where the unrestricted tracial optimum is always $1/q$, the complementary Lovász number is always $q$, and the exact metric problem never attains $1/q$. Nevertheless deciding whether the vanishing-error metric optimum reaches $1/q$ is $\Pi^0_2$-complete. In the affirmative cases no computable bound, uniform in graph order and requested accuracy, suffices even for the dimension needed to capture **one percent of the background mass**.

## 1. Metric tests and statements

A state is a positive trace-class operator of trace one on a separable infinite-dimensional real Hilbert space. Set $d(S,T)=\|S-T\|_1/2$. For a nonempty finite graph $G$ choose a center $R$ and two endpoints $X_i,Y_i$ per vertex, subject to

$$
d(X_i,Y_i)\ge1-\epsilon,\qquad
d(R,X_i)+d(R,Y_i)\le1+\epsilon,\qquad
d(X_i,X_j)\ge1-\epsilon\quad(ij\in E(G)).
\tag{1}
$$

Write $s_i=d(R,Y_i)$ and let $\mathcal L(G)$ be the set of limits of the vectors $s$ along sequences with $\epsilon\to0$. Write $r_*(G)=\max_{s\in\mathcal L(G)}\min_i s_i$. Compactness of the cube and a diagonal sequence give compactness of this limit set.

These are exactly the tests of [A graph of distances, §1](../ContrastThresholds/Distances.md). By [One time, every order, §§1 and 4](../ContrastThresholds/Windows.md) we can use a single scalar observation of vertical velocity in unforced three-dimensional Navier–Stokes flow. At any chosen order $m\ge2$ the signed preparations there agree through order $m-1$, and the metric on their order-$m$ data is $d$. All states are allowed on a positive time window. For the one-time realization we restrict to finite algebraic preparations on finitely supported algebraic inputs and a specified exact observation time in that theorem. One difference of two mean readings per record suffices. Errors in (1) concern the metric tests, with no assertion of stable reconstruction from perturbed scalar readings.

Write $\operatorname{tr}_D$ for normalized matrix trace and $\operatorname{Tr}$ for ordinary trace. For a projection tuple $p_i$ in dimension $D$ its profile consists of $\operatorname{tr}_D p_i$ and its edge overlaps are $\operatorname{tr}_D(p_i p_j)=\|p_i p_j\|_2^2/D$ with unnormalized Hilbert–Schmidt norm.

**Theorem 1.** For every $G$ the following give the same set of vectors.

1. $\mathcal L(G)$.
2. The same limit set using only the finite algebraic preparations above, even with a normalized identity on a finite subspace as center and both vertex tests in (1) exact.
3. Limits of profiles of real matrix orthogonal projections in arbitrary finite dimensions with all edge overlaps tending to zero. Complex matrices give the same vectors.
4. Traces of projections with zero products on edges in a tracial ultraproduct of matrices.

In particular a limit may always be achieved using errors only on edges. The theorem leaves small overlaps in the approximating matrices.

**Theorem 2.** Fix a rational $q>2$. The predicate $r_*(G)\ge1/q$ is $\Pi^0_2$-complete. Hardness already holds on an effective family satisfying all the following conditions.

* Every graph has $\vartheta(\overline G)=q$ and $\alpha(\overline G)=\lfloor q\rfloor$.
* In arbitrary finite von Neumann algebras with normalized faithful normal trace, the maximum of $\min_i\tau(p_i)$ for projections annihilating one another on edges is exactly $1/q$.
* No choice of states with $\epsilon=0$ has $\min_i s_i\ge1/q$, even allowing infinite-dimensional states.
* Thus on this family the predicate is **equality** to $1/q$. On every affirmative instance, as $\epsilon\to0$ and the minimum score tends to $1/q$, $\|R\|_{\rm op}\to0$ and the von Neumann entropies of the center and all endpoints diverge.

Here $\Pi^0_2$ means definability by $\forall n\,\exists l$ followed by a decidable predicate, with completeness for computable many-one reductions.

**Theorem 3.** Fix any rational $0<\eta<1$. On this same family there is no total computable function $B(N,n)$ with the following property. For each affirmative graph of order $N$ and each $n\ge1$ there are states satisfying (1) at $\epsilon=2^{-n}$ with minimum score at least $1/q-2^{-n}$ and

$$
\sum_{j=1}^{B(N,n)}\lambda_j(R)\ge\eta ,
\tag{2}
$$

where the eigenvalues are in decreasing order. In particular no such bound works on the number of atoms or on center entropy. This is a uniform assertion over the family.

## 2. From metric intervals to matrix moments

For each vertex let $P_i$ be the positive spectral projection of $X_i-Y_i$. For $0<\epsilon\le1$ we have, with absolute constants,

$$
\begin{aligned}
|\operatorname{Tr}(R P_i)-s_i|&\le 3\epsilon,\\
\|[P_i,R]\|_1&=O(\sqrt\epsilon),\\
|\operatorname{Tr}(R P_iP_j)|&=O(\epsilon^{1/4})\qquad(ij\in E(G)).
\end{aligned}
\tag{3}
$$

Indeed for trace-zero self-adjoint $A$ the deficit of $P$ in maximizing $\operatorname{Tr}PA$ is $\operatorname{Tr}((1-P)A_+)+\operatorname{Tr}(P A_-)$. For $P=P_i$, the deficits for $X_i-R$ and $R-Y_i$ sum to at most $2\epsilon$, while $\operatorname{Tr}(P_iY_i)$ and $\operatorname{Tr}((1-P_i)X_i)$ are at most $\epsilon$. This gives the first estimate. For $Z\ge0$ the off-diagonal block has trace norm at most the geometric mean of the traces of its diagonal blocks, by factoring through $Z^{1/2}$. Apply this to $Y_i$ and the two parts of $R-Y_i$ to get the second estimate.

Also $P_i R P_i\le P_iX_iP_i+B_i$ with $B_i=P_i(X_i-R)_-P_i$ of trace at most $2\epsilon$, and $\|P_iX_iP_i-X_i\|_1\le 2\sqrt\epsilon+\epsilon$. For an edge let $Q$ be the positive spectral projection of $X_i-X_j$. Thus $\operatorname{Tr}((1-Q)P_i R P_i)$ and $\operatorname{Tr}(Q P_j R P_j)$ are $O(\sqrt\epsilon)$. Splitting the Hilbert–Schmidt inner product of $P_iR^{1/2}$ and $P_jR^{1/2}$ by $Q,1-Q$ gives the last estimate.

### Spectral cuts

We use the spectral integration argument of Connes, as in [Vidick, Lemmas 2.11–2.12](https://arxiv.org/pdf/2103.02468#page=10), giving the estimates here. Put $E_t=1_{[t,\infty)}(R)$ for $t>0$ and let $D_t=\operatorname{Tr}E_t$. The measure $D_t\,dt$ is a probability. We ignore the zero-dimensional cuts. On $E_t$ let

$$
A_i(t)=E_tP_i E_t,\qquad Q_i(t)=1_{[1/2,1]}(A_i(t)).
$$

First,

$$
\int_0^\infty\|[E_t,P_i]\|_2^2\,dt
=\sum_{a,b}|\lambda_a-\lambda_b|| (P_i)_{ab}|^2
\le 2\|[R^{1/2},P_i]\|_2
=O(\epsilon^{1/4}).
\tag{4}
$$

The equality uses an eigenbasis including the kernel. For the inequality factor the eigenvalue difference via square roots and use Cauchy–Schwarz, since $\|R^{1/2}P_i+P_iR^{1/2}\|_2\le2$. For the last step use $J=2P_i-I$ and

$$
\|A-B\|_2^2\le\|A^2-B^2\|_1
$$

for positive Hilbert–Schmidt $A,B$, taking $A=R^{1/2}$, $B=JAJ$. Indeed testing $A^2-B^2=A(A-B)+(A-B)B$ against the sign of $A-B$ gives $\operatorname{Tr}(|A-B|(A+B))$, at least $\operatorname{Tr}((A-B)^2)$ by considering the positive and negative spectral parts separately.

For any word $W$ of length $l\ge1$,

$$
\left|\operatorname{Tr}(R\,W(P))-
\int\operatorname{tr}_{D_t} W(Q(t))\,D_t\,dt\right|
\le C l^2\epsilon^{1/4}
\tag{5}
$$

for an absolute effective $C$. Indeed integrate $\operatorname{Tr}(E_tW(P)E_t)$ and insert $E_t$ between factors successively from the left. With $E=E_t$, each error in trace is at most

$$
\|EP_i(1-E)\|_2\ \|(1-E)W'(P)E\|_2 ,
$$

where $W'$ is the remaining word and the omitted preceding factors are contractions. Bound the second term by the sum of commutator norms for the letters in $W'$. Apply (4) and integral Cauchy–Schwarz. Finally the cost per letter of rounding $A_i$ to $Q_i$ in trace norm is at most $2\operatorname{Tr}(A_i-A_i^2)=\|[E,P_i]\|_2^2$. This proves (5). For instance the bounds above give $\|[P_i,R]\|_1\le 8\sqrt\epsilon$, so the right side of (4) is at most $4\epsilon^{1/4}$ and $C=10$ suffices.

The integral in (5) is a countable convex combination of finite matrix moments. For any fixed finite list of words, approximate it by finite convex combinations and realize rational weights by repeating orthogonal direct summands, adjusting multiplicities for their dimensions. Taking successively longer word lists shows that **every limiting joint moment sequence** of the distinguishing projections has approximating matrix moments. In particular (3) proves the desired implication from (1) to condition 3 of Theorem 1.

### Returning to records with a flat center

Given projections $p_i$ in dimension $D$, let $R=I_D/D$, $s_i=\operatorname{tr}_D p_i$. In fresh mutually orthogonal directions $u_i,v_i$ outside the center space take

$$
X_i=p_i/D+(1-s_i)[u_i],\qquad
Y_i=(I_D-p_i)/D+s_i[v_i],
$$

where $[u]=u\otimes u$. Their separation is one, their distances to $R$ are $1-s_i,s_i$, and testing $X_i-X_j$ on $p_i+[u_i]$ gives

$$
d(X_i,X_j)\ge1-\operatorname{tr}_D(p_i p_j).
$$

Complex projections can be realified without changing normalized traces or overlaps. Real subspaces can be approximated in fixed dimension by spans of rational bases, with rational orthogonal projections by the Gram formula. Thus the displayed states may use algebraic unit vectors with rational masses by orthonormalization. This proves condition 2.

For clarity, the matrix ultraproduct in condition 4 takes bounded sequences of matrices modulo those tending to zero in **normalized** Hilbert–Schmidt norm along a free ultrafilter, with trace given by the ultralimit. Projections lift to projections by symmetrizing and rounding at $1/2$, since the distance of a real number to $\{0,1\}$ is at most twice its idempotence defect. Edge annihilation then says exactly that normalized overlaps tend to zero along the ultrafilter. Selecting simultaneous approximants for finitely many conditions gives ordinary sequences. Conversely any sequence in condition 3 gives such projections. This proves Theorem 1.

We use below that matrix limits give tracial representations, also seen by taking limiting word moments and completing the tracial inner product as in [Distances, §3](../ContrastThresholds/Distances.md). We call a tracial representation **matrix approximable** here if its generator moments are limits of normalized matrix moments. Equalities of polynomials in the generators then hold in normalized Hilbert–Schmidt norm along those approximations. This follows by applying moment convergence to the squared defect.

## 3. Three colors and rational traces

We give the reduction in detail. In particular a nonzero corner of a limiting algebra must remain usable. Counting only the average ranks of the vertices would lose this information.

### The game input

Use [Mousavi, Nezhadi and Yuen, Lemma 6.7 and its proof](https://arxiv.org/pdf/2110.04651#page=86). From a program index $a$ one obtains effectively a finite synchronous game whose finite-dimensional **synchronous** value is one exactly when the program halts on every natural input. The proof there uses the synchronous value of the compressed game. Only equality to one is used. There is no uniform promise gap in the reduction here. We use the formulation of synchronous strategies by projections in a finite-dimensional tracial algebra in §1 of that paper.

We recall how to work entirely with projection equations. Use one partition of identity into answer projections per question, and require zero products on the forbidden pairs with positive question probability. Synchronous value one means precisely a matrix-approximable tracial solution of these equations. In one direction take a sequence with losses tending to zero. Each of the finitely many forbidden overlaps tends to zero. Matrix summands with arbitrary weights can be replaced by normalized matrix traces to arbitrary precision by rational repetition, and subsequential word limits give the asserted solution. Conversely an approximating sequence can be rounded to exact partitions for the individual questions. After rounding the first projection, compress the second to its orthogonal complement, round, and continue, taking the remaining complement for the last answer. The change at each step tends to zero in normalized Hilbert–Schmidt norm, since previous products tend to zero and each compressed self-adjoint operator has idempotence defect tending to zero. The sum identity proves the assertion for the last answer. All forbidden overlaps therefore tend to zero. Missing question pairs may be made accepting, with the synchronous rule on equal questions. Extra questions and forbidden dummy outputs can be added to ensure at least two questions and three answers. These changes preserve the projection equations up to zero or free choices.

Apply the effective three-coloring construction of [Harris, Theorems 4.5–4.6 and Corollary 4.7](https://arxiv.org/pdf/2305.18116#page=15). It yields a graph $H(a)$ such that a matrix-approximable solution exists exactly when there is a matrix-approximable three-coloring of $H(a)$. Here a three-coloring consists of three orthogonal projections summing to identity at each vertex, same colors annihilating on edges.

For explicit justification of the model, the cited homomorphisms give a coloring from the game equations and in reverse give the game equations in a nonzero unital subalgebra of the algebra generated by the coloring projections. This last subalgebra can have a different unit. Its unit is a nonzero projection $e$ of positive trace. Its generators and $e$ are polynomials in the original projections, since the theorems use the algebraic generated algebra. Evaluate the polynomials on the matrices, symmetrize and round the approximate unit to a projection, and compress the remaining polynomials to its image. All changes have vanishing normalized Hilbert–Schmidt error by the polynomial identities, with bounded operator norms. The relative dimensions tend to $\tau(e)>0$, so normalizing by these dimensions preserves convergence to the corner trace $\tau/\tau(e)$. Individual partition rounding was just proved. This explains both uses of the reduction without requiring that every abstract tracial solution be matrix approximable.

### Repeating the three active coordinates

From $H=H(a)$ form $X$ with vertices $(v,c)$ for $v\in V(H)$ and $c\in\{1,2,3\}$. Make each color triple a clique and join equal colors on adjacent vertices of $H$. Three-colorings give projection representations of $X$. Taking the direct sum of the three cyclic color permutations makes all traces $1/3$ and preserves matrix approximability. Conversely traces at least $1/3$ force each triangle sum to be identity by faithfulness.

Write $q=N/m$ with $m\ge2$ and $N\ge2m+2$, scaling if necessary. Begin $G$ with the graph of $m$-subsets of $[N]$ joined under disjointness. Use the extension in [Distances, §6](../ContrastThresholds/Distances.md) **once for every three-element set $A\subset[N]$**, on the same original vertices. In the copy for $A$, put $B=[N]\setminus A$ and add

$$
U_{v,P}\quad(v\in V(X),\ P\subset B,\ |P|=m-1),\qquad
W_{v,Q}\quad(v\in V(X),\ Q\subset B,\ |Q|=m-2).
$$

The copy index is suppressed. Connect each vertex to all original sets disjoint from its indicated set $A\cup P$ or $A\cup Q$. Join $U_{v,P}$ to $W_{v,Q}$ for disjoint $P,Q$. Join $U_{v,P}$ to $U_{w,P'}$ for edges $vw$ of $X$ and disjoint $P,P'$. There are no edges between different copies off the original vertices.

A matrix-approximable coloring gives a matrix-approximable representation of $G$ with all traces $1/q$. Indeed use $N$ coordinate spaces of equal dimension and on the original vertices project onto the indicated coordinates. Within the three coordinates of $A$ use the cyclic direct sum for $v$, with its complement in those three coordinates for the $W$ vertex, adding the coordinate projections of $P,Q$ respectively. These are fixed block operations on the initial approximate matrices. After passing to a moment limit the relations are exact. The construction also works in finite dimension for an exact finite coloring.

We detail the converse and the rigidity needed later. Let $p_S$ denote the original projections in an arbitrary finite von Neumann algebra with normalized faithful trace, and assume all vertex traces at least $1/q$. By the disjointness bound in [Distances, §6, equation (10)](../ContrastThresholds/Distances.md), the minimum cannot exceed $1/q$, and in this equality case

$$
p_S=\sum_{j\in S}D_j,\qquad
\sum_{j=1}^N D_j=1,\qquad \tau(D_j)=1/N
\tag{6}
$$

for mutually orthogonal projections $D_j$ which are linear combinations of the $p_S$. Recall that the bound uses the least eigenvalue of disjointness in the Hilbert space of the trace. Equality puts the function $S\mapsto p_S$ in the span of the single-label indicators. Disjointness and single-element exchanges then give (6).

Write $D_P=\sum_{j\in P}D_j$ and $V_A=D_A$, and use the added vertex names for their projections. Disjointness neighbors force $U_{v,P}\le V_A+D_P$ and $W_{v,Q}\le V_A+D_Q$ since every outside label occurs in a disjoint $m$-set. For disjoint $P,Q$ the two projections are orthogonal and their joint support has trace at most $2m/N$. Both therefore have trace $m/N$ and

$$
U_{v,P}+W_{v,Q}=V_A+D_P+D_Q .
$$

Multiplying by $D_P$ and by $D_Q$ shows that the respective projections contain those entire summands. Thus $U_{v,P}-D_P=V_A+D_Q-W_{v,Q}$. Two choices of $P$ differing by one exchange have a common disjoint $Q$, since $|B|\ge2m-1$. The difference on the left is consequently independent of $P$. This gives projection identities

$$
U_{v,P}=D_P+L_{A,v},\qquad
W_{v,Q}=D_Q+V_A-L_{A,v},\qquad L_{A,v}\le V_A .
\tag{7}
$$

For an edge of $X$ choose disjoint $P,P'$ to get orthogonality of the corresponding $L$ projections. Their traces are $1/N$, so each color triangle sums to $V_A$.

The important point is that (6)–(7), **apart from the numerical trace values**, and the triangle sums are polynomial identities. In any positive-weight summand of the limiting trace they still hold, since the squared norms of the defects are nonnegative in each summand. Here and below a summand means a tracial state entering a convex decomposition of the joint moments. In each summand some $V_A$ has positive trace because the three-element sets cover all labels and $\sum D_j=1$. For that $A$ the corner of $V_A$ gives a three-coloring of $H$. This works even if individual summand traces on the labels are very unequal. The corner is finite-dimensional or matrix approximable whenever the summand is, by the compression argument above. This is the reason for using all triples.

Consequently, for the effective transformation $a\mapsto G(a)$ just constructed,

$$
r_*(G(a))\ge 1/q
\quad\Longleftrightarrow\quad
H(a)\text{ has a matrix-approximable three-coloring}
\quad\Longleftrightarrow\quad
a\text{ is total}.
\tag{8}
$$

Theorem 1 supplies exactly the matrix approximation needed here. Moreover, **any** threshold tracial solution having even one positive-weight matrix-approximable summand suffices for totality.

## 4. Forcing agreement on the two easier tests

First, for arbitrary $G$ the predicate $r_*(G)\ge1/q$ belongs to $\Pi^0_2$. By Theorem 1 it asks, for every positive integer $n$, for some finite matrix size admitting projections with normalized ranks at least $1/q-1/n$ and edge overlaps at most $1/n$. For each fixed size this is decidable by the theory of real closed fields.

For use in the reduction, two other tests have simpler logical forms.

* Failure of **unrestricted tracial** feasibility at $1/q$ is recursively enumerable. Use finite moment tests for projection words of lengths through $2l$. Impose the empty moment one, absolute bounds one, conjugation under reversal, cyclic trace, positive semidefiniteness of the word Gram matrix through length $l$, the trace lower bounds, and all projection and edge identities multiplied by words on both sides within the length bound. Each test is a finite real semialgebraic question. If all pass, a diagonal limit gives moments of every order. Left and right multiplication by each generator are commuting actions by contractions, since the generators are self-adjoint idempotents. Completing modulo null vectors gives a tracial representation with faithful normal trace as in [Distances, §3](../ContrastThresholds/Distances.md). Thus failure is witnessed by a finite test.
* Existence of a **finite-dimensional** three-coloring of $H(a)$ is recursively enumerable by testing successive dimensions over the real closed field, splitting complex entries into real and imaginary parts.

We now arrange that neither search ever succeeds, without simplifying (8). For an arbitrary input program $e$ use the parameter form of Kleene's recursion theorem to obtain a program $a=a(e)$ performing the following partial operation on $n$.

1. Halt if the first search for $G(a)$ succeeds.
2. In parallel, halt if $e(n)$ halts and the second search for $H(a)$ has **not** succeeded within its first $n$ steps.

Only the index $a$ is used in forming the finite graphs. For clarity, the parameter fixed point follows by taking the binary program on $(z,n)$ which performs these rules with its own proposed index replaced by the index of program $z$ specialized to first argument $z$. Specializing this binary program to its own index gives the required unary program, uniformly in $e$.

If the first search succeeded, $a$ would be total. Equation (8) would then give a tracial threshold representation, a contradiction. If the second succeeded, $a$ would now fail to halt on all sufficiently large inputs, whereas a finite coloring gives totality by (8). Thus neither succeeds. It follows that $a$ is total precisely when $e$ is total. This proves $\Pi^0_2$-hardness with a threshold tracial solution always present and a finite coloring always absent.

The tracial solution gives $\vartheta(\overline G)\le q$. Indeed in the real Hilbert space of self-adjoint elements with trace inner product, take unit vectors $p_i/\sqrt{\tau(p_i)}$ and handle $1$. Adjacent vertices of $G$ give orthogonal vectors and handle overlaps are $1/\sqrt q$. The matching Lovász lower certificate on the original disjointness vertices is given in [the fixed-number construction, §3](../FixedThetaHaemersEquality/README.md). In brief, for disjointness adjacency matrix $M$, least eigenvalue $-b$ and number of vertices $s$, the matrix $(I+M/b)/s$ is positive semidefinite with trace one and sum of entries $N/m$. It vanishes on edges of the complementary induced graph. Disjoint $m$-sets give an independent set of size $\lfloor q\rfloor$ in $\overline G$, proving equality for independence as well.

An exact solution of (1) at the threshold would give a finite-dimensional tracial solution by [Distances, Theorem 1](../ContrastThresholds/Distances.md), contradicting (7) and absence of a finite coloring. For near optimizers, the finite summand lemma of [Distances, §3](../ContrastThresholds/Distances.md) would similarly produce a finite-dimensional summand if the operator norms of the centers did not tend to zero. All limiting vertex traces equal $1/q$ by (6)–(7). As in §5 of that proof, the compressions $P_iRP_i$ have trace tending to $1/q$ and are dominated by $X_i$ up to errors vanishing in trace norm. Indeed the positive correction and off-diagonal estimates in §2 above give this domination. Similarly $(1-P_i)R(1-P_i)$ is dominated by $Y_i$ up to vanishing errors. Both compressions tend to zero in operator norm. Beyond any fixed number $d$ of largest eigenvalues the limiting lower masses of the two endpoints are therefore at least $1/q$ and $1-1/q$, respectively. Multiplying each lower mass by $\log(d+1)$ bounds the corresponding lower entropy limit from below. For the center use $-\log\|R\|_{\rm op}$. This proves Theorem 2.

## 5. No computable bound even for partial mass

Suppose $B$ as in Theorem 3 exists. We give a sequence of decidable tests, all necessary for affirmative instances and jointly sufficient on this family. That would make totality co-recursively enumerable, a contradiction.

Fix the graph of order $N_0$ and a precision index $n\ge1$. Write $\epsilon=2^{-n}$, $D=\max(1,B(N_0,n))$ and $M=\lceil2D/\eta\rceil$. For a center satisfying (2), the probability weight in the spectral cuts of §2 with rank at most $M$ is at least $\eta/2$. Indeed if $D_t>M$ then $t<1/M$ since $\operatorname{Tr}R=1$, and

$$
\int_0^{1/M}D_t\,dt
=\sum_j\min\{\lambda_j,1/M\}
\le D/M+\sum_{j>D}\lambda_j\le1-\eta/2.
\tag{9}
$$

Keep these low-rank cuts separate from the others. Use profiles augmented by all edge overlaps. By (3)–(5) their full weighted average over **all** the cuts has vertex entries at least $1/q-\delta_n$ and edge entries at most $\delta_n$, for example with

$$
\delta_n=100\cdot 2^{-n/4}.
$$

Indeed the two Hilbert–Schmidt norms in the edge argument of §2 are at most $\sqrt{2\sqrt\epsilon+4\epsilon}$ each. The moment error for length two is at most $40\epsilon^{1/4}$. All overlaps of the rounded projections are nonnegative.

The test asks for a scalar $w\in[\eta/2,1]$ and two augmented profiles $a,b$ such that $wa+(1-w)b$ obeys these bounds. Use the following two requirements.

* $a$ is a convex combination of profiles with overlaps of actual matrix projection tuples of dimensions at most $M$. There are **no** zero-product conditions on these tuples. The set being convexified is compact, and Carathéodory's theorem permits at most $|V|+|E|+1$ terms.
* $b$ comes from the moment test of §4 at level $n+2$ for projections, omitting the edge identities and threshold inequalities. Use the moments of single letters and of edge pairs as entries. Require all entries in $[0,1]$.

This is a decidable finite real semialgebraic test. For an affirmative instance use (9), the low-rank average for $a$ and all remaining cuts for $b$, taking any permitted $b$ if the remaining weight vanishes.

Conversely suppose all tests pass. Pass to subsequences on which the weights and profiles converge, using also diagonal limits of the truncated moments for $b$. Since $w$ stays positive, the limiting edge overlaps of $a$ vanish. Its limiting vertex entries belong to $\mathcal L(G)$ by rational repetition of summands and Theorem 1. Hence they have a matrix-approximable tracial representation. If the limiting weight of $b$ is positive, its edge overlaps likewise vanish and its moments give an unrestricted tracial representation. Here zero trace of a product of projections implies zero product by faithfulness. Taking the weighted direct sum gives a threshold representation with a positive matrix-approximable summand, so (7)–(8) force an affirmative instance. Crucially the residual summand need not be approximable by matrices.

Thus no $B$ exists. A computable bound on the number of pure atoms would bound rank. A computable entropy bound $h$ would leave mass at most $h/\log(d+1)$ after the $d$ largest eigenvalues, yielding a computable $B$ as well. This proves Theorem 3.

## 6. Fixed capacity

For integer $q\ge3$ the same family automatically has $\alpha(\overline G^{\boxtimes j})=q^j$ for every $j\ge1$, by the independent set and the Lovász bound.

More generally suppose a fixed graph $Y$ satisfies $\Theta(Y)=\vartheta(Y)=q$ and $\overline Y$ has a finite orthogonal representation of common rank fraction $1/q$. This includes the additional rational values in [the fixed-capacity theorem, §5](../FixedThetaHaemersEquality/README.md). The decision and partial-mass results persist with complementary Shannon capacity exactly $q$. Take the disjoint union of $G$ with $\overline Y$. Its complement is the join of $\overline G$ and $Y$, with Lovász number $q$ by sharing a handle, and Shannon capacity at least $q$ by inclusion. The tracial threshold is preserved by tensoring the two representations on separate factors. The same operation on approximate matrices preserves the positive instances. Restriction preserves all negative obstructions and keeps the same center, so a bound in (2) for the enlarged family would give one on the original family by adding the fixed order of $Y$ to the size argument. Entropy divergence for endpoints here is asserted on the original vertices.

All three results hold for the restricted one-time preparations as stated in §1, since the lower realizations in Theorem 1 use finite algebraic data and the impossibility arguments allow all states. The proofs are informal. The complexity result concerns a supremum as the metric tolerances vanish. It asserts neither a fixed positive promise gap nor that taking exact edge products in each finite matrix gives the same supremum for general graphs.
