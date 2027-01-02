# Detecting determinant conditions by a repeated signed bit

Write $G=\prod_{j=1}^3\mathrm{GL}_{n_j}(k)$ and let $\delta:G\to(k^\times)^3$ be the determinant tuple. Assume $n_j>0$. First suppose $X,Y$ are ordinary equivalent tensors and the common ordinary orbit size $L$ is known. No comparison map or marked order is given. Use
$$
 \nu=q-1,\qquad
 B=\{(a^{n_1},b^{n_2},(ab)^{-n_3}):a,b\in k^\times\},
 \qquad A=(k^\times)^3/B .
$$
The scalar subgroup producing $B$ fixes every tensor. Let $D=\delta(\operatorname{Stab}_G X)/B$. For any ordinary comparison $g_0:X\to Y$ the possible determinants modulo $B$ form $uD$, where $u=\delta(g_0)B$. The special-linear question is $u\in D$. These definitions are for the proof. The sampler does not use $g_0$ or $D$.

**Theorem.** On the stated ordinary-equivalence and orbit-size promise, special-linear comparison belongs to $\mathsf{NISZK}$ if the prime factorization of $q-1$ is available in polynomial time or supplied. There is no size bound on the quotient or the determinant image. Instead of supplying the factorization it also suffices that the primes dividing $|D|$ are polynomially bounded by a specified polynomial. For both variants, if the number of singleton tests specified below is known, the comparison belongs to $\mathsf{NISZK}\cap\mathsf{coNISZK}$.

For example, in the factored variant if $A/D$ is cyclic of prime order, the singleton count is one, even for an unknown prime. More generally for cyclic $A/D$ it is the number of prime factors of $|A/D|$ counted with multiplicity. With a nonzero prescribed determinant tuple in place of identity, first compose the target with an explicit inverse correction.

## 1. Which tests are needed?

Use a polynomial list of homomorphisms $\chi:A\to C_\chi$ with efficiently evaluable values in uniquely encoded finite groups. The required separation property is
$$
       D=\bigcap_{\chi: \chi(D)=1}\ker\chi .
$$
Call a test singleton when $\chi(D)=1$. Only for the second direction do we need the **number** of singleton tests.

Here is such a list. Put $A$ in Smith coordinates $C_a\times C_b\times C_c$ with $a\mid b\mid c\mid\nu$. In additive exponents the presentation columns are $\nu I$ and $(n_1,0,-n_3)^t,(0,n_2,-n_3)^t$. Thus $ab\le n_1 n_2$ by the minor on the first two rows of the last two columns. A row of the Smith change of coordinates with invariant $a_i$ gives an actual multiplicative coordinate by taking the corresponding power product and then raising it to $\nu/a_i$. This realizes the cyclic factor as the roots of order dividing $a_i$ in $k^\times$. It never requires a primitive element.

For every prime $\ell\mid\nu$ take the nontrivial characters of $\ell$-power order into $k^\times$, one per cyclic subgroup of the character group. There are polynomially many representatives. Project the three cyclic factors onto their primary parts by Chinese remainder powers. A character is then specified by exponents on these factors, each taken modulo the corresponding primary order. Up to taking a power coprime to $\ell$, the last exponent is zero or a power of $\ell$. The first two together have at most $ab$ possibilities. Deduplicate by testing containment of two generated cyclic subgroups in both directions by linear congruences. This lists all kernels needed, because characters of a finite abelian group separate points and every character of its quotient splits into primary characters. The singleton tests are precisely the nontrivial cyclic primary subgroups in the dual of $A/D$. This proves the cyclic example.

Alternatively let $s$ be the part of $\nu$ supported on primes up to a polynomial cutoff found by trial division. If $|D|$ has no larger primes, take the preceding list only on these primes and add the map $x\mapsto x^s$ on $A$. This last map is singleton and detects every nonidentity component on the other primes. A sufficient arithmetic check when the ordinary order $h_X=|G|/L$ is known is that $\gcd(\nu,h_X/\nu^2)$ has only primes under the cutoff, since the scalar stabilizer of order $\nu^2$ maps trivially to $D$. In counting singleton tests here include the extra map once, even if it is trivial.

**A further variant without factoring the large part.** Take the cutoff at least $\max(n_1,n_2)$ and let $m_0=\nu/s$. The component of $A$ supported at primes dividing $m_0$ is cyclic of order $m_0$, by the small-minor bound (indeed $ab$ divides $n_1n_2$). If the order $d_0$ of the projection of $D$ there is known, replace the last test by $x\mapsto x^{s d_0}$. Its kernel on this cyclic component is exactly that projection, and it kills all the small components. Thus it is again a single guaranteed singleton. The projection itself need not be listed.

For instance suppose the special-linear stabilizer order is coprime to $m_0$. This is only a promise and its order is not needed. The identity
$$
               h_X=\nu^2 |D|\,|\operatorname{Stab}_{\prod_j\mathrm{SL}_{n_j}(k)} X|
$$
shows that $d_0=\gcd(m_0,h_X/\nu^2)$. This permits arbitrarily large primes in $|D|$. Moreover if $A$ is cyclic and the small-primary part of $|D|$ is known, the singleton count in this variant is one plus the prime factor count with multiplicity of the small-primary part of $|A/D|$. The same formula holds if just the small-primary quotient is cyclic.

## 2. Suppressing the unknown nonsingleton contributions

Use a common hidden fair side for $r$ independent translates. For a test $\chi$, sample $g_1,\dots,g_r$ independently and uniformly from $G$. The output header is the tuple of translated bases from the selected side together with an independent public pairwise independent sign hash $F$ on padded encodings of tuples of $\chi$-values. Use a uniform affine Boolean function followed by conversion to signs. The final bit is
$$
                  F\left((\chi(\delta(g_i)B))_{i=1}^r\right),
$$
negated on the target side for the minus experiment and left unchanged on both sides for the plus experiment.

Given the translated tuple of bases, the two possible distributions $P,Q$ on the tuple of values are uniform on identical or disjoint supports of size $s_\chi^r$ with $s_\chi=|\chi(D)|$. Indeed for each translated tensor the transporters from the two sides differ by composition with $g_0^{-1}$, and each fiber is a stabilizer coset. The supports are identical exactly when $\chi(u)\in\chi(D)$. The header is independent of the side.

For conditional sign mean $v=\langle F,P\pm Q\rangle/2$ the entropy deficit is $1-H_2((1+v)/2)\le v^2$. For instance the even power series of the deficit has positive coefficients summing to one. Averaging over $F$ gives expected squared mean $\|P\pm Q\|_2^2/4\le s_\chi^{-r}$. Therefore each nonsingleton test contributes at most $2^{-r}$ deficit in either experiment. The singleton deficits are exact.

| Singleton test | Plus deficit | Minus deficit |
|---|---:|---:|
| $\chi(u)=1$ | $1$ | $0$ |
| $\chi(u)\ne1$ | $1/2$ | $1/2$ |

For distinct inputs to $F$ the two signs disagree with probability one half, which proves the second row.

For a list of length $m$ choose $2^r\ge8(m+1)$ with $r=O(\log(m+2))$. Use independent copies of the experiment across tests. The reference entropy is the sum of the public seed lengths plus $m(r\log_2 L+1)$. The minus deficit is at most $1/8$ for a match and at least $1/2$ for a mismatch, by separation. Thus **isomorphism** has the high entropy. If there are $t$ singleton tests, the plus deficit is at least $t$ for a match and at most $t-1/2+1/8$ for a mismatch. Hence **nonisomorphism** also has a high-entropy experiment when $t$ is known. Use [Goldreich, Sahai and Vadhan](https://eccc.weizmann.ac.il/report/1999/013/download/) and the precision and padding conventions of [the signed-bit test](../TensorComparisonByBlocksAndMarks/Signs.md). Inverse-polynomial additive precision of $\log L$ sufficient for the displayed constant gaps is enough.

The same proof applies to a polynomial list of quotient maps on any abelian mark group with the separation property. In particular if $D$ is known only to be in a polynomial-size antichain of candidate subgroups with efficiently encodable quotient classes, the quotient maps have exactly one singleton test. The primary-character construction above does not require this candidate list.

## 3. Handling failure of the ordinary comparison on the high-entropy nonisomorphism side

For the plus experiment one can drop the ordinary-equivalence promise under the following replacement hypotheses. The source order is known on every input and $h_Y/h_X\le N^a$ on ordinary mismatches for a fixed $a$. The test-list and singleton-count hypotheses are needed only on ordinary matches. Require that the algorithms giving these data always run with polynomial clocks and output bounded data, using defaults if necessary.

Use the source orbit size for the plus reference. Prepend independent copies of the one-stage [biased mixture](../TensorComparisonByBlocksAndMarks/Hierarchy.md) on ordinary orbits, with target probability $2^{-\lceil(a+2)\log_2 N\rceil}$. On ordinary matches it contributes exactly the known baseline. On ordinary mismatches each copy has inverse-polynomial surplus by that calculation. Choose enough copies to exceed the possible shortfall of the whole plus experiment, bounded by a polynomial in its output and reference lengths. Thus special-linear nonisomorphism is in NISZK on this enlarged domain. This last argument concerns the plus direction only.
