# Random probabilities of rational-chain equivalence in every finite Galois window

## Statement

Write $G=\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$. Give $G^r$ normalized product Haar measure. For $\sigma=(\sigma_1,\ldots,\sigma_r)$ let $F_\sigma$ be the common fixed field. A finite Galois observation is a nonempty clopen $C\subseteq G^r$, equivalently a nonempty set of allowed restrictions of the tuple to a finite Galois extension.

**Theorem (using Barez's field criterion).** There is one smooth geometrically integral projective complete intersection $X/\mathbb Q$ of dimension nine and one pair $P,Q\in X(\mathbb Q)$ with the following property. For every $r\ge2$ put

$$
E_r=\{\sigma:P\sim_{R,F_\sigma} Q\}.
$$

Here $R$-equivalence means joining by a finite chain of images of projective lines over the indicated field, with rational junctions. For every finite Galois observation $C$, exactly one alternative holds.

1. $C\subset E_r$ (allowing equality).
2. The conditional probability $\Pr(E_r\mid C)$ lies strictly between zero and one and is a left-computably-enumerable Martin-Löf random real.

The second alternative holds for the whole space for **every** $r\ge2$. Thus $E_r$ is open dense, yet has a positive-measure nowhere dense complement. The points have equal classes in the integral Chow group of zero-cycles and lie on a smooth conic together at every completion of $\mathbb Q$. The conclusions about probabilities hold also when we discard all fixed fields that are not pseudo-algebraically closed.

A left-computably-enumerable real is the limit of a computable increasing sequence of rationals. We use the equivalent prefix-complexity characterization of Martin-Löf randomness, namely that the first $n$ binary digits have prefix-free complexity at least $n-O(1)$. The constant can depend on $r,C$.

The construction has two steps. The first is an unconditional statement in probability and computability. The second uses the full field criterion of the cited preprint as an external mathematical input. No verification of that preprint is claimed here.

## One increasing event for all biases

Fix an optimal universal prefix-free machine $U$ and let $\Omega$ be the sum of $2^{-|w|}$ over halting programs. Write $\Omega_s$ for increasing rational partial sums from a computable enumeration. Kraft's inequality gives $0<\Omega\le1$. Computability of $\Omega$ would decide halting by waiting for a tail smaller than the weight of the program being tested. Thus $\Omega$ is irrational.

Use countably many disjoint blocks of Boolean coordinates indexed by $j\ge1$. Assign to block $j$ a computable label $b_j\in\{2,3,\ldots\}$ with each label occurring infinitely often, for instance two plus the exponent of two in $j$. Give block number $j$ a total of $j+1$ guard coordinates and an infinite sequence of data coordinates. Make this partition effective. All coordinates have the same independent probability $p$ of being one.

For a rational $0<q<1$, parametrize a data sequence by subdividing $[0,1]$ repeatedly, placing digit one on the left fraction $q$ of each interval and zero on the right. Closed intervals may share endpoints. Their lengths decrease geometrically, so a sequence $x$ specifies a unique point $T_q(x)$. Changing a zero to a one can only decrease this point. Under independent probability $q$ of digit one the law of $T_q$ is uniform, since every finite cylinder has probability its interval length and the mesh tends to zero.

Set $q_j=2^{-b_j}$. Block $j$ succeeds when all guards equal one and $T_{q_j}(x)<\Omega$. Let $A$ be success of at least one block. It is a computably enumerable union of conditions requiring **only finitely many ones**. Indeed, test a data prefix by comparing its rational right endpoint with $\Omega_s$. If it is strictly smaller, require only the ones of the prefix and the guards. Allowing additional ones preserves success. Conversely strict inequality eventually admits such a prefix and stage.

**Lemma.** Under each bias $p=2^{-r}$, $r\ge2$, conditional on any finite pattern of prescribed bits, the event $A$ is either forced everywhere or has a left-computably-enumerable random probability in $(0,1)$. Without prescriptions the latter holds.

**Proof.** A fresh block with $q_j=p$ succeeds with probability $p^{j+1}\Omega>0$. The sum of all guard probabilities is

$$
\sum_{j\ge1}p^{j+1}=p^2/(1-p)<1.
$$

Hence all untouched blocks can fail together with positive probability. If there is a failure configuration compatible with the prescriptions, the least favorable completion, with every free bit zero, also fails. In each of the finitely many touched blocks, either a guard is zero or the data point is at least $\Omega$. In the latter case it is rational because the completion has an eventually zero data sequence. Hence it is strictly greater than $\Omega$, and a finite prefix already ensures failure. This proves positivity of the conditional failure probability. With no prescriptions the all-zero completion works.

More generally, consider a finite rational mixture of these conditional laws, possibly also with a component on which success is certain. Suppose at least one positive-weight component has a failure configuration. Pick a block $j$ with $q_j=p$ untouched in all components. The mixture success probability $a$ satisfies

$$
a=h+(1-h)p^{j+1}\Omega,
$$

where $h<1$ is the probability of success away from block $j$, counting the certain components. The same positive-failure argument works after removing a block. Because the event away from the block is effectively open, $h$ has computable rational lower approximants $h_s$ from finite unions of cylinders. Put $a_s=h_s+(1-h_s)p^{j+1}\Omega_s$. These increase to $a$, and

$$
a-a_s\ge (1-h)p^{j+1}(\Omega-\Omega_s).
$$

Fix an integer $c$ with $2^{-c}<(1-h)p^{j+1}$. Were $a$ computable, these estimates would compute $\Omega$ with $c$ hardwired. Thus $a$ is irrational. Given its first $n>c$ bits, wait until $a_s$ exceeds the binary truncation. The remaining weight of $U$ is less than $2^{-(n-c)}$. We now know all halting programs of length at most $n-c$. Output the lexicographically first string of length $n-c+1$ missing among their outputs. Its complexity exceeds $n-c$, while the transformation costs only constant program overhead. This proves the claimed randomness, including for the stated mixtures. $\square$

## Passage to fields

We use [Sayed Barez, *R-Equivalence and the Turing Jump on a Fixed Ninefold*, Theorem 2, p. 2](https://hexagonmath.org/pdf/2612.06928v1#page=2). The field-sensitive criterion there extends a line of research on marked rational points including [D. Ganz, *Undecidable connectivity by rational curves on a fixed smooth projective variety*](https://hexagonmath.org/2612.00539v1). In the exact form required here, Barez gives the above geometry and a sequence $d_i$ whose square classes together with $13,17$ are independent over $\mathbb F_2$. For each computably enumerable family $W$ of finite sets of indices there is a marked pair with the stated Chow and local properties such that over every characteristic-zero field $F$,

$$
P\sim_{R,F} Q
\iff
\{13,17,221\}\cap F^{\times 2}\ne\varnothing
\quad\text{or}\quad
\exists B\in W\ \forall i\in B\quad d_i\in F^{\times 2}.
$$

Take $W$ from the finite positive conditions for $A$. For each listed square class the signs of the tuple acting on its square root form a vector in $\mathbb F_2^r$. These vectors for $13,17,d_0,d_1,\ldots$ are independent uniform vectors by elementary multiquadratic Galois theory applied to every finite sublist. A square root is in the fixed field exactly at the zero vector. Thus the $d_i$ indicators have bias $2^{-r}$. The exceptional alternative fails precisely when the vectors for $13$ and $17$ are distinct and nonzero, of probability $(1-2^{-r})(1-2^{1-r})$. This explains both the unconditioned claim and the exclusion of $r=1$.

For conditioning, let $L$ be the union of the finite multiquadratic extensions generated by the listed roots. Suppose $C$ is specified on a finite Galois field $K$. The intersection $K\cap L$ lies in some finite initial multiquadratic field $L_N$ containing the roots of $13,17$. Refine $C$ by complete prescriptions on $KL_N$. The remaining root signs are still independent uniform vectors. Indeed $KL_N\cap L=L_N$ by the Galois correspondence, since the image of $\operatorname{Gal}(\overline{\mathbb Q}/K)$ on $L$ has fixed field $K\cap L$. Every finite extension of the remaining sign prescriptions is therefore possible, with equal Haar weights. Each refined cell forces the exceptional alternative or prescribes just finitely many indicators. The mixture lemma gives the full dichotomy. Openness follows from the finite positive conditions and density from positive conditional probability on every nonempty clopen.

Finally, almost every such tuple has pseudo-algebraically closed fixed field by the random fixed-field theorem, for example the stronger result of [M. Jarden and A. Razon, *Pseudo algebraically closed fields over rings*, Israel J. Math. 86 (1994)](https://www.tau.ac.il/~jarden/Articles/paper60.pdf). Removing its null exception preserves all the conditional probabilities. $\square$

## A quantitative obstruction to finite observations

For any nonforcing $C$, no computable sequence of finite Galois tests with effectively specified finite quotient and accepted elements approximates $E_r$ in conditional measure with a computable error bound tending effectively to zero. Indeed the conditional probability of each test is rational and computable by counting on the joint finite quotient. An effective error bound in symmetric difference would therefore compute the conditional probability above. This still holds for finite tests that need not be monotone or certify genuine chains.
