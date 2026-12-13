# Divisibility of three-way hyperdeterminant degrees

Let $D(A,B,C)$ be the degree of the primitive integral hyperdeterminant of format $A\times B\times C$, with $D(1,1,1)=1$ and degree zero for all other formats where the dual Segre variety is not a hypersurface.

**Theorem.** For positive integers $A,B,C$,
$$
\operatorname{lcm}(A,B,C)\,\gcd(A,B,C)\mid D(A,B,C).
$$

In particular, $m^2\mid D(m,m,m)$. It follows that the cubical hyperdeterminant reduced over $\mathbb F_q$ is invariant under $\mathrm{GL}_m(\mathbb F_q)^3$ whenever $q-1\mid m$. This gives infinitely many pairs with **both parameters unbounded** in the divisibility question of [ECCC TR24-122, revision 1, Remark 5.5](https://eccc.weizmann.ac.il/report/2024/122/revision/1/download/#page=15). One may take $m=p-1$ as $p$ runs over the odd primes.

## A binomial identity

Write $a=A-1$, $b=B-1$, $c=C-1$, and take binomial coefficients to be zero for lower indices outside their natural range. By the generating function of Gelfand, Kapranov and Zelevinsky, [*Discriminants, Resultants, and Multidimensional Determinants*, Chapter 14, Theorem 2.4](https://doi.org/10.1007/978-0-8176-4771-1),
$$
D(A,B,C)=[x^a y^b z^c]\,(1-xy-xz-yz-2xyz)^{-2}.
$$
We claim that
$$
D(A,B,C)=A\sum_{i=0}^a
\binom{B}{A-i}\binom ai\binom{2a-2i}{a+b-c}. \tag{1}
$$

Taking the coefficient of $x^a$ gives $A(y+z+2yz)^a(1-yz)^{-a-2}$. Consider a choice of $u$ copies of $y$, $v$ copies of $z$, and $w$ copies of $2yz$ from the numerator power. It contributes only if $v-u=c-b$. The missing common exponent of $y,z$ is $k=b-a+v$. Its weight from the denominator is
$$
\binom{a+1+k}{a+1}=\binom{B+v}{A}
=\sum_{i=0}^a\binom{B}{A-i}\binom vi,
$$
where the convention gives zero also when $k<0$. For fixed $i$, mark $i$ of the $v$ copies of $z$. Recording the difference $v-u$ by a Laurent variable $t$, the weighted count is
$$
\binom ai[t^{c-b}]\,t^i(t+t^{-1}+2)^{a-i}
=\binom ai\binom{2a-2i}{a+b-c}.
$$
This proves (1) in every ordering of the dimensions.

## Proof of the theorem

Fix a prime $\ell$. By symmetry, arrange that $s=v_\ell(A)$ is the largest of the three valuations, and write $e$ for the smallest. For each nonzero summand of (1), put $r=\min(e,v_\ell(i))$, with $v_\ell(0)=+\infty$.

First, $\binom{B}{A-i}$ is divisible by $\ell^{e-r}$. This is immediate if $r=e$. Otherwise $v_\ell(A-i)=r$, so use
$$
(A-i)\binom{B}{A-i}=B\binom{B-1}{A-i-1}.
$$
Second, $\binom{2a-2i}{a+b-c}$ is divisible by $\ell^r$. Indeed the two lower parts
$$
a+b-c,\qquad a-b+c-2i
$$
are each congruent to $-1$ modulo $\ell^r$. Adding them in base $\ell$ produces carries in at least the lowest $r$ places. The carry count equals the binomial valuation, as follows by subtracting the three factorial valuations $v_\ell(j!)=\sum_{h\ge1}\lfloor j/\ell^h\rfloor$.

Including the prefactor $A$ gives divisibility by $\ell^{s+e}$ term by term. Applying this for each prime proves the theorem.

## Consequence and scope

In formats with a hyperdeterminant, for the modewise action on tensors, the relative character of the hyperdeterminant is
$$
(g_1,g_2,g_3)\longmapsto
(\det g_1)^{D/A}(\det g_2)^{D/B}(\det g_3)^{D/C}.
$$
The formula follows from preservation of the dual Segre hypersurface in characteristic zero and evaluation of the resulting character on scalar matrices. The identity of integral polynomials then reduces in every characteristic. Using the inverse action inverts this character. The theorem shows that each exponent is a multiple of $\gcd(A,B,C)$, so $q-1\mid\gcd(A,B,C)$ suffices in rectangular formats as well.

These arithmetic statements give no distributional bound. In particular the cubical condition $p-1\mid D/m$ itself forces $D/p\ge m(1-1/p)$ for $m\ge 2$. Thus the direct degree-over-field-size bound cannot establish anti-concentration in this regime. The family $m=p-1$ lies outside the large-prime range of the cited report's Lemma 5.3. No reduction from special-linear to ordinary tensor isomorphism follows from this divisibility alone.
