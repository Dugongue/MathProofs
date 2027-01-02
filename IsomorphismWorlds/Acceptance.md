# Exact one-sided postselection and the cost of removing errors

Let $G$ denote graph isomorphism, $T$ ordinary isomorphism of dense three-tensors over explicitly presented finite fields, and $S$ comparison by three determinant-one basis changes. The characteristic may vary in binary. Use the [finite-field conventions and counting results](../IsomorphismAndRestrictedCounts/Targets.md). A joint oracle means a disjoint union with fixed tags. Malformed queries have a fixed answer.

A classical test uses polynomially many fair bits and outputs yes, no or discard. The surviving count is the sum of the yes and no counts and must be positive on every input. All probabilities below are conditional on survival. Use disjoint tags and unique padding to realize any two #P counts as the two output counts. We make no lower bound on the survival probability beyond positivity.

For fixed $b\ge 2$, write $E_b$ for restricted acceptance with zero paths on negatives and a power of $b$, including one, on positives. Thus $E_2=\mathrm{EP}$. Write $A=\mathrm{EP}\cap\mathrm{MNP}$, where MNP uses positive numbers $2^k-1$. Intersections allow different machines. See [Borchert, Hemaspaandra and Rothe](https://arxiv.org/abs/cs/9907041) and [Cox and Pay, Definition 24](https://eccc.weizmann.ac.il/report/2018/166/download/).

## 1. A one-sided characterization

**Theorem 1.** For a language with bit $\chi$ the following are equivalent.

1. The language belongs to $E_b$.
2. There are #P counts $c>0$ and $a=\chi c$ with $c$ always a power of $b$.
3. There is a test with a power of $b$ surviving words and yes probability exactly $(1-1/b)\chi$.
4. For every positive unary precision $r$ there is such a test uniformly with yes probability $(1-b^{-r})\chi$.

In the last two constructions the negative surviving count can be fixed by length. The reverse implication from a single output bit needs care when $b>2$.

**Calibration.** Take an $E_b$ count $f$. Use a list $W=(1,b,\ldots,b^L)$ covering its positive values with $L$ a polynomial length bound. Set

$$
 K=\prod_{w\in W}w,\qquad
 Z(X)=\frac{K-\prod_{w\in W}(w-X)}{X}.
$$

This is an integer polynomial of polynomial degree and polynomial coefficient bit length, obtained by ordinary polynomial multiplication and deletion of the zero constant term. Thus $Z(f)=u-v$ is a gap, a difference of two #P counts. Products of polynomially many gaps use independent words and multiply signs. Polynomial-bit integer weights use tags and a sign. We have $fZ(f)=K\chi$.

Choose $C=b^t$ beyond the whole binary witness domain of $u$. Then

$$
 c=K+f(C-u+v),\qquad a=Cf
$$

are counts. Embed the words for $u$ into the interval $[0,C)$ and reject only their successes. The baseline $c$ equals $K$ on negatives and $Cf$ on positives. This proves 1 implies 2. Take no count $c$ and yes count $(b^r-1)a$ to obtain 4, which implies 3.

**Removing a fixed multiplier.** We prove the following more general fact. For any fixed positive integer $m$, allowing the positive values $m b^e$ in place of $b^e$ gives exactly $E_b$. Multiplication by $m$ gives one direction.

Let $f$ have positive values $m b^e$. We first realize $f/m$ as a gap with both signs separately empty on negatives. For a current supported gap $g$ and a fixed prime $p$ dividing every entry of its positive list $x_1,\ldots,x_l$, choose $1\le u\le p-1$ so $u+l$ is one modulo $p-1$. The polynomial

$$
 P(X)=\frac{X-X^u\prod_{i=1}^l(X-x_i)}{p}
$$

takes integer values on all integers by Fermat's theorem. It vanishes at zero and takes the value $x_i/p$ at each list entry. Its expansion in $\binom{X}{j}$ has integer coefficients given by the forward differences at zero. They are computable with polynomially many bits by evaluating at the integers from zero to the degree. The coefficient at $j=0$ is zero.

For $g=g_+-g_-$, the coefficient of $t^j$ in $(1+t)^{g_+}(1+t)^{-g_-}$ is a gap. Use strictly increasing lists of successful positive words and weakly increasing lists of successful negative words, of total length $j$, with sign given by the parity of the second length. This realizes $\binom{g}{j}$ even for negative values. For $j>0$ no term exists when both signs of $g$ are empty. Apply $P$ and divide the list entries by $p$ for the next step. There are only constantly many iterations since $m$ is fixed, so composing the polynomial witness bounds still costs polynomial time. Starting with $g=f$ gives the asserted supported gap $a_+-a_-=f/m$.

Use $K,Z$ as above for the original list $W=(m,mb,\ldots,mb^L)$. Write $Z(f)a_-=u'-v'$ with unsigned counts. For any sufficiently large $B$ covering the domain of $u'$ the unsigned expression

$$
 a_+ +(K-1)a_- + f(B-u'+v')
$$

equals $f/m+Bf$. Indeed $fZ(f)=K$ on positives and both signs vanish separately on negatives. For $m=b-1$ take $B=(b^t-1)/(b-1)$ to obtain $b^{t+e}$ on positives.

For general $m$, write $m=m_0m_1$ with every prime of $m_0$ dividing $b$ and $\gcd(m_1,b)=1$. First multiply $f$ by $b^k/m_0$ for a fixed $k$ with $m_0\mid b^k$. Apply the preceding gap and unsigned constructions with multiplier $m_1$ and list covering the shifted exponents. Take $t$ sufficiently large and divisible by the order of $b$ modulo $m_1$, using order one for modulus one. Now $B=(b^t-1)/m_1$ is integral and gives a power of $b$. All domain bounds can be met with polynomial $t$.

In 3 every positive surviving count $b^j$ has $j\ge 1$ by integrality. The yes count is $(b-1)b^{j-1}$, so the multiplier result proves 1. This argument does not use a general closure of #P under division.

## 2. The odd test and the two directions of a comparison

**Theorem 2.** A language belongs to $A$ exactly when it admits both the dyadic test of Theorem 1 and a second test with odd surviving count from a polynomial-time printable polynomial-size list and yes probability $2\chi/3$. Lists may depend on the input. In the forward direction the latter probability can be $(1-3^{-r})\chi$ uniformly for positive unary $r$.

Indeed calibrate the MNP count using the list of all possible positive Mersenne values up to the word bound. The same $K,Z,c,a$ construction works with $C$ an odd power of three large enough to cover the required domain. The baseline is odd, on the list consisting of $K$ and all $Cw$. Take no count $c$ and yes count $(3^r-1)a$. Conversely the second test has yes count zero on negatives and twice an odd listed integer on positives, since the positive total is divisible by three. Removing that factor of two as a **gap** suffices. Apply the integer-valued polynomial above once for $p=2$ to the doubled list, then use $X Z(X)$ on the resulting odd list to give an odd constant times $\chi$ with empty support on negatives. Here each list can be filtered to the legally divisible entries, adding a dummy if empty. The dyadic count gives a power of two times $\chi$ in the same supported sense. Bézout coefficients give a supported unit gap. Apply [the supported gap characterization](../IsomorphismAndRestrictedCounts/Intersection.md) with the EP count to obtain MNP.

In particular, each of $G,T,S$ has both one-sided tests, and indeed all the fixed-base tests, by [prescribed acceptance](../IsomorphismAndRestrictedCounts/Targets.md). Contrast the two-sided conditional laws defining $\mathcal D,\mathcal O$ in [Exact postselection with restricted totals](../IsomorphismAndExactPostselection/Classes.md). Those classes allow false positives. Their intersection contains the complements of all three problems by [the observation theorem](../IsomorphismAndExactPostselection/Observations.md). The one-sided laws for those complements are a separate hypothesis.

## 3. Exact transcripts at arbitrary adaptive depth

Let $L$ be any nonempty tagged selection from $G,T,S$. Write $\mathsf P^L$ for deterministic polynomial time with arbitrarily adaptive queries to that selection. A transcript includes every answer in chronological order with unique padding. A zero-error transcript test must survive on every input and every survivor must return the entire truthful transcript.

**Theorem 3.** The following statements are equivalent.

1. Every selected comparison admits both one-sided tests of Theorem 2 for its **negative** answer.
2. $\mathsf P^L\subseteq A$.
3. Every such adaptive computation has two zero-error transcript tests, one with a power of two surviving words and one with a positive Mersenne number of surviving words.
4. The same statement holds with a polynomial-time printable polynomial-size list of odd totals in place of the Mersenne restriction.

For $E_b$ alone the analogous equivalence holds between the negative test of Theorem 1, $\mathsf P^L\subseteq E_b$ and zero-error transcripts with power-of-$b$ totals.

**Proof.** Under 1 both answers to each query belong to $A$. For a proposed transcript check deterministic consistency and take independent EP words for the asserted polarities. Take separately the product of their supported unit gaps. An incorrect transcript has a first false answer, leaving no EP words and no terms of either sign. The true one has a power of two words and gap one. This proves membership of the *graph of the transcript function* in $A$ by the supported gap characterization. Guessing the transcript and applying its EP or MNP verifier preserves the precise count, since only one transcript can succeed. This proves 3, and restricting to accepting final bits proves 2. Empty products are one. The same EP product argument works for each $E_b$.

Statement 3 implies 4 by listing Mersenne numbers up to the word bound. From 4 retain only transcripts with an accepting final bit. The two resulting counts meet the EP and odd-list hypotheses of [Intersection](../IsomorphismAndRestrictedCounts/Intersection.md), giving 2. A single complemented query and Theorem 2 give 1 from 2. For the single-base version use a single complemented query and Theorem 1.

Thus failure of $A$ for **any** polynomially adaptive computation forces a missing negative one-sided test already for an individual comparison it uses. For a joint oracle this also shows that if the adaptive inclusions hold separately for each selected problem, mixing the problems in history-dependent order cannot destroy them. For example, asserting the separate inclusions for $G,T,S$ while denying the joint inclusion is inconsistent.

The same conclusions hold abstractly for any finite family with the indicated positive counts. All the verifier transformations relativize to a common auxiliary oracle. No inclusion of the complements in NP, no equivalence of the three decision problems and no unrelativized class separation is claimed.