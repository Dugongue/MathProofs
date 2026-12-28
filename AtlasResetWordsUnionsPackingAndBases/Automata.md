# Short reset words from local averages and subgroup orbits

A finite group of order $n$ is called a Černý group if every synchronizing automaton on its elements containing right translations by an arbitrary generating set admits a reset word of length at most $(n-1)^2$. Additional letters can be arbitrary maps. A reset word maps all states to one state.

**Theorem.** Each of the following is a Černý group.

1. A cyclic group with Euler totient $\varphi(n)\ge n/3$. This includes every order with at most two distinct prime factors, by the totient product formula.
2. A group with noncyclic Sylow $p$-subgroup of index $h\le(p-1)/2$.

We use the filtration of B. Steinberg, *Černý's conjecture and group representation theory*, arXiv:0808.1429, and the modular orbit idea of X. Su, *Every finite p-group is a Černý group*, arXiv:2612.02492.

## Local version of the gap argument

Assume $n>1$. For a nonempty proper set $S$ let $f=\mathbf1_S-|S|/n$ and $\rho(w)f(x)=f(xw)$, so $\rho(uv)=\rho(u)\rho(v)$. An extending word has positive coordinate sum on $\rho(w)f$, equivalently its preimage of $S$ is larger than $S$.

Distinguish the chosen generators from all extra letters. Let $W_j$ be the rational span of pullbacks of $f$ using at most $j$ extra letters, with $W_{-1}=0$. Let $s$ be the last index for which $W_s$ has only zero-sum vectors. It exists by synchronization. The inclusions through $W_{s+1}$ are strict since equality would imply invariance under every letter. Write $U_j=W_j/W_{j-1}$, $d_j=\dim U_j$ and $w=\dim W_s$.

Suppose for some $0\le i\le s$ a collection of translations of generator length at most $L$ has operators spanning the image of the group algebra on $U_i$, and a strictly positive weighted sum of these operators is zero there. Then there is an extending word of length at most

$$
1+w-d_i+L.
$$

Indeed $U_0$ is generated under translations by $f$. Each later $U_j$ is generated under translations by the extra-letter images of the preceding quotient, since these maps send $W_{j-2}$ into $W_{j-1}$. Starting from any such generating collection, translation words of length at most $d_j-1$ suffice to span by strict dimension growth until invariance. At stage $i$ use the specified collection instead. Some final extra letter followed in operator application order by coordinate summation is nonzero on $W_s$ and vanishes on $W_{s-1}$, since outer translations preserve sums. Thus some path of these choices has nonzero evaluation. Fix its choices except the translation at $i$. The weighted sum of evaluations vanishes since the average drops the vector into $W_{i-1}$ and the remaining maps kill this contribution. Some evaluation is positive. The length is bounded by $s+1+L+\sum_{j\ne i,\,0\le j\le s}(d_j-1)$ as claimed.

In particular the full group works with $L=D$, its directed Cayley diameter, since the group sum kills zero-sum vectors. With slack $e=n-1-w$, length at most $n$ follows whenever $L\le d_i+e$. Starting with a singleton at a collision of a noninjective letter gives size at least two at cost one. At most $n-2$ further extensions by preimages suffice, giving $1+n(n-2)=(n-1)^2$.

## Cyclic translations

A generator of order $n$ gives the result by Dubuc's theorem (Theorem 1.2 in Steinberg). Otherwise $n$ has at least two prime divisors. In the rational regular representation the summands indexed by $k\mid n$ have dimensions $\varphi(k)$, by the factorization of $x^n-1$ into distinct irreducible cyclotomic polynomials. Invariant subspaces are sums of these summands by the Chinese remainder theorem. Each nontrivial summand therefore occurs in one layer through $s$ or contributes its dimension to $e$. Put $q=\varphi(n)$.

Suppose some generator has order $3\le r\le n/3$. Use its powers after shortest paths in the quotient by its subgroup. This gives

$$
D\le r+n/r-2\le n/3+1\le q+1
$$

by convexity. At most one element needs more than $q$ steps. Indeed equality requires the last power and a quotient vertex at distance $n/r-1$, unique because a shortest path to it visits the entire quotient.

If the order-$n$ summand is missing, $e\ge q$ and any layer works. If present, choose its layer. Only $d_i=q$, $e=0$, $D=q+1$ needs attention. Let $z$ be the far element. Take subgroups $A,B$ of distinct prime orders. Give each group element weight

$$
\mathbf1_{G\setminus zA}+\mathbf1_{G\setminus zB}
$$

evaluated there. The weights are positive except at $z$ since $A\cap B$ is trivial. Every primitive character sums to zero on the group and on both cosets. Thus the average kills this layer. The supported operators span because the full group sum vanishes, expressing the omitted operator in terms of the others. This gives $L=q$.

Otherwise the only possible nonidentity generator orders are $2,n/2$. Since the subgroups must generate, $n=2m$ for odd $m\ge3$ and both orders occur. Take generators $b,a$ of orders $2,m$ respectively. Then $D\le m$ and the summands of orders $m,2m$ each have dimension $q=\varphi(m)\ge2m/3$. If one is missing, choose the layer containing the other, or any layer if both are missing. Then $d_i+e\ge 2q$. If both occur choose the order-$2m$ layer. We need only handle dimension $d=d_i<m$, so the order-$m$ summand is absent from this layer.

Use the group algebra element

$$
(1+b)\prod_{\ell\mid m,\ \ell\ \mathrm{prime}}(1+a+\cdots+a^{m/\ell-1}).
$$

The first factor kills all characters negative on $b$. Every remaining character of this layer has nontrivial proper order dividing $m$, hence some interval kills it. The total degree in $a$ is at most $m\sum_{\ell\mid m,\ \ell\ \mathrm{prime}}1/\ell-1\le m\log(m/q)-1<d-1$ by the totient product. Multiply by another consecutive interval starting at zero to reach degree $d-1$. Support now consists of both signs of the coset choice $a^j,ba^j$ for $0\le j<d$, at cost at most $d$. Taking sums and differences separates the two $b$-eigenspaces. Within either one the characters have distinct values on $a$, so Vandermonde interpolation spans the group algebra image over the complex numbers and hence the rational span has full required dimension. This finishes the cyclic case.

## A large noncyclic Sylow subgroup

Write $P$ for the subgroup, $u=|P|=p^a$ and $n=hu$. First suppose $D+1\le u(1-1/p)$. For $p\nmid |S|$ the uncentered indicator translates span dimension at least $u$. Indeed one right $P$-orbit meets $S$ in size prime to $p$. Restrict to it and work modulo $p$. If the span of the $P$-translates were proper, its nonzero orthogonal complement would contain a nonzero fixed vector by orbit counting on that vector space (the fixed point count is divisible by $p$ and includes zero). Such a vector is constant by transitivity, contradicting the intersection size. Full rank modulo $p$ implies full rank over the rationals. Centering costs at most one dimension.

Thus $d_0\ge u-1$ at these sizes and $d_0\ge1$ otherwise. The gap bound gives costs at most $n+D+1-u$ and $n+D-1$ respectively. Over all sizes from two to $n-1$ the sum of these positive bounds exceeds $n(n-2)$ by at most

$$
(n-2)(D+1)-u(n-1-n/p)-2(n/p-1)
\le u(2/p-1)-2(n/p-1)\le0.
$$

Skipped sizes only help. The initial collision again suffices.

Finally $P$ is normal by the Sylow counting theorem. Some positive word of length at most $h$ represents a nonidentity element of $P$. Indeed take a shortest positive word representing any such element. Its quotient walk is closed and cannot contain a proper nonempty closed segment, since the segment either itself represents a nonidentity kernel element or can be erased. Its length is therefore at most $h$. Its element has order $p^j$ with $1\le j<a$ by noncyclicity. Reach each coset $Kx$ of its cyclic subgroup $K$ by a shortest path under right multiplication, then prefix a power of this element to reach any desired member. Thus

$$
D+1\le h(p^j-1)+hp^{a-j}\le h(p^{a-1}+p-1)
\le (p-1)p^{a-1},
$$

using convexity and $2h\le p-1$. This is the required diameter bound.
