# A Dirichlet series for ray-class projections with all conjugate minors nonzero

## 1. Scope

Fix a number field $K\subset\mathbf C$, a modulus $\mathfrak m$, and a surjection $\pi:\mathrm{Cl}_{\mathfrak m}(K)\to A$. Write $H/K$ for the corresponding abelian extension, using arithmetic Frobenius. In particular the input is a finite quotient of an ideal class group with congruence conditions. It requires no defining polynomial or generator of $H$.

**Theorem.** There is an explicit family of ordinary Dirichlet series $D_g(s)$, $g\in A$, whose coefficients belong to $K(\mu_{4n})$ for any positive multiple $n$ of the exponent of $A$. They converge absolutely for $\Re s>1$, extend holomorphically across $1$, and converge in the ordinary order at $1$. The values $D_g(1)$ form a normal basis of $H/K$ and obey

$$
\operatorname{Art}(\mathfrak b) D_g(1)
  =D_{\pi([\mathfrak b])g}(1)
\qquad ((\mathfrak b,\mathfrak m)=1).
$$

In particular $H=K(D_1(1))$. The series come from a single formula using prime ideals of $K$, integral lattices in a cyclotomic extension, residue powers, rational harmonic sums and binomial coefficients. The only dependence on the quotient map inside the basic series is a ray-class restriction on the prime ideals. No selection of Kummer classes is required.

Section 6 strengthens the conclusion to nonvanishing of all square minors of the conjugate matrices, simultaneously after all intermediate traces.

This gives a special-value construction for the broad **arithmetic-function** formulation of [ProofAtlas problem 15](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). Its mechanism is cyclotomic base change and Kummer descent. The point is the explicit projection at $s=1$, including the cancellation of every incompatible radical. Classical constructions by radicals already exist. Whether such an arithmetic construction meets the intended naturality requirement of Hilbert's twelfth problem is a separate question. In particular the formula does not supply a general theory of complex multiplication or a fixed modular function independent of the level.

## 2. The basic series

Write $F=K(\mu_{4n})$, with $\zeta=e^{2\pi i/(4n)}$. Denote the maximum absolute value over all complex embeddings by $\|\cdot\|$. Use any positive integer $B$ and choose

$$
0\ne a\in\mathcal O_F,\qquad \|a\|\le B,\qquad u\in\mu_{4n}.
$$

Choose the least $i\in\{0,1,2,3\}$ maximizing $\Re(a\zeta^{-in})$, and put $w=B\zeta^i$, $v=a/w^n-1$. We have $|v|<1$ since $0<|a|/B^n\le1$ and the angular error is at most $\pi/4$. For $1\le c\le n$ put

$$
T_c(z)=\frac{w^c}{a^c}
   \sum_{j\ge0}\binom{c/n}{j}v^j z^j.
$$

The series have radius greater than one. For an integer $q\ge2$ set

$$
W(q)=\frac{\sum_{q<j\le q^2}1/j}{\sum_{q<j\le2q}1/j}.
$$

At a prime ideal $\mathfrak p$ of $K$ away from $4n$, the modulus and the primes below $(a)$, set $q=N\mathfrak p$ and take $c=c(q)$ in $\{1,\dots,n\}$ congruent to $q$ modulo $n$. With $r_\mathfrak p$ the number of distinct prime ideals $P$ of $F$ above $\mathfrak p$, form the finite sum

$$
J_a(\mathfrak p)=
\frac{1}{r_\mathfrak p}
\sum_{P\mid\mathfrak p}
\sum_{\substack{y\in\mathcal O_F,\ \|y\|\le B^c\\
 y\equiv a^{c+(q-c)/n}\pmod P}} y.
$$

The basic function is

$$
L_{a,u,g}(s)=
 |A|(1-z)\sum_{\pi([\mathfrak p])=g}
 \frac{W(q)}{q^s}\ u^q J_a(\mathfrak p) T_{c(q)}(z),
 \qquad z=2^{1-s}.
\tag{1}
$$

Here and below only the indicated good primes are summed. Expand all factors in $z$ and group terms by the integer $2^j q$. This defines an ordinary Dirichlet series with coefficients in $F$. The sums $J_a$ are uniformly bounded for fixed inputs by finiteness of the integral lattice boxes. Absolute convergence for $\Re s>1$ follows. At $s=1$ the ordinary series must be evaluated in order of its integer indices. Substitution of $z=1$ into the separate factors of (1) is invalid.

## 3. The analytic projection

For a finite Galois extension $M/K$ with group $\Gamma$ and a class function $f$ on $\Gamma$, let $f_\mathfrak p=f(\operatorname{Frob}_{\mathfrak p})$ away from finitely many exceptional primes. Arbitrary changes at those primes are allowed. Write $\langle f\rangle=|\Gamma|^{-1}\sum_{h\in\Gamma}f(h)$. Then

$$
U_f(s)=(1-2^{1-s})\sum_\mathfrak p W(q)f_\mathfrak p q^{-s}
$$

extends holomorphically across $1$ and its ordinary Dirichlet series there sums to $\langle f\rangle$.

Here is a proof. By integral comparison $W(q)=\log q/\log 2+O((1+\log q)/q)$, so the replacement error in the prime sum is analytic for $\Re s>0$. For the main term expand $f$ in irreducible characters. The finite-group calculation in the GLn source under [BrauerPoleOrder](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Functoriality/Statements/LFunctions/ArtinLFunctions/BrauerPoleOrder.lean), especially lines 18–86 and 306 onward, converts a pole order to a fixed-space dimension. In ordinary mathematics one can use precisely that averaging step with classical Brauer induction. For a character $\chi$, write it as an integral combination of induced linear characters. Each induced Artin factor is a finite-order Hecke factor over the corresponding fixed field. Its pole order at $1$ is one for a trivial character and zero otherwise by the classical Hecke theorem. Frobenius reciprocity gives the same numbers for the mean of each induced character. Thus $-L'/L$ for $\chi$ has residue $\langle\chi\rangle$ at one. Omitting higher prime powers and finitely many primes changes this by a holomorphic germ, since powers of order at least two converge absolutely locally for $\Re s>1/2$. The simple zero of $1-2^{1-s}$ has derivative $\log 2$ at $1$, giving the asserted analytic value. This argument uses no conjectural Artin holomorphy.

For ordinary convergence the partial sum at $1$ through index $X$ is exactly

$$
\sum_{X/2<q\le X}\frac{W(q)}q f_\mathfrak p.
$$

The Chebotarev prime number theorem and partial summation give $\sum_{q\le X}f_\mathfrak p\log q=\langle f\rangle X+o(X)$. A second partial summation on the displayed interval gives the required limit. Multiplication by any power series in $z$ of radius greater than one preserves ordinary convergence at $1$ and multiplies the value by that series at $1$. Indeed, the new partial sums are sums of the old ones cut off at $X/2^j$, weighted by absolutely summable Taylor coefficients. The old partial sums are bounded, so dominated convergence applies.

## 4. A residue lift gives the exact trace

For the proof only, put $R=w(1+v)^{1/n}$ with the binomial branch, so $R^n=a$ and $T_c(1)=R^c/a^c$. Write $E=HF$. We claim

$$
L_{a,u,g}(1)=
\begin{cases}
g\left([E:H]^{-1}\operatorname{Tr}_{E/H}(uR)\right),&R\in E,\\
0,&R\notin E.
\end{cases}
\tag{2}
$$

Let $M/K$ be a finite Galois extension containing $E$ and $R$. Put $\Gamma=\operatorname{Gal}(M/K)$. For $h\in\Gamma$ write $c(h)$ for the representative in $\{1,\ldots,n\}$ of its cyclotomic action on $\mu_n$ and set

$$
Y(h)=a^{c(h)}\frac{h(R)}{R^{c(h)}}.
$$

This is independent of the choice of $n$th root in $M$. With $c=c(h)$ we have

$$
Y(h)^n=a^{c(n-1)}h(a).
$$

Thus $Y(h)$ is integral and $\|Y(h)\|\le B^{(c(n-1)+1)/n}\le B^c$. Set $Y_0(h)=Y(h)$ if $Y(h)\in F$, and zero otherwise.

Outside a finite set, for each prime $\mathfrak P$ of $M$ over $P\mid\mathfrak p$ and $h=\operatorname{Frob}_{\mathfrak P}$ we have $c(h)=c(q)$ and

$$
Y(h)\equiv a^{c+(q-c)/n}\pmod{\mathfrak P}.
$$

Indeed $R$ is a unit there and $h(R)\equiv R^q$. Among the finitely many candidate pairs $(h,y)$ with $y$ in the relevant integral box, exclude primes dividing any nonzero $Y(h)-y$. Now the inner sum in $J_a$ is exactly $Y_0(h)$, with an empty sum if $Y(h)\notin F$. This proves the identity simultaneously for all choices of $\mathfrak P$ above a given $P$. Averaging over $P$ gives precisely the conjugacy average of $Y_0(h)$, since $\Gamma$ acts transitively on primes over $\mathfrak p$ and each $P$ occurs with equal multiplicity.

Consequently for each $c$ the prime coefficient
$\mathbf 1_{\pi([\mathfrak p])=g}\mathbf 1_{c(q)=c}u^q J_a(\mathfrak p)$
is, outside this finite set, the Frobenius value of the conjugacy average of

$$
h\longmapsto\mathbf 1_{h|_H=g}\mathbf 1_{c(h)=c} h(u)Y_0(h).
$$

The other factors are invariant under conjugacy because $E/K$ is abelian. Conjugacy averaging preserves the mean. Section 3 proves both assertions about convergence at $1$ and gives

$$
L_{a,u,g}(1)=\frac{|A|}{|\Gamma|}
\sum_{h|_H=g} h(u)Y_0(h)\frac{R^{c(h)}}{a^{c(h)}}.
\tag{3}
$$

If $R\in E$, every $Y(h)$ belongs to $F$. Indeed, an automorphism $k$ fixing $F$ acts on $R$ by $\lambda R$ for $\lambda\in\mu_n$. The actions of $h,k$ on $E$ commute, so $k$ acts on both $h(R)$ and $R^{c(h)}$ by $\lambda^{c(h)}$. Each summand in (3) is therefore $h(uR)$, giving the first case of (2).

If $R\notin E$, the character $k\mapsto k(R)/R$ of $\operatorname{Gal}(M/E)$ is nontrivial. On each coset $h\operatorname{Gal}(M/E)$ the condition $Y(h)\in F$ is constant because $Y(hk)=h(k(R)/R)Y(h)$. Hence the coset sum is either identically zero or a constant times the sum of a nontrivial character. This proves the second case of (2).

## 5. A universal finite integral box

Write $d=[F : \mathbf Q]$, $D_F$ for the absolute discriminant of $F$, and $S$ for the primes of $F$ over $4n$ and the finite part of $\mathfrak m$. Use

$$
B=\left(4^d D_F\prod_{P\in S}NP\right)^n.
\tag{4}
$$

We show that the $L_{a,u,1}(1)$ span $H$ over $K$. The commuting $F$-linear actions of $\operatorname{Gal}(E/F)$ on $E$ are simultaneously diagonalizable since each satisfies $X^n-1$, split with simple roots in $F$. For a nonzero joint eigenvector $R_0$, the element $a_0=R_0^n$ belongs to $F^\times$. Since $E/F$ is unramified outside $S$, valuations of $a_0$ there are divisible by $n$. Thus

$$
(a_0)=\mathfrak s\mathfrak b^n,\qquad
\mathfrak s=\prod_{P\in S}P^{e_P},\quad 0\le e_P<n
$$

for a fractional ideal $\mathfrak b$ of $F$. There exists a nonzero $\gamma\in\mathfrak b^{-1}$ with

$$
|\sigma\gamma|\le(B/|\sigma a_0|)^{1/n}
$$

for every embedding. Indeed $F$ is totally imaginary. Using one embedding in each conjugate pair, the product of discs has volume $\pi^{d/2}B^{d/n}|N_{F/\mathbf Q}a_0|^{-1/n}$. The lattice covolume is $2^{-d/2}\sqrt{D_F}/N\mathfrak b$. The volume exceeds $2^d$ times the covolume by (4) and $|N a_0|=N\mathfrak s(N\mathfrak b)^n$. Apply Minkowski's theorem.

Now $a=a_0\gamma^n$ is integral of house at most $B$. The binomial root chosen in Section 4 is an $F^\times$-multiple of $R_0$. Since $\mu_{4n}$ spans $F$ over $K$, the resulting $uR$ with $R\in E$ span $E$ over $K$. Normalized trace maps $E$ onto $H$. Formula (2) gives the claim.

## 6. Every square minor simultaneously

Here is a stronger conclusion than generation or normality. For every subgroup $C\le A$ write $\bar g=gC$. We construct the same $D_g$ for all $C$ so that **every square minor** of

$$
\left(\sum_{h\in C}D_{xyh}(1)\right)_{\bar x,\bar y\in A/C}
\tag{5}
$$

is nonzero. In particular the trace to every intermediate field is normal over every field between that field and $K$. If a nonzero complex vector has support of size $k$, its image under (5) has support of size at least $|A/C|+1-k$. Otherwise $k$ vanishing rows on the support would give a singular square minor.

Take $m=|A|$, $b=\varphi(4n)$ and order the finitely many pairs $(a,u)$ in (4) in any fixed way, starting at index zero. Write $V_{j,g}(s)=bL_{a,u,g}(s)$ at index $j$. Each $V_{j,g}(1)$ is an algebraic integer in $H$ of house at most $bB$ by (2), since $[E:H]$ divides $[F:K]$ and hence $b$. Define

$$
M=(m!)^2\,(mbB)^m,\qquad D=m[K : \mathbf Q],\qquad
t=2+M^D,\qquad
D_g(s)=\sum_j t^{(m+1)^j} V_{j,g}(s).
\tag{6}
$$

To prove the assertion, first take independent variables $X_{\bar z}$ for $\bar z\in A/C$. Every square minor of $(X_{\bar x\bar y})$ is a nonzero polynomial. In any given square submatrix, fix an ordering of the variables and maximize the exponent vector lexicographically among permutation terms. All occurrences of the first variable are in distinct rows and columns, so they can all be used. Every maximizing permutation must take all those occurrences. Remove those rows and columns and continue in variable order. At the end exactly one permutation has the maximizing vector, hence the corresponding coefficient is $\pm1$.

Substitute

$$
X_{\bar z}=\sum_j Z_j\sum_{h\in C} V_{j,zh}(1).
$$

This substitution is surjective as a linear map from the complex $Z$-space to the complex $X$-space. Indeed the $V_{j,1}(1)$ span $H/K$, and by (2) their conjugates give all the rows indexed by $A$. The embedding matrix of a basis of the separable extension $H/K$ is invertible. Summing the coordinates on each coset is surjective. Thus each substituted minor remains a nonzero polynomial.

For a minor of size $r$, every coefficient after substitution is an algebraic integer of house at most $(r!)^2 (mbB)^r\le M$. This follows by expanding the determinant and observing that a specified monomial occurs at most $r!$ ways in each product of $r$ linear forms. The two factorials account for permutations in the determinant and assignments of the chosen monomial to the rows. Each nonzero coefficient consequently has absolute value at least $M^{1-D}$ by its absolute norm. Substituting $Z_j=T^{(m+1)^j}$ keeps distinct monomials distinct by base $m+1$ expansion. At $T=t$ the leading term dominates all the others by $M/(t-1)<M^{1-D}$. This proves the assertion without choosing any minor or subgroup in advance.

Taking $C=1$ and the full determinant gives the normal basis criterion by separability. For $C$ arbitrary, restricting rows and columns in (5) to any subgroup of $A/C$ gives the corresponding criterion for $H^C$ over its fixed field. Formula (2) gives the asserted reciprocity on the entire family. Every finite abelian extension occurs by global class field theory with real places included in the modulus.

## 7. Comparison and references

The closest antecedent is Qiyue Tang, [A proof of the special-value formulation of Hilbert's twelfth problem](https://hexagonmath.org/pdf/2612.09271v2), Theorems 1.1 and 5.2. Tang already gives an analytic normal basis via a prime sum and cyclotomic Kummer descent, and an entire function interpolating the levels. The construction here uses at most one bounded residue lift per input $a$ per prime above $\mathfrak p$ once finitely many exceptions are removed. It bypasses the choice of $S$-unit generators, uses an ordinary Dirichlet series converging at the special argument, and proves the stronger simultaneous minor condition (5). It does not address Tang's interpolation theorem. Neither the general special-value question nor the normal-basis objective is claimed here as a new first solution.

For the classical background see Cohen and Stevenhagen, [Computational class field theory](https://library.slmath.org/books/Book44/files/15cohenpsh.pdf), §5, and Serre, [Lectures on $N_X(p)$](https://www.college-de-france.fr/media/jean-pierre-serre/UPL9140953003901187132_14___Lectures_on_N_X.pdf), §§3.1–3.3. For the interpretation of the special-value question and its classical examples see Dasgupta and Kakde, [Brumer–Stark Units and Explicit Class Field Theory](https://arxiv.org/abs/2103.02516), §1.4.

For example if $K=\mathbf Q$, $H=\mathbf Q(\mu_l)$, and $n$ is also divisible by $l$, the choice $a=1$, $u=\zeta_l$ in (2) gives exactly the classical root and its Artin translates. For an imaginary quadratic base the normal-basis values generate the same ray fields as the usual complex multiplication construction. No identification of individual values with Weber values is needed.

