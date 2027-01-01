# Exact distinguishability and the radius of a family of mixtures

Assign a statistical mixture to each vertex of a graph. Adjacent vertices must be perfectly distinguishable. How small a ball can contain all the mixtures?

The distinction between reaching a lower bound for the radius and approaching it is as large as the distinction between one existential quantifier and a universal followed by an existential quantifier. More precisely, **every nested pair** of predicates of these two kinds can occur. The pure-state answer and the unrestricted tracial optimum stay fixed throughout. All graph constraints are exact, even in the approximating sequence. There are no prescribed opposite endpoints or triangle tests.

The main geometric tool is a conversion from small overlaps to exact orthogonality in a larger space. The dimension increase may be substantial, but the fraction of each state's mass outside the original space tends to zero. This distinction lets us prove results both for arbitrary mixtures and for uniform mixtures with prescribed rank ratios.

## 1. The problem

For states $R,X$ on a countably infinite real Hilbert space put

$$
d(R,X)=\tfrac12\|R-X\|_1 .
$$

A state is a positive trace-class operator of trace one. For a finite nonempty simple graph $G$ set

$$
b(G)=\inf_{R,(X_i)}
\left\{\max_{i\in V(G)}d(R,X_i):
                    d(X_i,X_j)=1\text{ for }ij\in E(G)\right\}.
\tag{1}
$$

A distance of one means orthogonal supports. Indeed testing the difference against its positive spectral projection gives the distance. Equality to one means that this projection carries the whole first state and none of the second.

Write $q_G=\vartheta(\overline G)$, using the Lovász convention in which one minimizes the maximum inverse squared overlap with a unit handle over unit vectors orthogonal on edges of $G$. Write $\xi_f(G)$ for the infimum of $D/r$ over rank-$r$ orthogonal projections on a common $D$-space with edge products zero. Realification gives the same ratio for complex projections. In all cases

$$
1-1/q_G\le b(G)\le 1-1/\xi_f(G).
\tag{2}
$$

The upper bound uses $R=I_D/D$ and $X_i=P_i/r$. The lower bound is proved below.

**Theorem 1.** For every rational $q>2$ and every pair

$$
A\subseteq B\subseteq\mathbb N,\qquad A\in\Sigma^0_1,\qquad B\in\Pi^0_2 ,
$$

there is an effective family of finite graphs $G_n$ with $q_{G_n}=q$ and $\alpha(\overline{G_n})=\lfloor q\rfloor$. Put $\beta=1-1/q$. Then

| Property of $G_n$ | Exactly when |
| --- | --- |
| Some states in (1) have maximum distance at most $\beta$ | $n\in A$ |
| There exist finite equal-rank projections with exact edge orthogonality and $D/r=q$ | $n\in A$ |
| $b(G_n)=\beta$ | $n\in B$ |

Here $\Sigma^0_1$ means enumerable, and $\Pi^0_2$ means given by $\forall j\,\exists k$ followed by a decidable predicate. For instance, on a family with a known constant optimal radius, attainment can be enumerable-complete. On a family with no attainment at $\beta$, equality of the infimum to $\beta$ can be $\Pi^0_2$-complete. When $A=B$ is enumerable, the projective rank itself equals $q$ with attainment on $A$ and is strictly larger off $A$.

The same table holds if the center must be a normalized identity on a finite subspace of dimension $D$, and each state $X_i$ must be a normalized projection of rank exactly $D/q$ in a possibly larger ambient space. In this version, if the radius is exactly $\beta$ then all the projections already lie in the center space by (4).

There are several further conclusions.

* With a pure center, even allowing mixed $X_i$, the minimum radius is always $\sqrt{1-1/q_G}$.
* On $B\setminus A$ every minimizing sequence in (1) has $\|R\|_{\rm op}\to0$, and the entropies of every state, including the center, tend to infinity.
* For integer $q$ the complement satisfies $\alpha(\overline{G_n}^{\boxtimes j})=q^j$ for every $j\ge1$.
* The table also holds for the one-time algebraic experiments of [One time, every order, §4](../ContrastThresholds/Windows.md) as explained in §7.

The second row asserts attainment of a finite projective representation. For $n\in B\setminus A$ we do not determine whether the projective rank infimum equals $q$.

## 2. Exact orthogonality with a small amount of mass outside the center

Let $\mathcal L(G)$ be the set of limits of normalized rank vectors of finite-dimensional projections for which the normalized traces of all edge products tend to zero. By [Which tracial limits can one observation realize?, Theorem 1](../UniversalSampling/Limits.md), this is also the full vanishing-error profile set of the diameter tests studied there. We give a different exact-edge description.

**Theorem 2.** Fix any $s_i\in(0,1]$. Then $s\in\mathcal L(G)$ if and only if there is a sequence of finite-dimensional arrangements consisting of a rank-$D$ projection $E$ and projections $Q_i$ of ranks $r_i$, such that

$$
Q_i Q_j=0\quad(ij\in E(G)),\qquad
\frac{r_i}{D}\to s_i,\qquad
d(E/D,Q_i/r_i)\to1-s_i .
\tag{3}
$$

When all $s_i$ are rational one may require $r_i=s_i D$ exactly. The ambient dimension may be taken at most $(1+2|V(G)|)D$. The projections can be chosen with real algebraic entries.

**Proof.** Take a sequence defining $s$ with projections $P_i$ on the $D$-space $E$, using the same symbol for a subspace and its projection. By repetitions take $D\to\infty$ and divisible by all required denominators. Put $k=|V(G)|$. Choose $\delta\downarrow0$ so slowly that $\operatorname{Tr}(P_iP_j)=o(\delta^2D)$ on every edge. On the range of each $P_i$ discard for each neighbor the spectral subspace of $P_iP_jP_i$ above $\delta^2$, retaining the intersection of the low subspaces. The total loss is $o(D)$ since every discarded dimension is at most $\operatorname{Tr}(P_iP_j)/\delta^2$. Restrict further if necessary to ranks at most the target integers $r_i=\lfloor s_iD\rfloor$. Write $d_i$ for the retained dimensions and $U_i\colon\mathbb R^{d_i}\to E$ for their isometries. Thus $r_i-d_i=o(D)$ and $\|U_i^*U_j\|_{\rm op}\le\delta$ on edges.

Form a symmetric block matrix $M$ on $\bigoplus_i\mathbb R^{d_i}$ with diagonal blocks $\gamma I$, where $\gamma=k\delta$, edge blocks $-U_i^*U_j$, and all other blocks zero. It is positive by bounding each off-diagonal contribution by $\delta(\|z_i\|^2+\|z_j\|^2)$. Factor it as a Gram matrix of maps $W_i$ into a fresh space of dimension at most $\sum_i d_i$. Now

$$
V_i=(U_i\oplus W_i)/\sqrt{1+\gamma}
$$

are isometries whose edge products $V_i^*V_j$ vanish exactly. Append $r_i-d_i$ mutually private orthogonal directions to each image, disjoint from everything already used. This gives $Q_i$ in the asserted dimension. If

$$
\ell_i=\operatorname{Tr}((1-E)Q_i),
$$

then $\ell_i\le d_i\gamma/(1+\gamma)+r_i-d_i=o(D)$. This is the asserted control of mass.

For any projection $Q$ of rank $r\le D$, the two useful bounds are

$$
1-r/D+\ell/D\ \le\ d(E/D,Q/r)\
\le\ 1-r/D+\sqrt{\ell/r},
\qquad \ell=\operatorname{Tr}((1-E)Q).
\tag{4}
$$

The first tests against $Q$. For the second take an orthonormal basis of the image of $Q$ diagonalizing the compression of $E$. Its projections into $E$ are orthogonal. Normalize the nonzero ones and complete the remaining slots orthonormally in $E$. The average distance of corresponding pure states is at most $\sqrt{\ell/r}$ by Cauchy–Schwarz. The uniform state on the replacement basis has distance $1-r/D$ to $E/D$. This proves (4) and the forward direction. The construction may be made algebraic by first approximating the original subspaces by rational spans with arbitrarily small errors in overlaps, choosing rational cutoffs, and taking algebraic spectral bases, intersections and square roots.

Conversely (3) implies $\ell_i=o(D)$ by the first inequality of (4), which holds without $r_i\le D$. The compressions $C_i=E Q_i E$ have

$$
\operatorname{Tr}(C_i-C_i^2)=\|(1-E)Q_i E\|_2^2\le\ell_i .
$$

Round them at $1/2$ to projections in $E$, changing each by at most $2\ell_i$ in trace norm. On an edge $C_iC_j=-EQ_i(1-E)Q_jE$, of trace norm at most $\sqrt{\ell_i\ell_j}$. Thus rounding gives normalized ranks tending to $s_i$ and normalized edge overlaps tending to zero. This proves Theorem 2.

## 3. A lower bound and its equality condition

For any admissible arrangement let $P_i$ be the support projection of $X_i$. In the real Hilbert space of Hilbert–Schmidt operators put

$$
h=R^{1/2},\qquad v_i=P_iR^{1/2},\qquad
t_i=\|v_i\|^2=\langle h,v_i\rangle=\operatorname{Tr}(R P_i).
$$

Then $h$ is a unit vector, $v_i\perp v_j$ on edges and $d(R,X_i)\ge1-t_i$ by testing against $P_i$. Normalizing the nonzero $v_i$ gives $\min t_i\le1/q_G$, trivially true also when some vector is zero. This proves (2).

If $R=[u]$ is pure, $d(R,X_i)\ge\sqrt{1-t_i}$. In fact take the normalized projection $w=P_i u/\sqrt{t_i}$ when $0<t_i<1$. Pinch into the plane spanned by $w,u$ and its orthogonal complement. Pinching contracts trace norm by averaging a reflection with identity. Put $a=\langle w,X_i w\rangle$. The lower bound from the two blocks is

$$
\tfrac12\left(1-a+\sqrt{(1-a)^2+4a(1-t_i)}\right)
\ \ge\ \sqrt{1-t_i},
$$

by squaring when the right side after isolation of the radical is positive. The degenerate cases are immediate. The pure-state vectors and handle of the Lovász optimum attain equality for the maximum distance.

Suppose now that $q_G=q$ and the graph has the following property. In every system of vectors with the identities just displayed, unit $h$, edge orthogonality and $t_i\ge 1/q$ for all $i$, all $t_i$ must equal $1/q$. This property involves only a finite Gram matrix. Thus along any sequence with radii tending to $\beta=1-1/q$, all $t_i\to1/q$ by compactness.

We claim that under this hypothesis

$$
b(G)=\beta
\quad\Longleftrightarrow\quad
(1/q,\ldots,1/q)\in\mathcal L(G).
\tag{5}
$$

The reverse implication follows from Theorem 2. For the forward direction the deficit of testing $X_i-R$ against $P_i$ tends to zero. Writing $A=X_i-R$, this deficit is

$$
\operatorname{Tr}((1-P_i)A_+)+\operatorname{Tr}(P_i A_-).
$$

The off-diagonal blocks of $A_\pm$ tend to zero in trace norm since for any positive operator the off-diagonal trace norm is bounded by the geometric mean of the two diagonal traces. Hence $\|[P_i,R]\|_1\to0$. In a fresh direction $u_i$ take

$$
Y_i=(1-P_i)R(1-P_i)+t_i[u_i].
$$

Then $d(X_i,Y_i)=1$ and $d(R,Y_i)=t_i+o(1)$ by discarding the vanishing off-diagonal blocks. The edge distances are still one. This gives the vanishing-error tests of [Limits, §1](../UniversalSampling/Limits.md) and proves (5).

At exact attainment, $R$ commutes with every $P_i$ and $P_i R P_i\le X_i$. The positive eigenspaces of $R$ give a countable weighted average of finite-dimensional rank vectors with exact edge orthogonality. If $q$ is rational this gives an exact finite representation with all ranks equal to $D/q$. Indeed the average belongs to the ordinary convex hull by [Distances, §2](../ContrastThresholds/Distances.md), and a rational point in a convex hull of finitely many rational vectors has rational convex coefficients by linear elimination. Repeat the representations in proportions adjusted by dimension. Conversely such a representation attains the radius by (2).

## 4. Forcing equality at every vertex

We recall the graph construction of [Limits, §3](../UniversalSampling/Limits.md) and prove that its equality constraint already holds in vector geometry. The distinction matters because the projections $P_i$ of §3 need not commute with the center.

A three-coloring here means a partition of identity by three projections at each vertex, with matching colors orthogonal on edges. Use three models, namely finite matrices, tracial representations approximable in joint moments by normalized matrix traces, and unrestricted tracial representations. In the tracial models take finite von Neumann algebras with faithful normalized normal trace. In the middle model only the limit is required to satisfy the relations.

Given a graph $H$, form $X$ with a triangle of colors at each vertex and with corresponding colors joined on edges of $H$. Write $q=N/m$ with $m\ge2$, $N\ge2m+2$, scaling if needed. Start $G=G(H)$ with the disjointness graph on all $m$-sets of $[N]$. For each triple $T\subset[N]$ add a separate collection of vertices

$$
U_{v,P},\quad W_{v,Q},\qquad
v\in V(X),\quad P,Q\subset[N]\setminus T,\quad
|P|=m-1,\quad |Q|=m-2 .
$$

Join each to the original $m$-sets disjoint from $T\cup P$ or $T\cup Q$, respectively. Within a collection join $U_{v,P}$ to $W_{v,Q}$ for disjoint $P,Q$, and $U_{v,P}$ to $U_{w,P'}$ for disjoint $P,P'$ when $vw$ is an edge of $X$. These are all the additions.

**Vector lemma.** For this graph, if $\|h\|=1$, $\langle h,v_i\rangle=\|v_i\|^2=t_i\ge m/N$, and adjacent vectors are orthogonal, then $t_i=m/N$ for every vertex.

**Proof.** On the original vertices the disjointness matrix has degree $d=\binom{N-m}{m}$ and least eigenvalue $-a=-\binom{N-m-1}{m-1}$. Its bottom eigenspace is contained in the span of singleton inclusion indicators. Indeed the nested spaces spanned by the indicators of containing a given $j$-set, $0\le j\le m$, exhaust all functions. On successive quotients the matrix acts by $(-1)^j\binom{N-m-j}{m-j}$, by counting disjoint extensions and expanding the indicator of avoidance by inclusion-exclusion. The absolute values strictly decrease since $N>2m$.

Let $\bar v$ denote the mean of the original $v_S$ and $t$ the mean of their squared norms. Applying the spectral bound to the constant and mean-zero parts, using the average inner product over vertices, gives

$$
0\ge(d+a)\|\bar v\|^2-at
  \ge (d+a)t^2-at .
$$

The leftmost zero uses edge orthogonality. Since $a/(d+a)=m/N$ and $t\ge m/N$, equality holds throughout. Thus each original squared norm is $m/N$, $\bar v=(m/N)h$ and

$$
v_S=\sum_{i\in S}z_i,\qquad h=\sum_{i=1}^N z_i .
$$

For $j\notin S$, the numbers $\langle v_S,z_j\rangle$ have zero sum on each $m$-set outside $S$. Exchanging one element shows all these numbers equal, hence zero. Applying the same argument to $\langle z_i,z_j\rangle$ for fixed $j$ gives pairwise orthogonality of the $z_i$. The original squared norms now force $\|z_i\|^2=1/N$.

Likewise the vector at $U_{v,P}$ is orthogonal to each $z_j$ outside $T\cup P$ by the exchange argument, since there are at least $m+1$ outside labels. The same holds at $W_{v,Q}$. For disjoint $P,Q$ these two vectors are orthogonal, and their inner products with $h$ only see the sum of the $z_j$ on $T\cup P\cup Q$. By Bessel's inequality for their unit normalizations, the sum of their squared norms is at most $2m/N$. Both must attain $m/N$, and every added vertex occurs in such a pair. This proves the lemma.

We record precisely what else the construction gives. In each of the three models, projections for $G$ with zero edge products and traces at least $m/N$ exist exactly when $H$ has a three-coloring in that model. Moreover, in **every positive-weight summand** of such a threshold trace, a nonzero corner gives a three-coloring of $H$.

Here are the details of the transfer. For the forward construction from a coloring use $N$ equal diagonal coordinates. Original sets select the indicated coordinates. On the three coordinates of $T$ use the three cyclic permutations of the coloring in direct sum for $v\in V(X)$, obtaining a projection $L_{T,v}$ of trace $1/N$ in the whole algebra. Add the coordinates of $P$ to this projection for $U$, and add those of $Q$ to its complement within $T$ for $W$. Fixed block operations preserve moment approximation.

Conversely apply the vector proof with $h=1$ and $v_S=p_S$ in the real trace inner product of self-adjoint elements. The quantities $z_j$ are real linear combinations of $p_S$ by the full column rank of the singleton indicators, which follows by exchanges. For $j\notin S$ one has $p_S z_j=0$, by the same exchange argument applied to products with disjoint $p_{S'}$. Another exchange gives $z_i z_j=0$ for $i\ne j$. Since $\sum z_i=1$, these are projections. Denote their subset sums by $D_P$. The added projections are supported on $D_T+D_P$ and $D_T+D_Q$ by disjointness. For disjoint $P,Q$ they are orthogonal and sum to $D_T+D_P+D_Q$ by equality of traces. Thus

$$
U_{v,P}-D_P=D_T+D_Q-W_{v,Q}=L_{T,v}\le D_T
$$

is a projection independent of $P,Q$, since consecutive $P$'s under an exchange have a common disjoint $Q$. Edges of $X$ give orthogonality of the corresponding $L$'s by taking disjoint $P,P'$. Each color triangle sums to $D_T$ by traces.

These identities except for numerical traces are polynomial, so they hold in each positive-weight summand by evaluating squared defects. Some $D_T$ remains nonzero there since all triples occur. Its corner gives the coloring. For moment approximation, evaluate the polynomial for $D_T$ in the matrices and round at $1/2$ after symmetrizing. Its normalized Hilbert–Schmidt change tends to zero by approximate idempotence. Compress the other polynomials to this corner. All operators stay bounded and the relative dimension tends to a positive trace, giving convergence of moments for the normalized corner trace.

Whenever the unrestricted coloring exists, $q_G=q$ by the trace vectors and the spectral lower bound just proved. Disjoint original sets give a clique of size $\lfloor q\rfloor$ and the handle bound precludes a larger one. For integer $q$ the product formula for the independence numbers in Theorem 1 follows directly by tensoring the handle representation and taking powers of the independent set. Indeed distinct members of an independent set of the strong power differ in some coordinate by an edge of $G$, so their tensor vectors are orthogonal.

## 5. Prescribing both predicates

We build $H_n$ so the three models from §4 have answers $A,B,\mathbb N$, respectively. We give the details because perfect strategies and supremum value one play different roles.

Use synchronous game equations, with one partition of identity for each question and zero products on all forbidden answer pairs. In the moment approximation model the equations are equivalent to approaching perfect success by finite tracial strategies. For one direction take a subsequential limit of all word moments. For the converse round each approximate partition in turn, compressing to the complement of the previous choices before rounding the next projection, and taking the final complement for the last outcome. Each change tends to zero in normalized Hilbert–Schmidt norm by the orthogonality, idempotence and sum identities. Thus forbidden overlaps tend to zero. These facts and the reduction to three-coloring are detailed in [Limits, §3](../UniversalSampling/Limits.md).

**The second predicate.** Use the family of graphs $H(a)$ in [Limits, §§3–4](../UniversalSampling/Limits.md) with a program total precisely on the parameter condition $n\in B$. Namely take the program on $j$ searching for the existential witness in the definition of $B$, then use the parameter fixed point of §4 there. The resulting graph has no finite three-coloring, has a moment-approximable three-coloring exactly on $B$, and always has an unrestricted tracial three-coloring. The last statement follows from the unrestricted threshold representation obtained there by the corner argument of §4 above. The underlying totality reduction is [Mousavi, Nezhadi and Yuen, Lemma 6.7](https://arxiv.org/pdf/2110.04651#page=86). Take the three-coloring game of this graph as the second game.

**The first predicate.** Apply [Ji, Natarajan, Vidick, Wright and Yuen, Theorem 12.6 and Claim 12.7](https://arxiv.org/pdf/2001.04383#page=193) to a machine halting precisely on $n\in A$. Their proof gives an actual perfect projective consistent strategy in the halting case. Otherwise even the supremum finite entangled value is at most $1/2$.

To obtain synchronous equations, keep separate question labels for the two players. Impose synchrony for each label and the original forbidden pairs between the respective labels, with their transposes. Other pairs are free. In the perfect strategy each measurement $M$ of either player satisfies $(M\otimes I)\psi=(I\otimes M)\psi$ for its individual projections by [Definitions 5.9–5.11](https://arxiv.org/pdf/2001.04383#page=53). Writing $S$ for the coefficient matrix of $\psi$ gives $MS=SM^{\mathsf T}$, hence $M$ commutes with $SS^*$. A forbidden pair $M,L$ satisfies $MSL^{\mathsf T}=MLS=0$. Restriction to any positive eigenspace of $SS^*$ gives the desired finite solution. Conversely a moment-approximable solution gives finite strategies approaching perfect success for the original game, by the rounding argument and using the transposed second measurements on a maximally entangled state. Thus this first game has both a finite solution and a moment-approximable solution exactly on $A$.

**Disjunction.** Ask a pair of questions, one from each game. An answer chooses a game and gives an answer in it. Different choices of game are forbidden across every pair of questions, and equal choices impose just that game's constraints. In the projection equations the sum of the first game's answer projections at any question is a common projection $e$. Indeed each of these sums annihilates the complement of each other sum. It commutes with every answer projection. In a nonzero corner $e$ or $1-e$ one recovers the selected game by fixing a question of the unused game. The corner preserves the model as in §4. Conversely a solution of either game suffices by always selecting it. Thus the three predicates are exactly $A,A\cup B=B,\mathbb N$.

Apply the synchronous game reduction of [Harris, Theorems 4.5–4.6](https://arxiv.org/pdf/2305.18116#page=15), adding free questions or forbidden dummy answers if necessary to have at least two questions and three answers. The homomorphisms give three-colorings from game solutions and recover solutions in a nonzero algebraic corner or unital subalgebra thereof. The moment argument of §4 applies to its unit and generators, as in [Limits, §3](../UniversalSampling/Limits.md). Hence the graphs $H_n$ have the required three predicates.

Apply §4 to $H_n$. Now (5) gives the infimum row of the table, since the constant profile belongs to $\mathcal L(G_n)$ exactly in the moment approximation model. The exact argument at the end of §3 gives the two attainment rows. Theorem 2 gives the restricted version with prescribed finite ranks. In particular, for this construction the complexities are sharp in both directions. Finite attainment can be enumerated by testing successive dimensions over real closed fields. The constant profile test has the form “for every accuracy there is a matrix size” with the inner feasibility test also over real closed fields.

## 6. Escape from finite dimension

Suppose $n\in B\setminus A$ and take a minimizing sequence with index $l$. The support projections of §3 satisfy $\|[P_{i,l},R_l]\|_1\to0$. Take a subsequential limit of their joint moments against $R_l$. This is a tracial representation by the commutator estimate and the usual completion modulo vectors of zero length in the trace inner product. It has all traces $1/q$ and exact edge annihilation.

If the largest eigenvalue of $R_l$ stayed bounded below on a subsequence, take that subsequence first and pass further so all ordered eigenvalues converge. Choose a positive cut below the top limit avoiding every limiting eigenvalue. The projections $F_l$ above this cut eventually have fixed positive finite rank, with a uniform spectral gap across the cut since $\lambda_j(R_l)\le1/j$. In an eigenbasis,

$$
\|F_lP_{i,l}(1-F_l)\|_2
\le \frac{\|[R_l,P_{i,l}]\|_2}{\text{gap}}\longrightarrow0 .
$$

Pass to limits of the finite compressions in these bases. Products compress multiplicatively in the limit by this estimate. The limit projections commute with the limiting compressed density and give a positive-weight finite tracial summand of the joint moments. Indeed the density splits over $F_l$ and its complement, and the complement also gives tracial limiting moments if its weight stays positive, by the same gap and commutator estimates. By §4 a finite three-coloring follows, impossible. Thus $\|R_l\|_{\rm op}\to0$.

The positive operators $P_{i,l}R_lP_{i,l}$ have traces tending to $1/q$, operator norms tending to zero, and are dominated by $X_{i,l}$ up to a positive correction of trace tending to zero. The correction is the compression of $(X_{i,l}-R_l)_-$ from §3. Outside the top $d$ eigenvectors of $X_{i,l}$ the lower limit of its mass is therefore at least $1/q$ for each fixed $d$. The lower entropy limit is at least $\log(d+1)/q$ for every $d$. The center entropy is at least $-\log\|R_l\|_{\rm op}$. This proves the entropy assertion.

**Uniform strengthening.** Even for the subfamily obtained by using only the second game of §5, with $B$ the totality predicate and its graph $H(a)$ used directly, no computable bound in the graph order and $k$ suffices on affirmative instances for the number of top center eigenvalues carrying a fixed rational fraction $\eta\in(0,1)$ at radius at most $\beta+2^{-k}$.

Indeed, for each desired diameter-test accuracy $\epsilon=2^{-j}$ in [Limits, Theorem 3](../UniversalSampling/Limits.md), choose rational $\delta>0$ so small that $\delta+4\sqrt{2\delta}<\epsilon$. For each graph satisfying the vector lemma there is a $k$ with $2^{-k}<\delta$ such that $t_i\ge1/q-2^{-k}$ for all $i$ forces $t_i\le1/q+\delta$ for all $i$ in the vector lemma's Gram constraints with the lower bounds thus relaxed. This follows by compactness. There is a computable common $k$ at each order, by testing the original implication and the relaxed implication on finitely many graphs by real closed fields.

At this radius the testing deficit in §3 is at most $2\delta$. Each off-diagonal block of each sign part has trace norm at most $\sqrt{2\delta}$ since each sign part has trace at most one. The same construction of $Y_i$ gives $d(R,Y_i)$ within $2\sqrt{2\delta}$ of $t_i$ and the sum of the two center distances at most $1+2\delta+2\sqrt{2\delta}<1+\epsilon$. Both required diameter distances are exact. Thus the proposed bound for balls would give the forbidden bound for the diameter tests with the very same center.

## 7. One time and one order

In the formulation of [One time, every order, §§1 and 4](../ContrastThresholds/Windows.md), fix any order $m\ge2$ and any one of the specified observation times. The preparation representing a state uses the difference of two mean observations of vertical velocity at the origin in unforced three-dimensional Navier–Stokes flow. Lower moments cancel and the metric on the order-$m$ data is exactly $d$. On a time window all states are available. At one time the conclusion applies to finite algebraic preparations, since an exact reading determines the signed data for that class.

All witnesses needed at one time exist in this class. The approximants of Theorem 2 are algebraic, and a finite exact witness of the projection equations at rational $q$ can be chosen algebraic by real closed field transfer. The same applies to the optimal pure vectors on these graphs since the specified squared overlap is rational. Finite spectral decomposition gives the required preparations. All lower bounds apply by inclusion. In particular perfect distinguishability on the edges here requires no limiting tolerance, even in the one-time setting. This metric statement makes no stability assertion for noisy scalar readings.
