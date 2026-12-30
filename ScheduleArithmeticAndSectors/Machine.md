# Exact schedules from nondeterministic computations on the counts

Let $a\in\mathbb N^d$ have total $n$, with $d$ fixed. Let $T$ be a semilinear additive monoid on $(a,r)$, optionally restricted by finitely many homogeneous real algebraic linear inequalities (strict or weak away from zero) and rational homogeneous positive semidefinite matrix inequalities of fixed orders. Assume $1\le r\le n$ at every nonzero point. Suppose a nondeterministic multitape machine on the binary counts recognizes $P(a)$ using
$$
       O(\log(n+2))\ \text{space},\qquad
       O((n+1)^{1-\epsilon})\ \text{time}
$$
for some $0<\epsilon<1$. Time here is in the numerical size. The input consists of the ordinary binary strings with separators. It suffices that yes instances have an accepting run within the bounds and no instances have no accepting run at all.

**Theorem.** The monoid
$$
 \{0\}\cup\{a: \exists r\ge2,\ (a,r)\in T\}
       \cup\{a:(a,1)\in T,\ P(a)\}
$$
is an exact schedule monoid, also after merging colors. There are connected finite graphs with a common integer base $K\ge2$, Shannon capacity $K^n$ for every strong product at the prescribed counts, and independence number $K^n$ exactly on the indicated schedules. The relative deficit can be bounded by $C^{-n}$ for any fixed integer $C\ge2$.

For [Shah's two-channel question](https://hexagonmath.org/pdf/2612.11774v1#page=17), take $r=b$ away from zero to prescribe an entire single-use section. Alternatively use $1\le r\le b-\beta a$ for positive real algebraic $\beta$, or $r^2\le b^2-2a^2$ via the [Pell boundary construction](../ExactScheduleCriteria/Arithmetic33.md). This permits the machine to select individual schedules even within that shrinking band.

## 1. Bounded registers

Use a finite program of transitions with integer affine equalities and weak inequalities as guards. Each next register is a specified rational affine function of the previous registers. The operator model may have nonintegral values, so guessing a remainder before division would be unsafe.

Choose $J$ with $1/J<\epsilon$. Supply as nonnegative integers a scale $B$ and digits satisfying
$$
 B\ge2,\quad (B/2)^J\le n+1\le B^J,\quad
 a_i=\sum_{j=0}^{J-1}d_{ij} B^j,\quad 0\le d_{ij}<B .
$$
These are bounded arithmetic constraints after clearing the constant denominator. Take $B$ the least power of two at least $(n+1)^{1/J}$ for honest witnesses at $n>0$. The program verifies that $B$ is a power of two by doubling from 1 until equality, with no continuation on overshoot. Write $B=2^p$.

A stack of at most $p$ bits uses its integer $S$ with the top bit most significant, and $L=2^{\mathrm{length}}$. Start at $(0,1)$. Push bit $b$ by $(S+bL,2L)$ for $2L\le B$. Pop only for $L\ge2$. The bit is one if $2S\ge L$ and zero if $2S\le L-1$. Replace the pair by $(S-bL/2,L/2)$. These transitions force honest stacks even in a real execution from the designated integers, by induction. Empty means $L=1$. Read each initial digit as $(d_{ij},B)$ with exactly $p$ bits. Read digits most significant first and strip leading zeros, retaining one zero for a zero input.

Concatenate a fixed number of these stacks, remembering the current piece in finite control and filling one before advancing to the next. This suffices since $p\ge\log_2(n+1)/J$. Encode a tape by the two stacks to either side of the head, keeping the current symbol in the control, supplying blanks at empty ends. A fixed number of bits per symbol suffices. The input can be reversed on a temporary stack for initialization. Overflow disallows a transition. Thus an honest accepting run uses $O(B)$ register sizes and $O((n+1)^{1-\epsilon})$ steps, including initialization. Every accepting real execution from the prescribed data describes a true accepting run.

## 2. Finite rules

Use the [permutation transfer](../ExactScheduleRealization/ShahExactTiles31.md) with [simultaneous reading](../ExactScheduleRealization/SimultaneousReading.md). On an expanded list of $N=Mn$ sites there are fixed visible position colors, with input and mark bits on the first positions. Use the [hidden mark construction](../ArithmeticSchedules/HiddenMarks.md) for the initial arithmetic including the actual counts of the initial register flags below. On the one-mark branch require those counts to be the prescribed initial values and the mark set to equal the corner defined below. The latter requires zero mismatches, a linear count constraint. These additional linear constraints only apply for one mark. As there, take their joint semilinear system including the linear part of the arithmetic gates, allow all refined counts at two or more marks, and allow zero. This is additive. Intersect with the independent tests for $T$, using the cited matrix construction. All systems can share the same sites with independent flags and generators. For further position expansion run the present rules on the preserved original list only. With two or more marks the whole machine can be inactive.

Use commuting permutations $U,V$ on an active class, preserving it and its complement. Horizontal motion $U$ preserves the control state, selected instruction, initial flag $I$ and terminal flag $D$. Vertical motion $V$ preserves a column flag $R$. The corner is $I\cap R$. Both flags and all machine tracks vanish on inactive sites. Require $V$ to send $D$ onto $I$ and its complement within the active class onto the noninitial part. Initial states are starting states, terminal states accepting. At nonterminal sites $V$ must follow the chosen instruction to the prescribed state. Use an extra permutation conjugating $U$ to $U^2$ on the active class and a sign flipping under $U$ outside column $R$ there. These are transition and word rules.

Each register has a bit track $Z$. Its intended value is the sum across the row. Display also at the source each next-row bit, matched exactly by $V$. For every guard and update on nonterminal rows form an integral linear combination $f$ of current and displayed next bits, using the column bit for constants, after clearing denominators. Turn inequalities into equalities by subtracting nonnegative slack, a fixed sum of further bit tracks. For each resulting equality impose
$$
                         g(Ux)-g(x)=f(x)
$$
with a separate bounded integral carry. At terminal rows there are no such constraints.

An honest run uses a rectangular torus, one row per configuration including the last. Choose odd width $w=O(B)$ large enough for every register. Mark column zero and the first row, placing the corner at the prescribed mark. Use translations and horizontal doubling, alternating sign from column one through column zero. The slack is bounded by a fixed multiple of $w$ by linearity, so fixed many tracks suffice. Represent any count $z\le w$ by consecutive differences of $\lfloor jz/w\rfloor$, with the singleton column also having prefix discrepancy at most one. Use identical horizontal origins for all rows. Each $f$ sums to zero and has uniformly bounded prefix sums by the fixed coefficients. Those prefix sums supply the carries. The area is $O((n+1)^{1-\epsilon+1/J})$, hence a fixed expansion suffices. Pad with inactive sites. This proves ordinary completeness.

## 3. Every one-mark reading admits a real execution

Assume a positive exact schedule. Each all-blank basis word gives a reading satisfying $T$. If any has at least two marks we are done. Otherwise every word reads one mark and the corner agrees with it on every word. On the site space tensored with $H_0$ the label projections are diagonal in sites and that common basis. Each repeated vector $e_j=(h_j,\ldots,h_j)$ is fixed by all generators. We use unnormalized repetitions, restricted to the original position list if necessary.

Let $F$ be the horizontal fixed space in the active class. On this space $V$ is unitary. Row control projections, $I,D$ and instruction choices preserve $F$. Write $\widehat Z$ for compression of a bit projection to $F$. Such compressions commute with the row control projections because the uncompressed labels commute and row controls reduce the horizontal action. Also $\widehat R$ commutes with $V$.

On $IF$ restriction to the corner is injective. A vector there killed by $R$ becomes a $-1$ eigenvector under sign multiplication unless zero, whereas conjugacy to the square excludes $-1$ from the finite spectrum of $U$. The corner has rank $\dim H_0$, one diagonal entry per word. Since $I e_j$ are orthogonal nonzero vectors of $IF$, they span it. In this basis every compressed track at initialization is diagonal by simultaneous reading. On $I e_j$ it has eigenvalue the initial track count divided by the initial site count $w_j>0$ for this word. In particular the column has eigenvalue $1/w_j$.

On each nonterminal instruction subspace of $F$ the compressed carry difference vanishes because $U$ acts as identity there. More precisely the carry equation is an operator identity on that source subspace before compression, by target matching. Projecting its output onto the whole of $F$ cancels the carry terms. The next bits compress to $V^*\widehat Z V$. Thus all affine updates hold as vector equations on source vectors and guards hold as quadratic inequalities by positivity of slack. Starting with $I e_j$, project onto a state and instruction, apply $V$ and repeat until terminal, retaining nonzero pieces. At each step the current vector is a joint eigenvector of the compressed registers and column. Indeed the projections preserve the eigenvalues, and the update equations force the next eigenvalues after $V$. Scaling by $w_j$ recovers the real program, since the column remains $1/w_j$. No commutativity of distinct compressed registers is needed.

Some finite path must reach terminal. Let $P_i$ be the nonterminal control and instruction projections on $F$, summing to $1-D$. The positive map
$$
 \Phi(X)=\sum_i VP_i X P_i V^*
$$
satisfies $\Phi(1)=1-I$. Hence $\sum_{k=0}^m\Phi^k(I)\le1$. In finite dimension the traces of the summands tend to zero. Since the outer product of the starting vector is dominated by its squared norm times $I$, the total squared mass surviving $k$ transitions tends to zero. Without any terminal piece this mass would remain constant by unitarity and orthogonal splitting. This is the trace argument of [the continued fraction construction](../ExactScheduleCriteria/Cones33.md) in the constant-width case.

Thus every reading supplies an accepting execution from its arithmetic data, proving soundness. Taking products of position graphs gives the stated capacity and error bounds by the transfer.

The same proof works for any additional simultaneous tests with ordinary realizations on the prescribed counts and soundness on each blank reading, provided their auxiliary sites fit a fixed expansion. The one-mark alternative must hold for every reading when the unrestricted branch fails.

