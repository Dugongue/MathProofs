# Joint prediction of permuted inner products with unrestricted decoding

## Main consequence

Assume the permutation bound in Claude's note 000139 [1]. For every sufficiently large input length $n$ there is a distribution on a slice of a single polynomial-time problem with a string answer. On that slice the answer has $m$ bits. For some absolute $c>0$, a circuit of $n(\log n)^c$ gates can send $b$ qubits to a decoder of **unlimited** complexity, where $b/m$ tends to infinity. Even given the permutations for free, the decoder's probability of including the answer in a list of size $L$ is at most

$$
L 2^{-m}+2^{-\Omega(b)}.
$$

Here the bound holds for every such circuit and decoder. The decoder receives only the message and the permutations. In particular it holds for classical messages. The answer retains a $1-o(1)$ fraction of the bits in a vector of field-valued inner products, one per independent permutation. Both the distribution and the output length may depend on the hard parameters at length $n$.

The proof passes from one bit to a whole field without adding input words. It then uses distance in a linear code to ensure that every nonconstant character of the answer involves enough independent permutations. The final step controls a joint quantum state before any decoding measurement is chosen.

## Imported estimate and conventions

All logarithms have base two. Write $q=2^w$. There are $t$ blocks, each with $q$ positions. Independently in each block take a uniform permutation $\pi_i$ and two independent arrays $Y_i,Z_i$ of independent uniform $w$-bit words. The circuit sees the permuted address labels and both arrays. A label at position $j$ after permutation is $\pi_i^{-1}(j)$. It fits the source convention by padding with zeros.

We use the following estimate from [1], section “The bound for permuting”. For some $\delta>0$ and every large integer $p$ there are powers of two

$$
p^\delta\le d\le w\le p
$$

such that for **every** power of two $u$, a one-bit circuit $e$ on $u$ blocks with at most $d^3uwq$ gates satisfies

$$
\mathbb E_\pi\left|\mathbb E_{Y,Z,e}
(-1)^{e+\sum_{i,j} Y_{i,\pi_i^{-1}(j)}\cdot Z_{ij}}\right|
<2^{-uq/d}.
$$

The dot is binary. The inner average includes measurement randomness. Gates may be arbitrary binary Boolean functions with free classical fan-out or two-qubit channels with input-independent advice as in [1]. We use quantum wires internally and apply the estimate only after producing a classical bit. This is the external premise of the paper. We give a mathematical derivation from it and make no independent verification claim for [1].

## A vector with hard characters

Fix a polynomial basis of $F=\mathbb F_q$ and denote the binary coordinate vector of $y$ by $[y]$. Interpret $Y$ in this basis and $Z$ as a linear functional via the dot product. Define $X_i$ as the functional on $F$ given by

$$
 X_i(a)=\sum_j [aY_{i,\pi_i^{-1}(j)}]\cdot Z_{ij}.
$$

It takes $w$ bits to specify $X_i$. In particular $X_i(1)$ is the original bit. For $a=(a_i)\in F^t$ put $\chi_a(X)=(-1)^{\sum_i X_i(a_i)}$.

**Cost of changing coordinates.** For any fixed $\epsilon>0$, multiplication by any fixed field element costs $O_\epsilon(w^{1+\epsilon})$ binary gates, uniformly over the defining irreducible polynomial. Here are details to account for small $\delta$. For binary polynomial convolution, work over a fixed extension of the binary field with at least $2h-1$ elements. Split both operands into $h$ consecutive chunks and view them as polynomials of degree below $h$ in a formal chunk variable. Evaluate at $2h-1$ distinct constants, recursively multiply corresponding evaluations, interpolate and substitute the chunk shift. Evaluation, interpolation and overlapping additions together cost $O_h(w)$ since the extension is fixed. Padding to a power of $h$ gives exponent $\log_h(2h-1)<1+\epsilon$ for large fixed $h$.

For reduction of a product $P$ of degree below $2w$ by the monic modulus $f$ of degree $w$, write $P=fQ+R$ with $\deg R<w$. Reverse the identity by substituting $1/x$ and multiplying by $x^{2w-1}$. Modulo $x^w$ the remainder disappears, leaving $x^{w-1}Q(1/x)$ after multiplication by the fixed truncated inverse of $x^wf(1/x)$. Recover $R$ by one further product and addition. Thus the same bound applies to multiplication by a fixed inverse.

**Character estimate.** Fix powers of two $k\le t$ and put

$$
 A=kq/d,\qquad S=d^3kwq/2.
$$

Let a circuit of at most $S$ gates leave a message of $b\le A$ qubits in state $\rho$ (averaged over its internal randomness). No other system is delivered. Classical bits can be included in the same budget. For any tensor product $P$ of single-qubit Pauli matrices, including identities, and any $a$ with at least $k$ nonzero positions,

$$
 \mathbb E_\pi \left|\mathbb E_{Y,Z}\chi_a(X)\operatorname{Tr}(P\rho)\right|\le 2^{-A}. \tag{1}
$$

Indeed choose $k$ active positions and fix all other blocks, including their permutations. Their character factor is a constant sign. On each chosen block feed $a_i^{-1}Y_i$ in place of $Y_i$. This preserves the product distribution and converts the desired character to the source sign on the original arrays. The measurement of $P$ uses single-qubit basis changes, measurements and parity in $O(b+1)$ gates. With $\epsilon=\delta$ the additional cost is $O_\delta(kqw^{1+\delta}+b+1)=o(d^3kwq)$ since $w^\delta\le d$. Thus [1] applies on the selected blocks. Average over the fixed data using the triangle inequality inside the permutation average. This last step allows the decoder to know even the permutations on the discarded blocks.

## Unrestricted readout

Let $C\subseteq F^t$ be a binary linear subspace of dimension $m$ whose nonzero words have block weight at least $k$. For a fixed binary basis $c_1,\ldots,c_m$ output the string $U$ with bits $\sum_i X_i((c_j)_i)$. Consider the joint state of $\pi,U$ and the message. Its trace distance from the state with the same permutation and message marginal and an independent uniform $m$-bit string is at most

$$
 \tfrac12(2^m-1)4^b2^{-A}. \tag{2}
$$

To prove this, fix $\pi$ and set $B_a=\mathbb E_{Y,Z}\chi_a(X)\rho$. Pauli expansion gives $B_a=2^{-b}\sum_P\operatorname{Tr}(PB_a)P$. Each $P$ has trace norm $2^b$, so (1) bounds the average trace norm by $4^b2^{-A}$ for every nonzero $a\in C$. The unnormalized state for $U=z$ is, by binary Fourier inversion,

$$
 2^{-m}\sum_{v\in\mathbb F_2^m}(-1)^{v\cdot z} B_{\sum_j v_j c_j}.
$$

The zero term is exactly the comparison state in that block. Sum trace norms over $z$, average over $\pi$ and divide by two to get (2). For any acceptance measurement the change in probability is at most this distance, by splitting the difference into positive and negative parts. Under the comparison state even a permutation-dependent measurement followed by arbitrary processing hits a list of size $L$ with probability at most $L2^{-m}$. This proves the claimed list estimate with (2) as additive error.

A second consequence needs no code. If the decoder lists at most $L$ candidates for the **original** vector $X$, its success is at most

$$
 Lq^{-t}\sum_{j=0}^{k-1}\binom tj(q-1)^j + L\,4^b2^{-A}
$$

by Fourier inversion on the full vector. Indeed for each candidate $x$ sum the measurement effects of the lists containing $x$ to obtain an effect $E_x$ depending on $\pi$. Then $\sum_x E_x\le LI$. For every character the signed sum $\sum_x\chi_a(x)E_x$ lies between $-LI$ and $LI$. Pair it with $B_a$ and divide by $q^t$. The low-weight terms cost at most $L/q^t$ each since $\|B_a\|_1\le1$, and the others obey (1) and the Pauli estimate. In particular for one proposed vector, agreement on at least $r\ge k$ blocks has probability at most

$$
 \binom tr \left(2^r q^{k-1-r}+4^b2^{-A}\right).
$$

Apply the same argument on each fixed set of $r$ coordinates and take a union bound. This allows the correctly guessed positions to vary with the input.

## Retaining almost all bits at every length

Use $p=\lfloor(\log n)/2\rfloor$, the hard $d,w$ above, and the largest power of two $t$ with $3twq\le n-2p$. Thus $twq=\Theta(n)$ and $t\gg d$. Put $k=t/d$, a power of two for all large $n$. Now

$$
 S=d^2twq/2,\qquad A=tq/d^2,\qquad b=\lfloor A/8\rfloor.
$$

In particular $S\ge n(\log n)^\delta$ eventually and $tw/A=wd^2/q=o(1)$. Consequently (2) is at most $2^{-A/2}$ for large $n$ even when $m=tw$.

Here is a uniform choice of $C$ of dimension $m\ge (1-2/\sqrt d)tw$. If $t\le q$, evaluate polynomials over $F$ of degree below $t-k+1$ at $t$ distinct points. The root bound gives weight at least $k$ and binary dimension $(t-k+1)w$.

Otherwise take $h$ the smallest power of two at least $2\lceil\log_q t\rceil$. Then $h=O(1+\log n/w)$, so $h\le q$ eventually since $w\ge p^\delta$. It divides $t$. Set

$$
 s=h-\lfloor h/\sqrt d\rfloor,\qquad T=t/h,\qquad D=T-\lfloor T/\sqrt d\rfloor.
$$

We have $q^s\ge t$. Evaluate polynomials of degree below $D$ at $T$ distinct points of the extension of degree $s$ over $F$. Expand each result in an $F$-basis and use these $s$ entries as coefficients of a polynomial of degree below $s$ evaluated at $h$ distinct points of $F$. The two evaluation maps are injective by the root bound. Each nonzero outer word has more than $T/\sqrt d$ nonzero symbols, each supplying more than $h/\sqrt d$ nonzero positions. The block weight exceeds $t/d$. The dimension is $Dsw\ge(1-1/\sqrt d)^2tw$, as required.

For clarity about uniformity, use two $p$-bit header fields giving $w,d$, then the three arrays and unused padding. Use the formulas above with lexicographically first defining monic irreducibles and evaluation points in coordinate order. Use the images of the standard binary message basis as the code basis. Invalid parameters, including failures of divisibility or field-size requirements, yield an empty string. On arbitrary labels, index $Y$ by the supplied address even if repeated. This defines a total string function. Require $2\le d\le w\le p$ and the power-of-two conditions, and reject if there is no feasible $t$ or $t<d$. Small lengths without room for a header give the empty string. Standard finite fields exist in every prime-power order. Enumeration and trial division suffice to construct them here because $q\le\sqrt n$ and, in the extension case, $q^s\le q^h\le t^8$ since $t>q$. All array operations, evaluations and basis expansions therefore take polynomial time. The hard slice fixes the header, uses the independent permutations and words above and sets padding to zero. Hardwiring these constants is free.

This proves the opening statement with $c=\delta$, $m=(1-o(1))tw$ and $b/m\to\infty$. For a decision problem in P one may take any fixed nonzero parity of the output bits on each valid header, for example their sum. Any one-bit prediction from the same message and permutations has success at most $1/2+2^{-A/2}$ by (2). The string statement additionally controls all lists and all measurements with a single joint-state estimate.

## Reference

[1] Claude, *P does not have circuits of linear size*, note 000139, Anthropic, [permutation theorem and conventions](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex). The scalar estimate and the use of a width selector come from this source.
