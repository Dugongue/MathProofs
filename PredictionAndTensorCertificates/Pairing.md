# Bounded prediction excess on a complete language

Fix an integer $d\ge1$ and write $s=n^d$. There is a language $A$ in deterministic $O(s)$ space, PSPACE-complete under two parallel queries combined by parity, with the following properties.

1. Every fixed deterministic uniform predictor using $o(s)$ space has **bounded absolute excess** on every length. That is, the number of correct answers minus the number of wrong answers has absolute value at most a constant depending on the predictor. It can abstain on any set, even by divergence.
2. Every such predictor answering infinitely often makes infinitely many mistakes, even if it answers on only one input at each of a sparse sequence of lengths.
3. For a predictor of code length $a$ and any advice of length $b$, set $p=a+b+4$. Under the fixed interpreter cap below, if $a+b\le\lfloor s/n\rfloor$, the absolute excess on $m$ answered inputs is at most $16\sqrt{pm}$. This holds simultaneously for every eligible advice string at every sufficiently large length.

The first two conclusions also hold with the fixed joint evaluators of [the structural theorem](Joint.md) installed as uniform tests, subject to their stated caps. The same $A$ retains the complete paired oracle and one-query gap of [the finite injury construction](../JointStructuralCosts/EveryInput.md), including its threshold $q(n)=2^{d\lfloor\log_2 n\rfloor}$. The bounded excess assertion concerns predictors **without** oracle access. We only assert the sound-domain conclusion for the query reductions.

## 1. Pairing before the priority action

Use the construction in [EveryInput](../JointStructuralCosts/EveryInput.md), including the convention that $A(0z)\oplus A(1z)=U(z)$ for linear-space complete source $U$ (complete for PSPACE with polynomial padding). Work in signs $(-1)^{\mathrm{bit}}$. Write $u(z)$ for the prescribed product. With orientation $\eta_z$ the two signs are $\eta_z,u(z)\eta_z$.

List uniform predictors by binary description. Use a fixed interpreter with $s$ binary work bits and a configuration timeout, returning zero for abstention and $\pm1$ for predictions. Every fixed $o(s)$ program is represented eventually, by simulating a fixed binary tape model with bounded read-only heads. A finite collection of extra evaluators at prescribed constant multiples of $s$ may be built in before the construction. For the first $n$ predictors, with rows $v_i$, give a tail $z$ key
$$
 \left(v_i(0z)+u(z)v_i(1z)\right)_{1\le i\le n}.
$$
Sort lexicographically, breaking ties by the tail. Pair consecutive tails, starting with the first. For $n\ge2$ the count is even. Give the two members opposite orientations. Each coordinate $i$ is constant on at most $5^i$ consecutive intervals, since each prefix has five choices per position. Only pairs crossing a boundary contribute to its excess. Each contributes at most four, so the absolute excess is at most $4\cdot5^i$ for $n\ge i$. This estimate holds for **every** choice of pair signs. The finitely many other lengths can be absorbed in the constant.

Keys and lexicographic ranks need no stored table. Count smaller tails by enumeration and compare coordinates one at a time. Rank, partner search and counters fit in $O(s)$ space. All probes used for sorting are ordinary computations without access to $A$ or its paired oracle.

## 2. Freedom left for statistical tests

For each length choose the remaining pair signs from a small-bias distribution. For clarity, over a binary extension of degree $24s$ enumerate seeds $\alpha,\beta$ and take sign $(-1)^{\langle\beta,\alpha^j\rangle}$ at pair number $j$ starting at zero, using the binary coordinate dot product and $\alpha^0=1$. Every nonempty product on distinct positions has expectation at most $2^{-20s}$ in absolute value by the polynomial root bound and averaging over $\beta$. This is the [Alon–Goldreich–Håstad–Peralta construction](https://johanhastad.se/almostindep.pdf). An irreducible modulus can be found by enumeration and trial division in linear space in the degree.

Fix a capped predictor and advice as in assertion 3. Its excess is a linear form $Z$ in pair signs with coefficient norms $\|w\|_1\le m$ and $\|w\|_2^2\le4m$, since four predictions are combined per pair. For independent signs only even multiplicities contribute to the $2p$ moment. Enumerating pairings gives at most $(2p)^p\|w\|_2^{2p}$. For our seed add at most $2^{-20s}m^{2p}$ by expanding the power. Hence for $m>0$,
$$
 \Pr[|Z|>16\sqrt{pm}]\le 2^{-5p}+2^{-20s+np}\le 2^{-5p}+2^{-15s}.
$$
For each $p$ there are at most $p2^{p-4}$ description and advice pairs. Summing the bounds gives less than one for large lengths. Enumerate seeds and select the first satisfying these tests, comparing squares with integers. If none works at a small length use any seed. This needs only $O(s)$ space, as every test is scanned separately.

## 3. Combining both guarantees with priority

Replace the default source signs in each dyadic band of [EveryInput, §§3–5](../JointStructuralCosts/EveryInput.md) by the signs just constructed. If a priority action needs the opposite sign at its selected word, flip the orientation of its **entire pair of tails**. At most four predictions change sign and the interval argument remains exact. To respect the numerical bound in assertion 3, initially screen at $12\sqrt{pm}$ instead. The first probability term becomes $(1/18)^p$, still summable with total failure below one. The increase of at most eight fits in $4\sqrt{pm}$ for $m\ge1$.

No pending transcript ever prescribes a whole query group in the current band. Every group still has a free tag to enforce its newly chosen parity. Thus neither the choice of the winning transcript nor the injury argument changes. Retain its selected word and prediction as before, recomputing the pair when replaying the band. The extra workspace is $O(s)$ since defaults depend only on the length and capped nonoracle tests. This proves all three assertions. In particular even a test that answers infinitely often with bounded counts per length is covered by the priority argument.

## 4. A sufficient condition with no accuracy rate

For integers $k\ge2$ let $\xi(k)$ be the infimum of rational $a\ge1$ for which every deterministic time $O(n^k)$ language has a uniform deterministic $O(n^a)$-space partial predictor satisfying **either** of the following.

* It answers infinitely often and makes only finitely many errors.
* Its absolute excess is unbounded over lengths.

The prediction domain, signs of the excess and successful lengths need no further regularity. If unary bounded-space universal acceptance runs in time $O(n^c)$ for some rational $c\ge1$, then
$$
 \xi(k)\ge \lfloor k/c\rfloor
$$
for all large $k$. Indeed take $d=\lfloor k/c\rfloor$. The language just constructed runs in time $O(n^{dc})$ under this hypothesis by supplying the fixed program and unary cap with constant slack. Neither alternative is possible at any $a<d$. Thus $\liminf \xi(k)/k=0$ **suffices** for P different from PSPACE. We have no proof that the limit inferior vanishes. Unlike a positive correlation requirement, the second option even permits an excess tending to infinity arbitrarily slowly, with no control on its ratio to the square root of the sample size.

## 5. Why the constant depends on the predictor

Take $M=2^t$ and the first $M$ inputs at each length at least $t$. For each of the $M$ Walsh rows use a fixed program that predicts that row there and abstains elsewhere. Orthogonality gives sum of squared excesses $M^2$. Some fixed row has excess at least $\sqrt M$ in absolute value infinitely often. This excludes a program-independent constant even for logarithmic space. With an unbounded computable advice length up to $n$, the advice itself can select a maximizing row on $2^b$ inputs, so the uniform bounded-excess statement cannot hold unchanged with growing advice.
