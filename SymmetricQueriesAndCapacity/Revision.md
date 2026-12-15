# Exact batch and error laws for threshold queries on infinite streams

A binary search can recover the parity of a hidden threshold. What if the threshold moves down a countable well-order, with no known time at which it stops? We give sharp deterministic and randomized query costs in a model where a question is priced by how often its answer can be revised.

Two starting points are the threshold codes in Lance Fortnow's *A Relativized World Where the Polynomial-Time Hierarchy Looks Like the Arithmetic Hierarchy* (December 2026) and the ordinal counters of *Exact costs of revising Boolean answers in integral dynamics*. Here the input is an infinite stream, time is unrestricted, and a query returns one final bit. Our results are about this model. They imply no separation of polynomial-time classes.

## 1. The laws

A predictor on a binary stream starts with a fixed guess and a counter at a countable ordinal. At each positive integer time it reads finitely many positions, possibly adaptively, then updates the guess and counter. All decisions use only the transcript and time. A counter never increases and strictly decreases at every guess change. Thus the guess and counter both eventually stabilize. Write $\mathcal D_\theta$ for the Boolean functions given by the final guesses of predictors starting at counter $\theta$, allowing either initial bit. No effectiveness assumption is required.

For $\alpha=1$ or $\alpha=\omega^\xi$ with $\xi$ any positive countable ordinal, a question asks for the value of an arbitrary function in $\mathcal D_\alpha$ on the stream. For $\alpha=1$ this is membership in an open set or its complement. A change is witnessed by finitely many observations, and conversely an open set can be tested by waiting for a witnessing prefix. A protocol gets the prescribed batches of answers. Its only access to the stream is through these questions. Within a batch its questions are fixed by earlier batches. The final output can be any function of the transcript.

**Theorem 1.** The functions decidable with positive integer batch sizes $q_1,\ldots,q_k$ are exactly $\mathcal D_{\alpha B}$. Start with capacity zero for the empty suffix. Prepending a batch of $q$ questions to a suffix of capacity $m$ gives

$$
 B=\begin{cases}
 q+(q+1)m & \alpha=1,\\
 q+2^q m & \alpha=\omega^\xi,\quad \xi>0.
 \end{cases} \tag{1}
$$

In both cases $k$ sequential questions give $2^k-1$, and one batch of $k$ gives $k$. The distinction appears for larger first batches. With $q$ questions followed by one, the finite coefficient is $2q+1$ for open tests and $q+2^q$ for infinite budgets. In the infinite case a single batch of $q$ bits can make all $2^q$ continuations contribute.

A randomized protocol is a measurable mixture of deterministic protocols of the stated sizes. Equivalently the seed can be drawn before play. We require question predictors to be supplied measurably, so simulations, guesses and counters on fixed inputs are measurable in the seed. Finite randomization suffices for every upper bound.

**Theorem 2.** Fix integers $0\le B<M$. The largest, over targets in $\mathcal D_{\alpha M}$, of the optimal worst-input error using capacity $B$ is attained and equals

$$
 \begin{cases}
 \dfrac{M-B+1}{2(M+1)} & \alpha=1,\quad M-B\ \text{odd},\\[4pt]
 \dfrac{M-B}{2M} & \text{otherwise}.
 \end{cases} \tag{2}
$$

The same explicit target for each $\alpha,M$ attains (2) simultaneously for all batch schedules. For example, the minimum capacity guaranteeing success at least $2/3$ on every input for every task of budget $\omega M$ is $\lceil M/3\rceil$.

## 2. Simulating a protocol

Suppose the suffix functions have predictors of budget $\alpha m$. For $\alpha=1$, simulate the first batch. Whenever its answer vector changes restart the selected suffix predictor, and between changes keep using the current one. There are at most $q$ restarts, each costing at most one extra output change. The resulting predictor converges and makes at most $q+(q+1)m$ changes. The counter can just count down from this bound.

For infinite $\alpha$, run predictors for the $q$ first questions and for every one of the $2^q$ suffix functions in parallel. Use the current first answers to select a suffix guess. Keep the Hessenberg natural sum of all counters. In Cantor normal form this sum adds coefficients at matching exponents. Decreasing any summand while none increases strictly decreases the sum, as is seen at the largest exponent where a coefficient first differs in any changed summand. The initial sum is $\alpha(q+2^qm)$ since $\alpha$ is a single power of $\omega$. Every output change requires some component to change. This proves the inclusions in one direction.

## 3. Searching the moving threshold

For $\alpha=1$, a target predictor makes at most $B$ changes. The tests asking if at least $j$ changes occur are open. Divide the $B+1=(q+1)(m+1)$ possible counts into $q+1$ consecutive groups of size $m+1$, and ask the $q$ boundary tests. Within each interval of possible counts, parity can be computed with budget $m$ by clamping the running count to that interval and tracking its parity. Apply the suffix result inductively, complementing at the end if needed.

For infinite $\alpha$ write $\pi(\rho)$ for the parity of the finite part of an ordinal $\rho$. We can present any target at budget $\theta$ by a nonincreasing ordinal signal $\rho$ starting at $\theta$, taking the parity of its eventual value up to a fixed complement. Initially choose that complement to give the correct starting guess. Maintain $\rho$ at least as large as the predictor's current counter. Leave $\rho$ unchanged between flips. At a flip with new counter $\nu<\rho$, choose $\nu$ or $\nu+1$ for the required parity. The choice is strictly below $\rho$, since equality would give the preceding parity. All constructions below act on this signal at each time. They define questions on the entire stream space, including inputs for which a different branch is eventually used.

For a final batch with $B=q$, split $[0,\alpha q)$ into $q$ intervals $[\alpha j,\alpha(j+1))$. For each interval return $\pi(\rho)$ inside and zero elsewhere. The corresponding counter starts at $\alpha$, uses the offset $\beta$ where $\rho=\alpha j+\beta$ inside, and becomes zero below. A change on exit is possible only from a positive offset. XOR recovers the parity, including at the initial top.

Now let $m\ge1$. Visit the vertices $v_0,\ldots,v_{2^q-1}$ of the binary $q$-cube in a Gray order starting at zero. One such order is obtained inductively by prefixing zero to the smaller order, then one to its reversal. Consecutive vertices differ in one bit. Each bit has one first crossing and possibly later crossings.

Partition the descending signal range from $\alpha B$ to zero into successive pieces as follows.

* At each vertex place an interval of ordinal length $\alpha m$, to be processed by its suffix.
* On each **first** crossing insert an interval of length $\alpha$. Other crossings take no interval.

Lengths here are measured upward from the lower endpoint. All endpoints are multiples of $\alpha$, so the total length is just $\alpha(2^qm+q)$. Assign shared endpoints to the piece above them, i.e. use $[L,H)$ for each piece, adjoining the global top to the first. A crossing without an interval occurs just below the common endpoint.

On a vertex piece the first answers are its vertex. On an inserted crossing piece from $v$ to $w$ return $v$ when the parity is one and $w$ when it is zero. This only affects the crossing bit. To check its cost, let $r$ count that bit's later Gray edges. Before its first crossing piece the bit is constant with counter $\alpha$. On that piece use counter $r+\beta$ at offset $\beta<\alpha$ from its lower endpoint. This is strictly increasing in $\beta$ and less than $\alpha$. At offset zero the bit already has its post-crossing value. Afterwards use the number of its remaining later crossings. Skipping across several pieces at once respects the same inequalities. In particular any change after leaving offset zero consumes at least one later crossing.

For a vertex with piece $[L,H)$ the suffix should return zero above its piece, parity on the piece, and one below. Indeed on an inserted crossing piece the preceding vertex returns one and the following vertex zero, exactly as required. This suffix function costs at most $\alpha m$. Above the piece use counter $\alpha m$, on the piece use $1+\beta$ at offset $\beta$ from $L$, and below use zero. The top endpoint, if included, has parity zero and $1+\alpha m=\alpha m$. At a shared upper endpoint the value is likewise zero. The extra unit reserves the final change from zero to one below $L$. Thus the induction hypothesis implements each suffix with the given schedule. This completes (1).

## 4. Randomized upper bounds

For finite budget take the running number of changes in a target predictor. Its output is the alternating word on positions $0,\ldots,M$, read at the eventual count, up to a fixed complement. We construct a random word with at most $B$ switches. Its value at the running count has at most that many changes even if positions are skipped. Theorem 1 implements each such word.

Let $d=M-B$. If $d$ is even, take a cycle of $M$ positions identifying positions zero and $M$ for purposes of choosing errors. Put errors at $d/2$ pairwise nonadjacent positions by taking every other position starting from zero until the desired number is reached, then rotate uniformly. Complement the alternating word at the marked positions, including both endpoints if their shared position was marked. Exactly $d$ switches disappear, and the error probability is $d/(2M)$ at every position. For $M=2$ the two path edges are counted separately.

If $d$ is odd, use instead a cycle of $M+1$ separate positions and mark $(d+1)/2$ pairwise nonadjacent positions in the same way. At most one endpoint is marked. At least $d$ switches disappear, and every position has error probability $(d+1)/(2(M+1))$.

For infinite $\alpha$, choose a uniformly random $B$-subset of the $M$ intervals of length $\alpha$ from Section 3 and an independent fair bit. Read the true parity on selected intervals and use the fair bit everywhere else, including the global top. This has error at most $(M-B)/(2M)$. Here the switches at the seams need care. At an unselected position use as counter $\alpha$ times the number of selected intervals still below. Inside a selected interval with $j$ selected intervals below and offset $\beta<\alpha$, use

$$
 \alpha j+(1+\beta).
$$

This lies strictly between $\alpha j$ and $\alpha(j+1)$, and is strictly increasing in the offset. The initial budget is $\alpha B$. This implements all required changes even when an entire selected interval is skipped. Apply Theorem 1 and undo any fixed complement.

## 5. A single hard task and its stopping inputs

Use a tree whose root has label $\alpha M$. A node of label $\rho$ has a child of each label strictly below $\rho$. Assign distinct natural numbers to the countably many candidate labels. On a stream parse blocks $0^j1\,0^i1$. The first integer $j$ is a free delay and $i$ selects a child. A missing child freezes the state forever. Incomplete blocks make no change. Start with bit zero and flip it at every successful move. The required bit is the final one, which exists because labels strictly descend. The node label gives a predictor of budget $\alpha M$.

A **stop** is a finite history of valid blocks followed by zeros forever. Its label is the last node label and its answer the bit there. One stop extends another if its block history extends the previous finite history. The initial all-zero stop and all its extensions are legitimate test inputs.

Take any randomized protocol. By Section 2 we may regard each seed as giving a predictor of budget $\alpha B$ converging to the protocol output. Write $g(P),c(P)$ for its eventual guess and eventual counter at stop $P$. Both are random variables on the same seed space. Let every stop have success probability at least $p\ge1/2$, and put $\Delta=2p-1$.

**Delay principle.** For any chosen child of $P$ and any $\epsilon>0$, there is a fixed delay giving a child stop $Q$ such that, except on a set of seeds of probability at most $\epsilon$,

$$
 c(Q)\le c(P),\qquad
 g(Q)\ne g(P)\ \Longrightarrow\ c(Q)<c(P).
$$

Indeed on $P$ each seed eventually reaches its final guess and counter. With probability arbitrarily close to one it has reached them by a sufficiently large fixed time. At that time the finitely many queried positions are bounded by a sufficiently large fixed index except on another arbitrarily small set. Delay the first new one beyond that index. For the remaining seeds the transcript through that time is unchanged. Monotonicity of the counter proves both assertions. The chosen delay never depends on the actual seed.

In the finite case follow a chain of $M$ children with arbitrarily small total exceptional probability. On all other seeds the word of eventual guesses at these $M+1$ stops has at most $B$ switches. The correct word alternates. At least $d=M-B$ edges therefore have an erroneous endpoint. The sum of errors counted with weight one on the endpoints and two in the interior is at least $d$. Also at least $\lceil d/2\rceil$ positions are erroneous. Taking expectations and letting the exceptional probability tend to zero gives

$$
 1-p\ \ge\ \max\left\{\frac{d}{2M},\frac{\lceil d/2\rceil}{M+1}\right\}.
$$

This gives exactly (2), including its parity correction.

## 6. Spending an ordinal block under randomization

For a nonzero ordinal $\lambda$ write $[c]_\lambda$ for the quotient in $c=\lambda [c]_\lambda+r$, $r<\lambda$. The consecutive intervals $[\lambda j,\lambda(j+1))$ for ordinal $j$ give this division.

**Lemma.** Let $\lambda=\omega^\zeta$ with $0\le\zeta\le\xi$. If a stop $P$ has label at least $\gamma+\lambda$, then for every $\epsilon>0$ there is an extending stop $Q$ of label at least $\gamma$ with

$$
 \Pr[c(Q)>c(P)]\le\epsilon,\qquad
 \Pr\big[[c(Q)]_\lambda<[c(P)]_\lambda\big]\ge\Delta-\epsilon.
 \tag{3}
$$

**Proof.** For $\lambda=1$ take the child of label $\gamma$. Its true bit is opposite. Both guesses are correct on a set of probability at least $\Delta$. The delay principle proves the assertion.

For $\lambda>1$ argue by induction on $\zeta$. Take $0<\eta<\epsilon/5$. For some $\mu=\omega^\nu$ with $\nu<\zeta$ and some positive integer $n$, the remainder of $c(P)$ modulo $\lambda$ is less than $\mu n$ with probability at least $1-\eta$. Indeed the bounds $\omega^\nu n$ are cofinal in $\lambda$ and countably many suffice. We have $\mu m<\lambda$ for every finite $m$, and $\lambda$ is a left multiple of $\mu$, meaning $\lambda=\mu\kappa$ for some ordinal $\kappa$.

Choose an integer $m$ large enough that $n/m<\eta$. Starting at $P=P_0$, apply the induction hypothesis $m$ times at scale $\mu$, with error tolerance $\eta/m$ each time and successive required lower labels $\gamma+\mu(m-i)$ for $P_i$, $i=1,\ldots,m$. These requests fit by construction. Write $Z$ for the fraction of the $m$ steps on which the $\mu$ quotient strictly drops. Its expectation is at least $\Delta-\eta/m$.

Except with probability at most $2\eta$, the counters along all these stops never increase and the initial remainder bound holds. On that event, if the $\lambda$ quotient has not dropped by the end, every counter lies in the same $\lambda$ interval. Within that interval the initial counter occupies one of the first $n$ subintervals of length $\mu$, so $Z\le n/m$. It follows that

$$
 \Pr\big[[c(P_m)]_\lambda<[c(P)]_\lambda\big]
 \ \ge\ \mathbb E Z-2\eta-n/m\ \ge\ \Delta-\epsilon.
$$

The probability of a counter increase from start to finish is at most $\eta$. This proves (3) for successor and limit exponents alike. $\square$

Apply the lemma $M$ times at scale $\alpha$, starting at the root and requiring successive labels at least $\alpha(M-i)$, each time with error tolerance $\epsilon/M$. The expected number of strict quotient drops is at least $M\Delta-\epsilon$. Except with probability at most $\epsilon$, no counter increase occurs, so this number is at most $B$ on that event and at most $M$ always. Thus $M\Delta-\epsilon\le B+M\epsilon$. Letting $\epsilon$ decrease to zero proves (2). In particular all the deterministic capacity levels are strict.

## 7. The same separations in one integral system

For recursive exponents the entire family of hard targets can be realized by varying a single integer in one fixed quadratic correspondence. The following details explain which finite data can be kept identical.

Take a computable presentation of the well-order of type $\alpha M$. For a recursive $\xi$ this can be built from decreasing finite lists of exponents below $\xi$ with positive integer coefficients, ordered by Cantor normal form, then taking $M$ successive copies. A top root is added separately. Use an integer encoding a program for the resulting label tests as the initial state. The ordinary transition relation on integers $(u,v,x,b)$ carries a state $u$ to $v$ with observed bit $x$ and hidden bit $b$. Use disjoint codes for roots, live states and countdown states. On the first step guess the permanent answer $b$ and a positive deadline. Live states store the program and parser data. Simulate the tests, require the current bit to equal $b$ at the deadline, and forbid any subsequent successful move. The deadline may be chosen after the last move. All simulations are finite on the indicated programs. Interpret these transitions as a computably enumerable relation by waiting for required tests to halt.

From a root or live state also allow either next observation and an arbitrary countdown $j\ge0$. From a countdown accept either observation and any strictly smaller nonnegative countdown. The first transition may take either answer and every later one must keep it. Countdown states include a copy of this answer bit. Countdowns add no infinite runs. Every stream now occurs and has exactly the required answer on infinite runs.

By the Davis–Putnam–Robinson–Matiyasevich theorem the transition relation is equivalent to the existence of an integer tuple $z$ with $G(u,v,x,b,z)=0$ for one fixed integer polynomial, using sums of four squares to represent naturals. Use the following equations, with inverse coordinates for units.

$$
 c=6G,\qquad d=2y+c,\qquad a,y,a+d\text{ units},\qquad A(a-c)+Bd=1.
$$

Over the integers the three signs force $|c|\le4$, hence $G=0$. Conversely take $a=1,y=-1,A=1+2B$ with $B$ arbitrary. Each valid transition has countably infinitely many lifts. Arithmetic gates with unique values reduce degrees to two over all rings.

For completeness, over a finite nonzero local ring take $u,v,x,b,z$ arbitrary, $y$ a unit and $h$ arbitrary. If 2 is a nonunit choose $r$ any unit. Otherwise take $r$ and $1-r$ units. Use the following bijective charts.

| Case | $a$ | Free variable | Solved variable |
|---|---|---|---|
| 2 nonunit | $r$ | $B=h$ | $A=(1-hd)/(a-c)$ |
| 2 and $d$ units | $-dr$ | $A=h$ | $B=(1-h(a-c))/d$ |
| 2 unit and $d$ nonunit | $cr$ | $B=h$ | $A=(1-hd)/(a-c)$ |

In the first case $c,d$ are nonunits. In the second the conditions on $a,a+d$ give the stated restrictions on $r$. In the last $c=d-2y$ is a unit and the equation forces $a-c$ to be a unit. The charts commute with local maps. Finite commutative rings are products of local rings and a unital map to a nonzero local factor selects one source factor by idempotents, then preserves nonunits by nilpotence. The zero ring contributes a singleton. Thus copying the free parameters, next states and marks at each step gives natural isomorphisms of all finite-ring history towers for any two initial pins, commuting with truncation.

Finally at a fixed integral horizon and remaining depth $l$, give live states and roots type $l$, countdown $j$ type $\min(j,l)$. A node of positive type $i$ has countably infinitely many certified children of each type $0,\ldots,i-1$ for each allowed mark pair, by the countdown options and the free lifts. There are no others and type zero has no children at that horizon. Matching by type, marks and enumeration index of certified children gives computable tree isomorphisms, using direct checks of the equations. This preserves both marks and truncations within the chosen horizon. The matchings need not agree across different horizons. Hence neither all finite-ring diagrams nor each finite marked integral tree determines the optimal randomized error law.

The descriptive-set-theoretic context for revision counters includes Samuel Alexander, *Guessing, Mind-changing, and the Second Ambiguous Class*. The delayed moves and integral charts above follow *Exact costs of revising Boolean answers in integral dynamics*. The batch recursion and the error laws use no assumption of a computational complexity collapse.
