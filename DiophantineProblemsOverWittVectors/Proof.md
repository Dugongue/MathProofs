# Diophantine problems over rings of Witt vectors

Status: written proof, not independently audited.

## 0. Witt vectors through ghost coordinates

**Big Witt vectors.** For a ring $A$, $W(A)$ is the ring of big Witt vectors, indexed by $n\ge1$. The ghost map $\mathrm{gh}:W(A)\to A^{\mathbb N_{\ge1}}$ is a ring homomorphism, $\mathrm{gh}(x)_n=\sum_{d\mid n}d\,x_d^{\,n/d}$ in Witt coordinates. For $A$ torsion-free it is injective. Frobenius and Verschiebung act on ghost coordinates by
$$(F_m a)_n=a_{mn},\qquad (V_m a)_n=\begin{cases}m\,a_{n/m}&m\mid n\\0&m\nmid n.\end{cases}$$
$F_m$ is a ring endomorphism; $V_m$ is additive. The unit $1$ has ghost $(1,1,\dots)$ and the integer $c$ has ghost $(c,c,\dots)$.

**Dwork's lemma** (for $A=\mathbb Z$ and $A=\mathbb Z_p$, where the Frobenius lifts are the identity; see Hesselholt, *Lecture notes on Witt vectors*, Lemma 1, or Hazewinkel, *Witt vectors, part 1*, §5). A sequence $a\in A^{\mathbb N_{\ge1}}$ lies in $\mathrm{gh}(W(A))$ iff
$$a_n\equiv a_{n/\ell}\pmod{\ell^{v_\ell(n)}A}\qquad\text{for every prime }\ell\text{ and every }n\text{ with }\ell\mid n.\tag{D}$$
Over $\mathbb Z_p$ the conditions with $\ell\ne p$ are empty, since $\ell$ is a unit.

From now on we identify $W(A)$ with the subring $D_A=\mathrm{gh}(W(A))$ of $A^{\mathbb N_{\ge1}}$, so all ring operations, $F_m$ and $V_m$ act coordinatewise as above.

**$p$-typical Witt vectors.** $W_{p^\infty}(A)$ is indexed by $k\ge0$ (corresponding to $n=p^k$). The ghost map is $w_k=\sum_{i\le k}p^ix_i^{p^{k-i}}$, injective for torsion-free $A$, with image (for $A=\mathbb Z,\mathbb Z_p$)
$$w_k\equiv w_{k-1}\pmod{p^k}\qquad(k\ge1),\tag{D$_p$}$$
and $(Fw)_k=w_{k+1}$, $(Vw)_0=0$, $(Vw)_k=p\,w_{k-1}$ for $k\ge1$.

$\mathrm{H10}(R;\mathcal L)$ is the set of finite systems of equations between $\mathcal L$-terms with integer coefficients (unknowns range over $R$) that have a solution in $R$.

## 1. Results

**Proposition 1 (ring language).** $\mathrm{H10}(W(\mathbb Z);+,\cdot,0,1)=\mathrm{H10}(\mathbb Z)$ as sets of systems. In particular it is $\Sigma_1$-complete.

**Theorem 2 (big Witt vectors).** $\mathrm{H10}(W(\mathbb Z);+,\cdot,0,1,F_2,V_2)$ is $\Sigma^1_1$-complete. So is the version with $V_2$ alone, since $F_2$ is quantifier-free definable from $V_2$:
$$Y=F_2X\iff V_2(Y)=V_2(1)\cdot X .$$
Adding any further $F_m,V_m$ keeps it $\Sigma^1_1$-complete.

**Theorem 3 ($p$-typical).** For every prime $p$, $\mathrm{H10}(W_{p^\infty}(\mathbb Z);+,\cdot,0,1,F,V)$ is $\Sigma^1_1$-complete, and so is the version with $V$ alone.

**Theorem 4 (compact coefficients).** For every prime $p$ and every finite set of operators among $F_m,V_m$ (resp. $F,V$), $\mathrm{H10}(W(\mathbb Z_p))$ and $\mathrm{H10}(W_{p^\infty}(\mathbb Z_p))$ in the language $(+,\cdot,0,1,\text{operators})$ are $\Pi^0_1$.

So the same operators give $\Sigma^1_1$-completeness over $\mathbb Z$ and at most $\Pi^0_1$ over $\mathbb Z_p$. The difference is compactness of the coordinate ring.

**Corollary 5.** The problems of Theorems 2 and 3 are not arithmetical and not hyperarithmetical; their complements are $\Pi^1_1$-complete (Suslin–Kleene).

## 2. Proof of Proposition 1

$\iota:\mathbb Z\to W(\mathbb Z)$, $c\mapsto c\cdot1$, and $\pi:W(\mathbb Z)\to\mathbb Z$, $a\mapsto a_1$ (first ghost coordinate, which equals the first Witt coordinate) are ring homomorphisms with $\pi\circ\iota=\mathrm{id}$. A solution in $\mathbb Z$ maps under $\iota$ to a solution in $W(\mathbb Z)$, and a solution in $W(\mathbb Z)$ maps under $\pi$ to one in $\mathbb Z$. $\square$

## 3. Upper bound for Theorems 2 and 3

An element of $W(\mathbb Z)$ is a sequence $a\in\mathbb Z^{\mathbb N_{\ge1}}$ satisfying (D), which is a $\Pi^0_1$ condition on $a$. Ring operations, $F_m$ and $V_m$ are computable coordinatewise in ghost coordinates, and each ghost coordinate of a term depends on finitely many coordinates of the unknowns. So "the system holds" is $\Pi^0_1$ in the sequences, and solvability is $\exists$ sequences $\Pi^0_1$, i.e. $\Sigma^1_1$. The same holds for $W_{p^\infty}(\mathbb Z)$. $\square$

## 4. Proof of Theorem 2

Write $F=F_2$, $v=v_2$, $E=V_2(1)$, so $E_n=2$ for even $n$ and $E_n=0$ for odd $n$.

**Step 1: $F$ from $V_2$.** $V_2(Y)_n=2y_{n/2}[2\mid n]$ and $(V_2(1)X)_n=2[2\mid n]x_n$. These agree for all $n$ iff $y_m=x_{2m}$ for all $m$, i.e. $Y=F X$ ($\mathbb Z$ is torsion-free).

**Step 2: a scaling element.** Let $\nu(N)$ be the system
$$F(N)=2N,\qquad (E-2)(N-2)=0 .$$
*Claim.* $\nu$ has exactly one solution in $W(\mathbb Z)$, the element $N$ with ghost $N_n=2^{v(n)+1}$.
At odd $n$, $(E-2)_n=-2$, so $N_n=2$. $F(N)=2N$ says $N_{2n}=2N_n$. So $N_n=2^{v(n)}\cdot2$. This sequence satisfies (D): for odd $\ell\mid n$, $v(n/\ell)=v(n)$; for $\ell=2$, $N_n-N_{n/2}=2^{v(n)}$, divisible by $2^{v(n)}$. $\square$

**Step 3: free integers from differences.** For $Y\in W(\mathbb Z)$ and $k\ge1$ put
$$\delta_k(Y)=\frac{y_{2^k}-y_{2^{k-1}}}{2^k}\in\mathbb Z,$$
an integer by (D) at $n=2^k$, $\ell=2$. At the index $n=2^{k-1}$ we have $N_n=2^k$ and
$$(FY-Y)_n=N_n\,\delta_k(Y),\qquad (F^2Y-FY)_n=2N_n\,\delta_{k+1}(Y).$$

**Step 4: the system.** Let $T=T_e$ range over a uniformly computable family of trees on $\mathbb N$ (Kleene: $\{e:T_e\text{ has an infinite path}\}$ is $\Sigma^1_1$-complete). Fix a coding $\langle\cdot\rangle$ of finite sequences and let $P_T(a,b,c_1,\dots,c_m)\in\mathbb Z[a,b,c]$ be a DPRM polynomial, computable from $e$, with
$$\mathrm{Succ}_T(a,b)\iff\exists c\in\mathbb Z^m\ P_T(a,b,c)=0\qquad(a,b\in\mathbb Z),$$
where $\mathrm{Succ}_T(a,b)$ says $a=\langle\sigma\rangle$, $b=\langle\sigma^\frown j\rangle$ for some $j$, and $\sigma^\frown j\in T$. Let $D\ge\deg P_T$ and
$$Q_T(N,A,B,C_1,\dots,C_m)=(2N)^D\,P_T\!\Big(\frac AN,\frac B{2N},\frac{C_1}N,\dots,\frac{C_m}N\Big).$$
A monomial $a^ib^j\prod c_l^{k_l}$ of degree $s\le D$ becomes $2^{D-j}N^{D-s}A^iB^j\prod C_l^{k_l}$, so $Q_T\in\mathbb Z[N,A,B,C]$.

The system $\Psi_T$, unknowns $N,Y,X_1,\dots,X_m$:
$$\nu(N),\qquad Q_T\big(N,\ FY-Y,\ F^2Y-FY,\ FX_1-X_1,\dots,FX_m-X_m\big)=0 .$$
It is computable from $e$.

**Soundness.** Let $\Psi_T$ have a solution. By Step 2, $N_n=2^{v(n)+1}$. Fix $k\ge1$ and evaluate the second equation at $n=2^{k-1}$. By Step 3 its value is $(2N_n)^DP_T(\delta_k(Y),\delta_{k+1}(Y),\delta_k(X_1),\dots,\delta_k(X_m))$, and $N_n\ne0$. So $P_T$ vanishes at integers, and $\mathrm{Succ}_T(\delta_k(Y),\delta_{k+1}(Y))$ for every $k\ge1$. Hence $\delta_k(Y)=\langle\sigma_k\rangle$ with $\sigma_k\in T$ and $\sigma_{k+1}$ a one-step extension of $\sigma_k$. The union of the $\sigma_k$ is an infinite sequence; each of its initial segments is an initial segment of some $\sigma_k\in T$, hence in $T$. So $T$ has an infinite path. (No root condition is needed.)

**Completeness.** Let $\alpha$ be an infinite path. For $k\ge1$ put $d_k=\langle\alpha\restriction(k-1)\rangle$ and choose $c(k)\in\mathbb Z^m$ with $P_T(d_k,d_{k+1},c(k))=0$. Define integer sequences by $f(0)=0$, $f(k)=f(k-1)+2^kd_k$, and $g_l(0)=0$, $g_l(k)=g_l(k-1)+2^kc_l(k)$. Let $Y$, $X_l$ have ghost coordinates
$$y_n=f(v(n)),\qquad (x_l)_n=g_l(v(n)).$$
They satisfy (D): for odd $\ell\mid n$ the two coordinates are equal; for $\ell=2$ the difference is $2^{v(n)}d_{v(n)}$ resp. $2^{v(n)}c_l(v(n))$. Take $N$ from Step 2. At an arbitrary index $n$, with $v=v(n)$:
$$N_n=2^{v+1},\quad (FY-Y)_n=2^{v+1}d_{v+1},\quad (F^2Y-FY)_n=2^{v+2}d_{v+2},\quad (FX_l-X_l)_n=2^{v+1}c_l(v+1).$$
So the second equation at $n$ equals $(2^{v+2})^DP_T(d_{v+1},d_{v+2},c(v+1))=0$. $\square$

With the upper bound of §3 this proves Theorem 2 in the language $(+,\cdot,F_2,V_2)$; by Step 1, $F_2$ may be replaced by its definition from $V_2$. Further operators only enlarge the language and the upper bound is unchanged.

## 5. Proof of Theorem 3

Identical, with $2$ replaced by $p$ and $n=2^k$ by the index $k$. Explicitly: $E=V(1)$ has ghost $(0,p,p,\dots)$; $\nu(N)$: $F(N)=pN$, $(E-p)(N-p)=0$, unique solution $N_k=p^{k+1}$, which satisfies (D$_p$) since $p^{k+1}-p^k\equiv0\pmod{p^k}$. $\delta_k(Y)=(w_k-w_{k-1})/p^k\in\mathbb Z$ by (D$_p$). $(FY-Y)_{k-1}=N_{k-1}\delta_k$ and $(F^2Y-FY)_{k-1}=pN_{k-1}\delta_{k+1}$. Use $Q_T=(pN)^DP_T(A/N,B/(pN),C/N)$. Completeness: $w_k=f(k)$ with $f(k)=f(k-1)+p^kd_k$. $F$ from $V$: $V(Y)=V(1)X$ iff $p\,y_{k-1}=p\,x_k$ for $k\ge1$ iff $Y=FX$. $\square$

## 6. Proof of Theorem 4

Let $A=\mathbb Z_p$. The set $D_A\subseteq\mathbb Z_p^{\mathbb N_{\ge1}}$ is closed in the product topology (each condition (D) is closed), hence compact; likewise for the $p$-typical version. For a system $\Sigma$ in unknowns $X_1,\dots,X_r$, each ghost coordinate of each term is an integer polynomial in finitely many ghost coordinates of the unknowns (the operators shift indices by bounded factors or multiply by integers). Let $C_K\subseteq D_A^r$ be the set of tuples for which all equations of $\Sigma$ hold at all indices $\le K$. Each $C_K$ is closed and $C_{K+1}\subseteq C_K$. By compactness, $\Sigma$ is solvable iff every $C_K$ is nonempty.

Nonemptiness of $C_K$ is decidable uniformly in $K$: it involves only the coordinates up to some computable bound $K'$, subject to the finitely many congruences (D) among them, each of the form $a_n-a_{n/p}=p^{v_p(n)}t$, and finitely many polynomial equations. Every finite family of coordinates satisfying (D) extends to an element of $D_A$ (set every later coordinate equal to the coordinate at $n/p$, or, in the $p$-typical case, $w_{k+1}=w_k$). So nonemptiness of $C_K$ is an existential sentence over $\mathbb Z_p$ with integer coefficients, decidable by the decidability of the existential theory of $\mathbb Z_p$ (Ax–Kochen, Ershov). Solvability is "for all $K$, a decidable property", i.e. $\Pi^0_1$. $\square$

The proof of Theorem 2 breaks over $\mathbb Z_p$ exactly where integrality enters: $\delta_k(Y)$ is then a $p$-adic integer, and DPRM needs rational integers.

## 7. What is not covered

* $W(\mathbb Z)$ with $F_2$ but without $V_2$ (or with all $F_m$ and no $V$): the construction needs the constant $V_2(1)$. From $F_2$ alone, $E^2=2E\wedge F_2E=2$ defines exactly $\{2,V_2(1)\}$ (the odd coordinates of such $E$ are all equal by (D)). Excluding $E=2$ needs an inequality, and we do not know a positive-existential way to express it.
* Lower bounds for Theorem 4: is $\mathrm{H10}(W_{p^\infty}(\mathbb Z_p);F,V)$ decidable, or $\Pi^0_1$-complete?
* Positive characteristic ($W(\mathbb F_p[t])$, $W(\mathbb F_p)$): the ghost map is not injective and the argument does not apply.

## References

* B. Dwork, Norm residue symbol in local number fields, Abh. Math. Sem. Univ. Hamburg 22 (1958) (Dwork's lemma).
* L. Hesselholt, Lecture notes on Witt vectors (Lemma 1, ghost image).
* M. Hazewinkel, Witt vectors. Part 1, arXiv:0804.3888.
* J. Borger, The basic geometry of Witt vectors, I and II (Witt vectors and $\Lambda$-rings).
* J. Ax, S. Kochen, Diophantine problems over local fields; Yu. Ershov (decidability of $\mathbb Q_p$, $\mathbb Z_p$).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955).
* M. Davis, H. Putnam, J. Robinson (1961); Y. Matiyasevich (1970).
