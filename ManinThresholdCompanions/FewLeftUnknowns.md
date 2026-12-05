# Integer bilinear systems by the number of unknowns on one side

**Status:** written proofs, informal, not independently audited. Theorem A is proved given two classical inputs quoted without rereading (Baker's effective bound for Thue equations; reduction theory of indefinite binary quadratic forms). Theorem B is a routine reduction; its numerical consequences rest on cited theorems on Hilbert's tenth problem with few unknowns.

**Setting.** $\mathrm{BLIN}_r$: given integer $p\times N$ matrices $A_1,\dots,A_r$ and $c\in\mathbb Z^p$, decide whether there are $x\in\mathbb Z^r$ and $y\in\mathbb Z^N$ with $M(x)y=c$, where $M(x)=\sum_i x_iA_i$. This is the system $\sum_{i,j}a^q_{ij}x_iy_j=c_q$ with $r$ left unknowns and $N$ right unknowns, that is, Manin's bilinear problem for integer multiplication with the number of left unknowns bounded. Equivalently: is $c$ in the image of the bilinear map $B(x,y)=M(x)y$ on $\mathbb Z^r\times\mathbb Z^N$, with $B$ part of the input.

| $r$ | Status |
|---|---|
| $1,2$ | decidable, uniformly in the input (Theorem A) |
| $3$ | contains the existence of integer points on affine plane curves, for which no algorithm is known (Theorem B) |
| $n+1$ | contains Hilbert's tenth problem over $\mathbb Z$ in $n$ unknowns (Theorem B) |
| $\ge12$ | undecidable, by Sun's theorem on $11$ integer unknowns |

**Prior statement in this repository.** [ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md), Theorem T2, states that $\min(m,n)\le2$ gives a recursive image, as a six-line sketch marked audit pending. Theorem A below is a complete proof of the uniform version. What is added: the proof; the observation that the bounded value comes from a resultant of two coprime forms, so plain Thue equations suffice and $S$-unit (Thue–Mahler) equations never arise; and Example A.4, the failure of the Hasse principle at $r=2$. The table entry there, "non-recursive image: $\min(m,n)\le2002$ (cited)", improves to $13$ (Corollary B.1).

---

## Theorem A ($r\le2$ is decidable)

There is an algorithm which, given integer $p\times N$ matrices $A,B$ and $c\in\mathbb Z^p$, decides whether $(x_1A+x_2B)y=c$ has a solution with $(x_1,x_2)\in\mathbb Z^2$ and $y\in\mathbb Z^N$. The case $r=1$ is $B=0$.

Write $d_k(M)$ for the gcd of the $k\times k$ minors of $M$.

**Lemma A.1 (Heger's criterion).** Let $M\in\mathbb Z^{p\times N}$ have rank $\rho$ and let $c'\in\mathbb Z^p$ lie in the $\mathbb Q$-column space of $M$. Then $My=c'$ has an integer solution iff $d_\rho(M)=d_\rho([M\,|\,c'])$.

*Proof.* Take the Smith form $M=U\,\mathrm{diag}(e_1,\dots,e_\rho,0)\,V$ with $U,V$ unimodular. Unimodular row operations on $[M|c']$ and column operations on the $M$-block preserve $d_\rho$ (Cauchy–Binet). So $d_\rho([M|c'])=d_\rho([D|c''])$ with $D=\mathrm{diag}(e,0)$, $c''=U^{-1}c'$, and $c''_i=0$ for $i>\rho$. The nonzero $\rho$-minors of $[D|c'']$ are $\prod e_j$ and $c''_i\prod_{j\ne i}e_j$ for $i\le\rho$. The two gcds agree iff $e_i\mid c''_i$ for all $i$, iff $Dz=c''$ is solvable, iff $My=c'$ is. $\square$

**Lemma A.2 (bounded gcd of coprime forms).** Let $f_1,\dots,f_K\in\mathbb Z[s,t]$ be binary forms, not all zero, with no common nonconstant factor in $\mathbb Q[s,t]$. One can compute $E\ne0$ such that $\gcd_kf_k(a,b)$ divides $E$ for every primitive $(a,b)$. Moreover, on primitive points, $\gcd_kf_k(a,b)$ depends only on $(a,b)$ modulo $Q_E=\prod_{\ell\mid E}\ell^{v_\ell(E)+1}$.

*Proof.* The $f_k$ have no common projective zero over $\bar{\mathbb Q}$, since the $\mathbb Q$-irreducible form vanishing at such a zero would divide them all. By the Nullstellensatz $s^n,t^n\in(f_k)$ for some $n$, and a linear system over $\mathbb Q$ solvable over $\bar{\mathbb Q}$ is solvable over $\mathbb Q$. Clearing denominators, $Es^n$ and $Et^n$ lie in $(f_k)\mathbb Z[s,t]$; $E$ is found by linear algebra, increasing $n$. Then $\gcd_kf_k(a,b)$ divides $Ea^n$ and $Eb^n$, hence $E\gcd(a,b)^n=E$. For periodicity, $v_\ell(\gcd)=\min_kv_\ell(f_k(a,b))\le v_\ell(E)$ is read off modulo $\ell^{v_\ell(E)+1}$. $\square$

**Lemma A.3 (one binary form, one value).** There is an algorithm which, given a binary form $F\in\mathbb Z[s,t]$, an integer $d\ne0$, a modulus $Q\ge1$ and a residue $(a_0,b_0)$ mod $Q$, decides whether the set $S$ of primitive $(a,b)\equiv(a_0,b_0)$ mod $Q$ with $F(a,b)=d$ is empty, finite (and then lists it) or infinite.

*Proof.* Factor $F=\kappa\prod P_i^{e_i}$ with $P_i$ pairwise non-associate, irreducible and primitive. For $(a,b)\in S$ each $P_i(a,b)$ divides $d$, so $S$ is a finite union over tuples $(d_i)$ with $\kappa\prod d_i^{e_i}=d$ of the sets $S(d_i)=\{P_i(a,b)=d_i\ \forall i\}$.
- $\deg F=0$. $S$ is empty or the set of primitive points in the class, which is infinite iff $\gcd(a_0,b_0,Q)=1$ (surjectivity of $SL_2(\mathbb Z)\to SL_2(\mathbb Z/Q)$).
- Some $P_i$ has degree $\ge3$. The Thue equation $P_i(a,b)=d_i$ has finitely many solutions with an effective bound (Baker 1968). Enumerate and test.
- Two non-associate factors of degree $\le2$. The affine curves $P_1=d_1$ and $P_2=d_2$ share no component: a line and an irreducible conic do not, two non-parallel lines do not, and two conics $P_i=d_i$ with $d_i\ne0$ and $P_i$ irreducible are irreducible and proportional only if the $P_i$ are associate. So they meet in finitely many points; eliminate by a resultant.
- $F=\kappa L^e$ with $L=\alpha s+\beta t$ primitive. The points of $L=d_1$ form a line $a=a_1+\beta t'$, $b=b_1-\alpha t'$. The congruence is a progression in $t'$; a common divisor of $a,b$ divides $d_1$, so primitivity is a condition modulo $\mathrm{rad}(d_1)$. Hence $S(d_1)$ is periodic in $t'$: empty or infinite, decided over one period.
- $F=\kappa P^e$ with $P$ an irreducible quadratic. If $P$ is definite, $S$ is finite, inside an ellipse. If $P$ is indefinite, the solutions of $P=d_1$ form finitely many computable orbits $\{\pm\gamma^kv_j\}$ under the fundamental automorph $\gamma\in SL_2(\mathbb Z)$ of infinite order (classical reduction theory, quoted). $\gamma$ has finite order $w$ modulo $Q$ and preserves $\gcd(a,b)$, so the class condition is periodic in $k$ and primitivity is constant on orbits. Test $k\in[0,w)$ for each $j$.

The cases are exhaustive, since a quadratic factor reducible over $\mathbb Q$ is a product of linear forms. $\square$

### Proof of Theorem A

If $c=0$ take $y=0$. Let $c\ne0$. Every nonzero $x$ is $g(a,b)$ with $g\ge1$ and $(a,b)$ primitive, and $M(x)=gM(a,b)$; if $c\in gM(a,b)\mathbb Z^N$ then $g$ divides the content of $c$. So for each divisor $g$ of the content, with $c'=c/g$, decide

$(\ast)$ there is a primitive $(a,b)$ with $c'\in M(a,b)\mathbb Z^N$.

Let $\rho$ be the rank of $M(s,t)$ over $\mathbb Q(s,t)$. If $\rho=0$, $(\ast)$ fails. Let $m_k$ be the $\rho$-minors (forms of degree $\rho$), $D=\gcd_km_k$ in $\mathbb Z[s,t]$, $m_k=Dm_k'$. By Lemma A.2, $g'(a,b):=\gcd_km_k'(a,b)$ divides some $E\ne0$ at primitive points.

*Exceptional points.* For primitive $(a,b)$, $\mathrm{rank}\,M(a,b)<\rho$ iff $D(a,b)=0$. These are finitely many points, the rational roots of $D$; at each, $(\ast)$ is a fixed integer linear system.

*Rank condition.* Let $H_k$ be the $(\rho+1)$-minors of $[M|c']$ using the column $c'$; they are forms of degree $\rho$, and the other $(\rho+1)$-minors vanish identically. If some $H_k\not\equiv0$, a non-exceptional solution is a root of it: finitely many points, checked directly. Otherwise $c'$ lies in the column space of $M(a,b)$ at every non-exceptional point, and by Lemma A.1, $(\ast)$ at $(a,b)$ is equivalent to

$(\ast\ast)$ $G(a,b):=D(a,b)\,g'(a,b)$ divides $h_l(a,b)$ for all $l$,

where the $h_l$ are the $\rho$-minors of $[M|c']$ using $c'$, forms of degree $\rho-1$, not all identically zero.

*Reduction to a bounded value.* Let $H=\gcd_lh_l$, $h_l=Hh_l'$, and $e(a,b):=\gcd_lh_l'(a,b)$, dividing some $E'\ne0$. Let $C=\gcd(D,H)$, $D=CD_1$, $H=CH_1$. Since $D_1,H_1$ are coprime, $\gcd(D_1(a,b),H_1(a,b))$ divides some $R\ne0$ (Lemma A.2). At a non-exceptional primitive point $C(a,b)\ne0$, so $(\ast\ast)$ is

$(\ast\ast\ast)$ $D_1(a,b)\,g'(a,b)$ divides $H_1(a,b)\,e(a,b)$.

It implies $D_1(a,b)\mid H_1(a,b)E'$, hence $D_1(a,b)\mid\gcd(D_1(a,b),H_1(a,b))E'\mid RE'$. So $D_1(a,b)=d$ for one of the finitely many divisors $d$ of $RE'$.

*Periodicity.* With $D_1(a,b)=d$ fixed, $(\ast\ast\ast)$ reads $d\,g'(a,b)\mid H_1(a,b)\,e(a,b)$. It involves only $\ell$-adic valuations up to $v_\ell(dEE')$, so its truth depends only on $(a,b)$ modulo $Q=\prod_{\ell\mid dEE'}\ell^{v_\ell(dEE')+1}$.

*Decision.* For each $d\mid RE'$ and each residue class modulo $Q$ satisfying $(\ast\ast\ast)$ with $D_1=d$, apply Lemma A.3 to $(D_1,d,Q,\text{class})$. If the set is infinite it contains a non-exceptional point, which solves $(\ast)$. If finite, test its points. $\square$

**Remark.** The value $D_1(a,b)$ is bounded because $D_1$ and $H_1$ are coprime forms evaluated at a primitive point. All dependence on primes is absorbed in the fixed modulus $Q$; no unknown prime support appears.

### Worked pencils

1. $M=(x_1,x_2)$: $\rho=1$, $D=1$; every $c$ is attained.
2. $M=\begin{pmatrix}x_1&x_2\\x_2&x_1\end{pmatrix}$, $D=s^2-t^2$. For $c_1\ne\pm c_2$: $D_1=(s-t)(s+t)$ bounded, finitely many points. For $c_1=c_2$: $C=s-t$, $D_1=s+t$, a line, infinitely many.
3. $M=\begin{pmatrix}x_1&2x_2\\x_2&x_1\end{pmatrix}$, $c=(1,0)$: the Pell family $a^2-2b^2=\pm1$.
4. $M=\begin{pmatrix}x_1&0&2x_2\\x_2&x_1&0\\0&x_2&x_1\end{pmatrix}$, $c=(1,0,0)$: the Thue equation $a^3+2b^3=\pm1$.

### Example A.4 (the Hasse principle fails at $r=2$)

The system
- $x_1y_1+34x_2y_2=1$
- $x_2y_1+x_1y_2=0$
- $x_2y_3+2x_1y_4+2x_2y_5=1$

is solvable modulo every $m$ but not over $\mathbb Z$.

*Over $\mathbb Z$.* Put $(a,b)=(x_1,x_2)$ and $\Delta=a^2-34b^2\ne0$. The first two rows give $y=(a,-b)/\Delta$, so $\Delta\mid g=\gcd(a,b)$, while $g^2\mid\Delta$. Hence $g=1$, $\Delta=\pm1$. The third row says $\gcd(b,2a)=1$, so $b$ is odd. $\Delta=1$ with $b$ odd gives $a^2\equiv3$ mod $8$. $\Delta=-1$ is impossible: the fundamental unit of $\mathbb Z[\sqrt{34}]$ is $35+6\sqrt{34}$ of norm $+1$ (for $y=1,\dots,5$ neither $34y^2+1$ nor $34y^2-1$ is a square, and $35^2-34\cdot6^2=1$).

*Modulo every $m$.* For each prime $\ell$ take an $\ell$-adic solution of $a^2-34b^2=-1$ with $\gcd(b,2a)$ a unit: for $\ell=2$, $b=1$ and $a^2=33\equiv1$ mod $8$; for $\ell=17$, $a\equiv4$; for other odd $\ell$ the smooth conic has at least $\ell-1\ge2$ points over $\mathbb F_\ell$, and $a\equiv b\equiv0$ is excluded. Then $\Delta=-1$ is a unit and all three rows are solvable; combine prime powers by the Chinese remainder theorem. $\square$

So the global Pell step of Lemma A.3 cannot be replaced by congruence conditions.

---

## Theorem B (reduction from Hilbert's tenth problem)

Hilbert's tenth problem over $\mathbb Z$ in $n$ unknowns reduces to $\mathrm{BLIN}_{n+1}$.

*Proof.* Let $P\in\mathbb Z[z_1,\dots,z_n]$ have degree $\delta$. Left unknowns $x_0,x_1,\dots,x_n$; right unknowns $w_\mu$ for each monomial $\mu$ of degree $\le\delta-1$. Rows:
1. $x_0w_1=1$;
2. for each $\mu$ with $1\le\deg\mu\le\delta-1$, one factorisation $\mu=z_i\mu'$ and the row $x_0w_\mu-x_iw_{\mu'}=0$;
3. $\sum_\mu p_\mu x_{i(\mu)}w_{\mu'}+p_1x_0w_1=0$, each monomial of $P$ of positive degree written as $z_{i(\mu)}\mu'$.

The map $(x,y)\mapsto(-x,-y)$ preserves every row, so $x_0=w_1=1$ without loss. Induction gives $w_\mu=\mu(x_1,\dots,x_n)$ and row 3 reads $P(x_1,\dots,x_n)=0$. Conversely a zero $z$ gives $x=(1,z)$, $w_\mu=\mu(z)$. $\square$

**Consequences.**
- $r=3$: $\mathrm{BLIN}_3$ contains the existence of integer points on affine plane curves $f(x,y)=0$. No algorithm is known for this problem (Siegel's finiteness theorem is ineffective for genus $\ge2$). So neither decidability nor undecidability at $r=3$ can be proved without new Diophantine theory.
- $r\ge12$: undecidable, by Sun's theorem that Hilbert's tenth problem over $\mathbb Z$ is undecidable with $11$ unknowns (Z.-W. Sun, *Further results on Hilbert's tenth problem*, Sci. China Math. 64 (2021), arXiv:1704.03504; quoted, not reread).
- A 2026 preprint of Sun (arXiv:2609.01594) states the same with $9$ integer unknowns. If correct, $r\ge10$ is undecidable. Conditional; the proof was not checked.

**Corollary B.1 (a fixed map).** There is a single bilinear map $B:\mathbb Z^{13}\times\mathbb Z^N\to\mathbb Z^p$ with non-recursive image. Take a non-recursive c.e. set $A$ and Sun's polynomial $Q_A(a,z_1,\dots,z_{11})$; add a left unknown $x_a$ with the row $x_aw_1=a$ and route every occurrence of the parameter through $x_a$. Only the right-hand side $(1,a,0,\dots,0)$ depends on $a$. By Theorem A, no such map exists with $\min(m,n)\le2$.

**Rows.** One row is decidable for every $r$ (the image of a bilinear form is $d_1\mathbb Z$). Two rows are open. Some fixed number of rows is undecidable; from the universal pair of Jones ($58$ unknowns, degree $4$; quoted) the encoding above gives the crude bound $36223$ rows.

## Open

- The range $3\le r\le11$. Unknowns occurring linearly are free in this problem ($\mathrm{BLIN}_{n+1}$ contains every system $A(z)y=c(z)$ with polynomial $A,c$ in $n$ unknowns), so simultaneous divisibility conditions cost nothing; whether this lowers the threshold below $12$ was not determined.
- Two-term rows with coefficients $\pm1$ and bounded $r$. For fixed $x$ such rows form a linear system with at most two unknowns per equation, so each connected component has a one-parameter solution set and addition cannot be realised on the right side.
- Two rows.

## Credits

A. Baker (effective Thue equations); I. Heger (the gcd criterion); Z.-W. Sun, Yu. Matiyasevich, J. Robinson, J. P. Jones (Hilbert's tenth problem with few unknowns); F. Manin (the bilinear problem).
