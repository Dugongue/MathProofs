# Dense normal generators and boundary limits of the division function

Fix a number field $K\subset\mathbf C$. Write $S_*$ for all real places, $L_m=K(m,S_*)$ for the narrow ray field of an integral ideal $m$, and $G_m=\operatorname{Gal}(L_m/K)$. Use arithmetic Frobenius. We study the **identity-class value**

$$
\alpha_m=V_{m,S_*,1}(1)
$$

of W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), abbreviated HHKK. All assertions about these values use the preprint's displayed formulas and normal-basis theorem as inputs.

## Theorem 1. Density even with a prescribed lower field

For every integral ideal $m_0\ne0$ the set

$$
\{\alpha_{m_0 b}: b\text{ squarefree},\ (b,m_0)=1\}
$$

is dense in $\mathbf C$. The primes of $b$ may avoid any given finite set and have arbitrarily large norms. Each resulting value generates a field containing $L_{m_0}$, and its conjugates form a normal basis.

In particular the marked values in **any nonempty open disk** generate $K^{\rm ab}$ over $K$. There is a divisibility chain of moduli cofinal among all integral ideals whose identity-class values converge to any prescribed complex number. More generally the values on such a chain can follow any sequence of complex targets with an error tending to zero.

The density assertion concerns the specified analytic values themselves. No rescaling, choice of class, or linear combination of the values enters the statement.

## 1. The coefficients and a deformation by large primes

HHKK (27), (37), (41) and Proposition 5.1 give, with $g$ identified with its Artin automorphism,

$$
g(\alpha_m)=\sum_{\chi\in\widehat G_m}c_\chi(m)\chi(g),\qquad
c_\chi(m)=b_\chi(1)
\prod_{\substack{\mathfrak p\mid m\\\mathfrak p\nmid\mathfrak f_\chi}}
\frac{1-\chi(\mathfrak p)^{-1}/N\mathfrak p}{1-1/N\mathfrak p}.
$$

Here $\mathfrak f_\chi$ denotes the finite conductor. We identify characters across levels by inflation. The numbers $b_\chi(1)$ are independent of the ambient level, and $\sum_\chi |b_\chi(1)|<\infty$ over the countable union of the character groups by the stronger weighted bound following (27). Every coefficient in the display is nonzero, since the orbit is a normal basis and the Fourier matrix diagonalizes its group determinant.

Fix $m$, write $G=G_m$, $c_\chi=c_\chi(m)$, and let $t_h\ge0$ be arbitrary real numbers for $h\in G$. The following number is a limit of $\alpha_{mb}$ with squarefree $b$ supported on primes of norms tending uniformly to infinity:

$$
\mathcal A(t)=\sum_{\chi\in\widehat G}c_\chi
\exp\left(\sum_{h\in G} t_h(1-\chi(h)^{-1})\right).
\tag{1}
$$

Indeed for each $h$ the reciprocal norms of primes in class $h$ have divergent sum by Chebotarev's density theorem. For each sufficiently large lower cutoff $Y$ take a finite set of these primes of norm $>Y$ coprime to $m$ with reciprocal sum between $t_h$ and $t_h+1/Y$, using none for $t_h=0$. Take $b$ to be their product over all classes. For each old character the logarithm of each additional factor, by the Taylor series at one, is

$$
\frac{1-\chi(h)^{-1}}{N\mathfrak p}+O((N\mathfrak p)^{-2}).
$$

The sum of errors tends to zero. All the products, including those for new characters, are uniformly bounded for fixed $m,t$, since the absolute value of each factor is at most $(Q+1)/(Q-1)$ at norm $Q$. Every new character has conductor divisible by a prime of norm $>Y$, because every real place was already included. The absolutely summable tail of (27) therefore tends to zero. This proves (1).

## 2. A real-linear criterion for the full complex plane

Suppose there are at least two unordered pairs $\{\chi,\chi^{-1}\}$ with $\chi^2\ne1$. For each pair choose one representative and form the nonzero real-linear map

$$
A_\chi: \mathbf C\longrightarrow\mathbf C,\qquad
A_\chi(z)=c_\chi z+c_{\chi^{-1}}\bar z.
$$

**Lemma.** If the sum of their image spaces is $\mathbf C$, then the image of (1) is $\mathbf C$.

**Proof.** Put $a=\sum_{\chi^2=1,\ \chi\ne1}c_\chi$. The equation

$$
a+\sum_{\{\chi,\chi^{-1}\}} A_\chi(z_\chi)=0
$$

over the chosen non-self-inverse pairs has a solution with every $z_\chi\ne0$. In fact it is solvable by surjectivity. A coordinate corresponding to a map of rank one can vary in its kernel. For a map of rank two one can vary another coordinate with nonzero image and compensate using this invertible map. Hence the solution space is contained in none of the coordinate zero sets, and a real affine space cannot be covered by finitely many proper affine subspaces.

Fix a target $y$. For large positive $R$, slightly perturb that solution so the left side becomes $e^{-R}(y-c_1)$, using a fixed real-linear right inverse. All coordinates stay nonzero. Assign logarithms $u_\chi$ to the perturbed coordinates, conjugate logarithms to the inverse characters, and zero to all self-inverse characters. The logarithms can be chosen uniformly bounded by using local branches at the original nonzero coordinates.

The map from real arrays $s_h$ with sum zero to arrays $v_\chi$ with $v_1=0$ and $v_{\chi^{-1}}=\bar v_\chi$, given by

$$
v_\chi=\sum_h s_h(1-\chi(h)^{-1}),
$$

is a real isomorphism by finite Fourier inversion. Choose the uniformly bounded preimage of $u$. Set $t_h=s_h+R/|G|$. All entries are positive for sufficiently large $R$, and the logarithmic multiplier has increased by $R$ on every nontrivial character and by zero on the trivial one. Formula (1) is now $c_1+e^R e^{-R}(y-c_1)=y$. $\square$

## 3. Forcing the criterion by one splitting rational prime

Choose a finite Galois extension $M/\mathbf Q$ containing $K$, $\mu_7$, and seventh roots of a generating set of $\mathcal O_K^\times$. Choose a rational prime splitting completely in $M$, outside all prescribed exclusions and away from the rational primes below $7m_0$. Denote this rational prime by $p$. Fix a place $P$ of $M$ over it and put $\mathfrak p=P\cap\mathcal O_K$. For $K\not\subset\mathbf R$ take $m=m_0\mathfrak p$. For $K\subset\mathbf R$ take $m=m_0(p)$, so that every prime over $p$ is included, each to exponent one. Then $L_m/K$ has inertia at $\mathfrak p$ of order divisible by seven. Indeed the kernel on lowering from $m$ to $m/\mathfrak p$ is the residue unit group at $\mathfrak p$ modulo the image of units satisfying the old ray conditions, by approximation and the ray exact sequence. This is the image of local units under reciprocity. Every global unit reduces to a seventh power and the residue group has order divisible by seven.

Choose $d\in G_m$ of order seven. There are at least three non-self-inverse character pairs, since characters of $\langle d\rangle$ extend to $G_m$. Write $\alpha=\alpha_m$ and

$$
v_g=g(\alpha)-gd(\alpha)\qquad(g\in G_m).
$$

All these differences are nonzero. Their Fourier expansions have zero contributions from self-inverse characters. Each remaining pair contributes $A_\chi(\chi(g)(1-\chi(d)))$. It is therefore enough to prove that the $v_g$ do not all lie on a single real line through zero.

Suppose they do. All the ratios $v_g/v_1$ are real. They generate $L_m$ over $K$. Indeed if $\sigma\in G_m$ fixes the ratios, then $\sigma(v_g)=\lambda v_g$ with $\lambda=\sigma(v_1)/v_1$. Commutation with all $g$ implies $g(\lambda)=\lambda$ and hence $\lambda\in K$. Comparing coefficients in the normal basis in $\sigma(v_1)=\lambda v_1$ gives $\{\sigma,\sigma d\}=\{1,d\}$. Since $d$ has order seven, $\sigma=1$.

If $K\subset\mathbf R$, generation by real ratios makes $L_m$ real. But $L_m$ contains $K(\mu_p)$. Indeed an ideal prime to $p$ acts on $\mu_p$ by its absolute norm, and a totally positive principal generator congruent to one modulo $(p)$ has norm congruent to one modulo $p$. Reciprocity thus gives the inclusion. This contradicts reality.

If $K\not\subset\mathbf R$, let $c$ denote complex conjugation. Then $(c^{-1}P)\cap\mathcal O_K\ne\mathfrak p$. Otherwise $c^{-1}P$ would be an image of $P$ under $\operatorname{Gal}(M/K)$, forcing $c$ to fix $K$ pointwise by triviality of the decomposition group. It follows that $M c(L_m)/M$ is unramified at $P$, since the conjugate prime in $K$ lies outside $m$. On the other hand $M L_m/M$ ramifies there because the rational prime splits completely in $M$. The real ratios lie in $c(L_m)$ as well as $L_m$, so the generation result gives $M L_m\subset M c(L_m)$, a contradiction.

The lemma and (1) now prove density, with $b$ in the theorem obtained by combining the splitting prime factors just chosen and the primes used in (1). Any finite abelian extension is contained in some $L_{m_0}$ by class field theory. Thus every nonempty open disk supplies generators for fields containing each such extension. To follow a sequence $y_j$, at step $j$ apply density with starting ideal the least common multiple of the previous modulus and $(j!)$, requesting error less than $1/j$. This proves all claims of Theorem 1. $\square$

## Theorem 2. Unbounded continuous families of limits on a fixed line

The single-variable restriction $P_K(1,\tau,\tau\cdot1)$ of HHKK (48) has an unbounded connected set of finite cluster values along the positive reciprocal integers $\tau=1/F\to0$. This set includes the image of a nonconstant entire exponential polynomial on the positive real axis. Each individual sample is an algebraic number. In particular the cluster set contains uncountably many transcendental numbers.

**Proof.** By HHKK (49) and the identity-class marking, the value at $1/F$ equals $\alpha_{(F)}$. We give an argument with rational primes only, since the first theorem allowed arbitrary ideals.

Let $d=[K: \mathbf Q]$. For a sufficiently large rational prime $p$ put $m=(p)$. Every $c_\chi(m)$ lies in the same open half-plane $\operatorname{Re}z+\operatorname{Im}z>0$. To see this, HHKK (21), (27) and the coverage argument express each $b_\chi(1)$ as a nonzero positive combination of terms within $1/100$ of $1$ or $i$. Consequently $\operatorname{Re}b_\chi(1)+\operatorname{Im}b_\chi(1)$ is bounded below by a fixed positive multiple of $|b_\chi(1)|$. The extra product for $m$ differs from one in absolute value by at most $(1+2/(p-1))^d-1$, which tends to zero. This proves the half-plane assertion.

Take $p$ also unramified in the normal closure $K'$ of $K$. Then $K'$ and $\mathbf Q(\mu_p)$ are linearly disjoint by total ramification at $p$. Let $M'$ be a finite normal closure over $\mathbf Q$ of $L_m$, which contains $K'$ and $\mathbf Q(\mu_p)$ by the norm argument above. Choose $\sigma\in\operatorname{Gal}(M'/\mathbf Q)$ fixing $K'$ pointwise and acting nontrivially on $\mu_p$. Rational primes $q$ with Frobenius conjugate to $\sigma$ have divergent reciprocal sum. They split completely in $K$, and the multiset of the $d$ classes $h_i\in G_m$ of the primes over $q$ is independent of $q$. Indeed, choose a prime of $M'$ with Frobenius exactly $\sigma$. Its translates by representatives of the cosets $\operatorname{Gal}(M'/K)\backslash\operatorname{Gal}(M'/\mathbf Q)$ give the $d$ primes on restriction to $K$, since the decomposition group is contained in the normal subgroup fixing $K'$. Their Frobenius elements restrict from the corresponding conjugates of $\sigma$ to $L_m$. Each acts nontrivially on $\mu_p$.

For each $s\ge0$ take products of distinct such $q$ tending uniformly to infinity with reciprocal sum tending to $s$, always taking at least one prime. With $F=p\prod q$, the argument of (1) gives the limit

$$
H(s)=\sum_{\chi\in\widehat G_m}c_\chi(m)e^{s\lambda_\chi},
\qquad
\lambda_\chi=\sum_{i=1}^d(1-\chi(h_i)^{-1}).
$$

Every exponent has nonnegative real part and at least one has positive real part by character separation. After grouping identical exponents every group coefficient is nonzero by the half-plane assertion. Put $a=\max_\chi\operatorname{Re}\lambda_\chi>0$. Then $e^{-as}H(s)$ differs by a term tending to zero from a nonzero trigonometric sum with distinct frequencies. The mean square of that sum on $[0,T]$ tends to the sum of squared absolute coefficients by integrating the cross terms. Thus $|H(s)|$ is unbounded along a sequence. Continuity gives the connected set of limits and its uncountability. $\square$

## Corollary. Transcendence over the field of meromorphic germs in the parameter

There is no nonzero polynomial in one indeterminate with coefficients meromorphic germs at $\tau=0$ that vanishes on the above restriction even just at all sufficiently small positive reciprocal integers.

**Proof.** Multiply through by an integral power of $\tau$ so all coefficients are holomorphic and at least one is nonzero at zero. Every finite cluster value must then be a root of the nonzero polynomial obtained at zero. Theorem 2 gives infinitely many such values. $\square$
