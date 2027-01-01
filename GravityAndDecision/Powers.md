# Beyond finite jumps with a single escape exponent

Five gravitating bodies already suffice. A single Borel test of their lower growth exponent has probability equal to a universal halting probability relative to the join of **all** finite jumps. We give the entire output distribution, extend the construction up any computably presented well-order, and separate the information in the test from the information in the dynamics.

We use [OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), abbreviated IV. Theorem 17.1 of IV treats each finite effective Borel rank. The limit step below uses the positive-volume estimate of Lemma 16.3. It does not require taking a limit of random probabilities.

## Physical setting

Use independent standard Gaussian positions and velocities, equal positive masses of total mass one and gravitational constant one, in the plane or in space. Write $D(t)$ for the diameter and $T$ for forward lifetime. Use either row, discarding null collision exceptions.

| Number of bodies | Domain $D_0$ | Lower power $u$ |
|---|---|---|
| $N\ge5$ | $T=\infty$ | $\liminf_{t\to\infty}\log D(t)/\log t$ |
| $N\ge6$ | $T<\infty$ | $\liminf_{t\uparrow T}\log D(t)/\log(1/(T-t))$ |

A word test is a sequence of disjoint sets $E_w$ of powers. Return $w$ on $D_0\cap\{u\in E_w\}$ and no word elsewhere. Either use the resulting subprobabilities or divide them by $\Pr(D_0)$.

## The theorem

Let $L$ be a computable well-order on a decidable subset of the natural numbers. For $a\in L$ and a bit sequence $y$ form the oracle

$$
J_a(y)=\bigoplus_{n<\omega}y^{(n)}
       \ \oplus\ \bigoplus_{b<_L a}J_b(y)' .
$$

Here $y^{(0)}=y$, a prime means the halting set, and joins use tagged columns, with absent columns zero. Put $J_a=J_a(0^\infty)$ and $\lambda_a=\omega+\operatorname{otp}(L_{<a})$. At the least element $J_a$ is the oracle for arithmetic truth.

At stage $a$ allow effective countable unions of complements of lower tests. The lower tests are effective finite-rank Borel sets with supplied finite ranks, and tests at stages $b<_L a$. Lists, ranks and subdescriptions are supplied uniformly. This is the effective union hierarchy along the given presentation, of Borel rank at most $\Sigma^0_{\lambda_a}$. We use ordinary boldface Borel classes when no effectivity is stipulated.

**Theorem.** Each stage has the following properties.

1. Every such test has probability left computably enumerable in $J_a$, uniformly from its description, in either probability convention.
2. There is a fixed family of disjoint tests at this stage whose probabilities are exactly the word weights of a universal prefix-free machine relative to $J_a$. This holds for both conventions, with possibly different machines. The tests use only $u$ on the chosen domain, and lie on a Lebesgue-null subset of the power axis.
3. The union, and even each individual word test, is $\Sigma^0_{\lambda_a}$-complete under continuous reductions from Cantor space. Its probability is a universal halting probability relative to $J_a$. Joined with $J_a$ it computes $J_a'$ and conversely $J_a'$ computes both. Even modulo null sets on launch space, no complement of a stage-$a$ test in the analogous effective hierarchy on launches represents that event.

In particular the first limit case is one question of rank $\omega$. Every finite-rank effective test has probability computable in arithmetic truth, whereas this one has probability random relative to arithmetic truth. The new test itself has unbounded logical depth. No decision of arithmetic truth by a bounded-time observation follows.

## 1. A measure estimate on a copy of the bit sequences

For an interval $I=[l,r]$ define

$$
g_I(y)=l+(r-l)\sum_{i\ge1}2y_i3^{-i},\qquad K_I=g_I(2^{\mathbb N}).
$$

For explosions use $I=[4,5]$. For complete motion use all the disjoint intervals
$I_j=[9/8-2^{-j},9/8-2^{-j}+2^{-j-2}]$ for $j\ge4$. In each copy read the unique tape $y$ from $u=g_I(y)$. Outside the copies return no word. Let $\nu$ be the resulting subprobability of tapes before applying any program, and $\ell$ fair coin measure.

There is a single $c>0$ with

$$
\nu(B)\ \ge\ c\,\ell(B)
$$

for **every** Borel set of tapes $B$. Indeed, use $f=g_I$ in IV, Lemma 16.3. In the complete case choose one sufficiently late interval inside the local neighborhood below $v_*=9/8$ as in IV, Section 17.4. In the explosive case prescribe upper power $+\infty$. The approximation of $f$ from below uses only the bits of its argument. Apply the lemma to the nondyadic inputs whose expansions belong to $B$. The prescribed upper power only restricts the launches used for the lower bound. The reader need not know which interval supplies it. Conditioning on $D_0$ preserves the estimate. The union of copies is null on the power axis since the total length at depth $n$ in one copy is $(r-l)(2/3)^n$.

## 2. Upper bounds and uniformity

For finite-rank tests the pullback to launches, including $D_0$, has a uniformly obtainable finite-rank representative by IV, Section 17.1 and Lemma 17.2. Its measure is computable in a finite jump by IV, Lemma 9.1. The denominator $\Pr(D_0)$ is positive and computable in a finite jump. The same finite-rank bookkeeping works for tests of the tape. Indeed a specified cylinder in a copy is a closed Cantor subset, taking the union over the copies costs at most one further union, and relative complements use the domain of tapes.

Here is the induction at a stage $a$. A finite Boolean combination of strictly lower tests has $J_a$-computable measure. To see this, expand into intersections and remove negative literals by inclusion-exclusion relative to the ambient domain. Finite-rank intersections are already covered. Otherwise let $b$ be the greatest stage present. An intersection of positive stage-$b$ unions and lower conditions can be expanded as a countable union of finite Boolean combinations strictly below $b$. Finite partial unions have $J_b$-computable measures by induction. The supremum is computable in $J_b'$, a column of $J_a$. This proves the assertion, including for mixed ranks. Taking the supremum over partial unions at $a$ gives the claimed left enumeration. The argument applies directly on launch space as well.

All these procedures can use the same recursive instructions with the current stage as data. To ask if a supremum exceeds a rational, submit the search for a successful finite lower estimate to the indicated jump. Recursive subprocedures only refer to strictly smaller stages. Well-founded induction proves their correctness without requiring a procedure for recognizing well-orders.

For clarity, finite Boolean combinations of strictly lower conditions may be used as summands at $a$. Distribute conjunctions, expand positive unions of greatest stage $b$, and keep negative stage-$b$ literals as intersections of complements. Lower literals can be promoted into both polarities at $b$ by singleton unions and expansion of positive lower unions. Finite intersections of complements at $b$ are complements of finite unions there. If only finite ranks occur, take a sufficiently large finite rank. This gives the stipulated syntax uniformly.

## 3. A fixed reader

Use the first two tape bits for three branches.

* On $00p\ldots$ run a fixed universal prefix-free machine $V$ with oracle $J_a$ on the remaining stream. Output the word if a prefix $p$ halts.
* On $01$ return no word.
* On a leading $1$ read a self-delimiting index $e$ and call the remaining tape $z$. Run oracle program $e$ with oracle $J_a(z)$, returning its word on halting.

The first branch is a formula on the tape, just like the third. No oracle constants are needed in the Borel code. Each finite-jump query is a finite-rank condition by expanding halting into finite transcripts and expressing the queried answers recursively. A query to $J_b(z)'$ is a stage-$b$ union over finite halting transcripts with consistent answers. This also works for the constant zero tape. Hence at stage $a$ the union over halting transcripts uses just the finite Boolean combinations from Section 2. Include membership in the chosen copy and take the union over copies. Determinism makes the word tests disjoint.

The complexity is genuine even with arbitrary real parameters allowed in a competing Borel description. Here are details. For a $\Sigma^0_{\lambda_a}$ subset of Cantor space, store its countable union tree in a real $d$. At each union record each child's lower stage or finite rank and the complement instruction. At the bottom, open sets are lists of basic cylinders, with blanks allowed. Such descriptions exist by the definition of the Borel classes and the ordering of the stages. For an input $x$, let $z=d\oplus x$. Membership is semidecidable in $J_a(z)$. Finite-rank children are decided by finite jumps of $z$, and a stage-$b$ child by asking $J_b(z)'$ whether the same membership search on that subtree halts. The search uses subtree addresses as parameters and always the same $z$. Induction on the stages justifies this single recursive interpreter. A fixed program prints the chosen word on success. Prefixing its index and applying one $g_I$ is a continuous reduction. This also reduces to the union of the word tests.

For the strictness implicit in completeness, the very same interpreter on pairs $(d,x)$ defines a universal $\Sigma^0_{\lambda_a}$ set. Malformed instructions can be ignored, allowing only descending stage calls and decreasing finite ranks. The transcript argument still bounds its class. If this set were also $\Pi^0_{\lambda_a}$, the complement of its diagonal would be one of its sections, a contradiction.

## 4. Why the word weights are exact

Let $P_w$ be the resulting subprobabilities and $M_w$ the weights of $V^{J_a}$. Each halting prefix $p$ contributes the entire cylinder $[00p]$, of $\nu$-mass at least $c\,2^{-|p|-2}$. Its actual mass is uniformly $J_a$-computable by the finite-rank argument. Choose a dyadic $d=2^{-k}<c/4$. Subtract $d\,2^{-|p|}$ **on that cylinder**. Summing these nonnegative computable remainders as programs halt, and adding the third branch by Section 2, shows that

$$
P_w-dM_w
$$

is uniformly left computably enumerable in $J_a$. Pointwise domination alone would not justify this subtraction.

Reserve one prefix of weight $d$ for $V$. There is room for all the remainders outside it. Indeed the unused $01$ branch has mass at least $c/4>d$. Enumerate dyadic increments of the remainders and allocate disjoint prefixes by IV, Lemma 3.1. The resulting machine is universal and has exactly the claimed weights. The same proof works after conditioning. IV, Corollary 4.10 and Lemma 3.3 give the assertions about individual words and the union. A complementary effective description on launches would give the opposite one-sided enumeration and hence computability in $J_a$, contradicting randomness.

In particular, at every later stage the earlier probabilities are computable in the new base oracle. Choosing one such probability at each of finitely many distinct stages gives joint Martin-Löf randomness relative to the earliest base, by the successive relative-randomness argument of IV, Lemmas 3.4 and 15.4.
