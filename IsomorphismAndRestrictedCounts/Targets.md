# Prescribing the accepting counts of graph and tensor isomorphism

For a set $T$ of positive integers, $\mathrm{RC}_T$ consists of languages with a polynomial-time binary verifier having zero accepting words on negatives and a number in $T$ on positives. The witness length is a polynomial in input length and all padding is canonical. In particular, $\mathrm{EP}$ uses powers of two and $\mathrm{MNP}$ uses positive Mersenne numbers. See [Borchert, Hemaspaandra and Rothe](https://arxiv.org/abs/cs/9907041), [Cox and Pay, Definition 24](https://eccc.weizmann.ac.il/report/2018/166/download/) and [Hemaspaandra, Juvekar, Nadjimzadah and Phillips](https://arxiv.org/abs/2109.14764).

**Theorem.** Graph isomorphism, dense finite-field tensor isomorphism and its special-linear version belong to $\mathrm{RC}_T$ for every $T$ satisfying the following condition.

Given positive $u,v$ in unary one can print in deterministic polynomial time $u$ positive members of $T$ whose binary lengths start at least at $v$ and increase by at least $v$ per step.

The conclusion also holds for any polynomial-time monotone truth table of a polynomial list of such comparisons, with different fields allowed. In particular all these problems belong to $\mathrm{MNP}$, even requiring the exponent to be prime. The theorem controls the number of auxiliary words, not the number of actual isomorphisms.

The tensor application uses the earlier signed stabilizer-order theorem and positive prime counts identified in Section 3. The graph proof is independent of these results. We first prove the transfer statement abstractly.

## 1. Data for the transfer

A count is a #P function. A gap is a difference of two counts. A gap is **supported** on a language if both counts vanish separately outside the language. Polynomially many independent products of gaps are gaps by multiplying the signs. Sums indexed by polynomial-length words can guess the index. Polynomial-bit integer weights use a sign and an index strictly below the absolute value. All range checks precede the witness tests.

Suppose that for each input there are polynomially many rows $0,\ldots,s$, with counts $c_i$ from a common $m$-bit test. The parameters are polynomial-time computable. Assume the following.

1. Every row is empty on a negative input. On a positive input the highest nonempty row $j$ has count exactly $D$, where $1\le D\le 2^m$ is computable from the input. The lower rows need no promise.
2. A uniform supported gap for index $i$ has value $[i=j]$ on positives.

The theorem will follow if for sufficiently long and sufficiently separated prescribed positive integers $t_0,\ldots,t_s$ we can realize the count $t_j$ on positives and zero otherwise. All required lower bounds on length and separation will be polynomial and independent of the contents of the list.

## 2. Removing the common scale without dividing a count

Put $Q=D^{s+1}$. First we can obtain the value $w_j$ whenever all $w_i$ are positive multiples of $Q$ of polynomial bit length and $w_{i+1}\ge 2^{m+1} w_i$. Set

$$
 U_{i-1}=\frac{w_i}{D^{s+1-i}}\quad(0\le i\le s),\qquad
 U_s=(D+2^m)U_{s-1}.
$$

The divisions are on known integers. Starting with $F_{-1}=0$ on a domain of size $U_{-1}$, form

$$
 F_i=D F_{i-1}+c_i(U_{i-1}-F_{i-1}).
$$

There is room since $U_i\ge(D+2^m)U_{i-1}$. Partition the first part of the domain into $D$ copies of the old domain and the next part into $2^m$ copies indexed by the row words. In the former accept the previous test. In the latter require an accepting row word and a **rejecting** old test on the specified old index. Reject unused indices. This calls the previous test once, so the depth and total work are polynomial. At row $j$ the count becomes $D U_{j-1}$, and later rows only multiply by $D$. Thus $F_s=w_j$. On negative inputs it stays zero throughout.

Use this construction once with $f_i=Q 2^{(m+1)i}$, giving a count $f$. Put $K=f_s$. With the signed selectors of Section 1 form a gap $z$ of value $K/f_j$ on positives by using weight $K/f_i$ on index $i$. Thus $fz=K$ there.

For the desired list put $r_i=t_i\bmod K$. Weight the same supported selectors by $r_i$, giving counts $a_+,a_-$ of difference $r_j$ on positives, empty separately on negatives. Write $za_-=u'-v'$ by the signed product rule. Take a positive multiple $C$ of $K$ exceeding the entire binary witness domain size of $u'$. The bit length needed can be fixed **before** choosing the list, since all residue tags use at most the bit length of $K$. The time to read the list need not enter any witness length.

The following is an unsigned count,

$$
 a_+ +(K-1)a_- + f(C-u'+v').
$$

For $C-u'$ embed the whole fixed binary domain into $[0,C)$ and reject only its successful words. On negatives the sum vanishes, while on positives it equals

$$
 a_+-a_-+Cf+(K-fz)a_-=r_j+Cf_j .
$$

Now put $w_i=t_i-r_i-Cf_i$. These are multiples of $Q$. It suffices to take $t_0\ge 2(K+CK)$ and $t_{i+1}\ge2^{m+2}t_i$. Then $t_i/2\le w_i\le t_i$ and the first construction applies. Add its count to the last displayed count. This gives exactly $t_j$. All bounds are met by taking the initial bit length and the successive length differences at least a single sufficiently large polynomial in the input length. In particular the list may be fixed from the length alone by using common polynomial upper bounds and allowing extra unused entries.

## 3. Supplying the rows

### Graphs

For graphs on a common vertex set let $H$ be the source automorphism group. Use the [unique maximum construction](../UniqueScoresAndIsomorphism/structure.md) as follows. Guess a subgroup $K\le H$ by its canonical stabilizer-chain table and one actual isomorphism $g$ that is least in $gK$. Score by $\lfloor\log_2 |K|\rfloor$. The table records at each successive point stabilizer the least representative for every attainable next image, in point order. Verify it by generating the subgroup from the table, checking the generators and reconstructing the table. This is polynomial by permutation group algorithms, including the least-coset procedure of [Arvind and Kurur, Theorem 10](https://doi.org/10.1016/j.ic.2006.02.002). The table generates by successive coset decomposition. No assertion that a proposed subgroup is full is needed.

A proper subgroup has at most half the order. The highest row therefore uses $K=H$ and consists of exactly one word, since the full set of isomorphisms is one right-multiplication orbit. Take $D=1$. In this case the first construction alone works with $w_i=t_i$. For later use the supported selectors are $c_i\prod_{k>i}(1-c_k)$. They vanish term by term on negatives because of the first factor.

### Tensors

Use dense arrays over an explicit finite field given by a binary prime and a dense monic irreducible polynomial. Count dimensions and slot lists in the input. The result permits simultaneous arrays, repeated and dual slots, and equations on products of determinant powers with binary exponents and prescribed nonzero values. Write $N$ for the order of the ambient product of general linear groups, $H$ for the homogeneous source stabilizer, $h=|H|$, and $X$ for the comparison set, empty or a translate of $H$. Compute $N$ by the ordinary general linear order formula. Trivial ambient groups and malformed inputs are handled directly.

We use two earlier results with their full verification conventions. We state them precisely to distinguish the dependencies from the count conversion here.

* The [signed source-order proof, Section 7](../FiniteFieldTensorEPAudit/counting.md) supplies a signed verifier in polynomially many ordered rows, independent of $X$. The highest row with any records has signed sum one and every record there reports $h$. Every reported number divides $N$.
* The [positive prime-record proof, Section 2](../FiniteFieldTensorEPAudit/matrix.md) supplies unsigned rows $b_{\ell,j}$ for each prime dividing $N$, also adjoining 2. All are empty when $X$ is empty. There are none above $j=v_\ell(h)$, and when $X$ is nonempty the row there has count $(h/\ell^j)^2$. This uses the canonical subgroup and scalar section arguments linked there. The multiplicity comes from a Sylow subgroup $P$, two decorations and its conjugates, giving $[H:N_H(P)][H:P][N_H(P):P]=[H:P]^2$.

These are substantial prior mathematical inputs. The [signed decision theorem](https://hexagonmath.org/pdf/2612.09926v1) alone would not supply the unsigned rows. Factorizations in these verifiers have one sorted transcript verified by multiplication and primality, so no deterministic polynomial-time factoring assumption is made.

Here are the details converting these inputs to Section 1. Let $s$ be the binary length of $N$, let $\Pi$ be the listed prime set and let $l=|\Pi|\le s+1$. Choose one prime record per prime with claimed indices $j_\ell$, set $d=\prod_{\ell\in\Pi}\ell^{j_\ell}$, and require $d\mid N$. Score by $\Omega(d)=\sum j_\ell$. At the highest positive score all indices are the true valuations, and the product count is $h^{2(l-1)}$. Give each tuple $D/d^{2(l-1)}$ tags with $D=N^{2s}$. These are integers, and the top row has exactly $D$ words at index $\Omega(h)$. Pad the common length $m$ sufficiently.

Let $u_i$ be the signed source sums and $v_i(g)$ the same sums weighted by a polynomial-bit statistic $g$ of the reported divisor, evaluated with the uniquely checked factorizations if needed. Then

$$
 S(g)=\sum_i v_i(g)\prod_{k>i}(1-u_k)=g(h).
$$

The highest occupied row kills all lower terms. To get support on positives put $w_\ell(d)=(d/\ell^{v_\ell(d)})^2$. These numbers have gcd one, since every prime of $d$ is omitted in one of them. Compute polynomial-bit Bézout coefficients $z_\ell(d)$ by successive Euclidean steps. A supported selector for row $i$ is

$$
 \sum_{\ell\in\Pi}\sum_{j=0}^s b_{\ell,j}\,
 S\big(d\mapsto [\Omega(d)=i]\,[v_\ell(d)=j]\,z_\ell(d)\big).
$$

Indeed each term requires a positive comparison record. On positives the surviving prime counts are exactly the weights in the Bézout identity. This completes the transfer.

## 4. Simultaneous comparisons

Let a deterministic polynomial-time monotone function $B$ combine a list of queries. Guess a subset $S$ with $B(S)=1$. Include a row word for each query in $S$ and one of $D_i$ tags for each omitted query. Give first priority to $|S|$ and second to the sum of the selected scores, using radix $1+\sum_i s_i$. On any accepting word $S$ is contained in the true positive set $R$. Thus negatives have no words. On positives the unique optimal subset is $R$ and the top mass is $\prod_i D_i$.

For signed selectors sum over all subsets and all choices of claimed scores on them with the desired combined index and $B(S)=1$. Multiply the selected supported score gaps and, for omitted queries, one minus the sum of their score gaps. Only the truthful subset with its true scores contributes. Every summand on a negative input has a selected false query, so neither sign has a word. This works also for the empty subset when allowed. Section 2 applies to the combined verifier.

## 5. Consequences

For $T=\{2^p-1:p\text{ prime}\}$ choose increasing primes with gaps at least $v$ above $v$. A polynomial interval suffices by the prime number theorem, since taking each next prime removes at most $v$ candidates. Enumerating that interval and testing primality is polynomial in the unary parameters. One may start above any fixed polynomial in input length. The positive counts in the resulting list are pairwise coprime by the gcd formula for powers of two minus one. Every prime divisor of $2^p-1$ exceeds $p$, since the order of 2 modulo that divisor is $p$. Primality of the counts themselves is unnecessary.

Other examples include factorials and $2^{j^k}-1$ for each fixed positive integer $k$. In the first case take factorial indices spaced by $v+1$ starting above $v+1$, and in the second take the same indices as $j$. The relevant bit lengths stay polynomial. For factorials the verifier has a factorial number of accepting strings on every positive input despite there being no specified factorial structure on its actual isomorphisms.

The transfer gives no polynomial bound on the number of accepting words. In particular it does not settle membership in FewP or UP.
