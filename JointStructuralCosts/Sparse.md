# Two sparse tests sufficient for a time–space separation

One route to separating polynomial time from polynomial space would be a simulation on **infinitely many individual inputs**. Another permits errors and advice and only asks for a small advantage at infinitely many lengths. We give the quantitative loss in each route. Neither simulation is assumed to exist.

Use deterministic multitape machines. Let $U$ be universal bounded-space acceptance with binary work tapes and unary cap. Reject on malformed encodings, overflow or a repeated configuration. Its linear-space bound follows by counting configurations. Every polynomial-space language reduces by writing a fixed program and polynomial unary bound. Write $\tau$ for the infimum of rational time exponents at least one for $U$, with infimum infinity for the empty set. Thus $\tau=\infty$ exactly when P differs from PSPACE.

## 1. A uniform sound test

For integers $k\ge 2$, let $\alpha(k)$ be the infimum of rationals $a\ge1$ for which every language in deterministic time $O(n^k)$ admits a deterministic procedure of space $O(n^a)$, with abstention, which never errs and answers on infinitely many strings. A finite set of errors is immaterial by hardwiring. There is no prescribed lower bound on the frequency or computability of the lengths of success beyond the procedure itself.

## 2. An advised statistical test

Let $\beta(k)$ be the corresponding infimum using the following weaker accuracy demand on a larger domain. Use $O(n^a)$ space and $O(n^a)$ arbitrary advice bits. At infinitely many lengths require the procedure to answer on $m\ge 2^{\sqrt n}$ strings and have absolute advantage at least $m^{-1/3}$ there. All other lengths are unrestricted. The procedure chooses where to answer. Neither valid lengths nor advice need be effectively recognizable.

**Theorem.** Both exponents satisfy

$$
 \liminf_{k\to\infty}
 \frac{\min(\alpha(k),\beta(k))}{k}\ \ge\ 1/\tau .
$$

In particular sublinear cost along any unbounded sequence of time exponents, even switching between the two tests, suffices for P different from PSPACE. This comparison imposes no padding regularity on the successful input lengths.

In fact the same lower bound holds for the single infimum $\gamma(k)$ that lets **each language choose its own test**. We prove this stronger statement by constructing a common witness.

## 3. A single hard language for both tests

For each integer $d\ge1$ set $s=n^d$. We construct a language in deterministic $O(s)$ space with the following properties.

* Every uniform sound procedure using $o(s)$ space answers only finitely often.
* Every procedure using $o(s)$ space and $o(s)$ advice has absolute advantage $O((s/m)^{3/8})$ on its $m>0$ answers at every sufficiently large length, for every eligible advice word.

At a given length include all descriptions and advice up to $s$ bits in a matrix of ternary prediction rows. Use a fixed universal interpreter capped at $s$ binary work bits with timeouts after the configuration bound. This includes every fixed smaller-space machine eventually. Apply the weighted sign construction in the appendix with $r=4$ and parameter $4s$. There are fewer than $2^{4s}$ rows. The resulting signs have the second property, since zero is abstention and the effective support equals $m$.

Independently enumerate the unadvised programs with infinitely many copies of each. At length $n$ consider indices $1$ through $n$, skipping indices previously served. Find the least remaining index that answers somewhere at this length within the interpreter cap. If it exists, force the sign at its first answered word to disagree and retire that index. Make no other change. To compute an output replay the service decisions from length one, retaining a bitmap of retired indices. This takes $O(s)$ space since every test is capped and none consults the language being constructed. The change to the advantage bound is at most $1/m$. If any uniform smaller-space procedure answers infinitely often, each copy eventually gets served since only finitely many smaller indices can ever precede it, each once. This gives infinitely many errors.

A two-query complete variant is available. First prescribe the product of signs at $0z,1z$ to equal the sign of $U(z)$. Apply signing to the two sets of rows restricted to each half, multiplying the second by that prescribed sign, and recover both halves from one sign per tail. Add the row estimates by concavity. In the retirement step change both paired signs when necessary. This costs at most $2/m$ in advantage. A many-one padding block of directly known labels would instead interfere with the first property.

## 4. Exponent calculation

Suppose $U$ has a deterministic $O(n^c)$ algorithm with rational $c\ge1$. For large $k$ take $d=\lfloor k/c\rfloor$. Every deterministic $O(n^d)$-space language then belongs to deterministic time $O(n^{dc})$ by writing the universal input with constant-factor slack on the unary cap. Hence the common witness belongs to time $O(n^k)$. Every exponent $a<d$ fails on it. For the second test this uses

$$
 (s/m)^{3/8}/m^{-1/3}=s^{3/8}m^{-1/24}\longrightarrow0
 \quad(m\ge2^{\sqrt n}).
$$

Therefore $\gamma(k)\ge\lfloor k/c\rfloor$. Take the limit inferior and then the supremum over admissible $c$. When no $c$ exists the lower bound is zero. This proves the theorem.

The construction interpolates between [bi-immunity](https://www.sciencedirect.com/science/article/pii/030439759400023C) and advised selective prediction. It proves a conditional implication. It does not supply either universal simulation. In particular the choice of a different hard language at each $d$ is essential to the argument.


## Appendix. Weighted signing


For completeness here is the weighted calculation using the [Alon–Goldreich–Håstad–Peralta construction](https://johanhastad.se/almostindep.pdf). In this lemma $s$ denotes the space parameter of the matrix.



Let $s=s(n)\ge n$ be an integer computable in space $O(s)$. A fixed deterministic procedure computes any entry of an integer matrix having $2^n$ columns and $2^s$ rows in space $O(s)$ from $1^n$, the column and row. Entries have $O(s)$ bits. Let $a=(r-1)/(2r)$ and $K=4r$. There is a sign per column computable in space $O(s)$ such that simultaneously for every nonzero row $v$,

$$
 \frac{|\langle v,h\rangle|}{\|v\|_1}
 \le K\left(\frac{s}{m(v)}\right)^a,\qquad
 m(v)=\frac{\|v\|_1^2}{\|v\|_2^2}.
 \tag{1}
$$

Here $h$ is the sign vector and $m(v)$ is the effective support. Fewer rows may be padded with zeros. A constant factor increase in $s$ allows $2^{O(s)}$ rows.

### Proof

Put $N=2^n$ and $L=(4r+6)s$. Choose independent uniform elements $u,b$ in $\mathbb F_{2^L}$ and assign

$$
 h_i=(-1)^{b\cdot u^i},\qquad 0\le i<N,
$$

with binary dot product on coefficient vectors and $u^0=1$. For every nonempty subset of indices the expected product of signs is at most $\epsilon=2^{-(4r+5)s}$ in absolute value. Averaging over $b$ gives zero unless the sum of the corresponding powers vanishes. This is a nonzero polynomial of degree below $N$, so the exceptional fraction is at most $N/2^L\le\epsilon$.

Scale a nonzero row to $w=v/\|v\|_1$. For any integer $j>0$,

$$
 \mathbb E|\langle w,h\rangle|^{2j}\le (2j/m(v))^j+\epsilon.
$$

Terms having only even multiplicities admit a pairing. Each pairing contributes at most $\|w\|_2^{2j}$ in absolute sum and there are at most $(2j)^j$ pairings. For the rest cancel even powers and use the bias estimate. The total absolute coefficient sum is one.

Set $R=m(v)/s$. For $R\le2$ inequality (1) is automatic. Otherwise put $j=\lceil 4rs/\log_2 R\rceil$. Since $2<R\le 2^n$,

$$
2j\le (8r+2)s,\qquad 4rs\le j\log_2 R\le (4r+1)s.
$$

By the moment bound, the probability of violating (1) is at most

$$
\left(\frac{2j}{K^2s}\right)^j R^{-j/r}
+\epsilon R^{2aj}\le 2^{-4s}+2^{-4s}.
$$

Indeed $2a-1=-1/r$ and $2a<1$. Summing over all rows gives strictly less than one. Varying the moment order with the support permits the same seed length at every density.

Search for the first good pair. Field arithmetic uses $O(L)$ bits. A monic irreducible polynomial of degree $L$ exists by the finite field theorem and can be found by trying monic candidates and divisors of degree at most $L/2$. Binary powering suffices for $u^i$. For each seed and row accumulate the signed sum and both norm sums in $O(s)$ bits. Raise (1) to power $2r$ and clear denominators to compare integers using only fixed powers. The search need not evaluate logarithms. Recompute the same seed to answer any requested column.

