# Detecting a zero shift in automatic arrays

A finite-valued map $h(u,y)$ on $\mathbb N\times\mathbb N^{d-1}$ is **$b$-automatic** if a deterministic finite automaton reads all arguments in parallel in base $b\ge2$, most significant digits first, and gives the value by its final state. Equalize lengths with leading zeros. Additional all-zero columns at the start do not affect the answer. Zero is a natural number here.

Assume that no $P\ge1$ and $T\ge0$ satisfy

$$
h(u+P,y)=h(u,y)\qquad\text{for all }u\ge T\text{ and all }y.
$$

Individual sections may be eventually periodic. For example $h(u,y)=[u=y]$ satisfies the assumption.

**Shift theorem.** Given $1^n$, $n\ge1$, one can deterministically construct in polynomial time a list of $O(n)$ pairs $(a_i,y_i)$ of $O(n)$-digit numbers and tuples, with $a_i\ge 2^n$, such that for every integer $x$ with $|x|<2^n$,

$$
x=0\quad\Longleftrightarrow\quad
h(a_i+x,y_i)=h(a_i,y_i)\quad\text{for every }i.
$$

Every test uses the same shift with coefficient one. The constants may depend on the fixed automaton. The construction is uniform in $n$.

## One scale

Put $R=2^n$. For each $j=0,\ldots,n-1$ let $B=b^j$. We first prove existence of a constant number of tests separating zero from all shifts divisible by $B$ but not by $bB$. Let $q$ denote the number of states. Fix $K=b^\ell$ so large that

$$
g\mid K,\quad b\nmid g \quad\Longrightarrow\quad q^2g\le K.
$$

Indeed for such $g$ some prime $p\mid b$ occurs in $g$ with exponent below $v_p(b)$, so $K/g\ge p^{(\ell-1)v_p(b)+1}$. This handles composite bases too.

Fix $y$ temporarily. Partition the infinite word $h(0,y),h(1,y),\ldots$ into consecutive blocks of $B$ symbols. Write $W(i)$ for block $i$, beginning at $iB$. A window of $K$ successive blocks beginning at block $i$ will be denoted $V(i)$.

* At aligned starts $i$ divisible by $K$, there are at most $q$ different windows. All $KB=b^{j+\ell}$ symbols in an aligned window are determined by the state just before the last $j+\ell$ columns. The other coordinates have fixed suffixes, and the first coordinate ranges through every suffix in order. Use enough leading zeros throughout.
* Consequently, for any fixed residue of $i$ modulo $K$, at most $q^2$ different windows occur. Each is cut from two consecutive aligned windows at a fixed offset.

For every cutoff $L$ there is a choice of $y$ giving at least $K+1$ different windows with starts $i\ge L$. Suppose otherwise for some $L$. For each $y$, let $p_t$ count the length-$t$ factors of the block word starting at or after $L$, with $p_0=1$. The counts are nondecreasing under right extension and $p_K\le K$. Thus $p_t=p_{t+1}$ for some $t<K$. Every length-$t$ factor has a unique right extension. If $t=0$ the tail is constant. Otherwise the successive factors follow a deterministic transition on at most $K$ states. After at most $K$ steps the sequence is periodic with period at most $K$. In all cases the original word has period $B\operatorname{lcm}(1,\ldots,K)$ from position $(L+K)B$ onward, uniformly in $y$. This contradicts the hypothesis.

## Stabilizing the windows

Put $D=Kq^2$. Choose $y$ as above for $L=(D+2)R$. For each residue $r\bmod K$ write

$$
F_r(t)=\{V(i): i\ge tR,\ i\equiv r\pmod K\}.
$$

These sets decrease with $t$ and the sum of their sizes is at most $D$. Among the $D+1$ transitions from $t=1$ through $t=D+2$ there must be one with

$$
F_r(t)=F_r(t+1)\qquad\text{for every residue }r.
$$

The union still contains at least $K+1$ windows. For each window in each $F_r(t+1)$ choose one representative start $i\ge(t+1)R$ in residue $r$. Compare this window to every other distinct window in the union. For each such rival select a single position where they differ, and include the corresponding address $a=iB+v$ in the tests, where $0\le v<KB$. There are at most $D^2$ addresses, all at least $R$.

Suppose $x=B\delta$, $|x|<R$, and every test agrees. Each shifted representative starts at $i+\delta\ge tR$, so its window belongs to the union. Agreement at the chosen positions forces the entire shifted window to equal the original one. It follows that

$$
F_r(t)\subseteq F_{r+\delta}(t)\qquad\text{for every }r.
$$

These inclusions cycle, so the sets are equal on each orbit of addition by $\delta$. There are $\gcd(K,\delta)$ orbits. Therefore

$$
K+1\le\left|\bigcup_r F_r(t)\right|\le q^2\gcd(K,\delta).
$$

By the choice of $K$, this forces $b\mid\delta$, as required.

## Obtaining short lists uniformly

The existence proof used infinite sets of windows. Their enumeration is unnecessary. A single fixed automatic relation expresses the following requirements on $B,R,y$ and $D^2$ addresses, allowing repeats.

1. $B$ is a power of $b$ and all addresses are at least $R$.
2. For each $0<z<R$ divisible by $B$ but not $bB$, at least one address changes value on adding $z$, and at least one changes value on subtracting $z$.

Divisibility by the variable $B=b^j$ is automatic here because the last $j$ digits must vanish, and the unique 1 of $B$ marks the boundary. Multiplication by the fixed base is a digit shift. Comparison and addition are regular digit relations, the latter by checking carries in reverse and reversing the language. Equalities of outputs use two copies of the given automaton. Boolean operations and projections give quantifiers, with extra leading zero columns allowed before projection and removed on the free coordinates as needed. This is the standard [automata treatment of first-order formulas over digit relations](https://www-verimag.imag.fr/~iosif/LAT/bru.pdf).

With $B,R$ fixed to the given parameters, an accepting choice of all remaining coordinates exists. In a shortest padded encoding, the part before the significant digits of both parameters has length at most the size of the fixed automaton for this relation. Otherwise a repeated state there allows deletion of a loop while preserving $B,R$. Thus $O(n)$ digits suffice. Reachability by positions and automaton states, trying lengths in increasing order and then choosing the first feasible digit tuple at each step, gives deterministic polynomial-time construction. Each scale uses a constant number of addresses.

Combine the lists for all $j$. Agreement first forces divisibility by $b$, then by $b^2$, and eventually by $b^n\ge R$. Only zero remains. This proves the theorem.
