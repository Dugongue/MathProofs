# Hermite jet determinants and prime-power criteria

Let $F$ be a number field, let $R=\mathcal O_F$, and let $x=N+1$ be a positive integer. Write $t_+=\max(t,0)$. For any number field $K$, put
$$
 W_K(y)=\sum_{\mathfrak P}\sum_{j\ge1}
       (y-(N\mathfrak P)^j)_+\log N\mathfrak P
       \qquad(y\ge1).
$$
The sums run over nonzero prime ideals and only finitely many terms are nonzero. The quantity $W_K$ is the first Riesz mean of the coefficients of $-\zeta'_K/\zeta_K$.

## 1. A rank-$x$ lattice with prescribed Hermite jet layers

Fix $\mathfrak p$ of $R$, let $A=R_{\mathfrak p}$, and put $q=N\mathfrak p$. Work in $V=A[T]_{<x}$ and its $A$-linear dual $V^\vee$. Use one of the following flags of monic polynomials.
$$
\begin{array}{lll}
\text{Affine}& P_k(T)=(T^q-T)^{q^{k-1}} & d_k=\deg P_k=q^k,\\
\text{Toric}& P_k(T)=(T^{q-1}-1)^{q^{k-1}} & d_k=\deg P_k=(q-1)q^{k-1}.
\end{array}
$$
Write $I_k$ for the image of $V\to A[T]/(P_k)$, and $U_k\subseteq V^\vee$ for the pullback of $I_k^\vee$. For nonnegative integer weights $w_k$, put $b_0=0$, $b_k=\sum_{j=1}^k w_j$, and let $h=\#\{k:d_k<x\}$. Define
$$
 M_{\mathfrak p}(x;w)=
 \sum_{k=1}^h (\mathfrak p A)^{b_{k-1}}U_k+
     (\mathfrak p A)^{b_h}V^\vee .
$$
If $h=0$, take $M_{\mathfrak p}=V^\vee$.

**Theorem 1.** The lattice $M_{\mathfrak p}$ has full rank $x$, is independent of the choice of uniformizer, and satisfies
$$
  \operatorname{ord}_{\mathfrak p}\det M_{\mathfrak p}(x;w)
  =\sum_{k\ge1}w_k(x-d_k)_+ .
$$

**Proof.** Division by the monic $P_k$ gives $I_k$ the free monomial basis up to degree $\min(x,d_k)-1$ and splits $V\to I_k$. Thus $U_k$ is a direct summand of rank $\min(x,d_k)$. Since $P_k\mid P_{k+1}$, the kernel for $k+1$ is contained in the kernel for $k$, and $U_k\subseteq U_{k+1}$. A retraction $V^\vee\to U_k$ restricts to a retraction from $U_{k+1}$. Its kernel is free over the DVR, so a basis of $U_k$ extends to one of $U_{k+1}$, and finally to one of $V^\vee$.

Number an adapted basis $e_0,\ldots,e_{x-1}$, so that $U_k$ is spanned by indices below $d_k$ for $k\le h$. If $k$ is the first index with $i<d_k$, then the coefficient ideal of $e_i$ in $M_{\mathfrak p}$ is $(\mathfrak p A)^{b_{k-1}}$. If no such $k\le h$ exists, it is $(\mathfrak p A)^{b_h}$. The exponent is therefore $\sum_{k:d_k\le i}w_k$ in both cases. Summing over $i$ proves the formula. The use of ideal powers shows independence from the uniformizer. $\square$

**Jet interpretation.** Write $m=q^{k-1}$. Modulo $\mathfrak p$, $P_k$ is the product of $(T-a)^m$ over all $a\in\mathbb F_q$ in the affine case and over $a\in\mathbb F_q^\times$ in the toric case. These factors are pairwise comaximal. The Chinese remainder map on the quotient by $P_k$ identifies it with the direct sum of truncated expansions $f(a+u)\bmod u^m$. Thus the reduction of $U_k$ is the span of the restrictions to degree $<x$ of Hasse coefficient maps $f\mapsto [u^j]f(a+u)$, $0\le j<m$. Indeed the remainder map is split, and over the residue field a functional on its image extends to the whole quotient. Over the completed DVR, Hensel's lemma lifts each simple root of $T^q-T$ or $T^{q-1}-1$, so the same jet description holds there at the lifted points. The nonzero lifted points are Teichmüller units.

**Global lattice.** Take $V_R=R[T]_{<x}$. For any prime-dependent collection of weights, $M_{\mathfrak p}=V_R^\vee\otimes_R R_{\mathfrak p}$ outside a finite set $S$, because $d_1\ge x$ for all sufficiently large norms. For $\mathfrak p\in S$, $M_{\mathfrak p}$ contains $(\mathfrak p R_{\mathfrak p})^{b_h}(V_R^\vee\otimes_R R_{\mathfrak p})$. The quotient modulo this power identifies with $V_R^\vee/\mathfrak p^{b_h}V_R^\vee$, since localization away from $\mathfrak p$ acts by units modulo $\mathfrak p^{b_h}$. Prescribe the image of $M_{\mathfrak p}$ in each such quotient and take its simultaneous inverse image in $V_R^\vee$. The Chinese remainder theorem gives a lattice $M$ having exactly the requested localizations. It is unique because inclusion of finite modules over $R$ can be checked at every maximal ideal.

The determinant $\det M$ is viewed as an ideal using the ordered monomial basis of $V_R$ and its dual. Its local valuations are those of Theorem 1. The dual lattice $M^\vee=\operatorname{Hom}_R(M,R)$ lies in the fraction space of $V_R$, and its determinant is the inverse fractional ideal by local duality. Extend the absolute norm multiplicatively to fractional ideals.

## 2. Exact transfer through finite extensions

**Theorem 2.** Let $E/F$ be any finite extension of number fields. For $\mathfrak P\mid\mathfrak p$, write $f_{\mathfrak P}=f(\mathfrak P/\mathfrak p)$, and use the weights
$$
 w_{\mathfrak p,k}=\sum_{\substack{\mathfrak P\mid\mathfrak p\\ f_{\mathfrak P}\mid k}}
                   f_{\mathfrak P}.
$$
Then the global affine and toric lattices $M^{\mathrm{aff}}_{E/F}(x)$, $M^{\mathrm{tor}}_{E/F}(x)$ have rank $x$ over $R$, and
$$
 \log N_F\det M^{\mathrm{aff}}_{E/F}(x)=W_E(x),\qquad
 0\le \log N_F\det M^{\mathrm{tor}}_{E/F}(x)-W_E(x)
       \ll_E x\log(2x).
$$
The affine determinant ideal equals the relative ideal norm of $\det M^{\mathrm{aff}}_{E/E}(x)$.

**Proof.** The affine local formula, after multiplication by $\log q$ and summation, contributes for every $\mathfrak P\mid\mathfrak p$ exactly
$$
 \sum_{j\ge1}(x-q^{j f_{\mathfrak P}})_+ f_{\mathfrak P}\log q .
$$
This is the contribution of $\mathfrak P$ to $W_E(x)$. The local exponent is also the valuation of the relative ideal norm, since $N_{E/F}\mathfrak P=\mathfrak p^{f_{\mathfrak P}}$. This includes the ramified primes.

The toric degrees are smaller. At a fixed $\mathfrak p$, each difference of ramps is at most $q^{k-1}$, and is zero unless $(q-1)q^{k-1}<x$. The sum of these differences is at most $xq/(q-1)^2\le 4x/q$ by the geometric series. The weights are at most $[E:F]$ by the local degree formula. For each rational prime $p$, the sum of the residue degrees of primes of $F$ above $p$ is at most $[F: \mathbb Q]$. Consequently
$$
 \sum_{N\mathfrak p\le x+1}\frac{\log N\mathfrak p}{N\mathfrak p}
 \le [F: \mathbb Q]\sum_{p\le x+1}\frac{\log p}{p}
 \ll_F\log(2x)
$$
by partial summation from Chebyshev's estimate. This proves the comparison. $\square$

## 3. The determinant criterion

**Theorem 3.** Fix $E/F$. The following three assertions are equivalent.

1. The nontrivial zeros of $\zeta_E$ lie on $\Re s=1/2$.
2. There are $C,x_0$ such that for all integers $x\ge x_0$,
   $$
    \log N_F\bigl(\det(M^{\mathrm{tor}}_{E/F}(x)^\vee)\bigr)
        \le -x^2/2+C x^{3/2}.
   $$
3. For every $\varepsilon>0$ there are $C_\varepsilon,x_{0,\varepsilon}$ such that the same inequality holds with error $C_\varepsilon x^{3/2+\varepsilon}$.

The statements are also equivalent with the affine lattice in place of the toric lattice.

**Proof.** Grenié and Molteni's smoothed prime ideal theorem gives $W_E(y)=y^2/2+O_E(y^{3/2})$ under the first condition. Theorem 2 and determinant duality give the second condition, which implies the third. [Grenié and Molteni, Theorem 1.1](https://arxiv.org/abs/1312.4465)

For the converse, Theorem 2 translates the inequality into
$$
 W_E(x)\ge x^2/2-O_{E,\varepsilon}(x^{3/2+\varepsilon})
$$
at the integers. The function $W_E(y)$ is nondecreasing. Taking $x=\lfloor y\rfloor$ extends the lower bound to all large real $y$, since $y^2/2-x^2/2=O(y)$.

Put $H(y)=y/2-W_E(y)/y$. For $\Re s>1$, absolute convergence and integration of each ramp give
$$
 \int_1^\infty H(y)y^{-s-1}\,dy
 =\frac{1}{2(s-1)}+
   \frac{\zeta'_E(s)}{s(s+1)\zeta_E(s)} .
$$
In fact $\int_v^\infty(1-v/y)y^{-s-1}\,dy=v^{-s}/[s(s+1)]$ for $v>1$. At $s=1$ the displayed poles cancel. At a zero $\rho$ with $\Re\rho>1/2$ of multiplicity $m_\rho$, the transform has a simple pole with residue $m_\rho/[\rho(\rho+1)]$.

Suppose such a zero exists. Choose $1/2<\alpha<\Re\rho$ using the bound with $\varepsilon=\alpha-1/2$. Then $G(y)=Cy^\alpha-H(y)$ is nonnegative for all $y\ge Y$ for sufficiently large $C,Y$. The Mellin transform on $[Y,\infty)$ has meromorphic continuation to $\Re s>\alpha$ by the displayed identity. The cutoff changes the transform by an entire function. Its abscissa of convergence $\sigma_c$ is finite and at least $\Re\rho$, since the transform has a pole at $\rho$.

A Mellin transform of a nonnegative function has a singularity at its finite real abscissa. To see this, substitute $y=e^t$ and suppose the transform extends holomorphically near $\sigma_c$. Choose a real $a>\sigma_c$ close enough that its Taylor series reaches a real point $a-u<\sigma_c$. The Taylor terms there are the integrals of $e^{-at}G(e^t)(ut)^k/k!$ over $t\ge\log Y$, all nonnegative for $Y\ge1$. Monotone convergence would then make the original integral converge at $a-u$, a contradiction.

But any real singularity of this continuation to the right of $\alpha$ is a simple pole with strictly negative residue, contributed by a real zero of $\zeta_E$ through $-H$. The transform is nonnegative on the real axis to the right of $\sigma_c$, which rules out a negative residue at $\sigma_c$. Therefore there is no such $\rho$. The functional equation supplies the reflected half of the critical strip. This is the signed triangular criterion specialized to the determinant of Theorem 2. [Whidden, Theorem 3.1 and §3.5](https://hexagonmath.org/pdf/2611.01174v1) $\square$

## 4. Two reductions for finite-order Hecke characters

**Corollary 4.** For a finite-order Hecke character $\chi$ of $F$, let $E/F$ be the cyclic class field cut out by $\ker\chi$. The bound in Theorem 3 for $M^{\mathrm{tor}}_{E/F}(x)$ implies GRH for $L(s,\chi)$ and for the $L$-functions of all powers of $\chi$.

**Proof.** Artin reciprocity and abelian zeta factorization identify $\zeta_E$ with the product of $\zeta_F$ and the nontrivial Hecke factors attached to $\operatorname{Gal}(E/F)$. Those nontrivial factors are entire, and $\zeta_F$ is holomorphic away from $s=1$. Thus any zero off the line in the open critical strip of an individual factor would be a zero of $\zeta_E$. This applies at every finite and infinite conductor, since the class field is defined by the whole idele class character. $\square$

**Corollary 5.** A determinant criterion for $M^{\mathrm{tor}}_{K/\mathbb Q}(x)$ in all finite Galois extensions $K/\mathbb Q$ containing $i$ suffices for ERH for every number field and GRH for every finite-order Hecke character.

**Proof.** For a given $E$ choose the normal closure $K$ of $E(i)/\mathbb Q$. Then $K/\mathbb Q$ and $K/E$ are Galois. Theorem 3 gives ERH for $\zeta_K$, and the Aramata–Brauer theorem makes $\zeta_K/\zeta_E$ entire. Hence every open-strip zero of $\zeta_E$ is a zero of $\zeta_K$. Taking $E$ to be the cyclic class field from Corollary 4 gives the Hecke conclusion. Every such $K$ is totally imaginary. [Uchida's proof of the Aramata–Brauer theorem](https://matwbn.icm.edu.pl/ksiazki/aa/aa24/aa2438.pdf) $\square$

## 5. A single jet layer at completely split primes

**Theorem 6.** Let $E/F$ be Galois of degree $n$. At an unramified prime $\mathfrak p$ splitting completely in $E$ use weight $w_{\mathfrak p,1}=1$, and use zero weights at all other layers and primes. For the resulting affine or toric lattice $M^{\mathrm{split}}_{E/F}(x)$,
$$
 \log N_F\det M^{\mathrm{split}}_{E/F}(x)
     =\frac{W_E(x)}{n}+O_E(x^{3/2}) .
$$
Accordingly ERH for $\zeta_E$ is equivalent to the eventual one-sided bound
$$
 \log N_F\bigl(\det(M^{\mathrm{split}}_{E/F}(x)^\vee)\bigr)
    \le -\frac{x^2}{2n}+O_E(x^{3/2}) .
$$
Here the determinant uses only values at residue points, through $U_1$.

**Proof.** The affine log norm is the sum of $(x-N\mathfrak p)_+\log N\mathfrak p$ over the specified primes. Each such prime contributes $n$ copies of that term to $W_E(x)$ from the first powers of primes above it. All other unramified contributions to $W_E(x)$ arise from thresholds $q^\ell$ with $\ell\ge2$. The grouped weight at each such threshold is at most $n$, by Theorem 2. Their total is bounded by
$$
 n x\sum_{\ell=2}^{\lfloor\log_2 x\rfloor}
       \sum_{N\mathfrak p\le x^{1/\ell}}\log N\mathfrak p
 \ll_E x(\sqrt{x}+x^{1/3}\log(2x))
 \ll_E x^{3/2}.
$$
For the inner sum use $\sum_{N\mathfrak p\le t}\log N\mathfrak p\le [F: \mathbb Q]\sum_{p\le t}\log p\ll_F t$. At the finitely many ramified primes, the omitted first-power terms with $\ell=1$ contribute $O_E(x)$. This proves the affine statement. The toric comparison follows from the same valuation estimate as in Theorem 2. Finally use Theorem 3 to obtain the equivalence. Whidden obtains the corresponding split-prime numerical criterion over $\mathbb Q$ in Appendix M. [Whidden, Appendix M](https://hexagonmath.org/pdf/2611.01174v1) $\square$

## 6. A determinant criterion for primitive powers of a Hecke character

Use the affine and toric rank-$x$ Hermite jet lattices $M^{\mathrm{aff}}_{E/F}(x)$ and $M^{\mathrm{tor}}_{E/F}(x)$ of Theorem 2. In the expressions below choose one construction throughout. All ideal norms extend to fractional ideals by multiplicativity.

**Theorem 7.** Let $\chi$ be a finite-order Hecke character of a number field $F$ with order $n>1$. Let $E/F$ be the cyclic class field cut out by $\ker\chi$. Write $E_d$ for its unique intermediate field of degree $d$ over $F$, for each $d\mid n$. For an integer $x\ge1$ define the fractional ideal
$$
 D_\chi(x)=\prod_{d\mid n}\left(\det M_{E_d/F}(x)\right)^{\mu(n/d)} .
$$
The following are equivalent, for either choice of lattice.

1. Every $L(s,\chi^u)$ with $\gcd(u,n)=1$ satisfies GRH.
2. For some $C,x_0$, all integers $x\ge x_0$ satisfy $\log N_F D_\chi(x)^{-1}\le C x^{3/2}$.
3. For every $\varepsilon>0$, the estimate in condition 2 holds eventually with error $C_\varepsilon x^{3/2+\varepsilon}$.

The local valuation of $D_\chi(x)$ at a prime ramified in $E/F$ is zero. At an unramified prime $\mathfrak p$ of norm $q$, choose $a_{\mathfrak p}\bmod n$ with $\chi(\operatorname{Frob}_{\mathfrak p})=\exp(2\pi i a_{\mathfrak p}/n)$, where $\chi$ denotes also the associated character of $\operatorname{Gal}(E/F)$. Then
$$
 \operatorname{ord}_{\mathfrak p} D_\chi(x)
  =\sum_{k\ge1}c_n(k a_{\mathfrak p})(x-d_k)_+,
 \qquad
 c_n(v)=\sum_{\substack{u\bmod n\\\gcd(u,n)=1}}e^{2\pi iuv/n},
$$
where $d_k=q^k$ in the affine case and $d_k=(q-1)q^{k-1}$ in the toric case.

**Proof.** Under Artin reciprocity, the characters inflated from $\operatorname{Gal}(E_d/F)$ are exactly the powers of $\chi$ whose order divides $d$. Abelian zeta factorization and the identity $\sum_{t\mid m}\mu(t)=1_{m=1}$ give a meromorphic identity
$$
 Z_\chi(s):=\prod_{\gcd(u,n)=1}L(s,\chi^u)
         =\prod_{d\mid n}\zeta_{E_d}(s)^{\mu(n/d)} .
$$
All characters on the left are nontrivial, so $Z_\chi$ is entire. At the local factor of any unramified prime the logarithmic derivative of each factor $L(s,\chi^u)$ has coefficient $\chi(\operatorname{Frob}_{\mathfrak p})^{uk}\log q$ at $q^k$. At a ramified prime the inertia subgroup is nontrivial. Every order-$n$ character of the cyclic group is faithful, so every such character is ramified there and its local factor is $1$. Applying the same factorization prime by prime shows that the Möbius combination of the weights $w_{\mathfrak p,k}$ in the Hermite construction is $c_n(k a_{\mathfrak p})$ at an unramified prime, and zero at a ramified prime. The asserted local formula follows.

For the affine lattice the signed log norm is exactly
$$
 W_\chi(x)=\sum_{d\mid n}\mu(n/d)W_{E_d}(x).
$$
Replacing every affine determinant by its toric analogue changes this by $O_E(x\log(2x))$, because there are finitely many divisors $d$ and each comparison has that size. Let $W_\chi(y)$ for real $y\ge1$ be the same continuous sum. Each $W_{E_d}$ changes by $O_E(y)$ between $y$ and $\lfloor y\rfloor$. Indeed its slope outside breakpoints is a sum of $\log N\mathfrak P$ over prime powers at most $y$. Chebyshev's estimate bounds the first powers by $O_E(y)$ and the higher powers by $O_E(\sqrt{y}+y^{1/3}\log(2y))$, as in the split-prime proof. Thus the integer bounds transfer to real $y$ with error $O_E(y\log(2y))$.

Assume condition 1. The first Riesz formula for a Hecke function paired with its contragredient gives $W_\chi(y)=O_E(y^{3/2})$. To see the bound from that formula, pair $u$ with $-u$ and count a self-dual factor only once. In the normalized sum $W_\chi(y)/y$ the combined zero terms for a pair are bounded by $(\sqrt y+y^{-1})\sum_\rho 1/|\rho(\rho+1)|$, omitting $\rho=0,-1$ as in the formula. The zeros are counted with multiplicity and this reciprocal sum converges by the standard zero count. The pole term vanishes and the remaining elementary terms are $O_E(1+\log y)$. The formula in the references applies to the actual rank-one Hecke pair. This proves condition 2, which gives condition 3. [Whidden, formula (3.4) and §3.5](https://hexagonmath.org/pdf/2611.01174v1)

Conversely put $H_\chi(y)=-W_\chi(y)/y$. From the ramp transform and zeta factorization its Mellin transform for $\Re s>1$ is
$$
 \int_1^\infty H_\chi(y)y^{-s-1}\,dy
       =\frac{Z_\chi'(s)}{s(s+1)Z_\chi(s)} .
$$
An off-line zero $\rho$ with $\Re\rho>1/2$ would be a pole of this transform of residue $m_\rho/[\rho(\rho+1)]$. Choose $1/2<\alpha<\Re\rho$. Condition 3, with $\varepsilon=\alpha-1/2$, implies $G(y)=C y^\alpha-H_\chi(y)\ge0$ on a tail. Its Mellin transform has a finite real abscissa at least $\Re\rho$. By the nonnegative-transform argument of Theorem 3, it must be singular at that abscissa. The only eligible real singularities are simple poles with strictly negative residues, because $Z_\chi$ is entire and every positive real denominator $s(s+1)$ is positive. A negative residue contradicts nonnegativity of the transform on the real axis immediately to the right of its abscissa. Thus $Z_\chi$ has no zeros with real part greater than $1/2$. Every factor is entire, so each is zero-free there. The functional equations exchange $\chi^u$ with $\chi^{-u}$ within this same family and give condition 1. $\square$

For a quadratic character this construction gives a determinant criterion for its individual $L$-function with no assumption on the zeros of $\zeta_F$. In higher order it covers the primitive powers simultaneously. The local formulas are unconditional, and the criterion is an informal equivalence.

## Factorial comparison and verification scope

The integrated factorial ideal with affine local exponents $\sum_{j=0}^{x-1}\sum_{k\ge1}\lfloor j/q^k\rfloor$ has log norm $\sum_{\mathfrak p,k,m\ge1}(x-mq^k)_+\log q$, where $m$ runs over positive integers. After division by $x$, its Mellin transform for $\Re s>1$ is $\zeta(s)(-\zeta'_F/\zeta_F)(s)/[s(s+1)]$. For $F=\mathbb Q$ this simplifies to $-\zeta'(s)/[s(s+1)]$, which is holomorphic at every zero of $\zeta$. This explains the role of the Hermite jet flag, whose exponent retains one threshold per prime-power layer. Bhargava's $P$-ordering work is the antecedent for the factorial filtration. [Bhargava, *On P-orderings, rings of integer-valued polynomials, and ultrametric analysis*](https://doi.org/10.1090/S0894-0347-09-00638-9)

These are informal proofs. The determinant identities and transport through residue degrees hold unconditionally. The height inequality in Theorem 3 remains an estimate to establish for the lattices defined here. The construction supplies the arithmetic side of a comparison and leaves the proposed automorphic realization open. Axiom's totally real report gives the theta-determinant strategy in its stated setting. [Axiom Math, *The Extended Riemann Hypothesis for Dedekind Zeta Functions of Totally Real Fields*](https://hexagonmath.org/pdf/2611.01389v1)
