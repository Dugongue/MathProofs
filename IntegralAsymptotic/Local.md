# An exact local formula for a fully specified tensor

Write $\mathbb Z_{(p)}$ for the rationals with denominator prime to $p$, and $\mathbb Z_p$ for the ring of $p$-adic integers. Use ordinary rank with unrestricted ring factors and the grouped-power limit $\rho$ in any fixed order at least two. The following argument combines a rational decomposition with integral approximations to finitely many local decompositions. It uses the stopping argument for denominator removal studied in [K. Sheshadri, Theorem 4.11](https://arxiv.org/pdf/2612.00999#page=45). We include the proof and make no claim of priority.

**Theorem.** For every integer tensor $T$,

$$
\rho_{\mathbb Z}(T)
=\max_{p\ {\rm prime}}\rho_{\mathbb Z_p}(T),
\qquad
\rho_{\mathbb Z_{(p)}}(T)=\rho_{\mathbb Z_p}(T).
$$

Moreover $\rho_{\mathbb Z_p}(T)$ tends to $\rho_{\mathbb Q}(T)$ as $p$ tends to infinity.

## 1. The cost of an approximation

Work over $A=\mathbb Z$ or $\mathbb Z_{(p)}$. Suppose $B=T^{[m]}$, $D$ is a nonzero integer, $r\ge1$, and $R_A(DB)\le r$. Suppose that for arbitrarily large positive integers $L$ we can write

$$
B=C_L+D^L E_L,\qquad R_A(C_L)\le r
$$

over $A$. Then $\rho_A(T)\le r^{1/m}$.

Indeed let $H$ bound the rank in the format of $B$ by coordinate expansion. Expand the first, second and subsequent copies in $B^{[s]}$ until either all are expanded or $b_s=\lceil s/L\rceil$ error terms have appeared. In the latter case the scalar $D^{L b_s}$ supplies a factor $D$ for every unexpanded copy of $B$. Absorb any leftover scalar in a vector. A word with $i$ errors costs at most $r^{s-i}H^i$ and is determined by its error positions. Thus for every $0<z<1$,

$$
R_A(B^{[s]})\le r^s\sum_{i\le b_s}\binom{s}{i}H^i
\le r^s z^{-b_s}(1+Hz)^s .
$$

Take $s$-th roots and pass to the limit, obtaining $\rho_A(T)^m\le r z^{-1/L}(1+Hz)$. Let $L$ tend to infinity along the given sequence and then let $z$ tend to zero. Crucially $m$ was fixed before asking for any accuracy in the congruence.

## 2. Patching the local decompositions

The zero tensor is immediate. Two facts about rational coefficients will be useful. First, $\rho_{\mathbb Q_p}(T)=\rho_{\mathbb Q}(T)$. Indeed, any length attained at a fixed power over $\mathbb Q_p$ gives a solution of finitely many polynomial equations over $\mathbb Q$. By the weak Nullstellensatz a solution exists in a finite extension $E/\mathbb Q$. Repeat that decomposition $j$ times over $E$, expand each grouped vector in a field basis, and apply a rational linear functional taking one to one. This costs a factor at most $[E : \mathbb Q]^k$ in order $k$, independent of $j$. Taking roots, then the infimum over powers, gives descent. Extension gives the reverse inequality.

Second, take any $v>\rho_{\mathbb Q}(T)$. Some rational decomposition of a power $m_0$ has length less than $v^{m_0}$. Clearing denominators gives $R_{\mathbb Z}(D_0 T^{[m_0]})<v^{m_0}$ for a positive integer $D_0$. Away from its finitely many prime divisors $D_0$ is a unit, so

$$
\rho_{\mathbb Q}(T)\le \rho_{\mathbb Z_p}(T)<v
\qquad (p\nmid D_0).
$$

This proves the asserted limit. The supremum of the local rates is a maximum. If it exceeds the rational rate, take $v$ strictly between them to reduce to finitely many primes. Otherwise every prime attains it.

Now choose $v$ strictly above this maximum and obtain $m_0,D_0$ as above. For each prime dividing $D_0$ choose a power admitting a decomposition over $\mathbb Z_p$ of rate less than $v$. Take a common multiple $m$ of these lengths and $m_0$. Repeating the decompositions, we have $R_{\mathbb Z}(DB)\le r$ and local lengths at most $r$ at the indicated primes, with $B=T^{[m]}$, $D=D_0^{m/m_0}$ and some integer $r<v^m$. If $D=1$ we are done.

For each $L$ pad all local decompositions to $r$ terms with zeros. For every entry of every vector choose an integer matching its local values modulo $p^{L\nu_p(D)}$ simultaneously, by the Chinese remainder theorem. The resulting sum $C_L$ agrees with $B$ modulo $D^L$, since tensor coordinates are polynomial in factor entries. Section 1 gives $\rho_{\mathbb Z}(T)<v$. Let $v$ decrease to the maximum. The other direction is scalar extension.

For the localization at one prime start with $v>\rho_{\mathbb Z_p}(T)$. Use only the rational block and the local block at $p$. The prime-to-$p$ part of $D$ is a unit in $\mathbb Z_{(p)}$, so one residue approximation suffices for Section 1. This proves the second equality.

## 3. Why independent local choices matter

Apply the theorem to the [completion construction](Completion.md) with an input having no witness. Let $T$ range over the integer completions, and $T_p$ over the completions with entries in $\mathbb Z_p$. Then

$$
\min_T \max_p \rho_{\mathbb Z_p}(T)=r+1,\qquad
\max_p\min_{T_p}\rho_{\mathbb Z_p}(T_p)=r.
$$

The left side fixes one integral assignment. On the right each prime may choose its own assignment. The domains of minimization also differ. Even the same prime can detect the higher rate for every integral assignment in that example, since the rate of each fixed completion equals its rational third flattening rank over every $\mathbb Z_p$. The integral upper decomposition extends to each such ring and the flattening rank over $\mathbb Q_p$ is unchanged.

[Overview and companion proofs](README.md)
