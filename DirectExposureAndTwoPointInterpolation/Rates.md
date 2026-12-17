# The cost of one more bit in host order and rank dimension

Take the domain of an optimal universal prefix-free machine in [The cost of approaching a sharp constant on three graphs](../GraphProfilesAndArithmeticGaps/Cost.md). Write its halting probability as $\Omega$ and implement its domain by the two-stack machine there. Let
$$
R(n)=\sum_{w\text{ accepted},\ |w|+T(w)>n}2^{-|w|}.
$$
This is the unobserved halting mass after a finite simulation.

Use the three fixed connected simple graphs of equal order and size and the fixed integral rank forms $P,D_*$ of that construction. For each positive integer $n$ define two maxima, adjoining zero in each case.

* $H(n)$ is the best value of $\log(t_0/t_1)/\log(t_2/t_0)$ over simple hosts of order at most $n$ with $t_2>t_0>0$.
* $L_F(n)$ is the best value of $P/D_*$ on rank vectors of subspaces of $F^n$ with $D_*>0$, where $F$ is any field.

These are ordinary vertex count and ordinary ambient dimension. Neither is divided by a defect or entropy.

**Theorem.** For any computable nondecreasing unbounded positive integer functions $f,g$,
$$
\Omega-H(f(n))\ \sim\ R(n)\ \sim\ \Omega-L_F(g(n)).
$$
Each equivalence means that the ratio tends to **one**. The second is uniform over all fields, even when the field changes with $n$. In particular a computable increase from $n$ vertices to a tower of exponentials of height $n$ removes only a vanishing fraction of the remaining error.

For any two choices $A,B$ of host or rank optimization, let $m_A(j)$ be the least positive budget giving error at most $2^{-j}$. For **every** total computable function $h$ from positive integers to positive integers,
$$
m_A(j+1)>h(m_B(j))
$$
for all sufficiently large $j$, uniformly in both fields if present. Thus even with the previous minimum host order as input, no computable function eventually affords the next bit of rank accuracy. The converse holds as well.

## A convergence fact

We use George Barmpalias and Andrew Lewis-Pye, [*Differences of halting probabilities*, Theorem 1.7](https://eprints.lse.ac.uk/81819/1/Lewis-Pye_Differences%20of%20halting%20probabilities_2017.pdf). For two Martin-Löf random left-c.e. reals and computable monotone rational approximations from below, the ratio of the remaining errors tends to a finite positive number independent of the approximations. In particular the number is one for two approximations to the same real, by comparing an approximation with itself. We use also the classical randomness of $\Omega$ recalled there.

The same conclusion holds with computable monotone sequences of uniformly computable real values. Round each value from below to within $2^{-n}$ and take running maxima. For a random limit $x$, the error of the original sequence is eventually larger than $2^{-n/2}$. Otherwise computable rational intervals of length at most $6\cdot 2^{-n/2}$ around approximations to its terms would catch $x$ infinitely often. Their tails have computably vanishing total length and give a Martin-Löf test. The rounding error is negligible. This argument works after any of the indicated changes of budget.

## Two computable envelopes for every field

The graph optimum is uniformly computable as a real. Enumerate the finite hosts, test eligibility by comparing rational densities, and take a finite maximum of computable logarithmic ratios. On eligible hosts the comparison in the graph construction guarantees $t_1>0$. The supremum is $\Omega$ by the universal inequality and the finite models there. In particular no finite host attains it.

For ranks, no decision procedure for the given field is required. For a lower envelope use the finite models in the shared-return construction of Ruiyang Chen, [*Universal linear images of entropy and rank cones*, Theorem 12 and Lemma 2](https://arxiv.org/pdf/2612.24922). At stage $s$ simulate the words with $|w|+T(w)\le s$. When the resulting set is nonempty, build its finite model as in [the linear estimate](../GraphProfilesAndArithmeticGaps/Cost.md), using $4^s$ as common multiplicity. Compute its ambient dimension from the six frames. It has ratio $\Omega-R(s)$, a computable dyadic sum, over every field. The basis assignments, projection readouts and additive masks work in every characteristic. At budget $n$, take the best of the models for $s\le n$ of dimension at most $n$, again including zero. This gives a computable monotone lower bound $l(n)$ tending to $\Omega$.

For the upper envelope $u(n)$ maximize over **all fields together**. There are finitely many candidate integer rank tables at dimension $n$. Represent each subspace by the columns of an $n$ by $n$ matrix. Each prescribed concatenated rank is given by vanishing minors and a finite disjunction of nonvanishing minors. Split the disjunctions and invert each required nonzero quantity with a new variable. Such integer polynomial equations have a solution in some field exactly when their ideal in the integer polynomial ring is proper. Indeed any maximal ideal containing it gives a residue field solution. This is decidable by searching in parallel for an identity expressing one in the ideal and for solutions over finite fields. For the latter search, every field finitely generated as a ring over the integers is finite. In positive characteristic use Zariski's lemma. In characteristic zero the same lemma over the rationals gives a number field, and the finitely many generators are integral over $\mathbb Z[1/d]$ for a common positive integer $d$. A field integral over a domain forces that domain to be a field, a contradiction.

Thus $u(n)$ is computable and the sharp universal upper inequality gives
$$
l(n)\le L_F(n)\le u(n)\le\Omega.
$$
Both envelopes converge to $\Omega$. The quantity $\Omega-R(n)$ is itself a monotone computable rational approximation to $\Omega$. Applying the convergence fact to this sequence and each envelope and the graph optimum proves the theorem by squeezing. Noncomputability of $\Omega$ excludes equality at every finite budget, uniformly by the upper envelope.

## Inverting the error curves

Replace $h$ by its running maximum plus the identity, denoted $h_+$. The theorem implies
$$
\frac{\Omega-A(h_+(n))}{\Omega-B(n-1)}\longrightarrow 1
$$
uniformly for $n\ge2$ tending to infinity. Put $n=m_B(j)$. These integers tend to infinity uniformly by the strict finite-budget upper bounds. The denominator exceeds $2^{-j}$ by minimality. Eventually the numerator exceeds half the denominator. Thus even budget $h_+(n)$ fails to achieve error $2^{-j-1}$. This argument needs no decision procedure for the minima.

## A comparison with every computably approximable optimum from below

Let $b_n$ be any computable nondecreasing rational sequence with finite limit $b$. Then
$$
\lim_{n\to\infty}\frac{b-b_n}{\Omega-H(n)}
$$
exists and is finite. It is positive exactly when $b$ is Martin-Löf random. The same classification holds with any of the rank curves in the denominator and independent computable nondecreasing unbounded changes of budget.

Here are details for the nonrandom case. Adding a left-c.e. real to a positive rational multiple of $\Omega$ gives a random real. One way to see the standard closure fact is to translate and rescale the sum by rational constants so that the coefficient of $\Omega$ is $2^{-k}$ for some $k\ge1$ and the remaining left-c.e. summand lies strictly between zero and $1-2^{-k}$. Reserve the rightmost length-$k$ prefix cylinder for universal simulation. Enumerate the remaining mass in the unused part of the binary interval by decomposing successive disjoint dyadic increments into prefix cylinders. The resulting machine is universal, and rational affine changes with nonzero slope preserve randomness by pulling back interval tests.

Apply the convergence fact to $\Omega+b$ and $\Omega$, approximated by $(\Omega-R(n))+b_n$ and $\Omega-R(n)$. Subtracting one gives a finite nonnegative limit for $(b-b_n)/R(n)$. If this limit were positive, choose a positive rational $q$ below it. Then $b_n-q(\Omega-R(n))$ eventually lies below its limit $b-q\Omega$. Running maxima after a sufficiently late fixed starting point show that $b-q\Omega$ is left-c.e. The closure fact makes $b$ random. Conversely randomness gives strict positivity directly by the convergence theorem. The host and rank comparisons now follow from the first equivalence.

These deductions concern a fixed choice of the compiler with a universal prefix-free domain. They do not require a randomness hypothesis for other graph triples or an effective bound on the stage at which the asymptotics apply.
