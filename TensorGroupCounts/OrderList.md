# A weighted list of possible linear and projective subgroup orders

**Research draft.** Fix a prime power $q$ and a positive integer $c$. Write $G=\mathrm{GL}_n(q)$ and $\overline G=\mathrm{PGL}_n(q)$. All logarithms are natural unless indicated.

**Theorem.** A uniform deterministic procedure produces a list $\mathcal T$ containing the order of every subgroup of $G^c$ of order at most $q^{n+1}$. The same holds separately for $\overline G^c$. The list may contain extra integers and repetitions. Every entry lies in $[1,q^{n+1}]$ and even with repetitions it satisfies
$$
 \sum_{t\in\mathcal T}t^{-1/2}
     \le \exp\!\left(O_{q,c}\!\left(\sqrt{\frac{n}{\log(n+2)}}\right)\right).
 \tag{1}
$$
Setup takes $q^{n/2}\operatorname{poly}_{q,c}(n)$ bit operations. Thereafter the delay between entries, the delay to start and finish, and the total working space including setup are polynomial in $n$. In particular, a cost of $\sqrt{q^n/t}\operatorname{poly}_{q,c}(n)$ per candidate gives total cost $q^{n/2}\exp(O_{q,c}(\sqrt{n/\log(n+2)}))$. The list supplies no membership test for individual subgroups.

## 1. Which parts of the order need to be listed?

First consider $H\le G^c$ with $|H|\le B=q^{n+1+c}$. Put
$$
 b=(n+1+c)\lceil\log_2 q\rceil,\qquad L=4b+cn+q .
$$
Call a prime large if it exceeds $L$. Write $R$ for the solvable radical of $H$ and $Q=H/R$. We use three types of factors.

1. An arbitrary integer supported on primes at most $L$.
2. A large-prime integer $u$ supported on divisors of $\prod_{i=1}^n(q^i-1)$. For each prime $\ell$ in its support let $e_\ell$ be the multiplicative order of $q$ modulo $\ell$. Require
$$
       \sum_{e\in\{e_\ell:\ell\mid u\}}\varphi(e)\ \le\ cn ,
       \tag{2}
$$
where $\varphi$ is Euler's totient function. Each distinct $e$ is charged once.
3. A product of orders of nonabelian finite simple groups, listed as a multiset of types.

In each category allow the empty product. We claim that $|H|$ is a product of one entry of each type.

### The radical and the totient budget

Take a Hall subgroup $P$ of $R$ for the large primes. Here is a proof of the required existence fact for solvable groups. Induct modulo a minimal normal subgroup $N$, necessarily elementary abelian. The preimage of the chosen Hall subgroup of the quotient works if the prime of $N$ is large. Otherwise let $D$ be that quotient Hall subgroup. In its preimage choose a section $s$ and write $s(g)s(h)=f(g,h)s(gh)$ with $f(g,h)$ in the additive group $N$. Since $N$ is abelian, conjugation induces an action of $D$ on $N$. Averaging
$$
      f(g,h)+f(gh,j)=g f(h,j)+f(g,hj)
$$
over $j\in D$ gives $f(g,h)=a(g)+g a(h)-a(gh)$ for $a(g)=|D|^{-1}\sum_j f(g,j)$. The inverse exists on $N$. The section $(-a(g))s(g)$ is a homomorphism and its image works.

In its faithful block representation of dimension $cn$, $P$ is abelian. Indeed a nontrivial solvable group has a normal subgroup of prime index. By induction that subgroup is abelian and diagonalizable over an algebraic closure because the characteristic is excluded. Its joint eigenspaces number at most $cn$ and are permuted by $P$. Each orbit is a singleton since every nontrivial divisor of $|P|$ exceeds $cn$. Thus the normal subgroup acts by scalars on each preserved summand and is central. The quotient is cyclic, proving commutativity.

The simultaneous characters of $P$ split into Frobenius orbits of lengths $d_j$ with $\sum_j d_j\le cn$ when counted without multiplicity. A representative of each orbit takes values in $\mathbb F_{q^{d_j}}^\times$. Together the representatives separate elements, since the original representation is faithful and the omitted conjugates have the same kernels. Hence $|P|$ divides $\prod_j(q^{d_j}-1)$. Each $e_\ell$ in its support divides some $d_j$. Now $\sum_{e\mid d}\varphi(e)=d$ proves (2). Also $|P|$ divides $|G|^c$, so all its primes divide one of the $q^i-1$ for $i\le n$.

### The quotient by the radical

If $Q$ is nontrivial, its socle $S$ is a direct product of nonabelian finite simple groups. Indeed each minimal normal subgroup is characteristically simple and cannot be abelian, since $Q$ has trivial solvable radical. Distinct minimal normal subgroups centralize one another. The centralizer of $S$ is trivial, as a nontrivial centralizer would contain a minimal normal subgroup and intersect $S$ in more than its trivial center. Thus conjugation embeds $Q$ into $\operatorname{Aut}(S)$, with $S$ identified with its inner automorphisms.

Automorphisms permute the simple direct factors, which are exactly the minimal normal subgroups of $S$ itself. The kernel of this permutation action acts by individual automorphisms. It follows that $|Q|/|S|$ divides the product of a factorial of degree at most $b$ and the orders of the outer automorphism groups of the factors. By [Kohl, Theorem 1](https://stefan-kohl.github.io/preprints/outbound.pdf), each such outer order is less than $2\log |S_i|$ for the corresponding simple factor $S_i$, in particular at most $2b$. Thus the quotient contributes the multiset of simple orders and an integer with all primes at most $L$. The trivial quotient uses the empty multiset. Combining this with the radical proves the claim.

For solvable groups the third category may be omitted entirely. This applies in particular to an odd-order group by the Feit–Thompson theorem. When the projective group under consideration has odd order, its linear preimage is also solvable since the kernel is central and abelian.

## 2. The simple orders

We use the classification of finite simple groups and the standard order formulas in the [ATLAS, Tables 5 and 6](https://www.math.colostate.edu/~hulpke/lectures/m601/ATLASClip.pdf#page=7). Include the alternating groups of degree at least five, the 26 sporadic groups, the Tits group and the simple members of the Lie families in the tables. Any isolated derived-group exceptions can be included separately as a finite list. Repeated descriptions from coincidences across families are harmless.

The sum of $|S_i|^{-1/2}$ over this entire catalogue converges. The alternating-group contribution converges by factorial growth. For Lie type let $v$ be the defining field size. In type $A_1$ the order is $v(v^2-1)/\gcd(2,v-1)\ge v^3/4$. For the other classical families of rank $a\ge2$, the defining-characteristic part alone is at least $v^{a(a+1)/2}$ by the order formulas with the usual ranges for the ranks. For the finite set of exceptional families the orders are at least a constant times $v^3$. In particular for the Suzuki groups use the whole $v^2(v^2+1)(v-1)$. The sum of $v^{-3/2}$ over integers $v\ge2$ converges, and the higher-rank terms sum geometrically in rank for each $v$. Thus the total weight of all multisets is bounded by the finite constant
$$
                   \prod_i(1-|S_i|^{-1/2})^{-1}.
$$

## 3. The large-prime weight

For real $x\ge2$ the elementary Chebyshev bound gives $\pi(x)=O(x/\log x)$ and hence
$$
               \sum_{\ell\le x,\ \ell\ {\rm prime}}\ell^{-1/2}
                     =O(\sqrt x/\log x)
$$
by dyadic summation. For example the prime count follows by bounding the product of primes in $(j,2j]$ by $\binom{2j}j\le4^j$ and summing dyadically. It follows immediately that category 1 has total weight at most $\exp(O_{q,c}(\sqrt n/\log(n+2)))$, by expanding its Euler product.

For category 2 put
$$
 \mu_e=\sum_{\ell>L,\ \operatorname{ord}_\ell(q)=e}\ell^{-1/2},
 \qquad
 w_e=\prod_{\ell>L,\ \operatorname{ord}_\ell(q)=e}(1-\ell^{-1/2})^{-1}-1 .
$$
Here we can include all orders, even beyond $n$, for upper bounds. The number of distinct primes for one $e$ is at most $e\log_2 q$ since their product divides $q^e-1$. They are distinct integers of the form $1+je$ with $j\ge1$. Thus $\mu_e=O_q(1)$ by summing $(je)^{-1/2}$ up to $e\log_2 q$. Consequently $w_e=O_q(\mu_e)$, since the logarithm of $1+w_e$ is $O(\mu_e)$.

For $D\ge2$ we have
$$
                 \sum_{\varphi(e)\le D}e=O(D^2).
                 \tag{3}
$$
Indeed $\sum_{e\le x}(e/\varphi(e))^3=O(x)$. To prove this, expand the multiplicative function as a divisor sum of a nonnegative function $h$ supported on squarefree integers, with $h(\ell)=(1-1/\ell)^{-3}-1=O(1/\ell)$ on primes and $h(1)=1$. Then $\sum h(d)/d$ converges by its Euler product. In a block $x<e\le2x$ with $x\ge D$, the number having $\varphi(e)\le D$ is therefore $O(D^3/x^2)$. Weight by $2x$ and sum the geometric series, adding the terms $e\le D$ directly.

All primes contributing to $\sum_{\varphi(e)\le D}\mu_e$ are distinct and their product has logarithm $O_q(D^2)$ by (3). Those at most $D^2$ contribute $O(D/\log D)$ by the prime estimate. There are at most $O_q(D^2/\log D)$ larger ones, each contributing at most $1/D$. We obtain
$$
                 \sum_{\varphi(e)\le D}w_e=O_q(D/\log D).
                 \tag{4}
$$

For $0<s<1/4$ the total weight of all category 2 choices is at most
$$
      \exp(scn)\prod_e(1+w_e\exp(-s\varphi(e))).
$$
Its logarithm is at most $scn+O_q(1/(s\log(1/s)))$ by (4), first summing through $1/s$ and then through the dyadic blocks above that point with their exponentially decreasing weights. Set $s=1/\sqrt{n\log(n+2)}$ for large $n$. This gives (1) for the linear list by multiplying the bounds for the three categories. All weights are nonnegative, so truncating any products at $B$ can only decrease the bound.

## 4. Uniform enumeration

Factor $q^i-1$ for $1\le i\le n$ by trial division, removing prime powers as they are found. This takes $q^{n/2}\operatorname{poly}_q(n)$ bit operations and polynomial space, since the total bit length of the integers is $O_q(n^2)$. Add the characteristic prime to get the full prime support of $|G|$ (an extra prime at $n=1$ does no harm). For every large prime retain its first occurrence index, which is its multiplicative order, and compute the required totients by elementary integer operations.

Only polynomially many simple types need be generated. In the Lie families the defining prime divides the group order and therefore divides $|G|$ for every simple factor needed. Try the available primes with field exponent at most $b$ and rank at most $b$, and discard orders above $B$. These bounds suffice by the same order formulas. The alternating degree need only go through $b+2$ by the factorial lower bound. The exceptional fixed lists are constant. The order formulas use integers of polynomial bit length throughout these loops.

Construct an ordered alphabet of factors, first the small primes, then the available large primes, then the simple types with their computed orders. Generate nondecreasing words by depth-first traversal, allowing repetitions. Store the running product, the set of indices $e$ already charged, and its total totient cost. Do not extend past $B$ or past the budget (2). Output the product at every node, beginning with the empty word. The list then includes all required linear orders. Every node is an output and its depth is at most $b$, so the polynomial alphabet gives polynomial delay. Each output is charged to its actual three category choices, even if different choices give the same number.

For the projective list avoid any filtering delay as follows. Write $h=(q-1)^c$. A projective subgroup lifts to a linear subgroup of order $ht\le B$. For each linear candidate $m$ output $m/\gcd(m,h)$ whenever that quotient is at most $q^{n+1}$. Equivalently prune traversal as soon as this quotient exceeds the threshold, since divisibility of products implies divisibility after this transformation. Thus every remaining node is an output and the delay stays polynomial. The weight increases by a factor at most $\sqrt h$ for each output. For the linear list simply prune at $q^{n+1}$ directly. This proves the theorem. $\square$

## 5. A limitation of unrestricted order lists

Even restricting to cyclic subgroups, the sum in (1) for **distinct actual orders** is at least
$$
                \exp\!\left(\Omega_q\!\left(
                \frac{n^{1/4}}{(\log n)^{3/4}}\right)\right).
$$
Indeed put $x=a\sqrt{n\log n}$ for a sufficiently small fixed $a>0$. By the elementary prime upper bound, $\sum_{\ell\le x,\ \ell\ {\rm prime}}\ell\le x\pi(x)\le n$ for all sufficiently large $n$. For each subset of these primes take a permutation with disjoint cycles of those lengths and fixed points on the remaining coordinates. The permutation matrix in a single factor has order the product of the selected primes, also after projectivization since the identity is the only scalar permutation matrix. The orders are distinct and at most $2^n\le q^{n+1}$ by bounding each prime by two to its own power.

The elementary lower bound $\pi(x)=\Omega(x/\log x)$ follows by comparing $4^j/(2j+1)\le\binom{2j}j$ with $(2j)^{\pi(2j)}$. Indeed each prime $\ell$ contributes valuation at most $\lfloor\log_\ell(2j)\rfloor$ by the factorial valuation formula. Hence the logarithm of the weight product $\prod_{\ell\le x}(1+\ell^{-1/2})$ over primes is $\Omega(\pi(x)/\sqrt x)$, giving the claim. A method that pays the full inverse-square-root weight separately for every possible subgroup order therefore has superpolynomial overhead. A restriction on which groups actually arise, or an algorithm that handles several orders in one step, could change this conclusion.
