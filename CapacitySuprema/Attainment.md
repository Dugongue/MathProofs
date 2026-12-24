# Effective attainment of the unrestricted stationary maximum

Let $`H`$ be eight disjoint squares. Label its vertices by five bits $`(z,w,m,r,b)`$. Confusability requires agreement of the first three bits and, when the fourth bits also agree, agreement of the last bits. This is the closed adjacency relation of $`H`$. For a stationary input $`\mu`$ write $`D_H(\mu)`$ for twice its entropy rate minus the largest joint entropy rate of two stationary copies required to be confusable at every time. Use binary logarithms.

**Theorem.** Fix any positive integer-valued computable function $`B`$ with $`B(n)=o(n)`$. From an increasing rational approximation to any real $`\rho\in[0,1]`$, allowing repetitions, one obtains uniformly a computable stationary law $`\mu`$ such that

```math
h(\mu)=4,\qquad D_H(\mu)=3+\rho,\qquad
\log\Theta(H)-D_H(\mu)=1-\rho.
\tag{1}
```

All these laws are finitarily isomorphic to the same shift of independent uniform symbols on sixteen letters. The inverse reads a single site. Simultaneously on every $`S\subseteq\mathbb Z`$ satisfying

```math
|S\cap[a,a+n)|\le B(n)\quad(a\in\mathbb Z,\ n\ge1)
\tag{2}
```

the observed letters are independent and uniform on all 32 vertices. One can include all windows of a prescribed length by increasing $`B`$ by a constant. Thus the same observations occur at actual maximizers and at inputs whose value has halting degree.

A computable law has uniformly computable cylinder probabilities. A finitary map commutes with the shift and each output is determined almost surely by a finite, possibly sample-dependent input window. Our windows can be found by a partial procedure terminating almost surely.

**Corollary.** Even under these promises, deciding whether a given computable source achieves the unrestricted supremum is $`\Pi^0_2`$-complete as a promise problem on indices of computable laws. One uniform family of sources indexed by programs has a maximizer exactly at each program halting on all natural-number inputs.

The graph is vertex-transitive. In each square an opposite pair is independent and two edges cover it. Products of these sets and covers give $`\alpha(H^n)=16^n`$. We also prove directly that the unrestricted stationary maximum is four bits.

## A forest with prescribed probability of a finite component

Take a two-sided string $`z`$ of independent fair bits. We construct a translation-equivariant random forest on the integers. Each site $`j`$ eventually receives a mark or a pointer to one site $`i<j`$. A marked component is finite, contains one mark, and every vertex in it reaches the mark by following pointers. We require

```math
\Pr(0\text{ belongs to a marked component})=\rho.
\tag{3}
```

The decision at a site will be finitary even when membership in a marked component cannot be determined effectively.

Initially each vertex is a live singleton. At every finite stage each live component is finite with its leftmost site as leader. Exactly the live leaders remain undecided. All other components outside the live family are finished and never touched again. The entire finite-stage component of any given site will be computable from $`z`$ by almost surely finite inspection. Every binary event so decided has computable probability. Indeed the cylinders certifying each answer are effectively enumerable and their two unions are disjoint of total measure one. Finite cylinder unions give simultaneous lower and upper approximations.

Clip the supplied approximation at stage $`s\ge1`$ to $`[0,1-2^{-s}]`$, giving increasing rational targets $`q_s`$ tending to $`\rho`$. Suppose the finished mass, the probability site zero is finished, is $`p\le q_s`$ before stage $`s`$. Select whole live components to finish so that the new finished mass satisfies

```math
q_s-2^{-s}<p'\le q_s.
\tag{4}
```

At each live leader $`j`$ read the real with binary digits $`z_j,z_{j+1},\ldots`$. On the event that site zero is live the real of its leader has no atoms, since any specified value has probability zero even after taking a countable union over all possible leaders. Thus selecting components with leader real below a dyadic threshold varies the finished mass densely from $`p`$ to one. These comparisons terminate almost surely and candidate masses are computable. Search simultaneously for a certificate that $`p>q_s-2^{-s}`$, in which case selecting nothing is allowed, or a threshold giving both inequalities strictly in (4). One succeeds by continuity. Mark the selected leaders and freeze their entire components.

Next group the remaining components. The remaining leaders have positive intensity. Otherwise almost surely there would be none anywhere, contradicting positive remaining site mass. Choose a word of length $`s`$ whose occurrence starting at a remaining leader has positive probability. One exists and strict positivity can be recognized by lower approximation. Retain the leaders where this word occurs. They have intensity at most $`2^{-s}`$ and occur unboundedly in both directions almost surely by ergodicity.

Group remaining leaders in order, from one retained leader up to but excluding the next retained leader. Give each nonretained leader a pointer to the immediately preceding remaining leader. Merge each group of components, keeping its first leader undecided. Every new pointer goes left. Scanning to the adjacent retained leaders and inspecting the intervening finite components terminates almost surely. This proves the finite-stage induction.

After stage $`s`$ the probability that a given site is undecided is at most $`2^{-s}`$. Almost surely all sites receive decisions, by countability. Marked components are frozen permanently and any finite path to a mark already occurs at a finite stage. Each unmarked component is infinite since pointers strictly decrease. Equation (4) and continuity from below give (3).

## An invertible observation

Use independent fair streams $`z,w,r,b`$ and the forest of $`z`$. Set

```math
v_j=
\begin{cases}
r_j&\text{if marked},\\
r_j\oplus r_i&\text{if pointing to }i.
\end{cases}
```

Here $`\oplus`$ denotes binary addition. Conditional on $`z`$ the $`v`$ track is independent fair bits. In every nonempty finite sum of distinct rows the greatest participating index contributes its own $`r`$ bit just once. Thus the rows are independent linear forms.

For a finite binary polynomial $`f=\sum_{k=0}^{N-1} f_k X^k`$ specified below, transmit

```math
m_j=v_j\oplus\bigoplus_{k=0}^{N-1} f_k w_{j+k}.
```

The output is $`(z_j,w_j,m_j,r_j,b_j)`$. The visible triple $`(z,w,m)`$ is uniform product and determines $`v`$ on the full sequence. Reading off $`z,w,r,b`$ recovers the source, proving the finitary isomorphism and entropy claim. Computability follows by the finite-cylinder argument above. No test for membership of an infinite component enters the observation.

To obtain (2) we need joint independence of the readings of $`w`$ and its filtered string on $`S`$. Choose $`N`$ large and the coefficients of $`f`$ independently fairly. For any binary polynomial $`g`$ of degree less than $`N`$ with constant coefficient one, the first $`N`$ coefficients of $`gf`$ are uniform by triangular invertibility. Write $`A_N=\sum_{i=0}^{\min(B(N),N)}\binom Ni=2^{o(N)}`$. The probability that some such $`g`$ of weight at most $`B(N)`$ gives a product of weight at most $`B(N)`$ in its first $`N`$ coefficients is at most $`A_N^2 2^{-N}`$. A successful choice exists and can be specified by finite search with guaranteed termination.

If a finite dependence used any filtered reading, translate its earliest filtered index to zero. In the next $`N`$ positions starting there, its filtered contribution is a product of the above form since later readings cannot affect this interval. The unfiltered readings cannot cancel it by (2). Unfiltered readings alone are independent. Conditioning on $`z,r,b`$ fixes $`v`$, so the pair $`w,m`$ on $`S`$ has uniform product law independently of the three conditioning tracks. This proves (2) for the full output.

## Computing the largest joining entropy

In every confusable stationary coupling the visible triples agree. Hence $`z,w,v`$ agree. Along every pointer the difference $`r_j\oplus r'_j`$ is inherited from the parent, and at a mark it vanishes. On all finished components $`r=r'`$ and therefore $`b=b'`$.

The control process $`(z,w,m,r)`$ has entropy rate three. It is a factor of the three fair streams $`z,w,r`$ and contains the uniform triple. The two control processes jointly still have rate three. Bound their joint block entropy by the sum of the two marginal control entropies minus the entropy of the shared visible block. Divide by length and take limits. Adjoining the indicator of finished sites adds no entropy rate since it is a measurable shift factor of the shared $`z`$. Equivalently approximate that indicator in probability by finite windows and record the error flags.

Conditional on these controls and indicators, each finished site permits only one bit of joint data and every other site at most two. Thus joint entropy rate is at most $`3+2-\rho`$.

For equality take identical $`z,w`$ and flip the $`r`$ bits on every infinite component of the second copy. Conditional on $`z`$ this deterministic translation preserves the fair product law and leaves every $`v`$ unchanged. On finished sites copy $`b`$, and on all other sites draw independent fair second data. The rule is measurable and stationary and both marginals are correct. Conditional on the entire controls and indicators the joint data have block entropy averaging $`n(2-\rho)`$, giving equality. This joining need not be computable. Subtracting from eight proves (1).

## Unrestricted bound and complexity of attainment

For any stationary law let $`a_n`$ be the largest entropy of a confusable coupling of its length-$`n`$ marginal with itself, without stationarity constraints. The maximum stationary joint entropy equals $`\inf_n a_n/n`$. Indeed $`a_n`$ is subadditive by restriction. Concatenating independent optimal paired blocks with a uniform origin gives stationary laws of entropy rate $`a_n/n`$. Their marginals converge to the prescribed process on fixed windows since boundaries are seen with vanishing probability. Take a weak limit along a subsequence. It is feasible, and entropy rate is upper semicontinuous as the infimum of continuous normalized block entropies. The reverse bound follows by restriction.

For any input law on $`H`$, share the length-$`n`$ block of clique labels $`(z,w,m,r)`$ identically and sample conditionally independent lifts. This gives a confusable coupling with mutual information at most $`4n`$. By the preceding limit $`D_H\le4`$. Taking $`\rho=1`$ gives equality.

For a computable law each $`a_n`$ is uniformly upper semicomputable. The feasible vectors are specified in a compact probability simplex by computable linear equalities and prescribed zeros. A strict upper bound on the maximum is certified by a finite open cover witnessing either violation of a constraint or entropy strictly below the bound, by effective continuity of finite entropy. Thus under the entropy-four promise $`D_H`$ is uniformly lower semicomputable. Equality with four is expressed by the countable conjunction of the effectively recognizable strict inequalities $`D_H>4-2^{-k}`$.

Given a program, put weight $`2^{-i-1}`$ on input $`i\ge0`$ and let $`\rho`$ be the sum over inputs on which the program halts. Increasing approximations are uniform, and $`\rho=1`$ exactly for total programs. Totality is $`\Pi^0_2`$-complete since for any decidable relation $`R`$ a program on input $`i`$ may search for a witness to $`R(i,j)`$. This proves the corollary. For an individual source of halting degree instead put $`\rho=\frac12\sum_{i\in K}4^{-i}`$ for the halting set $`K`$. Each weight is three times the sum of its successors, so approximations recover membership successively and conversely.

Thus every upper semicomputable gap in $`[0,1]`$ occurs uniformly, including zero. The hardness concerns performance and optimality of a specified input. The ordinary capacity of this graph is 16.
