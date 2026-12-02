# Integral toric jets over number fields

Let $F$ be a number field and $O=\mathcal O_F$. The invariant derivation on the split $O$-torus with character lattice $O^+$ gives a canonical system of jet lattices $M_N\subseteq O^{N+1}$. Their determinant is the product of the first $N+1$ Bhargava factorial ideals. At each finite place, the lattice also admits integral descriptions using Fermat quotients or Lubin–Tate endomorphism coefficients. Its reduction at prime-power truncations is an explicit group algebra.

These are unconditional arithmetic statements with written proofs. The Lubin–Tate description uses the cited leading-coefficient theorem. The comparison in this note concerns local arithmetic models.

## 1. A torus and its invariant jets

Write $[x]$ for the basis element indexed by $x\in O^+$ of the group algebra $O[O^+]$. It is the coordinate ring of a split torus of rank $[F: \mathbb Q]$, with counit $\varepsilon([x])=1$. The formula $D([x])=x[x]$ defines an invariant $O$-linear derivation. Indeed the Leibniz identity on basis elements follows from $[x][y]=[x+y]$, and $\Delta D=(D\otimes1)\Delta$ follows from $\Delta[x]=[x]\otimes[x]$.

Define
$$
J_N(f)=(\varepsilon(f),\varepsilon(Df),\ldots,\varepsilon(D^N f)).
$$
Then $J_N([x])=u_x=(1,x,\ldots,x^N)$, so $M_N=\operatorname{im}J_N$ is the lattice of moments of finite $O$-linear combinations of the characters. It has full rank by the Vandermonde determinant on $N+1$ distinct elements.

Equip $O^{N+1}$ with basis $e_0,\ldots,e_N$ and multiplication $e_i e_j=\binom{i+j}{i}e_{i+j}$ for $i+j\le N$, with zero product above degree $N$. This is the truncated divided-power algebra. The binomial theorem gives $u_xu_y=u_{x+y}$, so $J_N$ is a surjective algebra map onto $M_N$. Translating the basepoint from the identity to any integral torus point preserves the image as each generator $u_x$ is multiplied by a unit $[x](t)$.

## 2. Exact Smith factors over a DVR

Let $R$ be a DVR with uniformizer $\pi$, fraction field $K$, and valuation $v$. For $S\subseteq R$ with at least $N+1$ elements, let $M_N(S)\subseteq R^{N+1}$ be the span of $u_x$ for $x\in S$. Pick $a_0\in S$ and recursively choose $a_j\in S$ to minimize
$$
v(P_j(x)),\qquad P_j(X)=\prod_{i<j}(X-a_i),\qquad w_j=v(P_j(a_j)).
$$
Each minimum is finite because some point differs from all preceding choices. Since $P_{j+1}=P_j(X)(X-a_j)$, $w_{j+1}\ge w_j$.

The coefficient matrix of the monic $P_j$ is triangular with diagonal $1$. Changing coordinates by it sends every $u_x$ to $(P_0(x),\ldots,P_N(x))$. All these vectors lie in $\bigoplus_j\pi^{w_j}R$ by the choice of $a_j$. Divide row $j$ of the matrix on the columns $u_{a_0},\ldots,u_{a_N}$ in these coordinates by $\pi^{w_j}$. The entries are integral, the entries for column $i<j$ vanish, and each diagonal entry is a unit. The normalized matrix is invertible over $R$, establishing equality with $\bigoplus_j\pi^{w_j}R$. Thus the Smith exponents are $w_0,\ldots,w_N$, the determinant exponent is $\sum_j w_j$, and the chosen columns generate. In particular the exponents are independent of the minimizing choices.

The perfect coefficient pairing between $K[X]_{\le N}$ and $K^{N+1}$ identifies the lattice dual to $M_N(S)$ with
$$
I_N(S)=\{f\in K[X]_{\le N}: f(S)\subseteq R\}.
$$
The normalized $P_j/\pi^{w_j}$ form a degree-ordered $R$-basis of $I_N(S)$. Consequently leading coefficients in degree at most $j$, taken at $X^j$, fill exactly $\pi^{-w_j}R$. These exponents are Bhargava's local factorial exponents. [Bhargava, P-orderings and polynomial functions on arbitrary subsets of Dedekind rings](https://geodesic.mathdoc.fr/item/JRAM_1997__490_153942/).

## 3. Residue formulas and the global determinant

Suppose $R/\pi R$ has $q$ elements. More generally let $S\subseteq R$ have $Q_r$ occupied classes modulo $\pi^r$, where each occupied class at level $r-1$ has the same number $b_r$ of occupied children, $Q_r=\prod_{t=1}^r b_t$, and $Q_r$ tends to infinity. Then
$$
w_j(S)=\sum_{r\ge1}\left\lfloor\frac{j}{Q_r}\right\rfloor .
$$
To prove the formula through $j=N$, label the classes at level $r$ by residues modulo $Q_r$, with labels reducing to the parent label modulo $Q_{r-1}$. Choose a level $L$ with $Q_L>N$ and choose $a_j\in S$ in class $j\bmod Q_L$. At each level $r\le L$, every class contains at least $\lfloor j/Q_r\rfloor$ of the previous $a_i$, and the class of $a_j$ contains exactly that many. For $r>L$, no earlier $a_i$ is congruent to $a_j$. The identity
$$
v\!\left(\prod_{i<j}(x-a_i)\right)
 =\sum_{r\ge1}\#\{i<j:x\equiv a_i\bmod\pi^r\}
$$
now proves that the choices $a_j$ attain the stated minima simultaneously at every level. This construction uses finite residue classes and works in an incomplete DVR. For the broader theory of residue trees, see [Amini, Logarithmic tree factorials](https://arxiv.org/abs/1611.02142).

The formulas include the following cases.

- $S=R$ gives $Q_r=q^r$.
- A union of $k$ distinct classes modulo $\pi$, with all descendants, gives $Q_r=kq^{r-1}$. The local units give $k=q-1$.
- $S=b+\pi^m R$ gives $w_j=mj+\sum_{r\ge1}\lfloor j/q^r\rfloor$.
- A set dense in a given $S$ at every finite residue level gives the same lattice. A finite tuple witnessing local generation can be copied at a sufficiently high residue level, and the determinant valuation is unchanged.

For a nonzero prime $\mathfrak p$ of $O$, put $q_{\mathfrak p}=\mathrm N\mathfrak p$. The image of $O$ in $O_{\mathfrak p}/\mathfrak p^rO_{\mathfrak p}$ is surjective. Applying the finite residue construction with samples from $O$ therefore gives the Smith description of $M_N\otimes O_{\mathfrak p}$ for $S=O_{\mathfrak p}$. If $\mathfrak D_N=\bigwedge^{N+1}M_N\subseteq O$ uses the standard determinant coordinate, then
$$
v_{\mathfrak p}(\mathfrak D_N)
 =\sum_{j=0}^N\sum_{r\ge1}\left\lfloor\frac{j}{q_{\mathfrak p}^r}\right\rfloor,
 \qquad
\mathfrak D_N=\prod_{j=0}^N j!_O.
$$
Here $j!_O$ is the Bhargava factorial ideal with the displayed local exponent at index $j$. The equality of ideals follows from equality of each valuation. The polynomial lattice $I_N=\{f\in F[X]_{\le N}:f(O)\subseteq O\}$ is the dual of $M_N$ by coefficient pairing. These are finite projective $O$-modules by torsion-freeness over a Dedekind domain. In particular $M_N=I_N^\vee$ via the canonical double-dual map, including when the determinant ideal is nonprincipal.

For any infinite set $S\subseteq O$, suppose distinct $a_0,\ldots,a_N\in S$ are chosen and call their determinant ideal $A=(\det(u_{a_0},\ldots,u_{a_N}))$. If $S$ is defined by finitely many local residue restrictions on $O$, another $N+1$ points $b_i\in S$ can be chosen such that the two lists together generate the global moment lattice of $S$. To see this, take the finitely many primes at which $v_\mathfrak p(A)>v_\mathfrak p(\mathfrak D_N(S))$. At each of them demand that $b_i$ agree, modulo a sufficiently high prime power, with a list realizing the local minimum. The Chinese remainder theorem simultaneously preserves these demands and all the restrictions defining $S$, and each chosen residue admits infinitely many lifts, so the $b_i$ can be distinct. One of the two lists generates at each prime. The quotient of the full lattice by the span of the lists is zero since all its localizations are zero. In particular the two determinants generate the determinant ideal. For $S=O$, the stronger count of $N+2$ nodes follows from the known theorem on universal sets. [Byszewski, Frączyk and Szumowicz, Simultaneous p-orderings and minimising volumes in number fields](https://arxiv.org/abs/1506.02696).

## 4. Product sets and mixed jet orders

Take $S=S_1\times\cdots\times S_d\subseteq R^d$ and a nonempty finite lower set $A\subseteq \mathbb Z_{\ge0}^d$. A lower set contains every $\beta\le\alpha$ componentwise whenever it contains $\alpha$. Assume each $S_i$ contains at least $1+\max_{\alpha\in A}\alpha_i$ points. Form the lattice in $R^A$ generated by the vectors $(x^\alpha)_{\alpha\in A}$. Its Smith exponents, in increasing order, are the multiset
$$
\left\{\sum_{i=1}^d w_{i,\alpha_i}:\alpha\in A\right\},
$$
where $w_{i,j}$ are the one-variable exponents of $S_i$.

For the proof use the product $P_\alpha(X)=\prod_i P_{i,\alpha_i}(X_i)$ of the monic Newton polynomials. The lower-set hypothesis makes this a unitriangular basis change for any linear extension of the componentwise order. The row indexed by $\alpha$ is divisible by $\pi^{\sum_i w_{i,\alpha_i}}$ at every sample. Use the $|A|$ sample columns indexed by $\beta\in A$ with $x_i=a_{i,\beta_i}$. The entry vanishes if some $\beta_i<\alpha_i$, so after row division the evaluation matrix is triangular in a linear extension with unit diagonal. This yields the asserted diagonal lattice. Its determinant exponent is the sum of the displayed multiset. In particular the ordinary total-degree and rectangular multidegree filtrations both admit exact mixed-order determinants. [Evrard, Bhargava’s factorials in several variables](https://www.sciencedirect.com/science/article/pii/S0021869312004541).

## 5. Integral models without a global CM hypothesis

Fix a DVR $R$ with finite residue field $k$ of size $q$. Take $F_0(X)=X$ and recursively define $F_{i+1}=(F_i^q-F_i)/\pi$. Each $F_i$ maps $R$ into $R$ by the $q$-power identity on the residue field. Its degree is $q^i$, and its leading coefficient has valuation $-(q^i-1)/(q-1)$ by induction. Write $n=\sum_i b_iq^i$ and set $g_n=\prod_i F_i^{b_i}$. The degree is $n$, and the leading coefficient has valuation
$$
-\sum_i b_i\frac{q^i-1}{q-1}=-\sum_{r\ge1}\left\lfloor n/q^r\right\rfloor.
$$
This is the leading-coefficient minimum for degree $n$ by Sections 2 and 3. Matching the leading coefficient with a multiple of $g_n$ and descending by degree shows that $g_0,\ldots,g_N$ form an $R$-basis of $I_N(R)$. [Boulanger and Chabert, Minimal generating sets for the algebra of integer-valued polynomials](https://www.lamfa.u-picardie.fr/chabert/minimalset.pdf).

There is an explicit presentation
$$
\operatorname{Int}(R)
 \cong R[Y_0,Y_1,\ldots]/(Y_i^q-Y_i-\pi Y_{i+1}:i\ge0).
$$
The map sends $Y_i$ to $F_i$ and is surjective by the degree bases. The relations reduce every monomial to an $R$-linear combination of digit monomials with exponents less than $q$, by induction on total unweighted monomial degree. The images of distinct digit monomials have distinct polynomial degrees, giving injectivity.

For a union $S$ of $k_0$ first residue classes with selected representatives $c_a$, replace the first quotient by $H_1(X)=\pi^{-1}\prod_a(X-c_a)$ and set $H_{i+1}=(H_i^q-H_i)/\pi$ for $i\ge1$. These again map $S$ into $R$. The degree and leading valuation of $H_i$ are $k_0q^{i-1}$ and $-(q^i-1)/(q-1)$. For $n=b_0+\sum_{i\ge1} k_0q^{i-1}b_i$ with $0\le b_0<k_0$ and $0\le b_i<q$, the product $X^{b_0}\prod_i H_i^{b_i}$ has degree $n$ and the minimum leading valuation $-w_n(S)$ from Section 3. The same descent proves a degree basis of $I_N(S)$.

If $R$ is the ring of integers of a finite extension of $\mathbb Q_p$, one can instead choose any Lubin–Tate group for $\pi$. Write $c_j(x)=[t^j][x](t)$ for its endomorphism coefficients. De Shalit and Iceland prove that $c_{q^i}$ is integer-valued, has degree $q^i$, and has leading-coefficient valuation $-\sum_{r\ge1}\lfloor q^i/q^r\rfloor$. Replacing $F_i$ by $c_{q^i}$ in the digit products therefore gives another degree basis of $I_N(R)$. The dual of this basis identifies $M_N(R)$ with $R^{N+1}$ in Lubin–Tate coordinates. The inclusion into the monomial-dual lattice has determinant of valuation $\sum_{n=0}^N w_n(R)$, as the basis change in the polynomial lattice is triangular with diagonal valuations $-w_n(R)$. Thus the Lubin–Tate dual realizes the exact local integral lattice at every finite place. [De Shalit and Iceland, Integer valued polynomials and Lubin–Tate formal groups, Theorem 3.1 and equation 3.7](https://math.huji.ac.il/~deshalit/new_site/files/Integer-valued.pdf#page=4).

## 6. The jet algebra at prime-power truncations

For $m\ge1$ and $N=q^m-1$, there is a canonical isomorphism of $k$-algebras
$$
M_N(R)/\pi M_N(R)\ \cong\ k[(R/\pi^mR)^+].
$$
If $x\equiv y\pmod{\pi^m}$, the difference $F_i(x)-F_i(y)$ is divisible by $\pi^{m-i}$ for $0\le i\le m$. This follows inductively because $u^q-v^q$ is divisible by $u-v$, so a Fermat quotient drops the known divisibility by at most one power of $\pi$. Each basis element $g_j$ for $0\le j\le N$ uses only $F_i$ with $i<m$. Every $f\in I_N(R)$ thus takes congruent values modulo $\pi$ at $x$ and $y$. By the perfect duality, $u_x-u_y\in\pi M_N(R)$. The assignment $[x\bmod\pi^m]\mapsto u_x\bmod\pi M_N(R)$ is a well-defined surjective homomorphism from the group algebra by $u_xu_y=u_{x+y}$. The two $k$-dimensions are both $q^m$, establishing the isomorphism. For $N<q^m$, truncation gives a canonical surjective algebra map from this same group algebra to $M_N(R)/\pi M_N(R)$.

If $R$ lies over $\mathbb Z_p$ with ramification index $e=v_\pi(p)$ and residue degree $f=[k: \mathbb F_p]$, the embedding dimension of this finite local algebra at $N=q^m-1$ is $f\min(e,m)$. Indeed a cyclic summand $\mathbb Z/p^t$ of the additive group gives a group algebra $k[Z]/(Z^{p^t}-1)=k[T]/(T^{p^t})$. The tensor product of these presentations has embedding dimension equal to the number of cyclic summands. This number is $\dim_{\mathbb F_p} R/(\pi^m R+pR)=f\min(e,m)$. In particular at an unramified place of residue degree $f$, the reduction is a truncated polynomial algebra on $f$ generators, each truncated at $p^m$.

More generally, let $N\ge1$, $d=\lfloor\log_q N\rfloor$, and $s\ge1$. Then $u_x=u_y$ in $M_N(R)/\pi^sM_N(R)$ if and only if $x\equiv y\bmod\pi^{s+d}$. Sufficiency follows from the termwise congruence for the Fermat basis. For necessity, if $x\ne y$ and $h=v(x-y)<s+d$, put $i=\min(d,h)$. For unequal $u,v\in R$ congruent modulo $\pi$, the identity
$$
\frac{(u^q-u)-(v^q-v)}{u-v}
 =\sum_{a=0}^{q-1}u^{q-1-a}v^a-1\equiv -1\pmod\pi
$$
holds since $q$ vanishes in $k$. Hence one Fermat quotient drops the valuation of the difference by exactly one while the inputs are congruent modulo $\pi$. Iteration gives $v(F_i(x)-F_i(y))=h-i<s$. The integral-valued test polynomial $F_i$ has degree at most $N$, so the claimed equality of classes fails by duality. In particular there is a canonical surjective algebra map
$$
(R/\pi^sR)[(R/\pi^{s+d}R)^+]\longrightarrow M_N(R)/\pi^sM_N(R),
$$
and $\pi^{s+d}R$ is exactly the kernel on the additive group of characters.

## 7. Stability under bounded residue deletions

For each nonzero $\mathfrak p\subset O$, choose an integer $0\le c_{\mathfrak p}\le C$ with $q_{\mathfrak p}-c_{\mathfrak p}\ge1$. Let $\mathfrak D_N^{(c)}$ be the ideal with exponents
$$
v_{\mathfrak p}(\mathfrak D_N^{(c)})
=\sum_{j=0}^N\sum_{r\ge1}
 \left\lfloor \frac{j}{(q_{\mathfrak p}-c_{\mathfrak p})q_{\mathfrak p}^{r-1}}\right\rfloor.
$$
It has finite support for each $N$. Each factor arises from the moment lattice on a union of $q_{\mathfrak p}-c_{\mathfrak p}$ first residue classes. For fixed $N$, the whole ideal can also be obtained from one subset of $O$ by prescribing those unions at the finitely many primes of norm at most $N+C$, and imposing no restrictions elsewhere. The Chinese remainder theorem gives the prescribed local density and full density at all other primes. The norms satisfy
$$
\log\mathrm N\mathfrak D_N^{(c)}-\log\mathrm N\mathfrak D_N
=\frac{(N+1)^2}{2}
\sum_{\mathfrak p}
\frac{c_{\mathfrak p}\log q_{\mathfrak p}}
 {(q_{\mathfrak p}-c_{\mathfrak p})(q_{\mathfrak p}-1)}
+O_{F,C}\bigl((N+1)\log^2(N+2)\bigr).
$$
The sum converges absolutely since each integer $q$ occurs as a prime norm at most $[F: \mathbb Q]$ times and its summand is $O_C(\log q/q^2)$.

For the estimate set $X=N+1$. For every integer $d\ge1$, $\sum_{j=0}^N\lfloor j/d\rfloor=F_X(d)$, where $F_X(t)=\sum_{\ell\ge1}(X-\ell t)_+$ for real $t>0$. Put $G_X(t)=F_X(t)-X^2/(2t)+X/2$. Between the knots $X/\ell$, write $X/t=k+\theta$ for integer $k=\lfloor X/t\rfloor$ and $0\le\theta<1$. Then
$$
|G_X'(t)|
=\frac12|(k+\theta)^2-k(k+1)|
=\frac12|(2\theta-1)k+\theta^2|
\le\frac{X}{2t}.
$$
The function is continuous at its knots, so this derivative bound can be integrated on every compact subinterval of $(0,\infty)$. Abbreviate $q=q_{\mathfrak p}$, $c=c_{\mathfrak p}$, and let $a=(q-c)q^{r-1}$, $b=q^r$. For $a\le X$,
$$
|G_X(a)-G_X(b)|
\le (X/2)\log\!\left(\frac{q}{q-c}\right)
=O_C(X/q).
$$
Here $q/(q-c)\le C+1$. There are at most $1+\log X/\log q$ active exponents $r$. After multiplication by $\log q$, their combined contribution at one prime is $O_C(X(\log q+\log X)/q)$. All such primes have $q\le X+C$, and summing with the bounded multiplicity of norms gives $O_{F,C}(X\log^2(X+1))$.

For a fixed $q\le X+C$, once $a>X$, both $F_X(a)$ and $F_X(b)$ vanish. The absolute difference of the $G_X$'s is $X^2c/(2qa)$. The first inactive $a$ exceeds $X$, and subsequent $a$'s grow by $q$, giving total $O_C(X/q)$ before multiplication by $\log q$. For $q>X+C$, all exponents are inactive and their weighted sum over primes is $O_{F,C}(X^2\sum_{n>X+C}\log n/n^2)=O_{F,C}(X\log(X+1))$. Finally the quadratic terms sum using $\sum_{r\ge1}(1/a-1/b)=c/((q-c)(q-1))$. This proves the estimate uniformly over all residue choices.

Consequently, deleting one first residue class at every prime, as in the local unit model, changes the main term by an explicit quadratic polynomial and preserves any determinant estimate with error $O(N^{3/2+\epsilon})$. The model uses all local units and can be realized by a global residue-defined sample set for each fixed $N$. For comparison with analytic shifts of Legendre-type denominators, see [Diaz and Normanyo, Dirichlet series and asymptotics for generalized Legendre factorials](https://arxiv.org/abs/2603.13720).

## 8. Radical ideals of the truncation kernels

Put $M_{-1}=0$. For each $j\ge0$, the map $M_j\to M_{j-1}$ forgets the last jet and is surjective because it takes each generator $u_x$ to the corresponding truncated generator. Identify its kernel with the ideal $K_j\subseteq O$ of possible last coordinates. Then
$$
K_j=j!_O,\qquad \sqrt{K_j}=\prod_{\mathrm N\mathfrak p\le j}\mathfrak p .
$$
Indeed, localization commutes with the kernel. The first $j$ coordinates vanish exactly when the first $j$ Newton coordinates vanish, since their coordinate change is lower triangular and invertible. The last Newton coordinate then equals the last monomial coordinate. Section 2 shows that its image is $\mathfrak p^{w_j}O_{\mathfrak p}$. By Section 3, $w_j\ge1$ exactly when $\mathrm N\mathfrak p\le j$. This proves both ideal identities, including $K_0=O$.

Define the projective lattice $Q_N=\bigoplus_{j=0}^N\sqrt{K_j}\subseteq O^{N+1}$ and let $Q_N^\vee$ be its lattice dual in the standard coefficient pairing. Their determinant ideals have exact norms
$$
\log\mathrm N\det Q_N
=\sum_{\mathrm N\mathfrak p\le N}(N+1-\mathrm N\mathfrak p)\log\mathrm N\mathfrak p,
\qquad
\log\mathrm N\det Q_N^\vee=-\log\mathrm N\det Q_N.
$$
The first equality counts the grades $j$ between $\mathrm N\mathfrak p$ and $N$ inclusive. For the second, $\det Q_N^\vee=(\det Q_N)^{-1}$ as fractional ideals. This construction extracts prime support from each successive jet kernel. An upper estimate on the dual determinant with leading term $-(N+1)^2/2$ yields the zero-free-region criterion. [Analytic comparison](Analytic.md).
