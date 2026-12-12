# Strict growth under the Mycielski construction beyond finite attainment

For a confusability graph $X$, write $\Theta(X)$ for its multiplicative Shannon capacity. We prove a sufficient condition for

$$
\Theta\bigl(\overline{M(\overline X)}\bigr)>\Theta(X),
$$

where $M$ is the Mycielski construction on **distinguishability** graphs. This covers the polynomial family of Lavi and Sason's Theorem 5.6, including cases of irrational capacity unattained at every finite length. It also covers nonintegral rational capacities of unbounded denominator. For example, with $P$ the Petersen graph and $X=P\sqcup\overline P$ we obtain

$$
\Theta\bigl(\overline{M(\overline X)}\bigr)
\ \ge\ \bigl((13/2)^{20}+1\bigr)^{1/20}
\ >\ 13/2=\Theta(X).
$$

[Csonka and Simonyi, Theorem 1 and Lemma 3](https://arxiv.org/abs/2312.09224) established strict growth under finite attainment using a modular sum to lift one coordinate. [Lavi and Sason, §8, question 2](https://www.aimspress.com/aimspress-data/math/2026/1/PDF/math-11-01-111.pdf#page=40) ask about the remaining case. The distinction between confusability and distinguishability is essential throughout. We allow the short codes supplying a long transmission to depend on its entire pattern of summands. A matching argument makes the modular sum work simultaneously on many consecutive blocks even when those short codes cross block boundaries.

## 1. A sufficient condition

All graphs below are nonempty, finite, simple and undirected. A pair of letters is distinguishable in $X$ if they are distinct and nonadjacent. In the strong product, words are distinguishable if some coordinate is distinguishable. A code is a set of pairwise distinguishable words. Thus the largest size in length $m$ is $\alpha(X^{\boxtimes m})$, and the limit of its $m$th root is $\Theta(X)$ by supermultiplicativity.

Write $T(X)=\overline{M(\overline X)}$. In $T(X)$ every letter $x$ has a base copy $x_0$ and a shadow $x_1$. For two distinguishable letters of $X$ their copies remain distinguishable unless both are shadows. The extra letter $z$, called the apex, is distinguishable from exactly the shadows.

Fix a decomposition $X=\bigsqcup_{i=0}^{c-1}X_i$ and a positive integer $k$. The summands may themselves be disconnected. A pattern $p=(p_1,\ldots,p_m)$ specifies the summand $X_{p_j}$ used at each position. Different patterns are automatically distinguishable before lifting. For a given pattern, partition the positions into parts of size at most $k$, and on each part $D$ choose a code in $\boxtimes_{j\in D}X_{p_j}$. Let

$$
B_k(p)=\max_{\mathcal D}\prod_{D\in\mathcal D}
\alpha\left(\boxtimes_{j\in D} X_{p_j}\right),
\qquad
F_k(m)=\sum_{p\in\{0,\ldots,c-1\}^m} B_k(p),
$$

where $\mathcal D$ runs over all such partitions. Put $F_k(0)=1$. Concatenating the partitions for two patterns gives $F_k(m+n)\ge F_k(m)F_k(n)$. Consequently

$$
R_k=\lim_{m\to\infty} F_k(m)^{1/m}
\le \Theta(X).
$$

In particular $R_k=\Theta(X)$ permits a loss of a subexponential factor in code size at every finite length.

**Theorem.** Choose a positive integer $s\ge\max_i\chi(\overline{X_i})$ and $L=csk$. Then

$$
\Theta(T(X))^L\ \ge\ R_k^L+1.
$$

In particular, $R_k=\Theta(X)$ for some fixed $k$ implies strict growth.

**Proof.** Fix a proper coloring of each $\overline{X_i}$ by residues modulo $s$. Distinguishable letters in a summand have different colors. We first lift all $F_k(Lr)$ words of a product construction in $r$ consecutive blocks of length $L$, giving each word one shadow in every block and preserving distinguishability.

For each pattern fix a maximizing partition and optimal codes on its parts. Within each length-$L$ block, split the positions in advance into $c$ disjoint sets of size $sk$, numbered by residues modulo $c$. Use the set whose number is the sum of the summand indices **in that block** modulo $c$. Two blocks with patterns differing at exactly one position therefore use disjoint sets.

Choose $s$ positions in the selected set of each block so that no part of the partition contains two chosen positions anywhere in the word. Indeed, match $s$ copies of each block to distinct parts meeting its selected set. For any collection of $h$ blocks the selected sets contain $hsk$ positions, so they meet at least $hs$ parts. This verifies Hall's condition also for any subset of the copies. From each matched intersection choose one position. Make these choices once for the pattern, independently of the transmitted word.

In each block number its $s$ chosen positions by residues modulo $s$. Sum the colors of the letters at these positions modulo $s$. Replace the letter at the chosen position numbered by this sum with its shadow, using base copies elsewhere.

Two different patterns remain distinguishable. In a block where they differ at two or more positions, at most one difference can be hidden by simultaneous shadows. If they differ at just one position in that block, their selected sets are disjoint.

Now take two different words of the same pattern. Suppose they have become indistinguishable. Each part where the short codewords differ had a distinguishing position, which must now be a simultaneous shadow. Thus each changed part contains a chosen position, necessarily unique, and the two letters there have different colors. There can be at most one such chosen position per block, since it must be a simultaneous shadow. In any block containing one, the colors at all other chosen positions agree, since those belong to unchanged parts. The two modular sums in the block are therefore different, contradicting the simultaneous shadow. This proves the lifting claim.

Finally take $n$ blocks. Choose any $r$ blocks for the lifted construction in their natural order and fill the other blocks entirely with $z$. Different choices are distinguishable because every lifted block contains a shadow. Hence

$$
\alpha(T(X)^{\boxtimes Ln})\ \ge\
\sum_{r=0}^n\binom nr F_k(Lr).
$$

For $0<t<R_k$, there is $d>0$ independent of $r$ with $F_k(Lr)\ge d t^{Lr}$, by the limit and positivity of the finitely many initial terms. The right side is at least $d(1+t^L)^n$. Taking $n$th roots and letting $t$ increase to $R_k$ proves the theorem. $\square$

## 2. Disjoint unions and polynomial families

Suppose each $X_i$ attains its capacity $a_i$ in some length $d_i\le k$. For a pattern with $m_i$ occurrences of summand $i$, group these occurrences in batches of $d_i$ and use one-letter codes on the remainders. This gives

$$
B_k(p)\ \ge\ \prod_i a_i^{m_i-(d_i-1)}.
$$

Summing over patterns yields $R_k\ge\sum_i a_i$. Thus **whenever capacity is additive on this particular union**, strict growth follows. No general additivity assumption is needed. For $c=1$ this recovers the qualitative finite-attainment theorem.

In particular suppose $X$ is a polynomial in graphs, with nonnegative integer coefficients, evaluated using disjoint union and strong product. Assume each input has capacity equal to its Lovász number and attains that capacity in length one or two. Expand the polynomial into a disjoint union of monomials, including separate copies for coefficients and using a single vertex for the unit. Each monomial attains its Lovász number in length two by taking products of the length-two codes of its factors. The Lovász number is additive under disjoint union, multiplicative under strong product, and bounds capacity from above. Hence equality holds throughout

$$
\sum_i a_i\le R_2\le\Theta(X)\le\vartheta(X)=\sum_i a_i.
$$

This applies to all the inputs in [Lavi and Sason, Theorem 5.6](https://www.aimspress.com/aimspress-data/math/2026/1/PDF/math-11-01-111.pdf#page=28). Kneser graphs in the stated range attain their Lovász number at length one. Self-complementary vertex-transitive or self-complementary strongly regular graphs on $N$ vertices have Lovász number $\sqrt N$ and attain it at length two by the diagonal code using a complementing isomorphism. Thus their polynomial constructions satisfy strict growth even under the hypotheses forcing nonattainment of the polynomial's capacity.

For another example, attach one endpoint of a path on $2h$ new vertices to any vertex of a graph $H$ by one edge, with $h\ge1$. Suppose $H$ attains its capacity in finite length. The resulting graph contains the induced disjoint union of $H$ and $h$ isolated vertices, obtained by retaining the even-numbered path vertices starting from the attached end numbered one. Its capacity is at most $\Theta(H)+h$ since deleting the attachment and all but a perfect matching of the path edges leaves $H\sqcup hK_2$, of that capacity. Indeed, for $j$ occurrences of $H$ in a fixed pattern the maximum code size is exactly $\alpha(H^{\boxtimes j})$, independent of which cliques occur elsewhere. Summation and the binomial theorem give the claimed capacity, and the same argument works with isolated vertices. Since $T$ preserves induced subgraphs, strict growth transfers from the induced union to the attached graph. This includes the pentagon case of [Lavi and Sason, Theorem 5.10](https://www.aimspress.com/aimspress-data/math/2026/1/PDF/math-11-01-111.pdf#page=30).

## 3. Rational capacities from mixed pairs

Let $G,H$ satisfy

$$
a=\alpha(G)=\vartheta(G),\qquad b=\vartheta(H)\le a,\qquad
\alpha(G\boxtimes H)=ab.
$$

For $X=G\sqcup H$ we have $R_2=\Theta(X)=a+b$. Indeed, for a pattern with $j\ge m/2$ occurrences of $G$, pair every $H$ with a distinct $G$, leaving singleton occurrences of $G$. The resulting code has size $a^j b^{m-j}$. Thus

$$
F_2(m)\ \ge\ \sum_{j\ge m/2}\binom mj a^j b^{m-j}
\ \ge\ \tfrac12(a+b)^m,
$$

where the last bound follows by pairing terms with indices $j$ and $m-j$. The Lovász upper bound is $a+b$. This proof leaves the capacity of $H$ undetermined.

For comparison, the capacity identity alone follows directly from [Zuiddam, Theorem 1.1(ii)](https://arxiv.org/abs/1807.00169). Any point of the asymptotic spectrum takes values $x,y$ on $G,H$ with $x\ge a$ and $xy\ge ab$, by monotonicity and multiplicativity. Its value on the union satisfies

$$
x+y-(a+b)\ge x+ab/x-(a+b)=(x-a)(x-b)/x\ge0.
$$

Minimizing gives the lower bound. The explicit pairing argument additionally supplies the bounded part sizes needed in Section 1.

Take $G=KG(n,q)$, $n\ge2q+1$, $q\ge2$, and $H=\overline G$. Vertices are $q$-subsets of an $n$-element set, adjacent in $G$ when disjoint. By the [Lovász formula for Kneser graphs and the vertex-transitive complement identity](https://doi.org/10.1109/TIT.1979.1055985),

$$
a=\binom{n-1}{q-1},\qquad b=n/q,\qquad ab=\binom nq .
$$

The star of sets containing one specified point attains $a$, and the diagonal pairs $(S,S)$ give a code of size $ab$. The inequality $a\ge b$ follows from $a\ge n-1$ and $q\ge2$. Thus the theorem applies. For $n=2q+1$ the reduced denominator of $a+b$ is $q$, so no positive integer power of this capacity can be an integer.

For $n=5,q=2$ we have $a=4$, $b=5/2$. Identify the two-element sets with edges on the residues modulo five. Color each edge by the sum of its endpoints modulo five. Edges sharing an endpoint have different colors, so this colors $H$. Coloring every edge by its smaller endpoint in a fixed linear order uses at most four colors for $G$. Hence five colors suffice in both summands' complements. The theorem with $c=2$, $k=2$ and $s=5$ gives the stated exponent $20$.

## 4. Boundary of the argument

For any fixed decomposition, $\sup_k R_k=\Theta(X)$ because at length $k$ the entire pattern can be one part, giving $F_k(k)=\alpha(X^{\boxtimes k})$. The gain in the theorem depends on $k$. Taking $k$ to infinity alone need not yield a strict inequality. The unrestricted question for graphs without an adequate fixed bound on part size remains open in this argument.
