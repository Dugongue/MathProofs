# How large can the extension-degree answer be?

Over any fixed finite field consider forms geometrically equivalent to the diagonal tensor $D_n=\sum_i e_i^{\otimes3}$. For a pair let its minimal degrees be the extension degrees admitting ordinary equivalence that are minimal under divisibility.

**Theorem.** Every nonempty finite divisibility antichain occurs in some dimension. The maximum number of minimal degrees at side $n$ is
$$
\exp\!\left(\Theta((n/\log^2 n)^{1/3})\right).
$$
In particular even the compressed convention of listing only minimal degrees can require superpolynomial output. This gives no lower bound on decision.

## Permutations and thresholds

The rank-one lines in the diagonal slice space are precisely the coordinate matrices. Preservation forces common permutations and diagonal scalings with product one at each coordinate. Consequently the geometric component group is $S_n$ of order $n!$, also after projection to one mode. Frobenius on the labels of any descended tensor gives a permutation $\sigma$, and every permutation occurs by twisting all three bases simultaneously (vector-space descent). For a pair, Frobenius on transporter components acts as $\pi\mapsto\tau\pi\sigma^{-1}$ in compatible conventions. By Lang's theorem for the connected torus, equivalence over degree $k$ holds exactly when $\sigma^k,\tau^k$ are conjugate.

Write $C_d$ for one cycle of length $d$, using formal differences of permutation sets, addition by disjoint union and multiplication by Cartesian product. For a threshold $p^a\mid k$ use
$$
pC_{p^{a-1}}-C_{p^a}.
$$
It vanishes after powering by $k$ if the threshold is met. Its fixed-point difference at power $l$ is $p^a$ when $v_p(l)=a-1$ and zero otherwise. For a disjunction of thresholds on distinct primes multiply their differences. For a conjunction of these clauses add the products, assigning positive and negative cycles to the two permutations. Total sizes agree. If one clause fails at $k$, choose a multiple $l$ of $k$ attaining its specified valuations $a-1$. The fixed-point difference is then positive because all other contributions are nonnegative. This precludes conjugacy at $k$. Conversely if all clauses hold every product vanishes after powering. Any nonempty finite antichain defines a disjunction of conjunctions of prime-power thresholds. Distribute into conjunctive form and keep only the weakest threshold on each repeated prime in a clause. The unrestricted case uses identical permutations.

For a lower bound take $r$ disjoint pairs $(p_i,q_i)$ of the first $2r$ primes, requiring $p_i\mid k$ or $q_i\mid k$. Each pair costs $2p_iq_i$ letters per permutation and gives two independent minimal choices. By the prime number theorem $O(r^3\log^2 r)$ letters suffice for $2^r$ degrees. Pad both sides with fixed points as needed.

## Upper bound

Let $M$ be the least common multiple of the permutation orders. Minimal degrees divide $M$ since replacing a degree by its gcd with $M$ preserves all powered cycle counts. Write $w_d=d(c_d(\sigma)-c_d(\tau))$ for the signed difference of letters on cycles of length $d$. Powering by $k$ moves this mass to length $d/\gcd(d,k)$, adding masses with common destination. Conjugacy means all final masses vanish.

Set $R=(n\log n)^{1/3}$. Mark all primes at most $R$ and every larger prime occurring in a cycle length with two or more distinct larger primes. There are $O(n/R^2)$ marked large primes since each length containing $t\ge2$ such primes costs at least $R^t\ge tR^2/2$ for large $n$, against $2n$ letters.

Fix valuations on marked primes and move masses by this marked part alone. Remaining lengths are supported on marked primes or are $up^j$ with $u$ marked-supported and $p$ one unmarked prime. For fixed $u,p$, exponent $r=v_p(k)$ moves $j>r$ injectively to $j-r>0$, inaccessible from any other row. Hence $r$ must be at least the largest $j$ carrying nonzero mass in any row for $p$, taking zero if none. Once that threshold is met, the mass delivered to each $u$ is independent of further increases. Each marked assignment thus admits at most one minimal completion.

The logarithm of the number of marked assignments is $O(R/\log R+n/R^2)$. Primes above $\sqrt R$ have bounded valuation options since every occurring prime power is at most $n$. Smaller primes contribute $O(\sqrt R\log\log n)$, and the prime number theorem bounds the rest. Substitution proves the upper bound.

The same lower-bound families also occur on absolutely indecomposable tensors with finite special-linear stabilizer, by using the single-color $S_n$ construction of *Exact genera and common fields of equivalence for consecutive tensor dimensions* for $n\ge6$. Its ordinary kernel is a split two-dimensional torus and its special stabilizer is exactly the permutation group, with rational simultaneous representatives. The same twists and Frobenius criterion apply in both groups, at maximum side $2n+11$.
