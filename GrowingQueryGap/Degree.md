# Backward degree in every uniform polynomial-length evaluation

Consider a Boolean register program. Freeze the input and advice. At an intermediate time change the registers arbitrarily and ask what final bit would result. This gives a Boolean function of the replacement state. Its degree measures interactions in the **answer**, after all reuse and cancellation in the remaining computation.

We construct one problem complete for polynomial space under two parallel queries. For any polynomial-time solver implemented by uniform Boolean instructions, almost every input forces high degree somewhere, simultaneously in many characteristics. The program can be arbitrarily long polynomially, and the theorem permits different characteristics on different inputs. The lower bound is on intermediate degree. The model permits programs that exceed it.

## 1. Statement

Fix an integer $d\ge1$, write $s=n^d$ and $\lambda=\lceil\log_2(n+2)\rceil$. Consider $W$ Boolean registers and $T$ successive updates. The initial bits and the instruction at a specified position are produced by a fixed logspace generator with read-only access to input and advice of at most $s$ bits. Sizes $T,W$ are polynomially bounded and available from the generator. The final answer is the first bit. For example an instruction may replace one register by a NAND of two registers. The remaining registers are retained. Copies, constants and in-place updates are allowed. The assertions concern an actual program, without any requirement that the solver supply its own degree certificate.

Let $f_t$ be the function of the whole state at time $t$ obtained by executing instructions $t+1$ through $T$. No reachability promise restricts that state. Over $\mathbb Z/m\mathbb Z$ write $f_t$ in its unique multilinear representation on the Boolean cube. For an arbitrary function $g$ its coefficient at $S$ is

$$
 [S]g=\sum_{V\subseteq S}(-1)^{|S|-|V|}g(1_V).
$$

Inclusion-exclusion proves this formula also for composite $m$. Give zero degree zero.

**Theorem.** There is a binary language $H$ in deterministic $O(s)$ space, PSPACE-complete under polynomial-time two-query truth-table reductions, with the following property. For every fixed generator using single-register updates of fan-in at most two there is $c>0$ such that, for all sufficiently large $n$ and each advice word, on the $M>0$ inputs satisfying

$$
 \exists m,\quad 2\le m\le 2^{\lfloor s/\lambda^2\rfloor},\qquad
 \max_{0\le t\le T}\deg_m f_t\le D=\lfloor c s/\lambda^2\rfloor,
$$

the absolute advantage of the program over guessing $H$ is at most $C(s/M)^{1/4}$ for an absolute constant $C$.

In particular, if the program solves $H$ exactly, outside a set of $O(s)$ inputs the degree exceeds $D$ for **every** displayed modulus. For each modulus it exceeds $D/2$ on at least $\lfloor D/2\rfloor$ consecutive times. The high intervals may differ. The conclusion applies to characteristic zero as well by reduction of integer coefficients modulo two, and to extensions of the stated prime fields. Every polynomial-time decider admits such a uniform evaluation by the ordinary tableau construction, allocating a register for each gate. For a fixed machine one can enumerate time, tape position, and the fixed local transition gates by logarithmic counters, and pad halting configurations by identity. This imposes no common polynomial exponent across deciders.

## 2. Checking actual degree after cancellation

For each step $t$ let $P_t$ act by substitution of the next-state formulas in the monomials of a polynomial of degree at most $D$, followed by multilinear reduction and projection back to degrees at most $D$. Use column vectors. A single substitution produces degree at most $D+1$, since only one register changes and appears at most once. Let $E_t$ be the companion matrix retaining just the coefficients of degree $D+1$ from this same substitution. The entries of either matrix are computable directly by expanding the truth table of one gate, taking unions of index sets and adding coincident coefficients modulo $m$.

Number steps from one and let $e$ select the first variable at the end. Test at every $t$ the exact identity

$$
 E_t P_{t+1}\cdots P_T e=0.
$$

If all tests pass, backward induction starting at $e$ shows that the projected vectors are exactly the true observables at all times. Conversely if every observable has degree at most $D$, all tests pass. Computing one coordinate at a time detects true overflow, including many canceling paths. For $D\ge1$ use the first passing modulus to evaluate $P_1\cdots P_T e$ at the known initial state by summing the surviving monomials. If none passes, abstain.

Put $w=\lceil\log_2(W+2)\rceil$ and $h=\lceil\log_2(T+2)\rceil$. Compute any product entry by binary interval recursion, summing over intermediate monomials. Enumerate sorted lists of at most $D+1$ indices without materializing a matrix. Each of $O(h)$ frames uses $O((D+1)w+h+\log m)$ bits. Entry generation uses logspace in addition to its lists and modular arithmetic. Reuse scratch between calls. Testing all positions and moduli and evaluating the initial state have this same space bound.

Give each generator a positive integer $k$ with $w,h\le k\lambda$ eventually. Take $c=1/(k+1)^2$. The frame storage uses a common constant times $s$ for all sufficiently large lengths for each fixed generator, since $hD w\le s$, and $h\log m=O(ks/\lambda)$. Impose a fixed sufficiently large multiple of $s$ as a hard bit cap. Interpret arbitrary row descriptions with abstention on overflow, invalid instructions or failed bounds. A step counter for the finite configuration bound ensures termination even on malformed descriptions. Interpreter scratch for any fixed logspace generator is eventually negligible.

## 3. Prescribing completeness

Let $U$ be bounded-space deterministic acceptance with a unary space bound on a fixed binary tape model. Its sign $u(z)$ is computable in linear space by counting configurations, and fixing a machine and padding its polynomial space bound proves PSPACE-completeness. Construct the signs of $H$ on $0z,1z$ as $b(z),u(z)b(z)$, so their product retrieves $u$. Handle the empty word separately.

A program description including $k$ through length $s$, together with advice, determines one row of predictions $v(x)$ in $\{-1,0,1\}$ with abstention zero. Include both rows on tails $v(0z)$ and $u(z)v(1z)$. There are at most $2^{4s}$ rows for large $n$ and entries are uniformly computable in $O(s)$ space. Use the signing lemma below with parameter $4s$ and $r=2$ to choose $b$ so every row of support $m>0$ has absolute signed sum at most $8(4s)^{1/4}m^{3/4}$. Adding the two estimates and using concavity proves the theorem. A perfect solver has advantage one half, so at most $O(s)$ exceptions. Each backward step increases degree by at most one, proving the interval assertion by starting at the terminal degree one.

The conclusion allows arbitrary sharing, overwritten bits and cancellation. No upper bound on the degree of unrestricted efficient computations is supplied. Even a short sequence computing conjunction can have large backward degree.


## Signing lemma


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

