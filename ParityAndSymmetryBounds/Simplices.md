# Lattice parity at half the period of an integral simplex

For positive integer weights $w_1,\ldots,w_n$ and $b\ge0$ write

$$
f_w(b)=\#\left\{x\in\mathbb Z_{\ge0}^n: \sum_{i=1}^n w_i x_i\le b\right\}\pmod 2 .
$$

The dimension varies, and all numbers are in binary. The axis simplex at height $b>0$ has integral vertices exactly when each $w_i$ divides $b$.

**Results.** Exact counting takes deterministic polynomial time for powers of two, even allowing repetitions. Adding a single odd weight to a list of distinct powers of two suffices for $\oplus\mathsf P$-completeness of parity. Hardness holds at height equal to the least common multiple of the weights, even when that height is exactly half the least parity period. For those instances every even dilation has odd count. A separate exact counting theorem below permits unboundedly many distinct large odd parts.

These statements give positive algorithms on specified families. They leave open membership of general lattice parity in $\mathsf{UP}$.

## The restricted partition period

Include a unit slack $w_0=1$. For $0\le i\le n$ write $w_i=p_i o_i$ with $p_i$ a power of two and $o_i$ odd. Put

$$
L=\operatorname{lcm}_{0\le i\le n} o_i,\qquad
D=2^{\lceil\log_2(\sum_{i=0}^n p_i)\rceil},\qquad P=LD .
$$

**Classical period formula.** The least period of $f_w$ is $P$, and every eventual period is a multiple of $P$. This is the characteristic-two case of the restricted partition period results of [Nijenhuis and Wilf](https://www2.math.upenn.edu/~wilf/website/periodicities.pdf) and Y. H. H. Kwong, *Minimum periods of partition functions modulo M*, Utilitas Mathematica **35** (1989), 3–8. We give the proof for a list of weights, so repeated weights and the additional slack are explicit.

The generating series over $\mathbb F_2$ is $1/F(z)$, where

$$
F(z)=\prod_{i=0}^n(1+z^{w_i})
=\prod_{i=0}^n(1+z^{o_i})^{p_i}.
$$

Each $1+z^{o_i}$ divides $1+z^L$. Hence $F(z)$ divides $(1+z^L)^D=1+z^P$. The quotient has degree $P-\sum_iw_i<P$. Dividing that quotient by $1+z^P$ repeats its coefficient vector from the start. In particular $f_w(b)=1$ whenever $P$ divides $b$, and $f_w(b)=0$ whenever the least nonnegative residue of $b$ modulo $P$ exceeds $P-\sum_i w_i$.

For any eventual period $T>0$, multiplication of the series by $1+z^T$ gives a polynomial. Thus $F$ divides $1+z^T$, so $w_i\mid T$ for every $i$, by reducing the exponent $T$ modulo $w_i$. The multiplicity of the root 1 in $F$ is $\sum_i p_i$, since every odd exponent gives a simple root before taking the power. Its multiplicity in $1+z^T$ is $2^{v_2(T)}$. It follows that both $D$ and $L$ divide $T$, hence so does $P$.

## A single exceptional weight

Let a nonempty list of distinct powers of two have largest member $M$. Adjoin one odd weight $u>1$ and set

$$
E=1+\sum_{\text{listed powers }w}w,\qquad A=2M-E.
$$

The initial 1 counts the slack. Thus $M<E\le2M$, and the set bits of $A$ are exactly the powers missing from $1,2,4,\ldots,M$ when the list of candidates is restricted to powers of two. The least common multiple of all weights is $uM$.

If $A>0$, the period formula gives $P=2uM$ since $M<E+1\le2M$. Consequently for every integer $t\ge0$,

$$
f_w(tuM)=
\begin{cases}
1 & t\ \text{even},\\
f_w(uM)& t\ \text{odd}.
\end{cases}
$$

If $A=0$, the period is $4uM$. Here the generating series for the powers and slack alone is $1/(1+z^{2M})$. For a fixed value of the exceptional coordinate the remaining right-hand side is $uq$ for some $0\le q\le tM$, with every such $q$ occurring once. Exactly the multiples of $2M$ among these $q$ contribute, because $u$ is odd. Therefore

$$
f_w(tuM)\equiv 1+\lfloor t/2\rfloor\pmod 2.
$$

## Hardness at the first integral height

**Theorem.** On the family with $A>0$, deciding whether $f_w(uM)=1$ is $\oplus\mathsf P$-complete under polynomial-time many-one reductions. The same holds for $f_w(tuM)$ for every fixed odd positive $t$.

Membership follows by guessing each coordinate in a fixed-width binary encoding for $[0,b]$, rejecting out-of-range guesses and checking the inequality. Each point has exactly one encoding.

### Binary subset sums as a source

Start with a polynomial-time predicate on fixed-length binary witnesses whose accepting count is to be taken modulo two. Unroll its computation for the polynomial time bound into a Boolean circuit by expressing successive configurations in terms of their predecessors. Use gates of fan-in at most two. For each gate forbid each inconsistent assignment to its input and output bits by a clause and require output 1 at the end. This gives a CNF of width at most three with exactly one satisfying extension per accepting witness. Include unused witness variables and add a forced variable if needed.

To obtain positive integers $a_i$ and target $T$, make a group of two items per variable for the two truth values, and a group of three items per clause for filler values 0, 1 and 2. Give each group and each clause a separate digit. An item has digit 1 in its own group and zero in other groups. Truth-value items record in each clause digit how many literal occurrences they make true. A filler contributes its value only to its own clause digit. The target has group digits 1 and clause digits 3. Choose the base larger than 3 and every possible column sum over all items. No subset can produce a carry. A subset summing to $T$ picks one item per group, and each clause with $r$ true occurrences permits exactly one filler if $1\le r\le3$ and none otherwise. Thus the number of subsets of the indexed $a_i$ summing to $T$ is the desired witness count.

### Encoding a threshold in one digit of a product

Choose the least power of two $H>\sum_i a_i+T+2$. Append the two items $H-T-1$ and 1, naming the resulting list $c_1,\ldots,c_m$. The parity of the number of subsets of the new list reaching sum at least $H$ equals the parity for exact sum $T$ in the old list. Without the offset $H-T-1$ even the entire remaining list falls short. With the offset, toggling the last unit item changes the threshold answer exactly when the original sum equals $T$.

Define

$$
R=4H,\qquad M=HR^{m+1},\qquad
A=\sum_{i=1}^m R^i,\qquad
v=1+\sum_{i=1}^m c_i R^{m+1-i}.
$$

A submask of $A$ is an integer whose set bits are a subset of those of $A$. Such a number is uniquely $X=\sum_i x_i R^i$ with $x_i\in\{0,1\}$. In the product $vX$ each base-$R$ digit before carrying is at most $1+\sum_i c_i<R$, so there are no carries. The digit at position $m+1$, numbering from zero, is exactly $\sum_i c_i x_i<2H$. Digits below it contribute less than $R^{m+1}$, and the higher digits are multiples of $4M$. It follows that

$$
\left\lfloor\frac{vX}{M}\right\rfloor
\equiv \mathbf 1_{\{\sum_i c_i x_i\ge H\}}\pmod2.
$$

### Realizing the product bit by the simplex

The odd integer $v$ satisfies $1<v<M$. Let $1\le u<M$ satisfy $uv\equiv1\pmod M$. In particular $u$ is odd and greater than one. Use $u$ as the exceptional weight and include one power $2^j$ for each set bit $j$ of $2M-A-1$. Since $0<A<M$, these powers are distinct, have largest member $M$, and give precisely the prescribed $E=2M-A$ when slack is included. Use height $uM$.

In characteristic two the series for the powers and slack is

$$
(1+z)^{-(2M-A)}
=\frac{(1+z)^A}{(1+z^M)^2}.
$$

The numerator has exactly the submasks of $A$ as its exponents, each appearing once, by repeated squaring. Thus the coefficient in degree $Mh+X$, with $0\le X<M$, is $h+1$ modulo two for a submask $X$, and zero otherwise.

As the exceptional coordinate varies from 0 to $M$, we sum these coefficients at $uq$ for $0\le q\le M$. The endpoint $q=M$ contributes $u+1\equiv0\pmod2$. For each submask $X$ there is exactly one $0\le q<M$ with $uq\equiv X\pmod M$. Namely $q$ is the least nonnegative residue of $vX$. At this $q$,

$$
h=\frac{uq-X}{M}
=\frac{uv-1}{M}X-u\left\lfloor\frac{vX}{M}\right\rfloor
\equiv\left\lfloor\frac{vX}{M}\right\rfloor\pmod2,
$$

since $X$ is even and $u$ odd. The constant terms in $h+1$ cancel over the $2^m$ submasks. The remaining parity is the threshold parity already proved equal to the original witness parity.

The digit encodings have polynomial bit length. In particular $\log_2 M=O(m\log H)$, the inversion uses the extended Euclidean algorithm, and the number of output weights is at most $2+\log_2 M$. Every intercept is integral. The dilation formula completes the proof for every fixed odd $t$.

## Exact counting with large odd parts

**Theorem.** Fix a positive integer $k$ and take the digit bound $C\ge1$ to include unit slack. Suppose $b<R^k$ for $R=2^t$, $t\ge1$. Discard weights larger than $b$. For each remaining weight, suppose its odd part $u_i$ has the expansion

$$
u_i=\sum_{h=0}^{k-1} a_{ih}R^h,\qquad 0\le a_{ih}<R,\qquad a_{ih}\le C .
$$

The exact integer count is computable in time polynomial in the input length and $C$ for fixed $k$. In particular, polynomially bounded digits suffice in unbounded dimension. This includes powers of two with repetitions by taking $k=1$, and permits unboundedly many distinct odd parts of exponential magnitude. For instance, with $k=2$ the odd parts may have the form $1+jR$ for polynomially bounded positive $j<R$.

If $b=0$ the only point is the origin. Otherwise one may restrict $t$ to the bit length of $b$ or less. A larger base uses only the lowest slot for every relevant odd part, so this restriction preserves the digit bound. If no base is supplied, one can inspect all these choices and minimize the largest digit among those satisfying $b<R^k$.

### Reduction to vectors of small digits

Add a unit slack, obtaining an equality. Expand every nonnegative coordinate in binary. For a weight $2^{s_i}u_i$, the available bits correspond to items $2^j u_i$ for $j\ge s_i$ with $2^j u_i\le b$. Retain each item separately, including repetitions across coordinates. The resulting number $F$ of items is at most the number of coordinates including slack times the bit length of $b$. Binary expansion and the uniqueness of slack give a bijection between lattice points and subsets of these indexed items with total $b$.

Write $j=qt+r$ with $0\le r<t$. Each item equals $2^r\sum_{h=0}^{k-1}v_hR^h$ where the vector $v$ consists of the digits of $u_i$ shifted up $q$ slots and filled with zeros. Every entry lies in $[0,C]$. No nonzero shifted digit lies beyond slot $k-1$ since the item is at most $b<R^k$.

### Carries between base-$R$ slots

Write $b=\sum_h b_h R^h$ in the same base. For a subset of items let $s_h$ be the sum of their contributions $2^r v_h$ in slot $h$ before carrying. Then $0\le s_h\le FC(R-1)$. The subset sums to $b$ exactly when there are carries satisfying

$$
c_0=c_k=0,\qquad
s_h+c_h=b_h+R c_{h+1}\qquad(0\le h<k).
$$

These carries are unique for a successful subset, by ordinary integer division one slot at a time. Induction using $s_h\le FC(R-1)$ gives $0\le c_h\le FC$. Enumerate the at most $(FC+1)^{k-1}$ possible internal carry vectors. Each gives a prescribed vector target $g_h=b_h+R c_{h+1}-c_h$ for the sums $s_h$.

### Binary carries within all slots simultaneously

For a fixed target $g$, count subsets of the vector items $2^r v$ with sum $g$. Begin with vector state $-g$ of multiplicity one. At layer $r=0,\ldots,t-1$, take the items with that exponent one by one. For each state $z$ and each such item, send its multiplicity to both $z$ and $z+v$, adding multiplicities at equal states. After all items of the layer, discard states with any odd coordinate and divide every remaining state by two. Count only the zero state at the end.

Indeed the state before layer $r$ for a surviving partial subset is

$$
2^{-r}\left(-g+\sum_{\text{selected items of exponent }j<r}2^jv\right).
$$

Unprocessed contributions are divisible by $2^r$ coordinatewise. Thus all successful subsets survive every divisibility test, and final state zero means equality with $g$.

Before layer $r$ each state lies in the translate $-2^{-r}g+[0,FC]^k$. During the layer the box widens to at most $2FC$ per coordinate. There are at most $(2FC+1)^k$ integer states at once, each with multiplicity at most $2^F$. The state coordinates have polynomial bit length in the input and the bit length of $C$. Summing the final counts over the interslot carries counts each successful subset exactly once. The stated time bound follows.
