# Polynomial total weight by testing prime-power elements

**Research draft.** Fix a prime power $q$ and a constant positive integer $c$. Let $G$ be any unknown subgroup of $\mathrm{GL}_n(q)^c$ or $\mathrm{PGL}_n(q)^c$ of order at most $B=q^{n+1}$. Everything below also applies to groups of this size whose prime divisors lie in the prime support of $|\mathrm{GL}_n(q)|$.

**Theorem.** From $q,n$ alone one can enumerate a list of pairs $(P,t)$ of a predicate on group elements and a positive integer $t<B$. The predicates are either "nonidentity" or "nonidentity of order a power of $\ell$" for a specified prime $\ell$. If $G$ is nontrivial, some listed predicate has exactly the paired number of satisfying elements in $G$. With repetitions counted, the list satisfies
$$
                   \sum_{(P,t)}\frac1{\sqrt t}\le\operatorname{poly}_q(n).
                   \tag{1}
$$
The uniform deterministic setup costs $q^{n/2}\operatorname{poly}_q(n)$ bit operations. Subsequent delay and all working space are polynomial in $n$. For explicit matrices or projective matrices the predicates have polynomial cost. The proof for solvable groups avoids the classification of finite simple groups.

This overcomes the lower bound for an unrestricted order list in [the companion note, §5](OrderList.md). The algorithm never tests whether a Sylow subgroup is normal. Instead it tries two kinds of marks, and the group structure guarantees that one trial uses the right count.

## 1. The easy counts

Compute the prime support $\Pi$ of $|\mathrm{GL}_n(q)|$ by trial division of $q^i-1$ for $1\le i\le n$, also including the characteristic. An extra prime when $n=1$ does no harm. Dividing out powers as they occur costs $q^{n/2}\operatorname{poly}_q(n)$ bit operations in total. We have $|\Pi|=O_q(n^2)$ by summing bit lengths.

For every $\ell\in\Pi$ and every $a\ge1$ with $\ell^a\le B$, list the prime-power predicate for $\ell$ with count $\ell^a-1$. There are polynomially many trials. Test the predicate by excluding the identity and powering to the largest power of $\ell$ at most $B$. In the projective case test identity modulo scalars in each factor. If $G$ has a nontrivial normal Sylow subgroup, that subgroup consists of precisely the elements of the corresponding prime-power order together with the identity, by Sylow conjugacy. This takes care of all such groups.

For the remaining argument suppose $G$ has no nontrivial normal Sylow subgroup. We will list candidate orders $m\ge2$ for this case with the predicate "nonidentity" and count $m-1$. Bounding the total weight using $m^{-1/2}$ suffices since $(m-1)^{-1/2}\le\sqrt{2/m}$.

## 2. Where primes occurring only once can come from

Let $R$ be the solvable radical of $G$, $Q=G/R$ and $F$ the Fitting subgroup of $R$. Write
$$
 |R|=A D,\qquad
 A=\prod_{p^a\parallel |R|,\ a\ge2}p^a,
 \qquad D=\prod_{\ell\parallel |R|}\ell.
$$
Thus $D$ is squarefree. For $p^a$ in $A$ put
$$
                      E(p,a)=\prod_{j=1}^a(p^j-1).
$$
We seek a short list of possible prime divisors of $D$.

If a Sylow $\ell$-subgroup of $R$ is normal, uniqueness makes it characteristic in $R$ and normal in $G$. Thus $\ell$ divides $|Q|$, or this would also be a nontrivial normal Sylow subgroup of $G$.

Otherwise $\ell$ cannot divide $|F|$, since $F$ is nilpotent and the single factor of $\ell$ in $|R|$ would yield just such a normal Sylow subgroup. We recall directly why $C_R(F)\subseteq F$. The subgroup $F$ is the product of the largest normal prime-power subgroups of $R$, which commute across primes, so it contains every normal nilpotent subgroup. Put $C=C_R(F)$, giving $C\cap F=Z(F)$. If $C/Z(F)$ is nontrivial, its last nontrivial derived subgroup is abelian and characteristic. The preimage in $C$ is normal in $R$ and nilpotent of class at most two, since $Z(F)$ is central in $C$. This contradicts $C\cap F=Z(F)$. Thus $\ell$ divides the order of the conjugation image in $\operatorname{Aut}(F)$.

The Sylow subgroups of $F$ are characteristic, so $\ell$ divides $|\operatorname{Aut}(P)|$ for one such $p$-group $P$, with $p\ne\ell$. For clarity, the kernel of the action on $P/(P^p[P,P])$ is a $p$-group. Choose an ordered basis of that quotient. All tuples lifting the basis generate $P$, since every maximal subgroup of a finite $p$-group is normal of index $p$ and contains $P^p[P,P]$. The kernel acts freely on the set of lifts, whose size is a power of $p$. Thus $\ell$ divides $|\mathrm{GL}_d(p)|$ for $d\le a=v_p(|R|)$, so divides $E(p,a)$. If $a=1$, then $P$ is itself a normal Sylow subgroup of $R$. In that case $p$ must divide $|Q|$, but it need not occur in $A$. We handle this possibility next.

Let $S$ be the socle of $Q$ and put $s=|S|$, with $s=1$ when $Q=1$. By [the quotient argument in §1 of the companion note](OrderList.md), $S$ is a product of nonabelian simple groups and $|Q|=s v$ where all prime divisors of $v$ are at most $L_s=4\lceil\log_2 s\rceil$. This uses [Kohl's outer automorphism bound](https://stefan-kohl.github.io/preprints/outbound.pdf). In particular $s=1$ forces $v=1$.

Combining the cases, every prime $\ell$ of $D$ belongs to at least one of the following sets.

- Primes at most $L_s$.
- Primes dividing $M(s)=s\prod_{p\mid s,\ p\ {\rm prime}}(p-1)$.
- Primes dividing some $E(p,a)$ with $p^a\parallel A$.

Indeed if $a=1$ above, either $p\le L_s$ and hence $\ell\mid p-1$ is small as well, or $p\mid s$. This includes prime factors of $p-1$ even when $p$ occurs only once in the radical. In particular when $G$ is solvable the third set suffices.

## 3. Weight of the solvable part

For a positive integer $m$ set
$$
              W(m)=\prod_{\ell\mid m,\ \ell\ {\rm prime}}(1+\ell^{-1/2}).
$$
This is the total inverse-square-root weight of squarefree divisors. The choices for $D$ are therefore charged at most
$$
    \left(\prod_{\ell\le L_s,\ \ell\ {\rm prime}}(1+\ell^{-1/2})\right)
         W(M(s))\prod_{p^a\parallel A} W(E(p,a)).
         \tag{2}
$$
The bound remains valid with overlapping supports. We first pay for the last product and $A$ itself. Their combined sum is at most
$$
              \prod_{p\in\Pi}\left(1+\sum_{a\ge2}
                       p^{-a/2} W(E(p,a))\right).
              \tag{3}
$$

We use the elementary estimate $\log W(m)=o(\sqrt{\log m})$ as $m\to\infty$. Indeed if $m$ has $j$ distinct prime divisors then $m\ge j!$ while $\log W(m)\le\sum_{i=1}^j i^{-1/2}\le2\sqrt j$. Thus for every $\epsilon>0$,
$$
                   W(E(p,a))\le C_\epsilon p^{\epsilon a}.
$$
This follows from $\log E(p,a)\le a^2\log p$ and $\log p\ge\log 2$, with the bounded exceptional integers absorbed in $C_\epsilon$. Taking $\epsilon=1/12$, the terms with $a\ge3$ summed over all primes and exponents are bounded by an absolute constant.

At $a=2$ we need an average bound. The prime support of $E(p,2)$ lies in $(p-1)(p+1)$. We have
$$
                       \sum_{m\le x}W(m)^2=O(x).
$$
Indeed $W(m)^2$ expands as a divisor sum over squarefree $d\mid m$ of $\prod_{\ell\mid d}(2\ell^{-1/2}+\ell^{-1})$. After summing over $m$ and dividing by $x$ the bound is $\prod_\ell(1+2\ell^{-3/2}+\ell^{-2})<\infty$. Hence by Cauchy–Schwarz on every dyadic interval $y\le p<2y$ with $y\ge2$,
$$
        \sum_{y\le p<2y,\ p\ {\rm prime}}
             \frac{W(E(p,2))}{p}
        \le \frac{1}{y}\sum_{y\le m<2y}W(m-1)W(m+1)=O(1).
$$
Sum up through $(n+2)^6$, for a total $O(\log(n+2))$. Beyond that cutoff there are only $O_q(n^2)$ primes of $\Pi$, each contributing $O(p^{-5/6})$. The logarithm of (3) is therefore $O_q(\log(n+2))$. This proves a polynomial bound.

## 4. Paying for the quotient

For a fixed multiset of simple groups giving $s$, sum $v^{-1/2}$ over all integers supported at primes at most $L_s$. This gives $\prod_{\ell\le L_s,\ \ell\ {\rm prime}}(1-\ell^{-1/2})^{-1}$. Together with the first product of (2) it costs at most $\exp(O(\sqrt{L_s}))$ by summing $\ell^{-1/2}$ even over all integers from two. Since $M(s)\le s^2$, the factor $W(M(s))$ also costs at most $\exp(O(\sqrt{\log s}))$. Thus the total contribution including $s^{-1/2}$ is at most a constant times $s^{-5/12}$.

This is summable over the multisets. By [the simple-order estimates in §2 of the companion note](OrderList.md), from the classification and the [ATLAS order formulas](https://www.math.colostate.edu/~hulpke/lectures/m601/ATLASClip.pdf#page=7), the sum of $|S_i|^{-5/12}$ over individual types converges. Indeed the lowest power in the field-size sum is now $3\cdot 5/12=5/4>1$, and the rank and alternating-degree sums still converge. Multiply the resulting geometric series over types to sum over multisets. This proves (1).

## 5. Enumeration and search

Generate the polynomial-size simple type catalogue from [§4 of the companion note](OrderList.md) using $\Pi$ and cutoff $B$. Discard simple orders having a prime factor outside $\Pi$ by removing all listed prime powers and testing the remainder. Generate in order the multiset of types giving $s$, the prime powers for $v$, the prime powers $p^a$ with $a\ge2$ for $A$, and the distinct primes for $D$ allowed by §2. All primes in these products can be restricted to $\Pi$. To form the sets for $D$, find the primes dividing $s$ by trial with $\Pi$ and test divisibility of $M(s)$ and the $E(p,a)$ by the same polynomial list. Keep a single copy of each allowed prime. All these integers have polynomial bit length, since $a\le\log_2 B$. One may allow overlap between the prime supports of $A$ and $D$. This only enlarges the list within the bound (2).

Use nondecreasing simple types and strictly increasing primes separately within each other category, choosing one exponent per chosen prime, truncating a branch when its running product would exceed $B$. Traverse depth first, advancing to the next category at any prefix, including an empty one. Output every product $m=s v A D\ge2$ at the end of the four choices. The recursion depth and the number of possible immediate extensions are polynomial. Every prefix with product at least two has an output below it by taking empty further choices. The path with all choices empty has bounded length. This gives polynomial delay and space. Repetitions from different choices are already charged in (1).

For the application, suppose one has an implicit list of $N$ positions with an efficient reversible test that either returns a group element or indicates an empty position. Require that every element of $G$ occur once, with all nonempty positions belonging to $G$. Under this hypothesis, use each predicate to mark positions and run exact search calibrated to its paired count. Always verify that the returned position satisfies the predicate. A trial with a wrong count is allowed to find nothing. If $G$ is nontrivial, one trial has exactly the prescribed count and hence succeeds with certainty. If $G$ is trivial no verification can succeed. Counts exceeding $N$ may be skipped. With exact search cost $O(\sqrt{N/t})$ per trial, (1) gives a total of $\sqrt N\operatorname{poly}_q(n)$ list evaluations, plus the deterministic setup above. If one known identity position is omitted this argument is unchanged. If every nonidentity element instead occurs a known common number of times, multiply the predicted counts by that number. No verification is needed of the group-theoretic reason a count should be correct. This last reduction assumes exact number-calibrated search and the stated list access, with evaluation costs and gate conventions to be specified by the application. $\square$
