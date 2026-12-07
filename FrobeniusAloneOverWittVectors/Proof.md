# Frobenius alone: Diophantine problems over Witt vectors without Verschiebung

Status: written proof, not independently audited.

## 0. Setting

We use the ghost picture of the companion package DiophantineProblemsOverWittVectors (same repository). Fix a prime $p$.

* $D=D_p\subseteq\mathbb Z^{\mathbb N}$ is the ghost image of the $p$-typical Witt vectors $W_{p^\infty}(\mathbb Z)$: sequences $w=(w_0,w_1,\dots)$ with
$$w_k\equiv w_{k-1}\pmod{p^k}\qquad(k\ge1).\tag{D$_p$}$$
Ring operations are coordinatewise, the integer $c$ is the constant sequence $(c,c,\dots)$, and Frobenius is the left shift, $(Fw)_k=w_{k+1}$.
* The big Witt vectors $W(\mathbb Z)$ are identified with their ghost image in $\mathbb Z^{\mathbb N_{\ge1}}$ (Dwork's congruences: $a_n\equiv a_{n/\ell}\pmod{\ell^{v_\ell(n)}}$ for every prime $\ell\mid n$), with $(F_ma)_n=a_{mn}$.
* $\mathrm{H10}(R;\mathcal L)$ is the set of finite systems of equations between $\mathcal L$-terms with integer coefficients that have a solution in $R$.

The companion package proved that $\mathrm{H10}(W(\mathbb Z);+,\cdot,V_2)$ and $\mathrm{H10}(W_{p^\infty}(\mathbb Z);+,\cdot,V)$ are $\Sigma^1_1$-complete, and left open the language with Frobenius only. Its construction needs the constant $V(1)$, and from $F$ alone one only gets the pair $\{p,V(1)\}$.

## 1. Results

**Theorem 1.** For every prime $p$:

1. $\mathrm{H10}(W_{p^\infty}(\mathbb Z);+,\cdot,0,1,F)$ is $\Sigma^1_1$-complete;
2. $\mathrm{H10}(W(\mathbb Z);+,\cdot,0,1,F_p)$ is the same set of systems as in (1), hence $\Sigma^1_1$-complete;
3. for every set $\Phi$ of operators on $W(\mathbb Z)$ drawn from $\{F_m,V_m:m\ge1\}$ that contains $F_q$ for at least one prime $q$, $\mathrm{H10}(W(\mathbb Z);+,\cdot,0,1,\Phi)$ is $\Sigma^1_1$-complete. In particular this holds for all Frobenius operators together, i.e. for all Adams operations of the $\lambda$-ring $W(\mathbb Z)$.

**Proposition 2 (what Frobenius cannot see).** $F$ is an endomorphism of $(D,+,\cdot,0,1,F)$. Hence every positive-existentially definable subset of $D^j$ is mapped into itself by $F$. In particular:

* no positive-existential formula in $(+,\cdot,F)$ is satisfied by $V(1)$ and not by $p$ (since $F(V(1))=p$);
* no positive-existential formula defines $N^*=(p,p^2,p^3,\dots)$ alone: any definable set containing $N^*$ contains $p^jN^*$ for all $j$;
* every nonempty positive-existentially definable subset of $\ker F=\{(pc,0,0,\dots):c\in\mathbb Z\}$ contains $0$.

So the proof of Theorem 1 cannot proceed by defining $V(1)$ or $N^*$. It works with an unknown multiple $tN^*$, certifies only $t\ne0$, and absorbs the unknown $t$ by working with ratios.

**Proposition 3 (the compact case).** Over $\mathbb Z_p$, let $D_{\mathbb Z_p}$ be the ghost image of $W_{p^\infty}(\mathbb Z_p)$. Every positive-existentially definable subset of $D_{\mathbb Z_p}$ in $(+,\cdot,0,1,F)$ that contains $N^*$ contains $0$. So the ratio method of Theorem 1 always admits the degenerate solution there. The complexity of $\mathrm{H10}(W_{p^\infty}(\mathbb Z_p);F)$ (it is $\Pi^0_1$ by the companion package) remains open; with $F$ and $V$ it is $\Pi^0_1$-complete (companion package ShiftCoupledSequenceRingsExactLevels).

## 2. Lemmas on $D$

**Lemma 2.1 (coherent description).** $w\in\mathbb Z^{\mathbb N}$ lies in $D$ iff there is $\lambda\in\mathbb Z_p$ with $w_k\equiv\lambda\pmod{p^{k+1}}$ for all $k$.

*Proof.* If such $\lambda$ exists, $w_k-w_{k-1}\equiv\lambda-\lambda=0\pmod{p^k}$. Conversely, for $j>k$, $w_j-w_k=\sum_{i=k+1}^j(w_i-w_{i-1})$ is divisible by $p^{k+1}$, so $(w_k)$ is $p$-adically Cauchy; let $\lambda$ be its limit; then $w_k\equiv w_j\equiv\lambda\pmod{p^{k+1}}$ for $j$ large. $\square$

**Lemma 2.2 (eigenvectors).** $N\in D$ satisfies $FN=pN$ iff $N=tN^*$ for some $t\in\mathbb Z$, where $N^*_k=p^{k+1}$.

*Proof.* $FN=pN$ means $N_k=p^kN_0$. Condition (D$_p$) at $k=1$ reads $N_0(p-1)\equiv0\pmod p$, so $p\mid N_0$; write $N_0=tp$. Conversely $tN^*\in D$ because $tp^{k+1}-tp^k=tp^k(p-1)$. $\square$

**Lemma 2.3 (scaled sequences lie in $D$).** For every $x\in\mathbb Z^{\mathbb N}$, the sequence $N^*x=(p^{k+1}x_k)_k$ lies in $D$.

*Proof.* $p^{k+1}x_k-p^kx_{k-1}$ is divisible by $p^k$. $\square$

**Lemma 2.4 (nonvanishing certificate).** Let $\mathrm{NZ}(N)$ be the formula $\exists U,V\ \ N\cdot U=(2V-1)(3V-1)$.

1. If $N\in D$ and $D\models\mathrm{NZ}(N)$, then $N_k\ne0$ for every $k$.
2. $D\models\mathrm{NZ}(N^*)$.

*Proof.* (1) Coordinatewise $N_ku_k=(2v_k-1)(3v_k-1)$, and the right side is a nonzero integer for every integer $v_k$.

(2) We must find $U,V\in D$ with $p^{k+1}u_k=(2v_k-1)(3v_k-1)$ for all $k$. We use Lemma 2.1 to check membership in $D$.

*$p$ odd.* Put $v_k=(1+p^{k+1})/2$ (an integer, since $p$ is odd) and $u_k=(1+3p^{k+1})/2$. Then $2v_k-1=p^{k+1}$ and $3v_k-1=u_k$, so the equation holds. Both $v_k$ and $u_k$ are $\equiv 1/2\pmod{p^{k+1}}$, so $U,V\in D$.

*$p=2$.* By the Chinese remainder theorem choose integers $s_k$ with $s_k\equiv1\pmod{2^{k+1}}$ and $s_k\equiv(-1)^k\pmod 3$. Then $1+2^{k+1}s_k\equiv1+(-1)^{k+1}(-1)^k=0\pmod3$, so $v_k=(1+2^{k+1}s_k)/3$ is an integer, and $3v_k-1=2^{k+1}s_k$. Also $2v_k-1=(2^{k+2}s_k-1)/3$ is an integer. Put $u_k=s_k(2v_k-1)$. Then $2^{k+1}u_k=(2v_k-1)(3v_k-1)$. Moreover $3v_k\equiv1$ and $3u_k=s_k(2^{k+2}s_k-1)\equiv-1\pmod{2^{k+1}}$, so $v_k\equiv1/3$ and $u_k\equiv-1/3\pmod{2^{k+1}}$, and $U,V\in D$. $\square$

## 3. The ratio transfer

Let $\mathcal S$ be a finite system of equations in unknown sequences $x^{(1)},\dots,x^{(r)}$, written in *flat form*: each equation is one of
$$x=y+z,\qquad x=y\cdot z,\qquad x=\sigma y,\qquad x=c\ (c\in\mathbb Z),$$
where $\sigma$ is the left shift. Every system over $(+,\cdot,\sigma,\text{integer constants})$ is equivalent to a flat one with extra unknowns, computably.

Define the system $\mathcal S^D$ over $(D;+,\cdot,F)$ with unknowns $N,X^{(1)},\dots,X^{(r)}$ and the auxiliary unknowns of $\mathrm{NZ}$:
$$FN=pN,\qquad \mathrm{NZ}(N),$$
and for each flat equation of $\mathcal S$ the corresponding equation
$$X=Y+Z,\qquad N\cdot X=Y\cdot Z,\qquad pX=F(Y),\qquad X=c\cdot N .$$

**Lemma 3.1.**
1. (soundness) If $\mathcal S^D$ has a solution in $D$, then $\mathcal S$ has a solution in $\mathbb Q^{\mathbb N}$.
2. (completeness) If $\mathcal S$ has a solution in $\mathbb Z^{\mathbb N}$, then $\mathcal S^D$ has a solution in $D$.

*Proof.* (1) By Lemma 2.2 and Lemma 2.4(1), $N=tN^*$ with every $N_k\ne0$, so $t\ne0$. Put $\hat x_k=X_k/N_k\in\mathbb Q$ for each unknown. Then: $X=Y+Z$ gives $\hat x=\hat y+\hat z$. $NX=YZ$ gives $N_kX_k=Y_kZ_k$, i.e. $\hat x_k=\hat y_k\hat z_k$. $pX=FY$ gives $pX_k=Y_{k+1}$; since $N_{k+1}=pN_k$, this is $\hat x_k=Y_{k+1}/N_{k+1}=\hat y_{k+1}$. $X=cN$ gives $\hat x=c$. So the $\hat x$ solve $\mathcal S$ in $\mathbb Q^{\mathbb N}$.

(2) Let $x$ solve $\mathcal S$ in $\mathbb Z^{\mathbb N}$. Put $N=N^*$, with the certificate of Lemma 2.4(2), and $X=N^*x$ for each unknown; these lie in $D$ by Lemma 2.3. The four kinds of equations hold coordinatewise by the computation in (1), read backwards with $t=1$. $\square$

So the existential theory of $(D,F)$ can simulate a system over sequences, with the guarantee that integer solutions transfer in and every solution transfers out as a rational solution. What remains is a system for which rational solutions are as good as integer ones.

## 4. An Archimedean countdown system

**Proposition 4.1.** There is a computable map $e\mapsto\mathcal S_e$ to finite systems over $(+,\cdot,\sigma,0,1)$ such that:

1. if $\mathcal S_e$ has a solution in $\mathbb R^{\mathbb N}$, then the tree $T_e$ has an infinite path;
2. if $T_e$ has an infinite path, then $\mathcal S_e$ has a solution in $\mathbb Z^{\mathbb N}$.

Here $(T_e)$ is a uniformly computable family of trees on $\mathbb N$ such that $\{e:T_e\text{ has an infinite path}\}$ is $\Sigma^1_1$-complete (Kleene).

The idea of forcing integrality over $\mathbb R$ by a countdown through sums of four squares is due to Pogudin, Scanlon and Wibmer (their Lemma 4.4, which forces infinitely many zeros), who used it to show that solvability of difference equations in real sequences is undecidable. Here we use a countdown with an explicit phase structure, to reach the exact level $\Sigma^1_1$.

*Construction.* By DPRM there is $P_e\in\mathbb Z[a,b,c_1,\dots,c_q]$, computable from $e$, with
$$\mathrm{Succ}_{T_e}(a,b)\iff\exists\bar c\in\mathbb N^q\ P_e(a,b,\bar c)=0\qquad(a,b\in\mathbb N),$$
where $\mathrm{Succ}_T(a,b)$ says $a=\langle\sigma\rangle$, $b=\langle\sigma^\frown j\rangle$ and $\sigma^\frown j\in T$. Write $\mathrm{pos}(x)$ for "$x=y_1^2+y_2^2+y_3^2+y_4^2$" with fresh unknown sequences $y_i$.

Unknown sequences: a mode $m$; values $A,B,C_1,\dots,C_q$; registers $R_0,\dots,R_{q+1}$ (one for each of $A,B,C_1,\dots,C_q$); decrement bits $E_0,\dots,E_{q+1}$. Below, $Q^\sigma$ denotes $\sigma Q$, i.e. $Q$ at the next index. The system $\mathcal S_e$:

* (bits) $m(m-1)=0$, $E_i(E_i-1)=0$;
* (nonnegative registers) $\mathrm{pos}(R_i)$;
* (load and check at a boundary) $(1-m)(R-(A,B,\bar C))=0$ componentwise, and $(1-m)P_e(A,B,\bar C)=0$;
* (forced decrement) $(1-E_i)R_i=0$;
* (countdown step) $m^\sigma(R_i^\sigma-R_i+E_i)=0$;
* (hold) $m^\sigma(A^\sigma-A)=0$, $m^\sigma(B^\sigma-B)=0$, $m^\sigma(C_j^\sigma-C_j)=0$;
* (empty before a boundary, and transfer) $(1-m^\sigma)R_i=0$ and $(1-m^\sigma)(A^\sigma-B)=0$;
* (progress) $m^\sigma\big(\sum_iR_i-1\big)=m^\sigma\cdot s$ with $\mathrm{pos}(s)$.

Read at index $k$: index $k$ is a *boundary* if $m_k=0$ and a *countdown index* if $m_k=1$.

*Soundness.* Take a real solution.

(a) Boundaries occur infinitely often. Otherwise $m_k=1$ for all $k>k_0$. For $k\ge k_0$: progress gives $\sum_iR_{i,k}\ge1$; registers are $\ge0$, so some $R_{i,k}>0$, forced decrement gives $E_{i,k}=1$, and the countdown step gives $R_{i,k+1}=R_{i,k}-E_{i,k}$. So $\sum_iR_{i,k+1}\le\sum_iR_{i,k}-1$ for all $k\ge k_0$, which contradicts $\sum_iR_i\ge0$ after more than $\sum_iR_{i,k_0}$ steps. (This is where the Archimedean property is used.)

(b) Values at boundaries are natural numbers. Let $k<k'$ be consecutive boundaries. At $k$ the registers hold $R_k=(A_k,B_k,\bar C_k)$. For $k\le j<k'-1$ the next index is a countdown index, so $R_{i,j+1}=R_{i,j}-E_{i,j}$ with $E_{i,j}=1$ whenever $R_{i,j}\ne0$, and $E_{i,j}=0$ when $R_{i,j}=0$ (otherwise $R_{i,j+1}=-1<0$). At $j=k'-1$ the next index is a boundary, so $R_{k'-1}=0$. Hence each register goes down by exactly $1$ per step while it is nonzero and must reach exactly $0$. A real number that reaches $0$ by unit steps from above is a natural number (a non-integer would pass from $(0,1)$ to a negative value). So $A_k,B_k,C_{j,k}\in\mathbb N$. If $k'=k+1$, then $R_k=0$ directly.

(c) Linking. Hold keeps $A,B,\bar C$ constant from $k$ to $k'-1$; transfer gives $A_{k'}=B_{k'-1}=B_k$. At each boundary $P_e(A_k,B_k,\bar C_k)=0$ with natural arguments, so $\mathrm{Succ}_{T_e}(A_k,B_k)$. Listing the boundaries $k_0<k_1<\cdots$ and putting $d_j=A_{k_j}$, we get $\mathrm{Succ}_{T_e}(d_j,d_{j+1})$ for all $j$. By the standard lemma (no root condition is needed: the union of the coded nodes is an infinite path, since trees are closed under initial segments), $T_e$ has an infinite path.

*Completeness.* Let $\alpha$ be a path. Put $d_j=\langle\alpha\restriction j\rangle$ and choose $\bar c(j)\in\mathbb N^q$ with $P_e(d_j,d_{j+1},\bar c(j))=0$. Let $M_j=\max(d_j,d_{j+1},\bar c(j))$, $k_0=0$, $k_{j+1}=k_j+M_j+1$. On $[k_j,k_{j+1})$ put $m=0$ at $k_j$ and $m=1$ elsewhere; $(A,B,\bar C)=(d_j,d_{j+1},\bar c(j))$; $R_{i,k_j+l}=\max(R_{i,k_j}-l,0)$ for $0\le l\le M_j$; $E_{i}=1$ where $R_i>0$ and $0$ elsewhere. Each constraint is checked directly. Progress: at an index $k_j+l$ with $l<M_j$, the largest register equals $M_j-l\ge1$. Empty before a boundary: at $k_j+M_j$ all registers are $0$. The four-square witnesses exist by Lagrange's theorem. All values are integers. $\square$

## 5. Proof of Theorem 1

*(1) Lower bound.* Given $e$, flatten $\mathcal S_e$ (Proposition 4.1) and form $\mathcal S_e^D$ (§3). If $T_e$ has a path, $\mathcal S_e$ has an integer solution, so $\mathcal S_e^D$ is solvable in $D$ (Lemma 3.1(2)). If $\mathcal S_e^D$ is solvable in $D$, then $\mathcal S_e$ has a rational, hence real, solution (Lemma 3.1(1)), so $T_e$ has a path (Proposition 4.1(1)). The map $e\mapsto\mathcal S_e^D$ is computable, so $\mathrm{H10}(D;F)$ is $\Sigma^1_1$-hard.

*Upper bound.* As in the companion package: an element of $D$ is an integer sequence satisfying the $\Pi^0_1$ condition (D$_p$), and each ghost coordinate of a term depends on finitely many coordinates of the unknowns. Solvability is $\exists$ sequences $\Pi^0_1$, i.e. $\Sigma^1_1$.

*(2) Same set of systems.* Define $r:W(\mathbb Z)\to D$ by $r(a)_k=a_{p^k}$ and $s:D\to W(\mathbb Z)$ by $s(w)_n=w_{v_p(n)}$. Both are ring homomorphisms (coordinate selections) and both respect the constants.

* $r(a)\in D$: Dwork's congruence at $n=p^k$, $\ell=p$.
* $s(w)\in W(\mathbb Z)$: for a prime $\ell\ne p$ with $\ell\mid n$, $v_p(n/\ell)=v_p(n)$, so the two coordinates agree. For $\ell=p$, $s(w)_n-s(w)_{n/p}=w_{v}-w_{v-1}$ with $v=v_p(n)$, divisible by $p^v$.
* Both commute with Frobenius: $r(F_pa)_k=a_{p^{k+1}}=(Fr(a))_k$, and $s(Fw)_n=w_{v_p(n)+1}=s(w)_{pn}=(F_ps(w))_n$.

So a solution in one structure maps to a solution in the other, and the two $\mathrm{H10}$ sets coincide.

*(3) Larger languages.* If $\Phi\ni F_q$ with $q$ prime, the systems of (2) for the prime $q$ are systems in the language with $\Phi$, so the lower bound holds. The upper bound of the companion package holds for any finite set of $F_m,V_m$. On $W(A)$ the Frobenius operators $F_n$ are the Adams operations of the $\lambda$-ring structure (Hazewinkel, *Witt vectors, part 1*, §16). $\square$

## 6. Proofs of Propositions 2 and 3

*Proposition 2.* $F$ is a ring endomorphism of $D$ commuting with itself. If $\exists\bar y\,\varphi(\bar x,\bar y)$ holds at $(\bar a,\bar b)$, then it holds at $(F\bar a,F\bar b)$. Now $F(V(1))=F((0,p,p,\dots))=p$, $F(N^*)=pN^*$, and $F$ maps $\ker F$ to $0$. For the description of $\ker F$: $Fw=0$ means $w_k=0$ for $k\ge1$, and (D$_p$) at $k=1$ forces $p\mid w_0$. $\square$

*Proposition 3.* Let $\exists\bar y\,\varphi(x,\bar y)$ be positive existential, and let $S\subseteq D_{\mathbb Z_p}$ be the set it defines. $D_{\mathbb Z_p}$ is a closed subset of $\mathbb Z_p^{\mathbb N}$, hence compact, and the solution set of $\varphi$ is closed in $D_{\mathbb Z_p}^{1+|\bar y|}$ (each coordinate equation is a polynomial in finitely many coordinates). Its projection $S$ is therefore compact. $S$ is closed under $F$, as in Proposition 2. If $N^*\in S$, then $F^jN^*=p^jN^*\in S$ for all $j$. Since $p^jN^*\to0$ in the product topology and $S$ is closed, $0\in S$. $\square$

So over $\mathbb Z_p$ no positive-existential condition can separate $N^*$ from $0$. This differs from Lemma 2.4 because "nonzero" is not a closed condition. Over $\mathbb Z$ there is no compactness, and the nonvanishing certificate exists.

## 7. What is not covered

* $W(\mathbb Z)$ with a single $F_m$, $m$ composite (no prime Frobenius available). The restriction map to the indices $m^k$ does not land in a Witt-type ring with congruences $p^{ek}$, so §5(2) does not apply directly.
* $W_{p^\infty}(\mathbb Z_p)$ and $W(\mathbb Z_p)$ with Frobenius only: $\Pi^0_1$ upper bound; lower bound open; the obstruction is Proposition 3.
* Positive characteristic ($W(\mathbb F_p[t])$): the ghost map is not injective and nothing here applies.

## References

* M. Hazewinkel, Witt vectors. Part 1, arXiv:0804.3888 (ghost map, Dwork's lemma, Frobenius = Adams operations).
* L. Hesselholt, Lecture notes on Witt vectors.
* B. Dwork, Norm residue symbol in local number fields, Abh. Math. Sem. Univ. Hamburg 22 (1958).
* G. Pogudin, T. Scanlon, M. Wibmer, Solving difference equations in sequences: universality and undecidability, Forum Math. Sigma 8 (2020), e33, arXiv:1909.03239 (Lemma 4.4: the four-squares countdown over subfields of $\mathbb R$).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955).
* M. Davis, H. Putnam, J. Robinson (1961); Y. Matiyasevich (1970).
* Companion packages DiophantineProblemsOverWittVectors, ShiftCoupledSequenceRingsExactLevels (same repository).
