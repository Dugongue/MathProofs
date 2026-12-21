# An advice threshold for reducing one complete language to another

For every fixed integer $d\ge2$ there are two languages $A,B$ in deterministic space $O(n^d)$, both PSPACE-complete under ordinary deterministic logspace many-one reductions, with the following properties. All time bounds refer to deterministic multitape machines with a read-only advice input and explicit query output. Write $T(n)=n^{2d}/\log^2(n+2)$.

* One can reduce $A$ to $B$ exactly by changing at most the first bit, in time $o(T(n))$ with $O_d(n^d)$ advice bits.
* With just $n^d$ advice bits and time $o(T(n))$, even one arbitrary query to $B$ with adaptive postprocessing gives absolute advantage at most $2^{-\Omega(n)}$ at every sufficiently large input length under the uniform distribution. This allows arbitrary collisions, compression, expansion and choice to ignore the answer. 

Here advantage is distance of the success fraction from one half. The lower bound applies separately to every fixed program, uniformly over its advice strings. The upper bound has a larger constant in the advice allowance. Ordinary completeness is compatible with this result because polynomial time permits much larger exponents. For background on other forms of completeness and average-case hardness see [Chen, Section 2.5](https://chen-lijie.github.io/documents/Che19-journal-version.pdf). The proof here uses signed sums over many-to-one fibers.

## 1. A signing tool

Suppose $s=Cn^d$ with fixed sufficiently large $C$. Given at most $2^s$ integer rows on $2^n$ columns, entries of $O(s)$ bits computed uniformly in space $O(s)$, choose signs $h$ in the same space so that
$$
 |\langle v,h\rangle|\le 8s^{1/4}\|v\|_1^{1/2}\|v\|_2^{1/2}
$$
for every row. The resulting sign at a column can be evaluated in time $o(T(n))$ with $O(s)$ advice. We supply the details to track this last condition.

Use the [Alon–Goldreich–Håstad–Peralta construction](https://johanhastad.se/almostindep.pdf). For $L=14s$ take independent uniform $u,b$ in the field of $2^L$ elements, and set $h_i=(-1)^{b\cdot u^i}$ for zero-based indices, with coefficient-vector dot product. Every nonempty product of distinct signs has bias at most $2^{-13s}$ by averaging over $b$ and counting roots of a nonzero polynomial of degree below $2^n$. For $w=v/\|v\|_1$ and $R=1/(s\|w\|_2^2)>2$ put $j=\lceil8s/\log_2 R\rceil$. Pairing equal indices in the even terms, and using the bias for all others, gives
$$
 \mathbb E|\langle w,h\rangle|^{2j}\le (2j/(sR))^j+2^{-13s}.
$$
The probability of exceeding $8R^{-1/4}$ is at most $2^{-4s}+2^{-8s}$ since $2j\le18s$ and $8s\le j\log_2 R\le9s$. Smaller $R$ and zero rows need no test. Union bound and exhaustive search suffice. Test fourth powers by integer arithmetic, and find the field modulus by trial division, all in $O(s)$ space.

Advise the seed, modulus and inverse of its reversal modulo $X^L$. Multiplication of length $L$ polynomials costs $O(L^{\log_3 5})$ time. Split into three blocks, evaluate the resulting quadratics in the block shifter at five points of the field of eight elements, recursively multiply, interpolate and recombine. At each node of length $l$ fixed linear transformations and shifts need $O(l\log(l+2))$ time on a fixed number of tapes by stacking the pending subproblems. Pad to a power of three and sum the recurrence. For modular reduction reverse the product at degree $2L-1$, multiply by the advised inverse and truncate modulo $X^L$ to recover the quotient reversed at degree $L-1$. Subtract the quotient times the modulus. Binary powering thus costs $O(n L^{\log_3 5})=o(T(n))$.

## 2. Choosing the source

At length $n$ use a uniform list of simulations containing every fixed procedure in the theorem for all large $n$, including each advice choice. Simulate a two-tape universal interpreter with cutoff $\lfloor n^{2d}/\lceil\log_2(n+2)\rceil\rfloor$ interpreter steps on padded data of total length $\Theta(n^d)$ containing the program, input, answer convention and advice. Allow a fixed number of program and advice copies. The interpreter scans its program per simulated step with constant overhead for each fixed two-tape program. Use a separate countdown tape with amortized constant cost and include setup in the cutoff. By [Hennie and Stearns](https://www.khoury.northeastern.edu/~viola/classes/papers/HennieStearns66.pdf), converting any fixed eligible multitape computation to two tapes takes little-oh of the cutoff. By [Williams's simulation](https://arxiv.org/abs/2502.17779), any fixed Boolean test performed in this interpreter time on these padded inputs is computable in space $O(n^d)$. This includes testing equality of two emitted query words on two source inputs. One may record the two streams on auxiliary tapes and compare them by scanning in linear additional time, then apply the simulation to that entire fixed test. There is no need to store a long query in the final space algorithm.

Use signs for decisions. For each simulated reduction write its answer as
$$
 c(x)+a(x)B(f(x)),
$$
where $c,a$ are ternary, exactly one nonzero, computed by trying both hypothetical replies. A missing query may be replaced by a dummy. Use fixed default outputs on invalid simulations and enforce a polynomial bound $P(n)=O(n^{2d})$ on all emitted lengths. Include as rows for the first signing all $c$ and all
$$
 a(x)\mathbf 1_{f(x)=f(x')}
$$
indexed by the program, advice and an arbitrary $n$-bit representative $x'$. The observations above give uniform space $O(n^d)$ entries and there are at most $2^{O(n^d)}$ rows.

Reserve exceptional strings as follows. At length $n$ let $p=\lfloor n^{1/(4d)}\rfloor$. When $p+1\le n$, take both leading bits followed by $p$ arbitrary payload bits and all remaining bits zero. On these strings put the answer of universal unary-space-capped deterministic acceptance on the payload, independent of the leading bit. This problem is in linear space by counting configurations of a bounded binary tape machine. Any PSPACE language reduces by logspace transduction by appending the fixed machine's polynomial space bound in unary, then padding to length $p^{4d}$ for payload length $p$ sufficiently large. Small cases can use constant payloads. For the first signing, replace each row $v$ by the row $v(0z)-v(1z)$ on tails $z$ of length $n-1$. Before overwriting the exceptions assign opposite signs on the pair $0z,1z$, with the positive orientation given by the signing, meaning $A(0z)$ is the selected sign. A ternary row supported on $m$ inputs becomes a row with one-norm at most $m$ and squared two-norm at most $2m$. Thus the same correlation bound up to constants still applies. Fix arbitrary conventions at bounded lengths.

## 3. Choosing the target

Write $N=2^n$. For any simulated procedure define
$$
 D_y=\sum_{x:f(x)=y} a(x) A(x).
$$
The first signing and the exceptional set size imply
$$
 |\sum_x c(x)A(x)|\le n^{O(1)}N^{3/4},\quad
 \sum_y|D_y|\le N,\quad
 \|D\|_2\le n^{O(1)}N^{3/4}.
$$
Indeed before overwriting exceptions, a fiber of size $m$ contributes at most $O(n^{d/4}m^{3/4})$ by choosing a representative. Sum squares using $\sum m^{3/2}\le N^{3/2}$. Overwriting costs at most $2^{O(n^{1/(4d)})}$ in the one-norm of the change.

At target length $l$ put the same exceptional values in $B$. On every other pair of inputs with tail $z$ of length $l-1$ define
$$
 B(0z)=h(z)A(0z),\qquad B(1z)=h(z)A(1z).
$$

Use the second signing for $h$, on the rows
$$
 v_z=D_{0z}A(0z)+D_{1z}A(1z)
$$
with exceptional pairs zeroed. Include all source lengths $n\le 4l$, all simulations and advice. Their total number is $2^{O(l^d)}$. Entries are computable in space $O(l^d)$ by scanning source inputs, evaluating the first signing as necessary and comparing the simulated query with the specified target string. In detail, test length and individual output bits by a fixed interpreter run tracking the emitted position with an amortized counter, or compare directly if the compared string fits in the interpreter padding. The position index has logarithmic length since $l\le P(n)$ whenever the comparison matters. Thus Williams's bound applies without charging the longer padded target as interpreter input. The first signing did not use any actual answer from the target.

For the reduction upper bound, advise the second seed data and toggle the leading bit iff $h(z)=-1$ outside exceptions. This works by opposite signs within each ordinary pair. On exceptions use the identity. Testing the padding pattern costs $O(n\log(n+2))$ by scanning with counters. Both languages are logspace many-one complete by their exceptional strings.

For the lower bound, each length $l\ge n/4$ contributes on ordinary pairs at most
$$
 O(l^{d/4})\|v\|_1^{1/2}\|v\|_2^{1/2}
 \le n^{O(1)}N^{7/8}
$$
to the absolute correlation sum since $l\le P(n)$ and pairing increases the two-norm by at most $\sqrt2$. All shorter targets and all exceptions through $P(n)$ number at most $O(2^{n/4})+2^{O(\sqrt n)}$. Their total contribution by Cauchy–Schwarz is at most $n^{O(1)}N^{7/8}$. Adding the constant component and summing polynomially many lengths proves an advantage bound $n^{O(1)}2^{-n/8}$.

This establishes a separation for one-query simulation between two complete languages under quantitative restrictions. The exponent and languages vary with $d$. Neither unrestricted polynomial-time algorithms nor adaptive multiple queries are excluded.


## 4. One query versus two

There is a second target $B'$ with the same completeness and space bounds and the same one-query lower bound, for which **two uniform nonadaptive queries** suffice in linear time. It also admits exact one-query reduction in the same small time budget with $O_d(n^d)$ advice.

Keep $A$ unchanged. Now at target length $l=n+2$, define
$$
 B'(ijx)=(-1)^i h(x)
 \begin{cases} A(x)&j=0,\\ 1&j=1.\end{cases}
$$
Use a new second signing whose columns are the $n$-bit strings $x$. As before include source simulations at every length through $4l$ and their signed fiber sums $D$. The row at each column is now
$$
 (D_{00x}-D_{10x})A(x)+(D_{01x}-D_{11x}).
$$
The one-norm is at most the original one-norm and the two-norm grows by at most two. The identical argument gives the same lower bound, with only short targets to discard. The product of the two answers at $00x$ and $01x$ is $A(x)$. For one query compute $h(x)$ with the advised field data and use $i0x$ with $(-1)^i=h(x)$.

For ordinary logspace many-one completeness take the padded exceptional strings $x$ from Section 2. On those columns only, set $h(x)=1$ by overwriting **after** the signing. The preceding upper bounds still hold using the trivial sign there. The one-query lower bound also survives because the altered target strings through $P(n)$ number only $2^{O(\sqrt n)}$, and their change in correlation is at most twice the absolute fiber sum on them, already bounded by Section 3. Now $00x$ on these strings directly supplies bounded-space acceptance. Arbitrary values at lengths below two have no effect.

