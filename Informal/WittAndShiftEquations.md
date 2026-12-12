# Diophantine problems for shifts and for Witt vectors with operators

## 1. Results

Write $\mathbb N=\{0,1,\ldots\}$. For a ring $A$ with specified operators $\Phi$, let $\mathrm{H10}(A;\Phi)$ ask whether a finite system of term equations has a solution in that structure. The language has the ring operations, integer constants and the specified operators. There are no arbitrary parameters, inequations or named coordinates. For $I=\mathbb N$ or $\mathbb Z$ we use the shift $(\sigma x)_k=x_{k+1}$ on $A^I$. All completeness statements use computable many-one reductions. The class $\Pi^0_1$ consists of complements of computably enumerable sets, and $\Sigma^1_1$ denotes the lightface analytic sets.

These results address [Questions 10.3 and 10.4 of David Ganz, *Polynomial equations at the top of the analytical hierarchy*](https://hexagonmath.org/pdf/2612.00734v1#page=128). The [December 2026 preprint](https://hexagonmath.org/2612.00734v1) identifies its text as primarily AI-generated. We use its distinction between compact and noncompact sequence rings and its connection between Witt operators and shifts. We give the reductions explicitly.

**Theorem A.** For either $I=\mathbb N$ or $I=\mathbb Z$ and each prime $p$,

* $\mathrm{H10}(\mathbb Q_p^I;\sigma)$ is $\Sigma^1_1$-complete.
* $\mathrm{H10}(R^I;\sigma)$ is $\Pi^0_1$-complete for every $\aleph_1$-saturated real closed field $R$.

**Theorem B.** Let $\Phi$ be any fixed finite or effectively specified collection of Frobenius and Verschiebung operators $F_m,V_m$, $m\ge2$, with decidable syntax. Write $W$ for big Witt vectors and $W_{p^\infty}$ for infinite $p$-typical Witt vectors. For the latter the allowed indices are powers of $p$, with $F_{p^a}=F^a$ and $V_{p^a}=V^a$.

| Structure | Decidable exactly under the following condition | All other cases |
|---|---|---|
| $W_{p^\infty}(\mathbb Z_p)$ | Only Frobenius operators occur | $\Pi^0_1$-complete |
| $W(\mathbb Z_p)$ | Only Frobenius operators of $p$-power index occur | $\Pi^0_1$-complete |
| $W_{p^\infty}(A)$ | Every allowed collection | None |
| $W(A)$ | Every operator has $p$-power index | $\Pi^0_1$-complete |

In the last two rows $A$ is any commutative unital $\mathbb F_p$-algebra admitting a unital map to $\mathbb F_p$, for example $\mathbb F_p[t]$. The empty collection is allowed. The result for $A$ is about the operator language just stated, without a constant for $t$. No classification of all positive-characteristic base rings is asserted.

The preprint proves the $\mathbb Z_p$ shift result in Theorem 8.15 and treats $V_p$ in Theorem 9.25. For the operator classification, three relevant facts are that a $p$-power Frobenius has a limit along each ghost chain, an index with a prime-to-$p$ factor moves between independent chains, and powers of the Verschiebung can be handled by reading the final coordinate of each block. In characteristic $p$ the limit itself describes the big Witt vectors over $\mathbb F_p$.

## 2. A simulation over $\mathbb Q_p$ using finite valuations

A relation given by a finite disjunction of conjunctions of polynomial equations, with existential witnesses in each disjunct, can be imposed at every time of a sequence by term equations. Use a separate selector $b_j$ for each disjunct, impose $b_j^2=b_j$, $b_i b_j=0$ for $i\ne j$, and $\sum b_j=1$, and multiply each equation by its selector. In a domain exactly one selector is $1$ at each time. The choices can vary with time. Unused auxiliary witnesses can be set to zero. A next-time variable is expressed by $\sigma$.

First, $\mathbb Z_p$ is existentially testable in $\mathbb Q_p$. More precisely
$$
 x\in\mathbb Z_p\quad\Longleftrightarrow\quad
 \exists y\in\mathbb Q_p\quad y^2=1+c_px^2,\qquad
 c_p=\begin{cases}p & p\ne2,\\8 & p=2.\end{cases}
$$
For integral $x$ this follows by Hensel lifting at $1$, including the case $p=2$ since $v_2(8x^2)>2v_2(2)$. For nonintegral $x$ the valuation of $1+c_px^2$ is negative and odd, except when $p=2$ and $v_2(x)=-1$. In that case the right hand side is $3$ modulo $8$, impossible for an odd square.

Represent a natural-number counter by any $x\in\mathbb Z_p$ with a witness $u\in\mathbb Q_p$ to $xu=1$. Its value is $v_p(x)$, a finite nonnegative integer. A zero test asks for an integral inverse. A positive test asks for $x=py$ with $y$ integral. Increment uses $\sigma x=px$, and decrement on the positive branch uses $p\sigma x=x$. A counter that is unchanged satisfies $\sigma x=x$. A reset to an arbitrary natural number leaves its next value free subject to the global counter requirements. Every abstract trajectory of such counters can be represented by the canonical choices $x=p^n$ at value $n$. Finite states can be specified by distinct integer constants. Consequently each finite list of transitions of a counter machine with these tests has an effective implementation by equations involving at most the current and next time.

We use the classical [Kleene completeness theorem for ill-founded computable trees](https://ceur-ws.org/Vol-3835/paper1.pdf#page=5), in the form that existence of an infinite path in a uniformly computable family of prefix-closed trees on $\mathbb N$ is $\Sigma^1_1$-complete for a suitable family. Given such a tree $T$, fix a computable coding of finite strings by natural numbers with a computable inverse. Construct a machine with a distinguished state $B$. On leaving $B$ it keeps the string code $s$ in a designated counter, clears scratch counters, and chooses a natural number $k$. It computes the code of $s^\frown k$ and tests whether $s^\frown k\in T$. It returns to $B$ with precisely that extended code if the test succeeds. Otherwise it halts with no outgoing transition. No other instruction enters $B$ except the successful return and an optional start transition below.

These are ordinary effective counter operations. For instance a Turing tape can be kept as two finite stacks with an empty stack coded by zero, and symbol digits $1,\ldots,d$ in base $d+1$ with the top least significant. Multiplication by that fixed base, division with remainder, addition and clearing are implemented by repeated increment, zero test and decrement with temporary counters. Popping an empty stack reads blank. This realizes the terminating computations on codes using finitely many instructions, and the independent choice of $k$ can use the free reset.

Introduce another counter $h$. On every step out of a state other than $B$ require $h>0$ and decrement it. On a step out of $B$ reset $h$ freely. An infinite forward run must then visit $B$ infinitely often, regardless of the state or scratch data in which it begins. Between consecutive visits the stored string grows by one digit and the extended string belongs to $T$. The union is an infinite path, since $T$ is prefix-closed. Conversely an infinite path gives a run starting in $B$ at the empty string. At each return one can choose a finite countdown long enough for the next successful computation.

For two-sided time add an optional waiting state with a self-loop and an exit to $B$ setting the string to empty. The countdown rule still applies. The run just constructed can be preceded by waiting at all negative times with $h_j=-j$ for $j<0$, so $h_0=0$ at the first visit. Every two-sided run restricts to an infinite forward run. This proves the hard direction in both cases. Arbitrary initial configurations cannot simulate a spurious path because the countdown forces a genuine return to the specified state.

For the upper bound a countable tuple of $p$-adic numbers can be coded by one function on $\mathbb N$, recording a denominator power of $p$ for each entry and compatible residues of the integral numerator modulo all powers of $p$. The compatibility conditions and every coordinate equation are arithmetical in that function, by clearing the finitely many denominators and testing all precisions. Thus solvability is $\Sigma^1_1$. This proves the first part of Theorem A.

## 3. Compact windows, saturation and two tape encodings

We recall the effective form of the [Hooper immortality problem](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/undecidability-of-the-turing-machine-immortality-problem1/A2FC0E1E98FF1CC7D268FC1F323E45E6). For a deterministic Turing machine with partial transition rule, deciding whether **some** initial state and some bi-infinite tape allow an infinite forward run is $\Pi^0_1$-complete. We use the many-one form stated with its reduction references in [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92). The arbitrary initial state and tape in this theorem are essential because a system of shift equations has no distinguished first coordinate.

Write a tape as two stacks. The right stack starts at the head and proceeds to the right, and the left stack starts at the immediate neighbor and proceeds left. Each step pops the current symbol from the right. If the written symbol is $b$, a move right pushes $b$ on the left stack, a stationary move pushes $b$ on the right stack, and a move left pushes $b$ and then the top of the left stack onto the right, popping that top from the left. Unmentioned stack parts are retained. These finitely many alternatives can be imposed with selectors as above. The state and read digit determine the transition, with no permitted alternative for a missing transition.

**Real closed fields.** For an alphabet of size $d$ choose an integer base $q>d+1$ and assign digits $0,\dots,d-1$. Encode a stack with digits $a_0,a_1,\ldots$ by
$$
 x=\sum_{j\ge0}a_j q^{-j-1}\in[0,1).
$$
The allowed push and pop relation is $qx=a+y$ with $x,y\in[0,1)$, where $x$ is the stack with the added digit. In real closed fields the interval tests use polynomial equations, since $x\ge0$ means that $x$ is a square and $1-x>0$ means that it is a nonzero square. Nonzero is imposed by an inverse. Arithmetic with the fixed base uses integer coefficients.

This representation works over non-Archimedean real closed fields as well. For the forward implication we use the finite-window argument below. In the reverse direction a stack value $x\in[0,1)$ has uniquely determined successive digits in $\{0,\dots,q-1\}$ obtained by choosing the unique $a$ with $a\le qx<a+1$ and repeating on $qx-a$. This procedure uses only comparison with a fixed finite list of integers. The equations for push and pop preserve precisely this digit sequence. Some entries in the initial stacks may lie outside the alphabet. Such a digit can never be read in a valid transition. Formally one may replace all out-of-alphabet digits in the decoded tape by a fixed blank, since this replacement commutes with all pushes and pops using allowed digits and preserves the scanned symbols at each step. Thus a solution produces an actual immortal configuration.

For completeness, solvability of a system over $R^I$ for $\aleph_1$-saturated real closed $R$ is equivalent to solvability of every finite window of its coordinate equations. Each finite window is decidable by real closed field quantifier elimination, and has the same truth value over $\mathbb R$ and $R$. A solution of all finite subsystems separately gives a joint solution in an elementary extension by compactness. Enumerate the countably many entries of that solution and successively realize their complete types over the previously transferred entries in $R$. Each step extends a partial elementary map, and saturation suffices. This proves the $\Pi^0_1$ upper bound. A real stack encoding of an immortal configuration gives every finite forward window. Every finite two-sided window is also realized by translating it into that forward run, since the equations are independent of the time index. The reverse implication follows by decoding any infinite forward portion. This proves the second part of Theorem A.

**The compact ring $\mathbb Z_p$.** We include the corresponding argument of [Ganz, Theorem 8.15](https://hexagonmath.org/pdf/2612.00734v1#page=94) to specify the input to the Witt reductions. Choose $q=p^s\ge d$ and use
$$
 x=\sum_{j\ge0} a_j q^j\in\mathbb Z_p,\qquad x=a+qy
$$
for a stack and its push relation. The unique residue modulo $q$ gives the digit, and the same blank replacement handles unused residues. Every genuine tape gives such stacks by convergence. Finite windows modulo $p^n$ can be checked by finite search. If all windows at all precisions are soluble, their closed solution conditions in the compact product of copies of $\mathbb Z_p$ have the finite intersection property, giving a simultaneous solution. This proves that $\mathrm{H10}(\mathbb Z_p^I;\sigma)$ is $\Pi^0_1$-complete for both choices of $I$.

## 4. Ghost coordinates and their limits

For the basic Witt formulas see [Hesselholt, *Lecture notes on Witt vectors*](https://math.uchicago.edu/~drinfeld/Seminar-2019/Witt_vectors/Hesselholt%20on%20Witt%20vectors.pdf). For Witt coordinates $a_n\in\mathbb Z_p$, $n\ge1$, the ghost coordinates are
$$
 w_n=\sum_{d\mid n} d\,a_d^{n/d}.
$$
They add and multiply componentwise. In the $p$-typical case use only $n=p^k$. Since the base has characteristic zero the ghost map is injective by triangularity. On ghosts
$$
 (F_m w)_n=w_{mn},\qquad
 (V_m w)_n=
 \begin{cases}m w_{n/m}&m\mid n,\\0&m\nmid n.\end{cases}                 \tag{1}
$$
Write $J$ for the positive integers prime to $p$. For big Witt vectors put $x_{r,k}=w_{rp^k}$ with $r\in J$ and $k\ge0$. For typical vectors take $r=1$ alone.

**Lemma 1.** The ghost image over $\mathbb Z_p$ consists exactly of the arrays satisfying
$$
 x_{r,k}-x_{r,k-1}\in p^k\mathbb Z_p\qquad(k\ge1).                     \tag{2}
$$

**Proof.** For $a\in\mathbb Z_p$ and $s\ge1$ we have $a^{p^s}\equiv a^{p^{s-1}}\bmod p^s$ by Fermat's congruence followed by successive raising to the $p$-th power. In comparing $w_{rp^k}$ with $w_{rp^{k-1}}$, every common divisor $d=ep^j$ contributes a difference divisible by $p^k$, by this congruence applied to $a_d^{r/e}$ and the factor $p^j$. The new divisors all have $p$-part $p^k$. This gives necessity.

For sufficiency construct the Witt coordinates successively in increasing order of $n$. At $n=rp^k$ put the still unknown coordinate temporarily equal to zero. Necessity for this temporary tuple shows that the discrepancy with the prescribed $w_n$ is divisible by $p^k$, since the preceding ghost $w_{n/p}$ already agrees if $k\ge1$. For $k=0$ there is no restriction. As $r$ is a unit one can correct the discrepancy by $n a_n$ in $\mathbb Z_p$. $\square$

All operator problems over these $\mathbb Z_p$-based Witt rings are in $\Pi^0_1$. Indeed, impose (2) and the ghost forms of the given equations modulo arbitrary powers of $p$ at finitely many coordinates. Formula (1) involves finitely many coordinates per term at each output index. The checks are finite and compactness supplies a full solution exactly when every finite check is soluble.

Each chain has a limit $\lambda_r(x)=\lim_k x_{r,k}$ in $\mathbb Z_p$ by (2). This is a unital ring map, and $\lambda_r(F_{p^a}x)=\lambda_r(x)$. Conversely, every constant array is allowed by (2) and fixed by every $F_{p^a}$. Thus when only $p$-power Frobenius operators occur, solvability is equivalent to solvability over $\mathbb Z_p$ after erasing those operators. In one direction apply $\lambda_1$, and in the other use constant arrays. The latter problem is decidable by the decidability theorem for $\mathbb Q_p$ and the integrality test of §2. In particular the Frobenius-only problem on $W_{p^\infty}(\mathbb Z_p)$ is decidable.

## 5. Two ways shifts arise on Witt vectors over $\mathbb Z_p$

First suppose $m=p^a b$ with $b>1$ prime to $p$. On $W(\mathbb Z_p)$, any solution of a system with $\sigma$ replaced by $F_m$ gives a solution of the original system in $\mathbb Z_p^\mathbb N$ by reading $w_{m^j}$ for $j\ge0$. Conversely define
$$
 \nu_b(r)=\max\{j:b^j\mid r\},\qquad x_{r,k}=z_{\nu_b(r)}
$$
for any sequence $z\in\mathbb Z_p^\mathbb N$. This array is constant down each chain, and $\nu_b(br)=\nu_b(r)+1$, even for composite $b$. The construction respects addition, multiplication, constants and the specified shift. Thus $F_m$ alone gives $\Pi^0_1$-hardness.

In any of our $\mathbb Z_p$-based Witt rings we may eliminate $F_m$ in favor of $V_m$ when the latter is present. The graph equation is
$$
 Y=F_m X\quad\Longleftrightarrow\quad V_m(Y)=V_m(1)X.                 \tag{3}
$$
At a ghost index divisible by $m$ cancel the nonzero integer $m$ in $\mathbb Z_p$. At other indices the equation imposes nothing. Introducing a variable for every occurrence of $F_m$ therefore also proves hardness for $V_m$ when $b>1$.

It remains to handle a sole Verschiebung of index $q=p^a$ with $a\ge1$. The following argument treats every power without assuming the presence of $F_p$ or $V_p$. We work on a single chain, writing its coordinates as $x_k$. In the big Witt case impose the same equations on all chains at once. The operators $F_q,V_q$ act separately on them. Any solution restricts to the chain $r=1$, and one solution on that chain can be repeated on every chain.

**Lemma 2.** In the single chain ring (2), the two equations
$$
 F_q N=q N,\qquad (V_q(1)-q)(N-q)=0
$$
force exactly the array
$$
 N_{aj+i}=p^{a(j+1)}\qquad (j\ge0,\ 0\le i<a).                      \tag{4}
$$
Moreover the image of $F_q-1$ is precisely the set of arrays $X$ with $X_k\in p^{k+1}\mathbb Z_p$ for every $k$.

**Proof.** Since $V_q(1)$ vanishes in the first $a$ slots and equals $q$ thereafter, the second equation fixes the first block of $N$. The first equation propagates it as in (4). This array satisfies (2), since the jump at index $aj$ for $j>0$ is $p^{aj}(p^a-1)$.

The difference $x_{k+a}-x_k$ is in $p^{k+1}\mathbb Z_p$ by adding successive differences from (2). Conversely, given the required divisibilities, put
$$
 y_k=-\sum_{j\ge0}X_{k+aj}.
$$
The series converges, $y_k\in p^{k+1}\mathbb Z_p$, so (2) holds for $y$, and $y_{k+a}-y_k=X_k$. $\square$

Flatten a shift system over $\mathbb Z_p^\mathbb N$ by naming subterms, using equations $x=y+z$, $x=yz$, $x=c$ for integer $c$, and $x=\sigma y$. Equality of two variables can use addition of zero. For each variable introduce $X$ with $X=(F_q-1)Y_X$, and require the two equations for $N$. Use the respective equations
$$
 X=Y+Z,\qquad NX=YZ,\qquad X=cN,\qquad qX=F_qY.                       \tag{5}
$$
For a sequence solution put $X_{aj+i}=p^{a(j+1)}x_j$ throughout block $j$. These arrays satisfy (2) and the divisibilities in Lemma 2, and substitution verifies (5).

For the reverse implication read only the last slot in block $j$:
$$
 x_j=\frac{X_{a(j+1)-1}}{p^{a(j+1)}}.
$$
Here the divisibility in Lemma 2 is exactly what is needed to make the quotient integral. At this slot (5) gives the original equations after cancellation, since $F_q$ moves to the last slot of the next block. Earlier slots need not admit the same division. Equation (3) removes every use of $F_q$. This completes the first two rows of Theorem B.

## 6. Base rings of characteristic $p$

The maps $\mathbb F_p\to A\to\mathbb F_p$ have composite the identity. Functoriality gives maps of Witt rings commuting with the operators in both directions. Solvability goes along each unital homomorphism, so the problem is exactly that over the base $\mathbb F_p$. We describe that base using the chain limits.

**Lemma 3.** The limit maps over $\mathbb Z_p$ induce isomorphisms
$$
 W(\mathbb F_p)\simeq\prod_{r\in J}\mathbb Z_p,\qquad
 W_{p^\infty}(\mathbb F_p)\simeq\mathbb Z_p.
$$
In the big product, for $m=p^a b$, $b\in J$, the operators are
$$
 (F_m z)_r=z_{br},\qquad
 (V_m z)_r=\begin{cases}m z_{r/b}& b\mid r,\\0& b\nmid r.\end{cases}    \tag{6}
$$
On the typical factor $F_{p^a}$ is the identity and $V_{p^a}$ is multiplication by $p^a$.

**Proof.** The reduction from Witt vectors over $\mathbb Z_p$ to vectors over $\mathbb F_p$ is surjective by coordinatewise lifting of Witt coordinates. Its kernel consists of the tuples with every $a_d$ divisible by $p$. Such a tuple has zero limit on every chain. Indeed, for fixed $r$,
$$
 w_{rp^k}=\sum_{e\mid r}\sum_{j=0}^k ep^j a_{ep^j}^{(r/e)p^{k-j}}.
$$
Modulo $p^h$ the terms with $j\ge h$ vanish, and each of the finitely many terms with $j<h$ tends to zero.

Conversely suppose all chain limits vanish, and argue by induction on $n=rp^t$ that $a_n$ is divisible by $p$. In the displayed sum modulo $p^{t+1}$ all $j>t$ vanish, and among $j\le t$ all terms except $e=r,j=t$ tend to zero by induction on the strictly smaller indices. The remaining term is $rp^t a_n^{p^{k-t}}$. If $a_n$ were a unit this would have valuation exactly $t$ for every $k\ge t$, contradicting the zero limit. This proves equality of the kernels. The limit map onto the product is surjective by taking independent constant chains using Lemma 1. Finally (6) follows by taking limits in (1), since for large $k$ the $p$-part of $m$ divides $p^k$. The same proof with just $r=1$ treats the typical ring. $\square$

Formula (6) proves decidability for all collections of $p$-power operators by replacing each Frobenius by the identity and each Verschiebung by scalar multiplication, then projecting to one factor or repeating a single solution. In the big product arbitrary collections still have the $\Pi^0_1$ upper bound by compactness and finite residue checks. When $b>1$ the shift reduction of §5 uses the coordinates $r=b^j$ for reading and $z_{\nu_b(r)}$ for writing. The graph equation (3) continues to hold by (6), since the factors are $\mathbb Z_p$ even though the original base ring has characteristic $p$. This proves the remaining rows of Theorem B.

The argument requires the coefficient convention in §1. Extra constants can obstruct projection to a single chain or the retraction to $\mathbb F_p$. Those expanded languages and positive-characteristic rings without the stated retraction are outside the classification.
