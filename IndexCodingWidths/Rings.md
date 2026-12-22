# Prescribing prime powers in exact index coding over rings

All rings are nonzero commutative rings with identity. A fit of width $t>0$ means matrices $E_i:R^t\to R^{3t}$ and $D_i:R^{3t}\to R^t$ with

$$
D_i E_i=I,\qquad D_i E_j=0\quad(j\in J_i),
$$

where $J_i$ lists messages other than the demand unknown to receiver $i$. This is a length-$3t$ linear index code with linear decoding. We impose both maps, since extending a partially defined decoder over a ring needs care. In an undirected instance the interference relation is symmetric. An interference triangle forces length at least $3t$ by reduction to a residue field.

## Theorem 1. Classification in positive characteristic

Let $S$ be any computably enumerable set of prime powers $p^e$, $e\ge1$, downward closed in the exponent at each prime. There is an effectively constructed undirected instance with a triangle and at most four interferers per receiver such that over **every** ring $R$ some width fits exactly when the characteristic is a positive integer $n$ and every maximal prime power dividing $n$ belongs to $S$.

In particular these are exactly the possible sets of prime powers admitting some width over the cyclic rings $\mathbb Z/p^e$. Necessity for those rings follows by enumerating finite matrices and reducing them. The construction rules out all characteristic-zero rings even if every prime power is allowed.

### From equations to directed instances

Use the diagram of [Ganz, Theorem 3.1 and sections 3.3–3.4](https://hexagonmath.org/pdf/2612.03015v1) at exact length. We justify its ring version. Any finite system of noncommutative polynomial equations over the integers can be translated into a directed instance with a fit at width $t$ exactly when the system has a solution in $M_t(R)$.

A message gives a split free column module of rank $t$. Give each occurrence of a point a separate message. To identify two occurrences $P,Q$ introduce fresh messages $A,B$ with interferers $P,Q$ at $A$ and $A,P,Q$ at $B$. The columns of $B,A,P$ are a basis in blocks since their corresponding stacked rows times these columns give a block triangular matrix with identity diagonal. A square matrix with a left inverse over a commutative ring is invertible. The joint kernel of rows $A,B$ is precisely $P$, and likewise $Q$. Conversely if the shared point has free complement use two complementary blocks and the dual rows. Link occurrences by chains.

Request a basis triple by putting the first point in the second's interference set and both in the third's. Request collinearity of three points by a fresh receiver missing all three. Whenever two of these points already form two blocks of a basis, the third must lie in their sum. Indeed the fresh receiver's columns complete the pair to a basis, as seen using the receiver's decoder on a complementary block. Conversely a complementary block supplies this receiver.

Use coordinate points $H,V,O$ and points $I,J$ on $H+O,V+O$ respectively. Require $H,V,O$, $H,V,I$, $H,V,J$, $I,O,V$ and $J,O,H$ to be bases. After coordinate changes $I,J$ are the block columns $(1,0,1)^\top,(0,1,1)^\top$. A point $X(A)$ on $H+O$ completing $H,V$ is uniquely the graph $(A,0,1)^\top$. Use $O,I$ for zero and one. Each intersection abbreviates two collinearity requests.

$$
\begin{aligned}
D&=(H+V)\cap(I+J),\\
Y(B)&=(X(B)+D)\cap(O+V),\\
T&=(X(A)+V)\cap(Y(B)+H),\\
X(A+B)&=(T+D)\cap(O+H),\\
D_A&=(J+X(A))\cap(H+V),\\
X(AB)&=(Y(B)+D_A)\cap(O+H).
\end{aligned}
$$

Equating coordinates gives $D=(1,-1,0)^\top$, $Y(B)=(0,B,1)^\top$, $T=(A,B,1)^\top$ and $D_A=(A,-1,0)^\top$, and the two gate outputs. Each defining pair has an invertible two-block coordinate projection by these formulas, so extends to a basis. Each intersection is a free block, and a split rank-$t$ point inside it equals it by the square left-inverse argument. Subtraction reverses an addition and equality uses collinearity with $V$. All displayed points have free complements. This proves both directions.

### Delaying the prime test

Modify [Nunley, Lemma 15](https://hexagonmath.org/pdf/2612.05482v2), based on [Ganz, sections 9–10](https://hexagonmath.org/pdf/2612.03101v1). A finite control starts at time zero. Ordinary registers start at zero, compare for equality including with zero, and update by copying a register or zero and optionally incrementing. At first the control can either continue counting or designate the current positive count $t+1$ as $b$. Thereafter it simulates the enumeration, choosing nondeterministically a reported power $b^h$ with $h\ge1$, then halts after the preparation below. This uses ordinary counter programming since decrement of a nonzero counter can be performed by counting from zero until the successor equals it.

Use extra scalar registers $B,W$ initialized to zero and one. On designation store $B=t+1$ permanently. Before halt multiply $W$ by $B$ exactly $h$ times using the ordinary counters for control. Impose $W=0$ on the halting state. Each counting step before designation tests invertibility of $t+1$ on the used part. Designation itself has no vanishing test.

Use matrices $U,C,A,Z_i,P_s,B,W$ for a unit, a clock, elapsed time, ordinary registers, states and extra registers. Require $CU=UC$ and use $Z_*=I$ for zero. For two starting maps impose

$$
\sum_{d=0,1} K_dJ_d=I,\quad UJ_d=J_dU,\quad
P_{\rm start}J_d=CJ_d=Z_iJ_d=WJ_d=J_d,\qquad AJ_d=BJ_d=0.
$$

For every nonhalting state $s$ use two copies of each transition including its equality table and nondeterministic choice. Give each a forward map $L$ and return map $R_L$. Impose at that state and on each transition to $s'$

$$
\sum_L R_L L P_s=P_s,\quad P_{s'}L=L,\quad UL=LU,\quad
CL=LUC,\quad AL=L(A+I),\quad Z_iL=LU^{b_i} Z_{r_i}.
$$

Here $r_i$ is the source and $b_i\in\{0,1\}$ the increment. Impose $L=E(C-I)L$. For a comparison with difference $F=Z_i-Z_j$ use $LF=0$ for equality and $L=HF$ for inequality. For continuing the initial count impose $L=H'(A+I)$. All auxiliary multipliers are private. Impose $BL=L(A+I)$ on designation and $BL=LB$ otherwise. Impose $WL=LWB$ on multiplication and $WL=LW$ otherwise. At halt impose $WP_s=0$.

### Necessity, including nilpotents

Suppose the coefficient ring has characteristic $p^e$. Pass to the subring generated by all solution entries and the integers, retaining this characteristic. Choose a maximal ideal containing the annihilator of $p^{e-1}$. The residue field is finite by Zariski's lemma. In this field take the shortest positive period $l$ of a nonzero vector under $U$. Lift such a vector to the ring. Follow a starting map whose result remains nonzero in the field, then at each step a forward map with this property. Such choices exist by the sum equations.

Until time $l$ the current vector $x$ in the ring satisfies the exact identities

$$
P_sx=x,\qquad Cx=U^t x,\qquad Ax=tx,\qquad Z_i x=U^{m_i(t)}x,
$$

and $B,W$ act on it by their current integer values. Here $m_i(t)$ is the ordinary register value. Indeed the equations propagate these identities and the reduced vector still has period dividing $l$. At time $t<l$ a false equality would give a nonzero reduced successor fixed by a positive power smaller than $l$ since the exponents lie between zero and $t$. A false inequality kills the successor. Reaching time $l$ would make the reduced successor fixed by $C$, contrary to $L=E(C-I)L$. Thus this is a genuine finite halting branch. Counting cannot continue through the first multiple of $p$. At halt $b^h x=0$, so reduction forces $p\mid b$ and hence $b=p$. If $h<e$ every coordinate of $x$ would annihilate $p^{e-1}$ and reduce to zero. Therefore $h\ge e$ and downward closure gives the desired membership.

Moreover the width is at least $p$. Over the residue field the successive nonzero vectors at times zero through halt belong to independent spaces $\ker(C-U^t)$. In a dependence apply $C-U^j$ to eliminate one term. It preserves the other kernels by commutation and is injective there by minimality of $l$. Induction proves independence. Designation alone takes $p$ steps.

A finite-characteristic ring splits by the Chinese remainder theorem into factors of the exact maximal prime power characteristics, to which this argument applies. A characteristic-zero solution at fixed width would give a rational-algebraic solution of the matrix equations by passing to a characteristic-zero field (localize at nonzero integers and take a maximal ideal), then using the weak Nullstellensatz. Reducing the resulting number field entries outside finitely many denominator primes gives solutions over finite fields of unbounded characteristic at that fixed width. This contradicts the width bound.

### Building the models

If $p^e\in S$ take a finite branch designating $p$ and selecting that report. Write $T$ for its halt time. Over $\mathbb Z/p^e$ adjoin a root of a monic lift of a primitive irreducible polynomial of degree $m$ with $p^m-1>T$. This algebra is free of rank $m$, with residue field of size $p^m$ and nilpotent ideal generated by $p$. Thus the root $u$ and all $u^j-1$ for $1\le j\le T$ are units.

Use coordinates $0\le i<2^{T+1}$ with times $t(0)=T$ and $t(i)=T-\lfloor\log_2 i\rfloor$ otherwise. Make $U,C,A,Z_j$ diagonal with entries $u,u^t,t,u^{m_j(t)}$. Use the prescribed integer values for $B,W$ and let $P_s$ select the coordinates in state $s$. The halt test holds since $p^e=0$. On indices of parity $d$ send $i$ by $J_d$ to $2^T+\lfloor i/2\rfloor$ and kill other indices. For each nonhalting coordinate let the chosen transition with its parity send it to $\lfloor i/2\rfloor$. All other columns are zero. Each partial map is injective on its selected coordinates, so take its partial inverse for the return map. The time and register updates verify the intertwining equations. The auxiliary factorizations use division on active coordinates by the unit clock differences at targets, by differences of distinct register powers at sources and by counts strictly between zero and $p$. Restrict scalars in the free basis. Combining models at a common multiple of widths by block sums and Chinese remaindering gives a model over $\mathbb Z/n$, hence over every ring of characteristic $n$.

The passage to the claimed undirected graph follows from the next theorem, using its reverse implication over the given ring and its forward implication over the finite cyclic ring. This proves Theorem 1 subject to that step. ∎

## Theorem 2. Symmetry preserves eventual widths over finite rings

Apply the undirected construction of [Nunley, Proposition 18](https://hexagonmath.org/pdf/2612.05482v2) to any nonempty directed instance. Over every ring, every fitting width of the output fits the input. Over every finite ring each fitting input width $s$ gives fitting output widths $ms$ for **every sufficiently large integer** $m$. Consequently over finite rings the two width sets differ by at most finitely many elements.

**Reverse direction.** We use the vertex and edge notation of that proposition, also given in [Nunley, sections 6.1–6.3](https://hexagonmath.org/pdf/2612.05480v2). In a triangle the three column blocks give a basis and the normalized rows are its inverse. At a split incidence the three possible blocks $M_k,M_{k+1},L_k$ each complete the same two adjacent blocks $P_k,Q_k$ to a triangle. Thus each has column image equal to the joint kernel of the latter two rows and decoder kernel equal to the sum of the latter two columns. Both equalities propagate around the cycle. Choosing one representative recovers every required interference zero before splitting.

For the unsplit gadget of demand $B$, the neighbors of $V$ include $B,C,X_1,X_2$. Since $V,B,C$ form a triangle, each $X_j$ lies in the sum of $B,C$. Similarly $Y_j$ lies in the sum of $X_j,O_j$ by the triangle at $Z_j$. Hence the triangle $Y_1,Y_2,C$ lies in the span of $B,C,O_1,O_2$. The row at $U$ kills all but $B$ of these four and is surjective, so its product with the column of $B$ is an invertible square matrix. Normalize this row for the old demand. It kills all the old interferers as required.

**Forward direction.** A finite commutative ring is a finite product of local rings by the Artinian decomposition theorem. Work over one factor, adjoining a root of a monic lift of an irreducible polynomial of degree $m$ over its residue field. The resulting ring is free of rank $m$ over the factor and local with residue field of the corresponding extension degree, since the old maximal ideal is nilpotent. All free blocks and decompositions in what follows are over this new ring. A split decoder kernel is free since finitely generated projectives over local rings are free.

Use the exact-length construction of Nunley §6.2 with zero excess. We detail why no field hypothesis remains. Reduce the given fit to the residue field, which for all large $m$ has size above the cutoff of [Networks, Theorem 1](Networks.md). Choose the common pairing map there as in that proof and lift its entries. Its determinant and all required square pairing determinants remain units. Specifically for a demand block $B$ and its decoder kernel $P$, the pairing on $P$ is invertible. Thus the annihilator $D_0$ of the image rows of $P$ complements $P$. Projecting $B$ onto $D_0$ along $P$ gives an isomorphism. Its projection onto $P$ along $D_0$ gives a free block $A$ pairing invertibly with the image rows of $B$, since the corresponding square matrix is invertible after reduction. The kernel of these rows in $P$ supplies the complementary block. This is precisely the three-block decomposition of Nunley's table. All coordinate changes commute with reduction.

For the normalized block $K$ in the table use the polynomial choice of Networks, Theorem 1 in the residue field and lift its coefficients. Evaluation on $K$ commutes with $K$ exactly, and all four invertibility tests lift by determinants. Thus the table identities, which are sums and products of commuting blocks and their inverses, give the required exact zeros over the ring. Normalize each diagonal by its inverse. Finally the incidence splitting uses two blocks of a basis of the old decoder kernel and the corresponding dual rows, leaving the fit unchanged on copies. Restricting scalars gives width $ms$. Combine the finitely many local factors at the same $m$.

Both sets with zero adjoined are additive. If nontrivial they have equal gcd since all sufficiently large consecutive multiples of each input width occur on the output. A nonzero additive submonoid of the nonnegative integers contains all sufficiently large multiples of its gcd. After dividing out the gcd its residues modulo a positive member form the entire cyclic group, and a representative of each residue suffices. This proves the last assertion. ∎

## Theorem 3. One first width with independently controlled lifting obstructions

Let $S$ be as in Theorem 1. Fix any nonzero additive submonoid $M$ of the nonnegative integers given by positive generators. Put $a=3\min(M\setminus\{0\})$ and $d=3\gcd M$. There is one directed instance with the following properties over every cyclic ring $\mathbb Z/p^e$.

1. Its first fitting width is exactly $a$.
2. Outside $S$ its fitting widths are precisely the positive members of $3M$.
3. On $S$ every sufficiently large width fits.

There is also a single undirected instance of missing degree at most four with the same eventual divisors at every prime power, and all three properties for all sufficiently large primes uniformly in the exponent.

In particular taking $M=\mathbb N_0$ and allowing all primes but only a computably enumerable undecidable subset of their squares, every prime field has eventual divisor one, yet it is undecidable whether this persists to the square. For the directed instance the first fitting width is always three.

**Proof.** The network realization in [Nunley, Feasible block lengths, Theorems 3 and 4](https://hexagonmath.org/pdf/2612.05512v1) and the idempotent construction of [Networks, Theorem 2](Networks.md) give a matrix system with dimensions $3M$ including zero. This works unchanged over the local rings here. More explicitly the network has nonnegative integer tables with specified pair margins multiplied by the candidate length. Use three equivalent orthogonal idempotents partitioning the unit. For each nonzero unit margin separately partition the first image by idempotents indexed by its allowed entries, requiring copies of each entry to have isomorphic images via mutually inverse maps on them. The ranks of free images give the table, and coordinate partitions realize any such table. This gives the asserted dimensions since projective summands are free over local rings.

Take the direct sum of this option and another option implemented by complementary idempotents, requiring equations only on their respective images. This means replacing variables by their compressions and the identity by the relevant projection. In the second option partition into $a+1$ equivalent blocks and a spare block isomorphic to a direct summand of the first block. Run the equations of Theorem 1 on the first block. Isomorphism to a summand is imposed by maps in opposite directions whose composite on the spare is its identity. Thus any positive second option costs at least $a+1$ and requires membership in $S$. Conversely on membership take a model of width $u$. Spare ranks zero and one give consecutive positive widths $(a+1)u,(a+1)u+1$. Hence the directed system has the claimed behavior.

For the undirected instance apply Theorem 2. It preserves eventual divisors, which are $d$ off $S$ and one on $S$. In the proof of Theorem 2 the extension degree can be taken to be one as soon as the residue field exceeds the bound of Networks, Theorem 1. This bound depends only on the directed instance. The entire width set therefore transfers at such primes. ∎
