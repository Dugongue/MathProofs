# Thin additive bases, finite tests and the cost of digit constructions

**Catalogue 570 · partial result.** For [Erdős problem 1192](https://www.erdosproblems.com/1192) fix $r\ge3$. Count ordered representations, allowing repetition. We reduce the question to uniform boundedness of a computable sequence of finite minima, construct a computable asymptotic basis with second moment $O_r(x\log(2x))$, and show that the logarithm is necessary for a class of digit constructions. The desired $O_r(x)$ for general bases remains open here.

For comparison see [the discussion of mixed terms in a working report on problem 1192](https://erdosproblemaday.com/report/1192). We take a norm before raising it to a power. Geometric growth then absorbs all mixed terms at once.

## 1. The finite decision tests

Let $p$ be the least prime greater than $r$, put $q=p^r$, and take $N=q^m$, $m\ge1$. In a finite cyclic group or in the integers let $D_r(B)$ count ordered pairs of $r$-tuples from $B$ with equal sums in the ambient group. Define
$$
 c_m=\frac1N\min\{D_r(B): B\subseteq\mathbb Z/N\mathbb Z,\quad rB=\mathbb Z/N\mathbb Z\}.
$$
Here $rB$ denotes the sumset. Each minimum is computable by finite enumeration.

**Equivalence.** A positive answer for this $r$ is equivalent to $\sup_m c_m<\infty$. Moreover, if any such infinite basis exists, there is a computable one.

Suppose first $A$ is an asymptotic basis with $\sum_{n\le x} f_r(n)^2\le Cx$ for all large $x$, where $f_r$ is its representation function. For large $N$ all the sums in $[N,2N)$ occur using $A\cap[1,2N]$. Reduce these summands modulo $N$ and keep one representative per residue. The resulting set is a cyclic basis. Its modular energy is at most $(2r+1)$ times the integer energy of the representatives by Cauchy–Schwarz, since at most $2r+1$ possible sums reduce to one residue. The latter energy is at most $2rCN$.

Conversely take a minimizing $B_m$ lifted to $[0,N)$ and form the block
$$
 A_m=\bigcup_{j=1}^{2rq}(B_m+jN).
$$
Every integer $t$ with $2rN\le t<2rqN$ occurs in $rA_m$. First choose a sum $s$ of $r$ elements of $B_m$ congruent to $t$. Then $r\le(t-s)/N\le 2rq-1$, so add $N$ to each summand and put the rest of the shift on the first. These intervals cover a tail.

For an integer set $B$ write $P_B(\theta)=\sum_{b\in B}e^{2\pi i b\theta}$. Orthogonality gives $\|P_B\|_{2r}^{2r}=D_r(B)$ on the unit circle with probability measure. The integer energy of $B_m$ is at most $Nc_m$. Put $A=\bigcup_{m\ge1}A_m$. For $x\ge q$ let $L=\lfloor\log_q x\rfloor$. Only blocks through $L$ meet $[1,x]$. Counting tuples with multiplicity can only increase energy. Thus
$$
\begin{aligned}
\left(\sum_{n\le x} f_r(n)^2\right)^{1/(2r)}
&\le \left\|\sum_{m=1}^L P_{A_m}\right\|_{2r}\\
&\le 2rq\sum_{m=1}^L(q^m c_m)^{1/(2r)}
\le C_r x^{1/(2r)}\max_{m\le L} c_m^{1/(2r)}.
\end{aligned}
$$
This also holds with any chosen cyclic bases and their normalized energies. Choosing the first minimizer in lexicographic order makes membership decidable with no upper bound on the $c_m$ supplied. If the original question has a positive answer, this very algorithm works. Also, for each proposed uniform rational constant, failure has a finite, exhaustively verifiable witness $m$.

## 2. An upper bound linear in the number of digit rounds

Use $rm$ base-$p$ digits, least significant first. In each round of $r$ positions, type $i$ owns position $i$, for $1\le i\le r$. A word of type $i$ has an arbitrary digit at each of its own positions. At any other position its digit is a fixed function of its earlier owned digits. There are $p^m$ words of each type. For any such tables, adding one word of each type represents every residue modulo $N$. At each position all digits except the owner's are already known and the carry is known, so there is a unique choice.

For a fixed type $i$, choose all table entries independently uniformly in $\mathbb F_p$, using a separate table at each unowned position. Choose two independent ordered $r$-tuples of words by choosing all owned digits independently uniformly. Let $t$ be the number of initial rounds for which the two multisets of owned prefixes agree, up to the first discrepancy, or $m$ if there is none. Prefix multisets that disagree never agree again, by truncation. Agreement through $s$ rounds has probability at most $r!p^{-rs}$ by matching the two lists with a permutation.

When $t=s<m$, ignore all sum constraints through round $s+1$. In every subsequent round, at an owned position a fresh uniform digit makes equality of the two sum digits have conditional probability $1/p$, including the carries from earlier positions. At an unowned position the two multisets of earlier owned prefixes differ. At least one fresh table entry therefore occurs with nonzero signed multiplicity between $-r$ and $r$. Since $p>r$, the conditional probability is again $1/p$. This conditioning uses only the history through the current position's predecessor and the discrepancy already determined in round $s+1$. Thus the probability of congruent sums is at most
$$
 r!p^{-rm}+\sum_{s=0}^{m-1} r!p^{-rs}p^{-r(m-s-1)}
 = r!(1+mq)/N .
$$

There are $p^{2rm}=N^2$ pairs of tuples. Some tables therefore give modular energy at most $r!(1+mq)N$ for this type. Choose such tables for each type independently. For the union, the triangle inequality for the $L^{2r}$ norm of the Fourier sums on the finite dual group, with multiplicities as in Section 1, gives
$$
 c_m\le r^{2r}r!(1+mq).
$$
Section 1 now yields the claimed computable basis. The digit construction is thin, with $|A\cap[1,x]|=O_r(x^{1/r})$ by the sizes of the blocks. A matching lower bound follows from coverage.

## 3. A logarithmic obstruction for this method

Let $B$ be any single type with arbitrary deterministic tables. Write $\phi(k)=|B|^{-1}\sum_{b\in B}e^{2\pi i kb/N}$. For $0\le s\le m$ let $H_s$ denote the $q^s$ characters factoring through reduction modulo $q^s$, indexed by their frequencies $k$. The prefix of $s$ rounds is uniform on exactly $p^s$ possibilities, since it records all $s$ owned digits. Orthogonality therefore gives
$$
 \sum_{k\in H_s}|\phi(k)|^2=q^s p^{-s}.
$$
Subtract the identity at $s-1$. On $H_s\setminus H_{s-1}$ the sum of squares is $(1-p^{1-r})p^{(r-1)s}$. By the power mean inequality on at most $p^{rs}$ frequencies, the sum of $2r$-th powers on that layer is at least $(1-p^{1-r})^r$. Adding the disjoint layers,
$$
 D_r(B)=\frac{|B|^{2r}}{N}\sum_k|\phi(k)|^{2r}
 \ge N\left(1+m(1-p^{1-r})^r\right).
$$
This lower bound persists on taking a union. It even persists up to a constant for integer lifts in $[0,N)$, because at most $r$ integer sums have the same residue. Consequently the basis built using those digit blocks has second moment at least a constant times $x\log x$ along $x=2rN$, by using just a translate of one type by $N$.

The obstruction concerns the prefix distributions. Any method with uniformly bounded normalized energy must avoid accumulating these fixed contributions on arbitrarily many disjoint layers. Changing the digit tables alone cannot remove the logarithm.
