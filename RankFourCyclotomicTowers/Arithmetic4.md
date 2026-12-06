# Arithmetic certificates at the rank-four frontier

## A uniform cyclotomic vanishing theorem

Let $E/\mathbb Q$ have good ordinary reduction at a prime $p\ge5$, and suppose the representation on $E[p]$ is surjective. Put $r=\operatorname{rank}E(\mathbb Q)$. Then the cyclotomic $p$-adic $L$-function on the trivial branch satisfies
$$
\operatorname{ord}_{T=0}\mathcal L_p(E,T)\ge r .
$$
Thus four independent rational points force the coefficients of degrees $0,1,2,3$ to vanish. This holds without the Birch–Swinnerton-Dyer conjecture or a hypothesis on $\Sha$.

Here $\Lambda=\mathbb Z_p[[T]]$, $\Gamma=\operatorname{Gal}(\mathbb Q_\infty/\mathbb Q)$, and $T=\gamma-1$ for a topological generator $\gamma$ of $\Gamma$. Let $X$ be the Pontryagin dual of the $p^\infty$-Selmer group over $\mathbb Q_\infty$, with characteristic series $f_X$. Mazur control identifies the $\mathbb Z_p$-rank of $X/TX$ with the corank of the Selmer group at the base. This corank is at least $r$ by the Kummer injection. Localizing at the height-one prime $(T)$ makes each cyclic summand of length $e$ contribute $e$ to the order of $f_X$ and one to the dimension of $X/TX$ after inverting $p$. Therefore
$$
r\le \operatorname{corank}_{\mathbb Z_p}\operatorname{Sel}_{p^\infty}(E/\mathbb Q)
 =\dim_{\mathbb Q_p}((X/TX)\otimes\mathbb Q_p)
 \le \operatorname{ord}_T f_X .
$$
Kato proves the divisibility $f_X\mid\mathcal L_p$. Surjectivity of the residual representation implies surjectivity on the Tate module for $p\ge5$, and the ordinary case is the integral divisibility in Kato's theorem. The resulting order inequality also holds under a version of the divisibility after multiplication of $\mathcal L_p$ by a nonzero $p$-power, since that factor has order zero at $T=0$. [Mazur, ordinary control](https://www.mathnet.ru/php/archive.phtml?jrnid=mat&option_lang=eng&paperid=679&wshow=paper), [Kato, Theorem 17.4](https://www.numdam.org/item/AST_2004__295__117_0/), [Stein–Wuthrich, Theorems 6.1 and 7.3 and §10](https://wstein.org/papers/mcom2649-iwasawa-alg.pdf).

**Unit-leading-coefficient criterion.** Under the same hypotheses, assume the integral $\mathcal L_p(E,T)$ has its coefficient of $T^r$ a $p$-adic unit. Then $X$ is free of rank $r$ over $\mathbb Z_p$ and $T X=0$. At every finite layer $\mathbb Q_n$ of the cyclotomic $\mathbb Z_p$-extension, the Mordell–Weil rank is $r$ and $\Sha(E/\mathbb Q_n)[p^\infty]=0$. The same conclusion holds when one starts with a certified arithmetic lower bound $r$ and verifies the unit coefficient at degree $r$.

Indeed $\mathcal L_p=T^r u(T)$ with $u(T)$ a unit, so Kato and the arithmetic lower bound give $\operatorname{char}_\Lambda(X)=(T^r)$. In particular $X$ is finitely generated over $\mathbb Z_p$ with rank $r$. Its finite $\mathbb Z_p$-torsion subgroup is zero by Greenberg's no-finite-submodule theorem, whose hypotheses here are cotorsion and $E(\mathbb Q)[p]=0$. The rank of $X/TX$ is at least $r$ by control. This forces $T$ to act trivially on $X\otimes\mathbb Q_p$, and torsion-freeness then forces it to act trivially on $X$.

Moreover $E(\mathbb Q_\infty)[p^\infty]=0$. A nonzero subgroup of $E[p]$ defined over $\mathbb Q_\infty$ would be stable under $G_{\mathbb Q}$ by normality and therefore would be all of $E[p]$ by irreducibility. The residual division field has Galois group $\mathrm{GL}_2(\mathbb F_p)$, which is not a $p$-group, so this is impossible. Inflation–restriction now injects $\operatorname{Sel}_{p^\infty}(E/\mathbb Q_n)$ into $\operatorname{Sel}_{p^\infty}(E/\mathbb Q_\infty)$ for every $n$. The base points already supply an injected copy of $(\mathbb Q_p/\mathbb Z_p)^r$, and the full target is isomorphic to this group by duality with $X$. An injection between two copies of this group is surjective because its dual is a surjection between free $\mathbb Z_p$-modules of equal finite rank. Thus the Selmer groups at all finite layers are exhausted by the base points. The Kummer exact sequence gives the claimed rank and the vanishing of the $p$-primary Tate–Shafarevich groups. This argument needs no vanishing theorem for the finite kernel or cokernel in Mazur control, only its corank statement and the separate inflation–restriction injection. [Greenberg, Proposition 4.14](https://arxiv.org/pdf/math/9809206#page=52).

## A concrete application to 234446.a1

The curve is
$$
E: \ y^2+xy=x^3-x^2-79x+289 .
$$
Its invariants are $c_4=3801$ and $\Delta=4\cdot117223$. The four points
$$
(-10,7),\quad(-9,19),\quad(-8,23),\quad(-7,25)
$$
have independent images in $E(\mathbb Q)/2E(\mathbb Q)$. At good primes, enumerate $E(\mathbb F_\ell)$, double all its points, and test the 16 combinations of the four reductions for membership in $2E(\mathbb F_\ell)$. The successive tests give
$$
\begin{array}{c|rrrr}
\ell&5&11&13&17\\\hline
|E(\mathbb F_\ell)|&10&18&20&24\\
|2E(\mathbb F_\ell)|&5&9&10&6\\
\text{remaining coefficient vectors}&8&4&2&1
\end{array}
$$
The only survivor is zero. Reduction at 3, where $\#E(\mathbb F_3)=7$, excludes rational $2$-torsion, so the images certify rank at least four. The [short integer checker](arithmetic4_independence.py) supplied with this note reproduces all these tests. The exact arithmetic rank 4 is also tabulated by Cremona. [Cremona's rank records](https://johncremona.github.io/conductors.htm), [LMFDB curve record](https://www.lmfdb.org/EllipticCurve/Q/234446/a/1).

The curve is ordinary at both 7 and 11:
$$
\#E(\mathbb F_7)=13,\quad a_7=-5;\qquad \#E(\mathbb F_{11})=18,\quad a_{11}=-6 .
$$
For $p=7$, the trace at the good prime $\ell=5$ is $-4$, whose Frobenius characteristic polynomial has discriminant $-4\equiv3\bmod7$, a nonsquare. For $p=11$, the trace at $\ell=3$ is $-3$, giving discriminant $-3\equiv8\bmod11$, again a nonsquare. Each residual representation is therefore irreducible. At 2, the odd $c_4$ and $v_2(\Delta)=2$ give multiplicative reduction on a minimal model. The local Tate parameter has valuation 2, hence its $p$-th root is ramified for $p=7,11$. Inertia acts by a nontrivial transvection on $E[p]$. The possible unramified quadratic twist for nonsplit reduction does not affect inertia.

An irreducible subgroup of $\mathrm{GL}_2(\mathbb F_p)$ containing a transvection contains $\mathrm{SL}_2(\mathbb F_p)$: conjugate its unique fixed line to a different line and use those lines as the coordinate axes. Powers of the two resulting transvections give all elementary upper and lower unipotent matrices over the prime field, and those generate $\mathrm{SL}_2$. The determinant is the full cyclotomic character by the Weil pairing. This proves the required residual surjectivity. Consequently the cyclotomic $7$-adic and $11$-adic functions on the trivial branch both have their first four coefficients exactly zero. No approximation to a complex derivative is used for these vanishings.

For the $11$-adic upper bound the modular-symbol certificate from the companion calculation gives projected sums
$$
(4,-4,0,-4,-4,-4,-4,0,-4,4,16)
$$
against $1,(1+T),\ldots,(1+T)^{10}$ in its integral normalization. The $T^4$ coefficient of that sum is $3500\equiv2\bmod11$. The first-layer interpolation multiplies this coefficient by a unit, with the correction from the lower layer supported at degree ten modulo 11. Hence the coefficient of $T^4$ of the integral $\mathcal L_{11}$ is a unit, using that modular-symbol calculation. The criterion proves exact $11$-adic analytic rank four, arithmetic rank four, and $11$-primary Tate–Shafarevich vanishing at every finite layer of the cyclotomic $\mathbb Z_{11}$-extension. The deduction here uses the companion calculation for the normalized coset sums and independently checks all subsequent arithmetic hypotheses and implications.


## A uniform search for violations of one BSD rank inequality

The set of rational elliptic curves with
$$
\operatorname{rank} E(\mathbb Q)>\operatorname{ord}_{s=1}L(E,s)
$$
is computably enumerable. More precisely, a finite certificate consists of $m$ rational points with a verified positive Néron–Tate Gram determinant and a verified nonzero central derivative of order $j<m$. A single search enumerates such certificates and finds at least one for every curve in the set. Thus the universal inequality $\operatorname{rank}E(\mathbb Q)\le\operatorname{ord}_{s=1}L(E,s)$ has a $\Pi^0_1$ formulation under the usual effective encodings. In particular, a nonzero second derivative for a sign $+1$ curve with four independent points certifies a violation of BSD. Gross–Zagier–Kolyvagin excludes a nonzero central value for such a curve, so the witnessed analytic rank in that case is exactly two.

For the arithmetic search, enumerate tuples of rational points by increasing height. Independence modulo torsion is equivalent to positivity of the determinant of the Néron–Tate pairing matrix. This positivity can be semidecided by certified intervals. One way to obtain the intervals is to use the degree-four duplication morphism $[F:G]$ on the $x$-coordinate projective line. Use homogeneous integral $F,G$ and compute Bézout identities expressing $R X^M$ and $R Y^M$ as integral homogeneous combinations of $F,G$ for an integer $R\ne0$. At primitive integer $(X,Y)$, the gcd of $F(X,Y),G(X,Y)$ divides $R$, and these identities bound the normalized output height from below by $4h(X:Y)-C$ for a computable $C$. The coefficient sums of $F,G$ give an upper bound $4h(X:Y)+C$ after increasing $C$. For any rational point $P$ it follows by telescoping that
$$
\left|4^{-n}h(x([2^n]P))-2\widehat h(P)\right|
\le C/(3\cdot4^n)
$$
with $x(O)=\infty$ of projective height zero. Polarize to approximate the pairing. The exact real quadratic form is positive definite on the rational points modulo torsion, so every independent tuple eventually produces a positive determinant interval. [Silverman, explicit height comparison](https://doi.org/10.1090/S0025-5718-1990-1035944-5), [Müller–Stoll, effective canonical heights](https://arxiv.org/abs/1509.08748).

For the analytic search, the conductor $N$, root number $w$, and all Euler coefficients are uniformly computable by reduction and the local algorithms for elliptic curves. Write
$$
f(t)=\sum_{n\ge1}a_n e^{-2\pi nt/\sqrt N}.
$$
The modular Mellin formula gives $\Lambda^{(j)}(1)=(1+w(-1)^j)\int_1^\infty f(t)(\log t)^j\,dt$. The unconditional bound $|a_n|\le 2n$ gives a computable exponential tail in both $t$ and the Fourier index. Each remaining integral is over a compact interval of an effectively given smooth function, so rational interval quadrature converges with computable error bounds. In particular all the central derivatives are uniformly computable real numbers. The Euler product is nonzero for real $s>3/2$, so some central derivative is nonzero. Dovetail the real approximations and emit a certificate once one nonzero derivative is detected below the size of an independently certified tuple. Strict inequality guarantees such a tuple and derivative, and the two verified inequalities make every output correct.

Equivalently, the Mordell–Weil rank is uniformly lower semicomputable and the analytic rank is uniformly upper semicomputable. Under the rank-equality conjecture, these bounds already give a terminating rank calculation on all rational elliptic curves, without a finiteness assumption on $\Sha$. Independently of the conjecture, a stage when the two bounds happen to coincide certifies only the two inequalities and does not prove equality by itself.

## Exact arithmetic rank from full finite-level Selmer data

There is also a single terminating-on-success search whose recognized cases are exactly the pairs $(E,p)$ with $\Sha(E/\mathbb Q)[p^\infty]$ finite. Every successful case returns the exact Mordell–Weil rank. The method applies even when $\Sha[p]$ is nonzero.

For $m\ge1$ compute
$$
s_m=\log_p\#\operatorname{Sel}_{p^m}(E/\mathbb Q)
           -\log_p\#E(\mathbb Q)[p^m].
$$
If $r$ independent rational points are exhibited and $s_m<m(r+1)$, then the rank is exactly $r$ and $\Sha[p^\infty]$ is finite. Indeed the Kummer exact sequence gives
$$
s_m=m\,\operatorname{rank}E(\mathbb Q)+\log_p\#\Sha(E/\mathbb Q)[p^m].
$$
The first term is at least $mr$; the displayed strict inequality makes it at most $mr$. The $p$-primary Tate–Shafarevich group is cofinitely generated over $\mathbb Z_p$, since it has finite $p$-torsion. If it were infinite, its Pontryagin dual would have positive $\mathbb Z_p$-rank, and $\#\Sha[p^m]$ would be at least $p^m$. This contradicts the strict inequality. Conversely, if $\Sha[p^\infty]$ is finite, choose a full-rank independent tuple and $m>\log_p\#\Sha[p^\infty]$. These will eventually be found. More generally $\lfloor s_m/m\rfloor$ gives a sequence of upper bounds on the full $p^\infty$-Selmer corank that are eventually equal to it, even when the $p$-primary group contains a nonzero divisible part.

Computability here means in principle, using the **full** $p^m$-Selmer groups. For clarity, fix $n=p^m$, take the division field $L=\mathbb Q(E[n])$, and let $S$ contain $n$, the ramified primes of $L$, and the bad primes of $E$. At places outside $S$ the elliptic curve has good reduction and $n$ is invertible, so the local Kummer image equals the unramified subgroup. Global candidates may thus be restricted to classes unramified away from $S$. The restriction of a cocycle to $G_L$ is a homomorphism to the finite group $E[n]$. For each completed field $L_v$ over $S$, sufficiently deep local units are $n$-th powers by Hensel's lemma. The conductors of its restricted abelian characters are therefore bounded by an explicitly determined ray modulus, allowing all real places in its archimedean part. The maximal exponent-$n$ subextension of that ray class field contains all the restrictions. This yields a finite normal extension of $\mathbb Q$ through which every candidate cocycle factors. One then enumerates the cocycles of its finite Galois group and takes the usual equivalence classes. For each candidate, twist the multiplication-by-$n$ covering of $E$ by the cocycle using finite Galois descent. The Kummer local condition is precisely that the resulting smooth covering curve have a point over the specified completion. Testing its defining equations at the finite places in $S$ is decidable by the effective theory of $\mathbb Q_p$, and at the real place by real closed field quantifier elimination. The number-field and local computations are finite, with no assumption on the size of $\Sha$. The classical implication from finiteness of a primary part to effective Mordell–Weil rank is due to the descent method. The displayed inequality specifies a finite witness that recognizes exactly those finite-primary cases. [Stoll, Descent on elliptic curves](https://arxiv.org/abs/math/0611694), [Bruin–Poonen–Stoll, generalized explicit descent](https://www.mathe2.uni-bayreuth.de/stoll/papers/genus3.pdf), [Macintyre, definability in $p$-adic fields](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/on-definable-subsets-of-padic-fields/8B81EC00B660AF0E808D271E1BEB8E85).

## Scope of the complex rank question

The known complex results of Gross–Zagier and Kolyvagin handle ranks zero and one, and the recent all-prime Selmer converse treats full Selmer corank zero or one. Colliot-Thélène and Skorobogatov's December application to the Hasse principle uses exactly that small-corank range. The generalized Kato class theorems in rank two give arithmetic consequences of $p$-adic data. The recent CM result on the rank-two quotient describes a $p$-adic quotient and formulates a separate comparison with the complex quotient. It does not identify the second derivative of the complex Hasse–Weil $L$-function for the rank-four curve here. The $7$-adic and $11$-adic vanishings above therefore leave the complex analytic order at least four unresolved. [All-prime Selmer converse, Theorem 1.1](https://github.com/openai/math/tree/main/preprints/The-Selmer-converse-for-elliptic-curves-at-every-prime-October-7-2026), [Colliot-Thélène–Skorobogatov, December 2026](https://arxiv.org/abs/2612.02859), [Castella–Hsieh, generalized Kato classes](https://arxiv.org/abs/1809.09066), [Calonge Fabregat, rank-two CM quotients](https://arxiv.org/abs/2611.09192), [LMFDB's complex analytic-rank reliability note](https://www.lmfdb.org/L/2/136800/1.1/c1/0/83/Reliability).


[Replay the certificates](Verification.md).
