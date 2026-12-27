# Deciding whether an integer matrix is a proper power

**Theorem.** There is a uniform algorithm which, given an integer square matrix $M$ of positive size, decides whether $M=A^k$ for an integer matrix $A$ and an integer $k>1$. With $k$ specified, existence is decidable as well.

Dominic van der Zypen asked this in [MathOverflow 319036](https://mathoverflow.net/questions/319036). François Brunault observed there that the characteristic polynomial of a root ranges over an effectively finite list and that positive Mahler measure on the logarithmic scale bounds the exponent. The [Left to Solve problem](https://lefttosolve.com/p/mo-319036) includes a [checked step by TommyMaHaoKun](https://lefttosolve.com/p/mo-319036.R2.H1) computing a rational conjugator with denominators recorded. We use that operation when choosing rational coordinates. We give a direct mathematical decision procedure for the parent problem, independent of the remaining formal reduction. This is a written proof.

The main difficulty is the zero primary component. Even the zero matrix has infinitely many integral conjugacy classes of square roots in size two. We keep rational Jordan types, then compute which local changes of basis can occur together. The missing information after approximation consists of several rational determinants. A finite group calculation using Ax's decision theorem lets us account for prime factors of those determinants outside any initially specified finite set.

## 1. Exponents

Let $n$ be the size. Compute a rational upper bound $B\ge 1$ for the spectral radius of $M$. Every eigenvalue of $A$ has modulus at most $B$, so the absolute value of its characteristic coefficient of index $i$ is at most $\binom ni B^i$. Thus there is an effective finite list of possible eigenvalues. If the spectral radius of $M$ exceeds one, for each listed modulus $b>1$ compute the first $j$ with $b^j>B$. The largest such $j$ bounds $k$, by considering a largest eigenvalue in modulus. All comparisons here are real algebraic.

Otherwise all eigenvalues of $M$ and of any integral root are zero or roots of unity by Kronecker's theorem. Choose $D\ge n$ divisible by all possible orders, for instance the factorial of $2n^2$ since $\varphi(m)\ge\sqrt{m/2}$. For $k\ge n$ the zero primary component of $M$ must be zero as an operator. Test smaller exponents separately. If the zero primary restriction is nonzero, this exhausts the possibilities. If the zero component vanishes as an operator and the invertible component is semisimple, $M^{D+1}=M$.

In the remaining case the invertible component has nontrivial unipotent part. Take its lattice obtained by intersecting with $\mathbb Z^n$, preserved by every root since roots commute with $M$. On this lattice $A^D$ and $M^D$ are unipotent. With $c=n!$ the truncated logarithms give

$$0\ne c\log(M^D)=k\,c\log(A^D).$$

Both scaled logarithms are integral in a lattice basis. Any nonzero entry on the left bounds $k$ in absolute value. This finishes the reduction to fixed exponents.

## 2. Rational coordinates and a centralizer calculation

Fix $k$. Write $V=V_*\oplus V_0$ for the image and kernel of $M^n$ over $\mathbb Q$. Write $L$ for the original lattice in our rational coordinates and $L_i=L\cap V_i$. Every root respects the splitting. We retain $L$ throughout because it may strictly contain $L_*\oplus L_0$.

We recall an explicit calculation used twice below. For a field $K$ of characteristic zero take a nilpotent operator $t$ with module

$$W=\bigoplus_{j=1}^n (K[t]/t^j)^{m_j}.$$

In $E=\operatorname{End}_{K[t]}W$ take the constant coefficient on each equal-length diagonal block. This is a surjection $\pi:E\to\prod_{j:m_j>0}M_{m_j}(K)$ split by the constant diagonal blocks. Indeed a map from length $a$ to length $b$ has image of a generator divisible by $t^{\max(b-a,0)}$, so a detour through a different length has zero constant term. Its kernel $J$ is nilpotent. In a product of kernel entries along a path of lengths, each increase or equality contributes at least one power of $t$, while strictly decreasing runs have length at most $n-1$. Hence $J^{n^2}=0$. Units are precisely the elements with invertible image. These descriptions use polynomial coordinates and work after extension of the field. We use the same notation for finite products of such algebras.

## 3. The invertible component has an effective finite list

We show that finitely many rational roots on $V_*$ suffice, up to conjugations commuting with $M$ that extend by the identity on $V_0$ to automorphisms of $L$. Omit this section for an empty component.

Write $M|_{V_*}=S U$ with $S$ semisimple and $U$ unipotent, the effective multiplicative Jordan decomposition over $\mathbb Q$. Set $F=\mathbb Q[S]$, a product of number fields. Use the preceding calculation over each factor field $K$ with $t=U-I$. The resulting algebra $E$ is the rational centralizer of $M|_{V_*}$ since $S,U$ are polynomials in that restriction. Every root has the form

$$A_*=B U^{1/k},\qquad B\in E,\qquad B^k=S,$$

where the fractional power is the finite binomial expansion. Conversely every such expression is a root. If $A_*$ preserves $L_*$ then $B=A_*U^{-1/k}$ has effectively bounded denominators in fixed rational coordinates. Here and below this means membership in a computable fixed fractional lattice, with no bound on numerators.

In the split quotient $\pi(E)$ choose the product of standard matrix orders over the rings of integers $\mathcal O_K$. There is a computable integer $h>0$ such that all units of these orders congruent to the identity modulo $h$, lifted by the splitting, preserve $L$ upon extension by the identity. Indeed both the unit and its inverse differ from the identity by $h$ times an element of a fixed lattice of rational matrices. Clear the denominators in a basis of $L$.

### Listing quotient images

For one factor of size $m$ let $s\in K^\times$ be the scalar image of $S$. Choose a common positive integer $d$ clearing denominators of $\pi(B)$ and making $d^ks$ integral. We must list integral $m$ by $m$ matrices $Y$ with $Y^k=d^ksI$, up to the indicated congruence subgroup. Here are details of effectivity.

The algebra $T=K[y]/(y^k-d^ks)$ is a product of number fields by separability. There are finitely many $T$-modules of $K$-dimension $m$ up to isomorphism, obtained by choosing multiplicities of the factors. In each, we need the full $\mathcal O_K[y]$-stable lattices free over $\mathcal O_K$, up to $T$-linear automorphisms. Let $\mathcal O_T$ be the product of the maximal orders and choose $a>0$ with $a\mathcal O_T\subset\mathcal O_K[y]$. For any such lattice $P$,

$$aQ\subset P\subset Q,\qquad Q=\mathcal O_T P.$$

Up to $T$-linear change of basis the possibilities for $Q$ have a finite effective list by the Steinitz classification over each ring of integers. Use the standard free summands and one ideal representing the ideal class in each positive rank. Enumerate intermediate lattices by the finite group $Q/aQ$, test stability and freeness, and choose an $\mathcal O_K$-basis when free. This uses standard effective number field arithmetic (integral bases, class groups, units and ideal arithmetic, as in H. Cohen, *A Course in Computational Algebraic Number Theory*, Springer, 1993). Equivalently to test freeness, split off successive coordinate image ideals, which are projective, and test principality of their product. A basis when free may also be found by enumeration.

This lists matrices for the full $\mathrm{GL}_m(\mathcal O_K)$ action. To refine to level $h$, enumerate representatives of the reduction image modulo $h$. The determinants comprise the image of the unit group, computed from generators. The determinant-one part over the finite quotient ring lifts by elementary matrices, since the quotient is a product of local rings and row elimination generates the special linear group there. For $m=1$ only units are needed. Conjugate by these finitely many representatives and divide by $d$ to list possible images of $B$.

### Lifting through the nilpotent kernel

After the allowed conjugation, $B$ still has the original denominator bound because the conjugated root preserves $L_*$. Let $B_0$ be the split lift of its listed quotient image. Then $B_0^k=S$ and

$$g=\frac1k\sum_{i=0}^{k-1}B^i B_0^{-i}\in 1+J,\qquad Bg=gB_0.$$

The identity follows by shifting the sum and using the common central $k$-th power. Both $g$ and $g^{-1}$ have computably bounded denominators by the finite sum and the finite geometric inverse in $J$.

Take an integral lattice basis in the rational space $J$ after clearing denominators on $L$, extending its elements by zero. The coefficients of $g-1$ lie in $b^{-1}\mathbb Z$ for some computable $b$. Reduce them modulo a sufficiently divisible positive integer $H$, producing finitely many $g'=1+j'$. Choose $H$ clearing the denominators of all possible $g^{-1}$ on $L$. Then $g'g^{-1}=1+(g'-g)g^{-1}$ is integral on $L$ and unipotent, so is an automorphism. It centralizes $M$ and conjugates $B$ to $g'B_0(g')^{-1}$. This proves the claimed finite list by multiplying each representative by $U^{1/k}$. Extraneous rational candidates are harmless because preservation of $L$ will be tested.

## 4. The nilpotent component and the determinant criterion

Fix a listed $A_*$. If $V_0=0$, test directly whether $A_*$ preserves $L$. Otherwise use ordinary rational Jordan coordinates for $N=M|_{V_0}$. Enumerate the partitions of $\dim V_0$ whose nilpotent Jordan matrix has $k$-th power of type $N$. Permuting the chains for that power gives an integer matrix $X$ of the chosen type with $X^k=N$. Every rational root on this component is nilpotent and hence is conjugate to one such $X$. Taking $k$-th powers shows that the conjugator belongs to $G=E^\times$ for the centralizer algebra of $N$ in Section 2 with $K=\mathbb Q$.

For each such $X$, let $r$ be the number of distinct block lengths of $N$. Use the split map

$$\Delta:G\longrightarrow(\mathbb G_m)^r,\qquad g\longmapsto(\det\pi_j(g))_j.$$

Its section $\sigma$ uses $\operatorname{diag}(z_j,1,\ldots,1)$ on each multiplicity space. For each prime $p$ define

$$\Omega_p=\{g\in G(\mathbb Q_p)\mid (A_*\oplus gXg^{-1})L_p\subseteq L_p\},\qquad L_p=L\otimes\mathbb Z_p.$$

These are open sets given by valued-field formulas with rational data. A finite computable set $S_0$ of primes accounts for all denominators of $A_*$ and of a basis matrix of $L$ and its inverse. Include 2 for convenience. Outside $S_0$ the lattice is standard, so $1\in\Omega_p$ and left multiplication by $\sigma((\mathbb Z_p^\times)^r)$ preserves $\Omega_p$.

**Criterion.** There is a rational $g$ in all $\Omega_p$ if and only if there exists $\delta\in(\mathbb Q^\times)^r$ with $\delta\in\Delta(\Omega_p)$ for every $p$.

Only sufficiency needs proof. Include in a finite set $T$ the primes of $S_0$ and all prime factors of all numerators and denominators of $\delta$. At each $p\in T$ choose a local witness and multiply on the right by $\sigma(\delta)^{-1}$. These elements in the kernel can be approximated simultaneously to arbitrary precision by a rational kernel element integral with integral inverse outside $T$. Indeed each factors as an element of $1+J$ times a split product of special linear matrices. Approximate the coordinates of the former in an integral rational basis of $J$ by elements of $\mathbb Z[1/p:p\in T]$, dense in the product of the local fields by the Chinese remainder theorem. For the latter use elementary matrix decompositions over the fields, concatenating the words for the different primes with parameters zero at the other primes, and approximate their parameters in the same way. Inverses are integral outside $T$ by nilpotence and elementary inversion. Multiply back by $\sigma(\delta)$. Openness gives membership at $T$, and integrality of the change of basis and its inverse gives membership elsewhere. This proves the criterion. Preservation at every prime is equivalent to preservation of $L$ over $\mathbb Z$.

## 5. Reducing the criterion to finite data

For $p\in S_0$ compute $a_p\ge 1$ such that left multiplication by $\sigma((1+p^{a_p}\mathbb Z_p)^r)$ preserves $\Omega_p$. It suffices to clear the denominators of the matrices of the coordinate projections defining the section in the basis of $L$, since both the multiplier and its inverse then preserve $L_p$ upon extension by the identity.

Put

$$m=\prod_{p\in S_0}p^{a_p},\quad F=(\mathbb Z/m\mathbb Z)^\times,\quad e=\exp(F).$$

For a vector of nonzero $p$-adic numbers write $v_p$ for the coordinatewise normalized valuation and $\operatorname{un}_p(z)=p^{-v_p(z)}z$. At each $p\in S_0$ compute the finite set of attainable pairs

$$\left(v_p(z)\bmod e,\ \operatorname{un}_p(z)\bmod p^{a_p}\right),\qquad z\in\Delta(\Omega_p).$$

This uses decidability of the fixed valued field $\mathbb Q_p$. For clarity the unit-part constraint needs no variable exponentiation symbol. For each coordinate and requested valuation residue $b$, unit residue $u$, test existence of $y\ne0$ with $z/(p^bu y^e)\in 1+p^{a_p}\mathbb Z_p$. Every unit to the $e$-th power is one modulo $p^{a_p}$, and conversely one can take $y$ a power of $p$ if the requested data hold.

For $q\notin S_0$ let

$$D_q=\{v_q(z)\bmod e:z\in\Delta(\Omega_q)\}\subseteq(\mathbb Z/e\mathbb Z)^r.$$

Each contains zero. We next compute the set $P\subseteq F^r$ of all finite products of contributions $q^{b_q}$ modulo $m$, with each prime used at most once and $b_q\in D_q$. Exponentiation here is coordinatewise.

### Computing all outside contributions

Use James Ax, [*The Elementary Theory of Finite Fields*](https://people.maths.ox.ac.uk/bays/mtpsf/Ax68.pdf), Annals of Mathematics 88 (1968), 239–271, §12, Theorem 17. In particular it is decidable whether a valued-field sentence holds in $\mathbb Q_q$ for every prime $q$. Negate to test existence of a prime, excluding any given finite set by residue characteristic. Testing a fixed prime also follows by restricting residue characteristic.

Group primes outside $S_0$ by the pair

$$\big(\langle q\bmod m\rangle,\ D_q\big).$$

There are finitely many possible pairs and each is specified by a uniform valued-field sentence. For $D_q$, use the defining conditions for $\Omega_q$ and determinants with specified valuations modulo $e$, expressed by a uniformizer to a fixed exponent times an $e$-th power times a unit. A uniformizer is definable by valuation equal to the least positive value. Require or forbid each residue vector. For the first component, for every subgroup $H\le F$ test whether $q\bmod m$ belongs to $H$. This is equivalent to existence in $\mathbb Q_q$ of a root of the minimal polynomial of a primitive element of the fixed field $\mathbb Q(\zeta_m)^H$. Indeed $q\nmid m$ is unramified, the fixed field is Galois over $\mathbb Q$, and a local embedding exists exactly when the Frobenius acts trivially there. Cyclotomic Frobenius is raising to $q$. These polynomials are effective, for example by forming the invariant subspaces and enumerating elements of full degree. The membership tests recover the cyclic subgroup as the intersection. This avoids any assumption that arbitrary individual residue classes of $q$ are uniformly definable.

For one pair $(C,D)$ repeatedly ask whether there is a further prime of the pair, excluding those already found. When there is, find one by enumeration. Stop at exhaustion or after $|F|\cdot |F^r|$ primes. At exhaustion enumerate all contributions directly. At the cutoff there are at least $|F^r|$ distinct primes with a common residue $c$, a generator of $C$. All contributions from this pair lie in

$$H_D=\langle c^b:b\in D\rangle\ \le F^r,$$

since any other residue in $C$ is a power of $c$. Conversely the indicated generators generate $H_D$ as a monoid by finiteness, and a shortest word for any element has length at most $|H_D|-1$ by deleting repeated partial products. Use a distinct one of the common-residue primes for each letter. Thus the contribution set is exactly $H_D$. Multiply the finitely many contribution sets to obtain $P$.

### The final test

Choose a sign vector $\epsilon\in\{\pm1\}^r$, one attainable pair $(b_p,u_p)$ at each $p\in S_0$, and $w\in P$. Accept this branch exactly when a choice satisfies, for every $p\in S_0$,

$$u_p\equiv\epsilon w\prod_{\ell\in S_0,\ \ell\ne p}\ell^{b_\ell}\pmod {p^{a_p}}.$$

Necessity follows by factoring the rational determinant vector. For sufficiency choose actual valuation vectors $d_p$ from witnesses to the selected pairs. Realize $w$ by a finite selection of outside primes and choose actual valuation vectors $d_q$ from their local witnesses. Set

$$\delta=\epsilon\prod_{p\in S_0}p^{d_p}\prod_{q\ \mathrm{selected}}q^{d_q}.$$

At each specified prime in $S_0$ the quotient by the witness determinant is a principal unit vector of the required depth. At each selected outside prime it is a unit vector, and at all remaining primes $\delta$ itself is a unit vector. The left multipliers described above therefore give exact local membership in $\Delta(\Omega_p)$ everywhere. The criterion supplies a global conjugator.

The search over exponents and rational branches is finite. Every test terminates, and every acceptance gives an integral root. If a witness is desired on a positive instance one can also enumerate integral matrices for the accepted exponent. This proves the theorem.
