# Power gaps, factorials and elliptic denominators under abc

**Status.** Informal consequences of the stated theorems in [OpenAI, *The abc conjecture*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf) and [*Vojta’s conjecture and strong Bombieri–Lang*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The first group needs only rational abc. The proofs below explain exactly where stronger height results enter. Several items also have independent proofs.

## Gaps, radicals and Diophantine equations

For the first six items see [Waldschmidt, *Lecture on the abc conjecture*, §§3.1–3.6](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/abcLahoreProceedings.pdf). Each effective deduction uses Theorem A of the abc manuscript.

1. **Perfect-power gaps.** For distinct positive $x^p,y^q$, $p,q\ge2$, put $M=\max(x^p,y^q)$ and $D=|x^p-y^q|$. For each rational $\eta>0$,
$$
D\gg_\eta M^{1-1/p-1/q-\eta}.
$$
Indeed, dividing the equation by $g=\gcd(x^p,y^q)$ yields $M/g\le K_\eta(xyD/g)^{1+\eta}$. Use $g\ge1$ and $xy\le M^{1/p+1/q}$. The weaker exponent displayed follows from $1/(1+\eta)\ge1-\eta$.
2. **Pillai.** Consecutive distinct perfect powers have gaps tending effectively to infinity. If the two exponents are not both two, the preceding exponent is at least $1/6-\eta$. Two squares already have gaps of order at least $\sqrt M$.
3. **Weak Hall.** $|x^3-y^2|\gg_\epsilon x^{1/2-\epsilon}$ for positive $x,y$ with unequal powers, by item 1 with $\eta<\epsilon/3$ and $\eta<1/6$. This retains an exponent loss.
4. **Fermat–Catalan.** Only finitely many primitive positive triples of power values $A+B=C$, $A=x^p,B=y^q,C=z^r$, can have $1/p+1/q+1/r<1$. Sorting the exponents gives reciprocal sum at most $41/42$ (the largest case is $2,3,7$). Thus $\operatorname{rad}(ABC)\le xyz\le C^{41/42}$. A tolerance below $1/41$ gives an effective upper bound on $C$. Count values rather than distinct exponents assigned to the base one.
5. **Erdős–Woods.** An effectively computable integer $k$ exists such that the list of radicals of $x,\ldots,x+k-1$ distinguishes all positive integers $x$. Indeed if $0<x<y$ and the first three radicals agree in pairs, then $\operatorname{rad}(y(y+1)(y+2))$ divides $y-x$. Apply abc with tolerance $1/2$ to $y(y+2)+1=(y+1)^2$ to get $(y+1)^2\le K_{1/2}(y-x)^{3/2}$. This bounds $y$ effectively. For each remaining pair pick a prime $p>y-x$. Some $0\le i<p$ has $p\mid y+i$ and $p\nmid x+i$. Taking the largest needed length finishes the argument.
6. **Ideal Waring formula beyond a computable threshold.** For all effectively sufficiently large $k$, $g(k)=2^k+\lfloor(3/2)^k\rfloor-2$. Set $q=\lfloor(3/2)^k\rfloor$ and $r=3^k-2^kq$. If the Dickson–Pillai sufficient condition $r\le2^k-q-2$ fails, then $1\le D=2^k(q+1)-3^k\le q+1$. Divide this equation by the common gcd $g$ of its terms. The radical is at most $6(q+1)D/g$. Hence $3^k\le K_{1/4}(6(q+1)^2)^{5/4}$, impossible effectively for large $k$ because $(3/2)^{5/2}<3$. The threshold need not be practical.
7. **Polynomial factorials.** [Luca](https://web.math.pmf.unizg.hr/glasnik/37.2/37%282%29-04.pdf) obtains only finitely many integral pairs $(x,n)$ with $n>0$ and $P(x)=n!$ for every fixed $P\in\mathbb Z[X]$ of degree at least two. His introduction records the antecedent results of Overholt for $x^2-1$ and Dąbrowski for quadratic shifts.
8. **Products of smaller factorials.** [Luca, *On factorials which are products of factorials*](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/on-factorials-which-are-products-of-factorials/5763BE00D554BFC9A1D676E338FDC7E1) gives finiteness of the nontrivial factorizations $n!=\prod_{i=1}^t a_i!$ with $n-1>a_1\ge\cdots\ge a_t\ge2$. Allowing $a_1=n-1$ introduces the elementary factorizations of $n$ itself.
9. **Powerful neighbors.** [Cushing and Pascoe, Theorem 4.1](https://arxiv.org/pdf/1611.01192) give only finitely many powerful positive integers within any fixed distance of a factorial. Here powerful means every prime factor has multiplicity at least two.
10. **Powerful triples.** [Their Theorem 5.2](https://arxiv.org/pdf/1611.01192) gives only finitely many triples of consecutive terms all powerful in each fixed positive arithmetic progression with first term coprime to its positive step.
11. **Sharp lengths for infinitely many progressions.** [Bajpai, Bennett and Chan, Corollary 1.3](https://arxiv.org/pdf/2302.03113) determine the largest length admitting infinitely many progressions of positive $k$-full integers $N+id$ with $d>0$ and $\gcd(N,d)=1$. It is four for $k=2$, three for $k=3$ and two for $k\ge4$. The gcd condition concerns the progression as a whole.
12. **Lucas sequences.** [Yabuta, Theorem 2.3](https://www.mathstat.dal.ca/FQ/Papers1/45-4/quartYabuta04_2007.pdf) extends Ribenboim and Walsh’s positive-discriminant result. Both Lucas sequences associated to $X^2-PX+Q$ have only finitely many powerful terms for nonzero coprime integers $P,Q$, nonzero discriminant and root quotient not a root of unity.

## Squarefree distribution beyond natural density

Write $s_i$ for the increasing positive squarefree integers. The results in this group are from [Granville, *ABC allows us to count squarefrees*](https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf).

13. **Theorem 2.** If a homogeneous integral binary form has no repeated linear factors, let $B$ be its positive fixed divisor and $B'=B/\operatorname{rad}(B)$. A positive proportion of pairs in $[1,M]\times[1,N]$ give a squarefree value after division by $B'$, with the predicted product of local densities as both sides grow.
14. **Theorem 3.** For every $\epsilon>0$, each sufficiently large interval $(x,x+x^\epsilon)$ contains a squarefree integer.
15. **Theorem 4.** For each fixed real $A>0$, $\sum_{s_i\le x}(s_{i+1}-s_i)^A\sim\beta_A x$ with $\beta_A>0$.
16. **Theorem 5 and Corollary 1.** A squarefree integral binary form of degree $d$ at coprime $(m,n)$ with nonzero value has radical $\gg_{f,\epsilon}\max(|m|,|n|)^{d-2-\epsilon}$. A separable univariate polynomial at a large integer $n$ has the corresponding exponent $d-1-\epsilon$.
17. **Theorem 6.** For these same nonzero values, a divisor $q^2$ has $|q|\ll_{f,\epsilon}\max(|m|,|n|)^{2+\epsilon}$ in the binary case and $|q|\ll_{f,\epsilon}|n|^{1+\epsilon}$ in the univariate case. Indeed $|q|\operatorname{rad}(|a|)\le |a|$ when $q^2\mid a\ne0$.

## Elliptic curves and dynamics

18. **Counting by discriminant.** [Chan and Koymans, Theorem 1.1 and (1.4)](https://arxiv.org/pdf/2611.31390) give $\alpha_\pm X^{5/6}/\zeta(10)+O_\epsilon(X^{2/3+\epsilon})$ for the number of rational isomorphism classes of elliptic curves with $0<\pm\Delta_{\min}\le X$, using the respective constants defined there.
19. **Radicals of denominators.** Fix an elliptic curve $E/\mathbb Q$ in integral Weierstrass form and write a finite rational point as $(a/d^2,b/d^3)$ with $d>0$ coprime to $ab$. Then
$$
\frac12\log\max(|a|,d^2)\le (1+\epsilon)\log\operatorname{rad}(d)+O_{E,\epsilon}(1).
$$
This supplies [Kühn and Müller, Conjecture 1.1](https://arxiv.org/pdf/1210.6543). Use Vojta Theorem A with the origin marked, degree one and $A=\mathcal O_E(O)$. The canonical divisor is trivial and the height of the marked divisor is half the $x$-height up to a bounded error. The marked point is met precisely at denominator primes away from finitely many excluded primes. The exceptional set on a curve is finite. Use tolerance $\epsilon/(1+\epsilon)$. This argument avoids needing an abc constant uniform over fields of unbounded degree.
20. **Few powerful denominators.** [Kühn and Müller, Proposition 1.6 and Corollary 1.7](https://arxiv.org/pdf/1210.6543) give finiteness with bounded product of primes occurring exactly once in $d$, in particular for all perfect-power denominators of exponent at least two together.
21. **Elliptic non-Wieferich primes.** [Their Proposition 1.10](https://arxiv.org/pdf/1210.6543) gives $\gg_{E,P}\sqrt{\log X}$ good primes $p\le X$ for which $\#E(\mathbb F_p)P$ is nonzero modulo $p^2$, for every fixed infinite-order rational $P$, extending [Silverman’s Theorem 2](https://doi.org/10.1016/0022-314X%2888%2990019-4) beyond $j=0,1728$.
22. **Uniform primitive divisors.** For $f(x)=(x-\gamma)^d+c$ over a number field $K$ with $c\ne0$ and $c-\gamma$ integral, put $\nu=h(\gamma)/\max(1,h(c-\gamma))$. [Looper, Theorem 1.1](https://arxiv.org/pdf/1711.01507) gives a multiplicity-one primitive prime divisor of $f^n(\alpha)$ for every infinite forward orbit once $n>D_1\log^+\nu+D_2$, with constants depending only on $K,d$. Use $d\ge3$, or $d=2$ with $K=\mathbb Q$ or imaginary quadratic.
23. **Arboreal representations.** Under the same field and degree restrictions with $\mu_d\subset K$, [Looper, Theorem 1.4](https://arxiv.org/pdf/1711.01507) bounds the arboreal Galois image index in the iterated wreath product of cyclic groups of order $d$ for stable unicritical maps of this form with infinite critical orbit and bounded $\nu$. Here the integrality condition on $c-\gamma$ can be dropped.

**Checking the second input to Looper.** Theorem B of the abc manuscript gives fixed-field abc. Looper’s quadratic case also uses height uniformity for $y^2=F(x)$ with $F$ separable of fixed degree $e\ge5$. The required bound is $h(x)\ll_{K,e}1+H$, with $H$ the affine coefficient height, including the coordinate one. To see it directly, homogenize $F$ and include the infinity factor for odd $e$, obtaining a squarefree form $G$ of even degree $r\ge6$. At $(x:1)$ the value is $y^2$. If $y=0$, use the ordinary root height bound. Otherwise locally primitive scaling of the coordinates changes the valuation by a multiple of $r$. Except at primes where the minimum coefficient valuation is nonzero, every positive contact order is therefore even. Those exceptional primes have total normalized logarithmic weight $O_{K,e}(H)$ by bounding denominator primes from the affine height and common numerator primes from any nonzero coefficient. The full contact count with multiplicities is at most $r h(x)+H+O_e(1)$ by the product formula. Theorem B with tolerance $1/2$ now gives
$$
(r-5/2)h(x)\le (r/2)h(x)+O_{K,e}(1+H),
$$
which suffices. Including one in the height is essential for twists by scalars.

## Effective enumeration for denominator restrictions

The next argument strengthens the use of item 20 for decision problems. Given an integral Weierstrass equation
$$
E\colon y^2=x^3+Ax+B
$$
of nonzero discriminant and an integer $L\ge1$, one can **list all rational points with product of the multiplicity-one denominator primes at most $L$**. In particular this decides existence after imposing any further decidable predicate on the listed points. No generators of the Mordell–Weil group are required.

**Proof.** Present the height of $\mathcal O_E(O)$ by the difference between the projective cubic embedding and the $x$-map, which correspond to $3O$ and $2O$. For $H_0=\max(|a|,d^2)$ the height is exactly
$$
h_O=\log\max(|ad|,|b|,d^3)-\log H_0.
$$
Indeed the projective coordinates are primitive. Put $C=2(1+|A|+|B|)$. If $|a|\le C d^2$, then the numerator maximum is at least $d^3\ge(H_0/C)^{3/2}$. Otherwise $b^2=a^3+Aa d^4+B d^6$ gives $|b|^2\ge |a|^3/2$ by the triangle inequality. In both cases $h_O\ge\frac12\log H_0-\frac32\log C$.

Use Vojta Theorem A with the same height on both sides, marked divisor $O$, degree one and tolerance $1/4$. Outside a computable finite set it gives $\frac34 h_O\le\log\operatorname{rad}(d)+C'$ for a computed constant $C'$. At a point passing the test, $\operatorname{rad}(d)^2\le Ld$ by prime factorization. Since $d\le H_0^{1/2}$ we obtain
$$
\tfrac18\log H_0\le C'+\tfrac12\log L+\tfrac98\log C.
$$
Enumerate within this bound, solve the zero-dimensional exceptional set separately and filter both lists. The origin is excluded from the denominator convention. $\square$
