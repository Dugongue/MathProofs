# A weighted disc criterion for uniform subconvexity

**Result and dependence.** For fixed $n\ge1$ and a number field $F$, the standard finite $L$-function of a unitary cuspidal $\pi$ of $\mathrm{GL}_n(\mathbb A_F)$ satisfies
$$
|L(1/2,\pi)|\ll_{n,F,\varepsilon} C(\pi)^\varepsilon
$$
for every $\varepsilon>0$, **assuming the three stated inputs** from [constantterm/gln at revision 2e2c0bfdd88e](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Main.lean#L111-L136). Thus $\varepsilon=1/8$ gives the requested power saving for [ProofAtlas v36 status 12, rank 98](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). Imaginary twists are included in the conductor. We prove the implication and a criterion allowing exceptional zeros, without independently establishing the deep source theorems.

The issue is uniformity. A bound in the height variable with constants depending on a representation does not suffice. We use the source only to remove zeros in one disc. All estimates involving conductors use the classical $L$-function. In particular there is no requirement of a uniform comparison of bad Euler factors between two models.

## 1. A disc estimate with zeros

Let $R=5/2$. Suppose $f$ is holomorphic in a neighbourhood of $|z|\le3$, with
$$
|f(0)|\ge e^{-m},\qquad
\max_{|z|\le1}|f(z)|\le e^m,\qquad
\max_{|z|\le3}|f(z)|\le e^X,\qquad X\ge m\ge1.
$$
Measure the zeros, with multiplicity, by
$$
W=\sum_{|a|<R,\ f(a)=0}\log(R/|a|).
$$
For every $1<r<R$ there exist $B_r<\infty$ and $0<\theta_r<1$, independent of $f,m,X$, such that
$$
\log\max_{|z|\le R}|f(z)|
\le B_r(m+W)^{1-\theta_r}X^{\theta_r}
+\frac{\log(R/r)}{\log(3/r)}X. \tag{1}
$$
In particular, if $m$ is fixed and $W=o(X)$ as $X\to\infty$, the left side is $o(X)$. When $W=0$ this is the uniform principle behind [Growth.disc_bound](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/LFunctions/Growth/LindelofHypothesis.lean#L82). We include the argument with nonzero $W$.

**Proof.** Set
$$
B(z)=\prod_a \frac{R(z-a)}{R^2-\bar a z},\qquad g=f/B.
$$
Then $g$ is zero-free on $|z|<R$, $\log|g(0)|=\log|f(0)|+W$, and $|g|\le e^X$ there by the maximum principle on the boundary. In particular $W\le X+m$.

For $|z|\le1/2$, factors with $|a|\ge3/4$ contribute at most $5W$ to $-\log|B(z)|$ by Harnack's inequality on the disc of radius $3/4$, applied to each nonnegative harmonic function $-\log|B_a|$. To handle $|a|<3/4$, divide $f$ first by the corresponding Blaschke factors for the **unit** disc. The resulting function is bounded by $e^m$ there. On $|z|\le1/2$ the modulus of each ratio of a unit-disc factor to the corresponding $R$-disc factor is
$$
\left|\frac{R^2-\bar a z}{R(1-\bar a z)}\right|\le 5.
$$
There are at most $W/\log(4R/3)$ such factors. Hence $\log|g|\le m+O(W)$ on $|z|\le1/2$.

Choose a holomorphic logarithm $h$ of $g$ on $|z|<R$, with $|\Im h(0)|\le\pi$. Borel–Carathéodory on the two discs just considered gives
$$
\max_{|z|\le1/4}|h(z)|\ll m+W,\qquad
\max_{|z|\le (R+r)/2}|h(z)|\ll_r X .
$$
Indeed the real parts have the stated upper bounds and $|h(0)|\le m+W+\pi$. Hadamard's three-circles theorem applied to $h$ at radii $1/4,r,(R+r)/2$ gives the first term of (1) as a bound for $\max_{|z|\le r}|h(z)|$, with $\theta_r=\log(4r)/\log(2(R+r))$. Since $|B|\le1$, this bounds $\log\max_{|z|\le r}|f|$. A second application to $f$ at radii $r,R,3$ gives (1). Take $X\to\infty$ first and then $r\uparrow R$ for the assertion about $o(X)$. The lower bound at zero controls the other sign.

## 2. Uniform classical estimates

Write $Q=|D_F|^n\mathrm N\mathfrak q_\pi$ and expand the archimedean factor as $\prod_{j=1}^d\Gamma_{\mathbb R}(s+\mu_j)$, where $d=n[F : \mathbb Q]$. Take
$$
C=C(\pi)=Q\prod_{j=1}^d(3+|\mu_j|).
$$
Splitting $\Gamma_{\mathbb C}(s)$ into $\Gamma_{\mathbb R}(s)\Gamma_{\mathbb R}(s+1)$ makes this comparable to the usual convention with weight two at complex places. We use classical standard $L$-function theory (Godement–Jacquet, *Zeta Functions of Simple Algebras*, and Thorner–Zaman, [An unconditional GL(n) large sieve, §2.1, (2.1)–(2.4)](https://arxiv.org/abs/1906.07717)). The reciprocal finite factors are
$$
D_v(s)=\prod_{j=1}^n(1-\alpha_{vj}q_v^{-s}),\qquad
|\alpha_{vj}|\le q_v^{1/2},\qquad \Re\mu_j\ge-1/2 .
$$
Here $q_v$ denotes residue field size and zero parameters are allowed. These coarse bounds suffice. A normalization trivial on the positive split centre can always be undone by an imaginary twist, translating $s$ and each $\mu_j$ together and preserving the parameter inequalities.

The only possible pole of the finite part is a simple pole $a=1+i\tau$ for a norm character in degree one. In this case put $H(s)=L(s,\pi)(s-a)/(s+2-i\tau)$, cancelling the pole. Otherwise put $H=L$. In either case $|L(1/2,\pi)|\le5|H(1/2)|$. On $\Re s\ge2$ the Euler products for $L$ and its inverse are uniformly bounded by $\zeta_F(3/2)^n$. The extra ratio lies between $1/4$ and $1$ in modulus. Thus $f(z)=H(3+z)$ meets the inner and centre bounds of §1 with $m=m(n,F)$.

For the outer bound, on $s=-1+it$ the functional equation and the reciprocal Euler bound on the reflected side give
$$
|H(s)|\ll_{n,F}
Q^{3/2}\prod_{j=1}^d (3+|\mu_j|+|t|)^{3/2}
\ll_{n,F} C^{3/2}(1+|t|)^{3d/2}.
$$
In fact the gamma quotient in modulus for each parameter is
$|\Gamma_{\mathbb R}(2+it+\mu_j)/\Gamma_{\mathbb R}(-1+it+\mu_j)|$ by conjugation for the dual. The numerator has real argument part at least $3/2$, so Stirling's ratio estimate and boundedness on compact sets give the stated bound, including zeros of the reciprocal denominator. The pole-removing ratio is bounded on this line. The completed function with poles removed is of finite order, and the reciprocal gamma factors have finite order. Apply Phragmén–Lindelöf on $-1\le\Re s\le2$ to $H(s)/(3+s)^{2d}$, using these two vertical bounds. This gives the outer bound in §1 with
$$
X=m+A_{n,F}+\tfrac32\log C
$$
for a sufficiently large fixed positive constant $A_{n,F}$. All constants are independent of the twist.

Consequently the classical implication
$$
\sum_{|\rho-3|<5/2,\ H(\rho)=0}\log\frac{5/2}{|\rho-3|}
=o(\log C)\quad\Longrightarrow\quad |L(1/2,\pi)|\ll_\varepsilon C^\varepsilon
\tag{2}
$$
holds on any such family with uniform little-oh as $C\to\infty$. Bounded conductors already satisfy the required bound by the outer estimate. The same reasoning at one fixed $r$ close enough to $R$ gives a power saving whenever the sum is at most $c\log C$ for all sufficiently large $C$ and some sufficiently small fixed $c>0$. The central value can vanish. Zeros exactly on the boundary carry no cost. For other methods relating zero counts to subconvexity see Soundararajan–Thorner, [Weak subconvexity without a Ramanujan hypothesis](https://arxiv.org/abs/1804.03654).

## 3. Transfer of the zero condition

We specify the cited inputs and the associated identifications. Choose a model $k$ of $F$ inside an algebraic closure of $\mathbb Q$. Take a nonzero smooth maximal-compact-finite cuspidal pure tensor $\phi\in\pi$, spherical outside finitely many places. Its realization on $\mathrm{GL}_n(\mathbb A_k)$ is continuous, rationally invariant on the left, transforms by a central character, and has vanishing constant terms along all maximal standard parabolics. It is bounded by the classical rapid decrease of cusp forms on Siegel sets modulo the centre, since the central character is unitary. See Miller–Schmid, [On the rapid decay of cuspidal automorphic forms](https://arxiv.org/abs/1106.2149) for the archimedean estimate, applied to the finitely many arithmetic quotients at fixed finite level. In rank one boundedness is immediate. These are the conditions of [IsCuspForm, lines 3947–3955](https://math.mit.edu/~drew/gln/challenge/Challenge.lean).

**First input.** In the second conjunct of **ramanujan_selberg**, use [Eigen.OverField, especially Forms.every, Agrees.satake and Tempered.parameters and roots](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/AutomorphicForms/Eigenforms/Statement.lean). There is a unitary source cusp object $\sigma$ of rank $n$ agreeing with the Hecke data of $\phi$. Let $A$ be its singleton isobaric multiset. At almost all finite places its source Satake multiset is precisely $\{\alpha_{vj}\}_j$.

To check the last normalization, the [Sat definition, lines 3975–3980](https://math.mit.edu/~drew/gln/challenge/Challenge.lean) uses the sum over right compact cosets of the minuscule double coset with $i$ uniformizers and $n-i$ units on the diagonal. In normalized spherical induction with unramified characters taking values $\alpha_j$ at the uniformizer, the eigenvalue is $q^{i(n-i)/2}e_i(\alpha)$. Indeed upper triangular representatives have diagonal $\varpi^{\epsilon_j}$ for zero-one vectors of sum $i$. The lattices between $\varpi\mathcal O^n$ and $\mathcal O^n$ give, by column echelon form modulo $\varpi$, one free residue entry for each $a<b$ with $\epsilon_a=1,\epsilon_b=0$. Multiplying their count by the normalized induction factor $q^{-\sum_{a<b}(\epsilon_a-\epsilon_b)/2}$ gives $q^{i(n-i)/2}$ for each vector. Summing the character monomials proves the formula. The spherical constituent has this same eigenvalue.

Also by the first input, each source reciprocal local factor $D_v^*(s)$ for $A$ is a product of factors $1-bq_v^{-s}$ with $|b|=q_v^{-j/2}$ for integers $j\ge0$. Its inverse archimedean factor $G^*(s)$ is nonvanishing for $\Re s>1/2$. Indeed the tempered real twists have real part zero and the complex twists are purely imaginary. The remaining real shifts are parity or half a nonnegative integer, and the complex shifts are half an absolute integer. See the [parameter formulas](https://math.mit.edu/~drew/gln/challenge/Challenge.lean) at lines 344, 398–400, 2615–2619 and 9937–9948. All gamma arguments then have positive real part.

**Second input.** The **words** theorem contains the unqualified [AutomorphicFormDictionary, Dict.OverField.bijection and isobaric](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/AutomorphicForms/CuspFormCorrespondence/Statement.lean). Apply the bijection to the unitary $A$. It supplies $P$ with the relation called *Same*, meaning its root multisets equal the source Satake multisets outside finitely many places. The *factor* field of *SameLocalInvariants* says $D_v^*(s)=\prod_{z\in P.\mathrm{roots}(v)}(1-zq_v^{-s})$ at every finite place. Thus $D_v^*=D_v$ outside some finite set $S$.

**Third input.** The **riemann_hypothesis_standard_and_pairs** theorem supplies [GrandRiemannIsobaric, lines 21–38](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/LFunctions/GrandRiemannHypothesis/Statement.lean). For this unitary $A$ take the conclusion with real shift zero. It gives an entire $\Xi$ with all zeros on $\Re s=1/2$ and a polynomial $P_0(s)$ made from the specified pole factors. In $\Re s>1$ the product of $(D_v^*)^{-1}$ equals $\Xi(s)G^*(s)/P_0(s)$. Thus
$$
L(s,\pi)=\frac{\Xi(s)G^*(s)}{P_0(s)}
\prod_{v\in S}\frac{D_v^*(s)}{D_v(s)} .
$$
The identity extends meromorphically. In $\Re s>1/2$ the numerator and each local correction are holomorphic and nonvanishing by the parameter bounds. Dividing by a polynomial can introduce poles only. In the norm-character case the removal of the actual simple pole leaves a nonzero value there. Hence $H$ has no zeros in that half-plane. The open disc in (2) lies inside it, so $W=0$ and (2) proves the stated uniform bound.

No size estimate in this last step depends on the finite exceptional set. The same method works if the participating completions agree only away from a variable finite set, provided their remaining factors are regular and nonzero in the open disc. This is why local matching and uniformity can be addressed separately.

