# The minimum factor count for intersective polynomials with group $S_{15q}$

**Written theorem for specialist review.** For every prime $q>2{,}000{,}000$,
$$
r(S_{15q})=\gamma(S_{15q})=4q+2.
$$
Here $r$ is the fewest irreducible factors of a monic integral polynomial with no rational root that has a root in every $\mathbb Q_p$ and whose splitting field has the indicated Galois group. The integer $15q$ is the permutation degree of the symmetric group. The invariant $\gamma$ is the minimum number of conjugacy classes of proper subgroups whose union covers the group. The numerical threshold is chosen for a short uniform count.

Bubboloni, Praeger and Spiga proved the covering formula when $q\equiv2\bmod15$ and $q\not\equiv12\bmod13$. The argument below retains their first forced subgroups and replaces their subsequent fixed partitions by two families depending on one integer. This removes both congruence restrictions for sufficiently large primes. For example, every prime $q\equiv1\bmod15$ above the cutoff is outside their stated theorem, and Dirichlet's theorem provides infinitely many. Bubboloni and Sonn's odd-degree equality transfers the resulting minimum to polynomials, including the condition at ramified places. The formula itself was already predicted. The contribution claimed here is its wider range. [Bubboloni–Praeger–Spiga, Theorem 1.1(a) and §5](https://arxiv.org/pdf/1310.2911) · [Bubboloni–Sonn, Proposition 5.1](https://arxiv.org/pdf/1507.08593)

## The forced components

Set $n=15q$. Use maximal proper subgroups throughout. Write $P_x=S_x\times S_{n-x}$, represented by $1\le x<n/2$, and $W_b=S_b\wr S_{n/b}$ for the stabilizer of a system of blocks of size $b$. A permutation lies in a conjugate of $P_x$ precisely when some union of its cycles has size $x$. Indices $x$ and $n-x$ give the same class.

The published canonical cover uses $P_x$ for $\gcd(x,15)=1$ together with $W_3,W_5$. It has size $4q+2$. Briefly, if every cycle length is divisible by 3 or every length is divisible by 5, one of the two wreath products applies. Otherwise take a single cycle length coprime to 15, or sum a length divisible only by 3 with a length divisible only by 5. These give a proper invariant subset of size coprime to 15, passing to its complement if needed. [Bubboloni–Praeger–Spiga, Proposition 3.1](https://arxiv.org/pdf/1310.2911)

Suppose for contradiction that a cover has at most $4q+1$ components. All the $P_x$ with $\gcd(x,n)=1$ are forced. Indeed a permutation with two cycles of lengths $x,n-x$ then belongs only to this intransitive class. For degree $15q$, primitive proper groups cannot cover these two-cycle types (or the other two-cycle types below), by Lemma 5.1 of Bubboloni–Praeger–Spiga. For the imprimitive case the two cycles either traverse one orbit of blocks together, with its length $n/b>1$ dividing both cycles, or traverse separate orbits, with $b>1$ dividing both cycle lengths. There are $\varphi(n)/2=4(q-1)$ forced $P_x$.

For $g=3,5,q$, the number of indices with $\gcd(x,n)=g$ is respectively $2(q-1),q-1,4$. The two-cycle type for any such $x$ can otherwise only be covered by $P_x$, $W_g$, or $W_{n/g}$, by the same block test and primality of $g$. Thus at least one of $W_g,W_{n/g}$ is forced for each of $g=3,5$, as there are too few places for all the distinct $P_x$. If both options for $g=q$ were absent, four additional $P_x$ would be necessary, reaching $4q+2$. Fix one of the two wreath products for each of the three primes. Beyond these three and the $4(q-1)$ forced intransitives the cover has **at most two more components**. Call them the remaining components. [Bubboloni–Praeger–Spiga, Lemma 5.1 and the opening of the proof of Theorem 1.1(a)](https://arxiv.org/pdf/1310.2911)

## Two four-cycle families

Take $(k,l)=(1,4)$ or $(2,8)$. Use a permutation with the following four cycle lengths, in the indicated order:
$$
A=a,\qquad B=kq-a,\qquad C=(15-k-l)q+a,\qquad D=lq-a .
$$
Choose $q/4<a<q/2$, with $a$ odd, $55\mid a$ and $a\equiv kq\bmod3$. The Chinese remainder theorem gives one residue class modulo 330. Then $5\mid A,C$ and $3\mid B,D$. Each pair using one member of $\{A,C\}$ and one member of $\{B,D\}$ has sum divisible by $q$. Consequently every nonempty proper subset sum shares a prime divisor with $n$, since triples are complements of singletons. The common gcd of all four cycle lengths is one: it divides $a$ and $kq$, with $a$ odd, $0<a<q$ and $k=1$ or $2$.

Avoid the finitely many $a$ for which two different cycle lengths have ratio $u/v$ for some $1\le u,v\le15$. Each equation excludes at most one $a$ because distinct lengths are nonproportional affine functions of $a$ at fixed $q$ (within each slope the intercepts differ, and opposite slopes have positive sum). At most $6\cdot15^2$ values are lost. This also ensures all four lengths are distinct.

**No proper transitive component covers this type.** The permutation is odd. The factor 11 divides $A$ and is coprime to $B,C,D$, since $q>11$ and the coefficients $k,l,15-k-l$ are all nonzero modulo 11. Raising the permutation to $\operatorname{lcm}(B,C,D)$ therefore fixes every point outside the $A$-cycle and acts nontrivially on that cycle. It fixes at least $15q-a>9q$ points. In degree $15q$ a primitive group not containing $A_n$ has fewer than $9q$ fixed points on each nonidentity element, by the fixed-point bound of Bubboloni–Praeger–Spiga, Lemma 5.2. Thus neither a proper primitive group nor $A_n$ can cover the original type. [Fixed-point bound, §5](https://arxiv.org/pdf/1310.2911)

For imprimitive groups use the following exact block test. In each orbit of blocks under the permutation, let $d$ be the number of blocks traversed. Every cycle assigned to that orbit has length a multiple of $d$, and their sum is $bd$. If $b\le15$, any two cycles in the same orbit therefore have ratio $u/v$ with $1\le u,v\le15$. Our choice excludes this. Separate orbits would force every cycle length divisible by $b$, also impossible. [Eberhard–Mellon, Lemma 3.1](https://arxiv.org/html/2410.06999v2#S3)

All remaining proper block sizes are $q,3q,5q$. For these, every orbit sum is divisible by $q$. A subset sum has form $ma+jq$ with $-2\le m\le2$. Since $0<2a<q$, divisibility by $q$ forces $m=0$. Thus the only nonempty proper orbit sums come from mixed pairs. One orbit containing all cycles would give a common divisor $n/b>1$ of all lengths. For two orbits the pair totals are either $kq,(15-k)q$ or $lq,(15-l)q$. The two totals have gcd exactly $q$ since $k,l$ are coprime to 15. So $b=q$. In the pairing containing $A,B$ the orbit length is $k$, dividing $A$. For $k=2$ this contradicts odd $A$. For $k=1$ the other orbit length is 14, which cannot divide the odd integer $C=10q+a$. In the pairing containing $A,D$ the orbit length is $l=4$ or $8$, and cannot divide $A$. This exhausts the block sizes.

**Which intransitive components are forced?** The constant proper subset sizes, up to complement, are exactly $q,4q$ for $(k,l)=(1,4)$ and $2q,7q$ for $(2,8)$. Suppose neither constant index for the current family occurs among the two remaining components. For each remaining intransitive $P_x$, forbid all choices of $a$ giving a nonconstant proper subset sum equal to $x$ or $n-x$. Each equation forbids at most one $a$. There are at most $2\cdot 2\cdot14=56$ such exceptions. The number of integers available in the required interval and residue class exceeds $q/1320-1>6\cdot15^2+56$. Choose one avoiding all exceptions. Its type would then be uncovered, a contradiction. Therefore there must be one remaining $P_x$ from $\{P_q,P_{4q}\}$ and one from $\{P_{2q},P_{7q}\}$. The two are distinct and exhaust the budget. This step chooses a witness after the proposed covering family is fixed; it uses no average-case assertion.

## A three-cycle family finishes the lower bound

Let $k\in\{1,4\}$ be the index whose $P_{kq}$ was omitted. Take the lengths
$$
a,\qquad kq,\qquad (15-k)q-a
$$
with $q/4<a<q/2$, $3\mid a$, $a\equiv(15-k)q\bmod5$, $a$ odd, and $a\equiv1\bmod11$. These specify one class modulo 330. The three lengths are divisible respectively by 3, $q$, and 5, and give no coprime invariant subset. Their common gcd is one since $\gcd(a,kq)=1$. Every subset sum except $kq$ and its complement varies with $a$. Choose $a$ so that no moving sum coincides with one of the two available extra indices or its complement, and so that no pair of lengths has a ratio $u/v$ with $1\le u,v\le15$. There are at most $24+3\cdot15^2$ excluded choices and more than $q/1320-1$ candidates. The three lengths are again pairwise nonproportional as affine functions. All the available $P_x$ miss this permutation.

As before, the ratio and gcd tests exclude all block sizes at most 15. For larger block sizes, a single orbit is excluded by the gcd. The unique split into proper orbit sums divisible by $q$ separates the $kq$-cycle from the other two. Their totals have gcd $q$, so $b=q$, and $15-k$ must divide $a$. If $k=1$ this contradicts oddness; if $k=4$ it contradicts $a\equiv1\bmod11$. Thus all imprimitive components miss this permutation too. The counting argument left only intransitive and imprimitive components, so the assumed cover is impossible. This proves the lower bound, hence the exact value of $\gamma$.

## Arithmetic conclusion and checks

For odd $n$, Bubboloni–Sonn, Proposition 5.1, gives $r(S_n)=\gamma(S_n)$. In their argument a minimum cover by maximal subgroups contains $P_2$, which accommodates their ramified decomposition groups. This is why the covering minimum gives a polynomial over the rationals with exactly that many nonlinear irreducible factors and a root over every completion at a finite prime. Conversely, the action on roots of any intersective polynomial gives the normal-cover lower bound by Chebotarev. Applying the odd-degree theorem here proves the assertion for $15q$. [Bubboloni–Sonn](https://arxiv.org/abs/1507.08593)

The group-theoretic argument is informal and uses the cited fixed-point and two-cycle bounds for primitive groups. The companion Lean file treats solely the integer divisibility step about subset sums. The threshold has not been optimized. Independent review and independent priority assessment are pending.
