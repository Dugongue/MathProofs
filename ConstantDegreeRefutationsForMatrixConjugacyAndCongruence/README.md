# Matrix conjugacy, matrix congruence and module isomorphism have constant-degree algebraic refutations in characteristic zero

## Headline

**Theorem A.** Over any field of characteristic 0, if two representations of a finite quiver are not isomorphic, a Nullstellensatz proof of degree at most 4 shows it. This covers matrix conjugacy, simultaneous conjugacy of matrix tuples (a wild problem) and matrix pencils. **Theorem B.** Matrix congruence $XMX^{\mathsf T}=M'$ has Nullstellensatz refutations of degree at most 6.

Together these answer the degree part of Open Question 7.3 of Galesi, Grochow, Pitassi and She, *On the algebraic proof complexity of Tensor Isomorphism* (arXiv 2305.19320), in characteristic 0. That question asks for the polynomial calculus complexity of matrix conjugacy and of matrix congruence. For conjugacy the size part is also answered: polynomially many monomials. Characteristic $p$ is pinned between an upper bound that depends only on $p$-adic valuations (Theorem C) and the onto functional pigeonhole principle (Theorem D).

Since the same paper proves an $\Omega(n)$ degree lower bound for tensor isomorphism, Corollary E follows: tensor isomorphism has no constant-degree reduction to any problem of quiver representation isomorphism in characteristic 0. Wildness alone is therefore not what makes tensor isomorphism hard for algebraic proofs.

Status: informal write-up for review, not independently audited. The main step is a short trace identity combined with Auslander's theorem and Roiter's lemma; characteristic $p$ is left partly open (Theorems C and D).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Trace lemma. Take constant matrices $L,L'$ of ranks $r\ne r'$ and polynomial matrices $G,G',H,H'$ with $L'G-HL$, $GG'-I$ and $H'H-I$ in the ideal. Then $r'-r$ has an explicit Nullstellensatz representation of degree $e+3$. | PROVED |
| A | Quiver representation isomorphism, including conjugacy, simultaneous conjugacy and pencils. In characteristic 0, or in characteristic $p$ when $p$ does not divide the rank difference, every non-isomorphic pair has a Nullstellensatz refutation of degree $\le 4$. For conjugacy the size is $\mathrm{poly}(n)$ and $p>n$ suffices. | PROVED |
| B | Matrix congruence, GGPS system. Over a field of characteristic 0, every non-congruent pair $M,M'$ has a Nullstellensatz refutation of degree $\le 6$. | PROVED |
| C | Characteristic $p$, upper bound. Degree $\le \min\bigl(4p^{v_p(r-r')}+e-1,\ 2\min(r,r')+e+1\bigr)$ for every distinguishing module. | PROVED |
| D | The onto functional pigeonhole principle $\mathrm{ontoFPHP}^m_n$ is $(1,2)$-reducible to three problems for diagonal idempotents of ranks $m$ and $n$: conjugacy, matrix equivalence with inverses, and symmetric congruence. It therefore has degree $O(p^{v_p(m-n)})$ in characteristic $p$, and any lower bound for it transfers to all three. | PROVED (the reduction); matching lower bound OPEN |
| E | Over a field of characteristic 0, no PC many-one reduction of degree $o(n)$ takes the GGPS hard tensor isomorphism instances to quiver representation isomorphism. | PROVED (from A and GGPS Thm 1.1) |

### Conventions

$F$ is a field and $\overline F$ its algebraic closure. A system $\mathcal S$ of polynomials over $F$ is refuted when $1=\sum_i g_if_i$ with $f_i\in\mathcal S$ and $g_i\in F[\text{vars}]$. This is a Nullstellensatz (NS) refutation, and its degree is $\max_i\deg(g_if_i)$. A polynomial calculus (PC) refutation needs at most the same degree.

Write $a\equiv b$ when $a-b=\sum g_if_i$. Its degree is the maximum of $\deg(g_if_i)$ in a chosen representation. For matrices, $\equiv$ is taken entrywise.

The PC reductions are those of GGPS, Definition 2.1 and Lemma 2.2, which come from Buss–Grigoriev–Impagliazzo–Pitassi (BGIP01). $P$ is $(d_1,d_2)$-reducible to $Q$ when two things hold. First, $Q$'s variables can be substituted by polynomials of degree $\le d_1$ in $P$'s variables. Second, the substituted $Q$ can then be derived from $P$ in degree $d_2$. A degree-$d$ refutation of $Q$ then yields a refutation of $P$ of degree $\max(d_2,d_1d)$.

The systems of GGPS Open Question 7.3, solvability over $\overline F$, are:

* conjugacy: $\mathrm{Conj}(M,M')$: $XM-M'X=0,\ XX'-I=0,\ X'X-I=0$;
* congruence: $\mathrm{Cong}(M,M')$: $XMX^{\mathsf T}-M'=0,\ XX'-I=0,\ X'X-I=0$.

Here $X$ and $X'$ are $n\times n$ matrices of variables, and $M,M'\in F^{n\times n}$.

### Item 1. Trace lemma (PROVED)

**Lemma 1.** Let $L,L'\in F^{s\times t}$ be constant matrices of ranks $r$ and $r'$. Let $G,G'$ be $t\times t$ and $H,H'$ be $s\times s$ matrices of polynomials with entries of degree $\le 1$. Let $I$ be an ideal containing the entries of
$$R_0:=L'G-HL,\qquad A:=GG'-I_t,\qquad B':=H'H-I_s .$$
Suppose each entry of $R_0$ is an $F$-linear combination of generators of degree $\le e$, and each entry of $A$ and $B'$ is a combination of generators of degree $\le 2$. Then $r'-r$ has an NS representation of degree $\le e+3$. If $\operatorname{char}F\nmid r-r'$, the generators have an NS refutation of degree $\le e+3$.

*Proof.* Choose generalized inverses $K,K'\in F^{t\times s}$, so that $LKL=L$ and $L'K'L'=L'$. Then $E=LK$ and $E'=L'K'$ are idempotent of ranks $r$ and $r'$, so $\operatorname{tr}E=r\cdot1_F$ and $\operatorname{tr}E'=r'\cdot 1_F$. Also $E'L'=L'$. Put $D_1:=R_0G'-L'A$. This equals $L'-HLG'$ exactly, as one sees by expanding.

Let $\Theta:=\operatorname{tr}(L'GKH')$. We use the polynomial identity $\operatorname{tr}(UV)=\operatorname{tr}(VU)$ for polynomial matrices.

*Θ against r.* Substituting $L'G=R_0+HL$ gives $\Theta=\operatorname{tr}(R_0KH')+\operatorname{tr}(LKH'H)$. Then $H'H=I+B'$ gives
$$\Theta-r=\operatorname{tr}(R_0KH')+\operatorname{tr}(LKB').$$

*Θ against r'.* Since $E'L'=L'$, we have $\Theta=\operatorname{tr}(E'L'GKH')=\operatorname{tr}(L'GKH'L'K')$. Next, $H'L'=H'D_1+H'HLG'=H'D_1+B'LG'+LG'$. Also $L'GKLG'K'=R_0KLG'K'+HLKLG'K'=R_0KLG'K'+(L'-D_1)K'$. Together these give
$$\Theta-r'=\operatorname{tr}(L'GKH'D_1K')+\operatorname{tr}(L'GKB'LG'K')+\operatorname{tr}(R_0KLG'K')-\operatorname{tr}(D_1K').$$

Subtracting the two displays expresses $r'-r$ as a combination of entries of $R_0$, $A$ and $B'$. The degrees are as follows:

* $R_0KH'$ and $R_0KLG'K'$: $e+1$.
* $LKB'$: $2$.
* $D_1$: $\max(e+1,3)$.
* $L'GKH'D_1K'$: $\le e+3$.
* $L'GKB'LG'K'$: $4$.

The maximum is $e+3$, which is $4$ when $e=1$. Dividing by $r'-r\neq0$ in $F$ gives $1$. ∎

(This is an exact identity of polynomials, valid without any relation among $G,G',H,H'$ beyond the definitions of $R_0$, $A$ and $B'$. See the enumeration-only data below.)

### Item A. Quiver representation isomorphism (PROVED)

**Setting.** $Q$ is a finite quiver. Loops and oriented cycles are allowed. A representation $V$ assigns $V_i=F^{n_i}$ to each vertex $i$ and a matrix $V_a\in F^{n_{ha}\times n_{ta}}$ to each arrow $a$. For $V,V'$ with the same dimension vector, the system $\mathrm{Iso}(V,V')$ has variables $X_i,X'_i$ ($n_i\times n_i$) and equations
$$X_iX'_i=I,\quad X'_iX_i=I,\quad X_{ha}V_a-V'_aX_{ta}=0 .$$

**Examples.**

* One loop: this is exactly $\mathrm{Conj}(M,M')$.
* $k$ loops: simultaneous conjugacy of $k$-tuples, which is wild for $k\ge2$.
* Kronecker quiver (two arrows $1\to2$): strict equivalence of pencils.
* $A_2$: matrix equivalence with inverses, the system of GGPS Proposition 3.1.

**Theorem A.** Suppose $V\not\cong V'$ over $\overline F$. Then there are a finite-dimensional representation $Y$ over $F$ and integers $r\ne r'$ such that the following holds. If $\operatorname{char}F\nmid r-r'$ (in particular, whenever $\operatorname{char}F=0$), $\mathrm{Iso}(V,V')$ has an NS refutation of degree $\le4$. Its number of monomials is polynomial in $\sum_i n_i\dim Y_i$, the number of arrows and the number of variables.

For conjugacy one may take $Y=F[x]/(q^k)$ with $q$ irreducible and $k\deg q\le n$, so $r,r'\le n$. The certificate then has $\mathrm{poly}(n)$ monomials, and every characteristic $p>n$ works.

*Proof.*

*Step 1: a distinguishing module.* $V\not\cong V'$ over $F$, since an isomorphism over $F$ is one over $\overline F$. Let $\Lambda$ be the image of the path algebra $FQ$ in $\operatorname{End}_F(V\oplus V')$. It is a finite-dimensional algebra, and $V,V'$ are $\Lambda$-modules with $\operatorname{Hom}_{FQ}=\operatorname{Hom}_\Lambda$. By Auslander's theorem, f.d. modules $M,N$ over a finite-dimensional algebra are isomorphic iff $\dim\operatorname{Hom}(Y,M)=\dim\operatorname{Hom}(Y,N)$ for all f.d. $Y$. (M. Auslander, *Representation theory of finite dimensional algebras*, Contemp. Math. 13 (1982); also K. Bongartz, *A generalization of a theorem of M. Auslander*, Bull. LMS 21 (1989).) So some f.d. $\Lambda$-module $Y$, which is also an $FQ$-representation, has $\dim\operatorname{Hom}(Y,V)\ne\dim\operatorname{Hom}(Y,V')$.

For one loop this is elementary. $V=F^n$ with $M$ is an $F[x]$-module, and $\dim\operatorname{Hom}(F[x]/(q^k),V)=\dim\ker q(M)^k$. By the rational canonical form these numbers, over all irreducible $q$ and all $k$, determine the conjugacy class.

*Step 2: the Hom matrices.* For any representation $W$ of the same dimension vector, define the linear map
$$\Phi_W:\ \bigoplus_i F^{n_i\times y_i}\to\bigoplus_a F^{n_{ha}\times y_{ta}},\qquad (f_i)\mapsto (W_af_{ta}-f_{ha}Y_a)_a,$$
where $y_i=\dim Y_i$. Its kernel is $\operatorname{Hom}(Y,W)$. Let $L=\Phi_V$ and $L'=\Phi_{V'}$ in fixed bases. Domains and codomains agree, so $r:=\operatorname{rk}L\ne r':=\operatorname{rk}L'$.

Let $G$ be the block-diagonal matrix of $f\mapsto(X_if_i)_i$. Its blocks are $X_i\otimes I_{y_i}$, so its entries are variables or $0$. Define $G'$ likewise from the $X'_i$. Let $H$ and $H'$ be the matrices of $h\mapsto(X_{ha}h_a)_a$ and $h\mapsto(X'_{ha}h_a)_a$. Then $GG'-I$ and $H'H-I$ have as entries generators $X_iX_i'-I$ and $X'_iX_i-I$, or $0$. Moreover
$$(L'G-HL)(f)=\bigl((V'_aX_{ta}-X_{ha}V_a)f_{ta}\bigr)_a ,$$
so each entry of $R_0=L'G-HL$ is an $F$-combination of the degree-1 generators. Hence $e=1$, and Lemma 1 gives degree $4$.

*Size.* All matrices have dimensions $O(\sum n_i y_i+\sum_a n_{ha}y_{ta})$, the entries have degree $\le 2$, and the identity in Lemma 1 is a fixed product formula. The monomial count is therefore polynomial in these dimensions. ∎

*Remark.* GGPS Proposition 3.1 is the $A_2$ case with $Y$ simple, in degree 3 for PC and 4 for NS. Theorem A extends it to every quiver, and in particular to the wild ones.

### Item B. Matrix congruence (PROVED)

**Lemma B0 (Roiter's assertion; proved here).** Let $K$ be algebraically closed with $\operatorname{char}K\ne2$, and $A,B\in K^{n\times n}$. If the pairs $(A,A^{\mathsf T})$ and $(B,B^{\mathsf T})$ are strictly equivalent, meaning $PAQ=B$ and $PA^{\mathsf T}Q=B^{\mathsf T}$ for invertible $P,Q$, then $B=R^{\mathsf T}AR$ for an invertible $R$.

(Attributed to Roiter in Dmytryshyn, Futorny, Kågström, Klimenko and Sergeichuk, arXiv 1004.3590, Lemma 4.1(a), which works over $\mathbb C$. We give a short proof valid in this generality.)

*Proof.* Transposing the second equation gives $Q^{\mathsf T}AP^{\mathsf T}=B=PAQ$. Hence $WA=AW^{\mathsf T}$ for $W:=Q^{-\mathsf T}P$, using $P^{\mathsf T}Q^{-1}=W^{\mathsf T}$. By induction $f(W)A=Af(W)^{\mathsf T}$ for every polynomial $f$.

$W$ is invertible, so it has a square root of the form $S=f(W)$. To build it, decompose $K^n$ into the generalized eigenspaces of $W$. On each one, $W=\lambda(I+N)$ with $\lambda\ne0$ and $N$ nilpotent. The truncated binomial series $\sqrt\lambda\sum_j\binom{1/2}{j}N^j$ is a polynomial in $W$ there, and its coefficients only have powers of $2$ in the denominators. The Chinese remainder theorem then glues these local polynomials into one $f$.

Then $B=PAQ=Q^{\mathsf T}WAQ=Q^{\mathsf T}S(SA)Q=Q^{\mathsf T}SAS^{\mathsf T}Q=R^{\mathsf T}AR$ with $R=S^{\mathsf T}Q$, which is invertible. ∎

**Theorem B.** Let $\operatorname{char}F=0$ and suppose $M,M'\in F^{n\times n}$ are not congruent over $\overline F$. Then $\mathrm{Cong}(M,M')$ has an NS refutation of degree $\le6$.

*Proof.*

*The two pencils are not equivalent.* Consider the Kronecker-quiver representations $V=(M,M^{\mathsf T})$ and $V'=(M',M'^{\mathsf T})$, from vertex 1 to vertex 2, with dimension vector $(n,n)$. By Lemma B0 over $\overline F$, $V\not\cong V'$ over $\overline F$.

*An isomorphism from the congruence system.* Use the vertex maps $g_2=X$ with inverse $X'$, and $g_1=X'^{\mathsf T}$ with inverse $X^{\mathsf T}$. The required products, for example $g_1g_1'-I=X'^{\mathsf T}X^{\mathsf T}-I=(XX'-I)^{\mathsf T}$, have generators as entries. The intertwining relations are derived in degree 3:
$$XM-M'X'^{\mathsf T}=-XM(X'X-I)^{\mathsf T}+(XMX^{\mathsf T}-M')X'^{\mathsf T},$$
and the same with $M^{\mathsf T},M'^{\mathsf T}$ by transposing. The entries of $(XMX^{\mathsf T}-M')^{\mathsf T}$ are generators.

*Apply Step 2 of Theorem A.* With $e=3$, Lemma 1 gives degree $e+3=6$. The rank difference is a nonzero integer, which is invertible in characteristic 0. ∎

For symmetric or alternating $M,M'$ over $\overline F$, congruence is decided by rank (alternating: any characteristic; symmetric: characteristic $\ne2$). Here Lemma 1 applies directly with $L=M$, $L'=M'$, $G=X'^{\mathsf T}$ and $H=X$, without Auslander's theorem. The certificate then has $\mathrm{poly}(n)$ monomials.

### Item C. Characteristic p (PROVED)

**Theorem C.** In the setting of Theorem A or B, let $Y$ distinguish $V$ from $V'$ with ranks $r\ne r'$, and let $e$ be the derivation degree of $R_0$ ($e=1$ for quivers, $e=3$ for congruence). Over any field of characteristic $p>0$ there is an NS refutation of degree at most
$$\min\Bigl(4p^{v_p(r-r')}+e-1,\ \ 2\min(r,r')+e+1\Bigr).$$

*Proof.*

*Exterior powers.* Apply $\Lambda^k$, the $k$-th compound matrix of $k\times k$ minors. By Cauchy–Binet, $\Lambda^k(UV)=\Lambda^kU\,\Lambda^kV$ holds identically for polynomial matrices. If $P-Q$ has entries in $I$ of degree $\le e$ and $P,Q$ have entries of degree $\le1$, expand a $k\times k$ minor row by row:
$$\det P-\det Q=\sum_i\det(Q_1,\dots,Q_{i-1},P_i-Q_i,P_{i+1},\dots,P_k).$$
So $\Lambda^kP\equiv\Lambda^kQ$ in degree $\le e+k-1$. Likewise $\Lambda^k(GG')\equiv I$ in degree $\le 2k$.

*The lemma for compound matrices.* Run Lemma 1 with $\tilde L=\Lambda^kL$, $\tilde K=\Lambda^kK$ (again a generalized inverse), $\tilde G=\Lambda^kG$, and so on. Entries now have degree $k$. The same exact identity gives $\binom{r'}{k}-\binom rk\in I$, in degree $\le\max(4k,\,e+4k-1)$. Here $\operatorname{tr}\Lambda^k(E)=\binom rk$, because $\Lambda^k$ of an idempotent of rank $r$ is an idempotent of rank $\binom rk$.

*Choosing k by Lucas.* Take $k=p^j$ with $j=v_p(r-r')$. Then $r$ and $r'$ have different base-$p$ digits at position $j$. By Lucas' theorem $\binom r{p^j}\equiv r_j\not\equiv r'_j\equiv\binom{r'}{p^j}\pmod p$, which gives the first bound.

*The second bound.* Suppose $r'<r$ and set $k=r'+1$. Then $\Lambda^kL'=0$, so $\tilde H\tilde L=-\tilde R_0$. This gives
$$\tilde L=\tilde H'\tilde H\tilde L-\tilde B'\tilde L=-\tilde H'\tilde R_0-\tilde B'\tilde L,$$
in degree $\le\max(2k+e-1,2k)$. A nonzero entry of the constant matrix $\tilde L\neq0$ then yields $1$. ∎

For conjugacy, with $p\nmid$ some rank difference $\operatorname{rk}q(M)^k-\operatorname{rk}q(M')^k$, the degree is 4. The hard case in characteristic $p$ is when every such difference is divisible by $p$. The simplest instance is $J_2^{\oplus a}\oplus0$ against $J_2^{\oplus(a+p)}\oplus0$ with $a\ge1$; another is the idempotents in Theorem D.

### Item D. Reduction from the onto functional pigeonhole principle (PROVED)

$\mathrm{ontoFPHP}^m_n$ has variables $x_{ij}$, with $i\in[m]$ a pigeon and $j\in[n]$ a hole, and axioms:

* $x_{ij}^2-x_{ij}$;
* $\sum_jx_{ij}-1$ and $\sum_ix_{ij}-1$;
* $x_{ij}x_{ij'}$ for $j\ne j'$, and $x_{ij}x_{i'j}$ for $i\ne i'$.

It is unsatisfiable iff $m\ne n$.

**Theorem D.** Let $N=I_m\oplus0_n$ and $N'=0_m\oplus I_n$, of size $D=m+n$. Then $\mathrm{ontoFPHP}^m_n$ is $(1,2)$-reducible to each of the following:

* $\mathrm{Conj}(N,N')$;
* matrix equivalence with inverses $XNY^{\mathsf T}=N'$;
* $\mathrm{Cong}(N,N')$, which involves symmetric matrices.

*Proof.* Let $\mathcal A\in F[x]^{n\times m}$ with $\mathcal A_{ji}=x_{ij}$, and put
$$X=\begin{pmatrix}0&\mathcal A^{\mathsf T}\\ \mathcal A&0\end{pmatrix},\qquad X'=X^{\mathsf T}.$$
Then $XX^{\mathsf T}=X^{\mathsf T}X=\operatorname{diag}(\mathcal A^{\mathsf T}\mathcal A,\ \mathcal A\mathcal A^{\mathsf T})$. Here $(\mathcal A^{\mathsf T}\mathcal A)_{ii'}=\sum_jx_{ij}x_{i'j}$ and $(\mathcal A\mathcal A^{\mathsf T})_{jj'}=\sum_ix_{ij}x_{ij'}$.

* Off-diagonal entries vanish by the hole and functionality axioms.
* Diagonal entries equal $\sum_jx_{ij}^2\equiv\sum_jx_{ij}\equiv1$ and $\sum_ix_{ij}^2\equiv1$, by the Boolean, pigeon and onto axioms, in degree 2.

Next, $XN=N'X=\begin{pmatrix}0&0\\ \mathcal A&0\end{pmatrix}$ identically, and $XNX^{\mathsf T}=\operatorname{diag}(0,\mathcal A\mathcal A^{\mathsf T})\equiv N'$ in degree 2. For equivalence, take $Y=X$. ∎

**Consequences.**

* Combining Theorem C with GGPS Lemma 2.2: $\mathrm{ontoFPHP}^m_n$ has NS degree $\le4p^{v_p(m-n)}$ in characteristic $p$. For example, the degree is $\le4p$ when $m-n=p$. We expect this to be folklore, since a direct count of $k$-sets gives it.
* Conversely, any PC lower bound for $\mathrm{ontoFPHP}^m_n$ with $p\mid m-n$ is a lower bound for conjugacy, equivalence with inverses and symmetric congruence in characteristic $p$. The PC hardness of onto-FPHP in that regime is open as far as we know. Mikša and Nordström (arXiv 1505.01358) record only that Riis showed $m=n+1$ is easy.

### Item E. Tensor isomorphism does not reduce to module isomorphism (PROVED)

**Corollary E.** Let $F$ have characteristic 0. Let $\mathcal T_n$ be the GGPS family of $n\times n\times n$ tensor isomorphism instances requiring PC degree $\Omega(n)$ (GGPS Theorem 1.1, any field). Suppose $\mathcal T_n$ is $(d_1,d_2)$-reducible to unsatisfiable instances of $\mathrm{Iso}(V,V')$ for some quivers, or to $\mathrm{Cong}$. Then $\max(d_2,6d_1)=\Omega(n)$.

*Proof.* GGPS Lemma 2.2 combined with Theorems A and B. ∎

So the Futorny–Grochow–Sergeichuk wildness of matrix-tuple conjugacy, together with its polynomial-time reductions, does not lift to the proof-complexity level: in PC degree, tensor isomorphism lies strictly above every module isomorphism problem. This is relevant to GGPS Open Question 7.5. Of the GI-to-TI routes listed there, any that passes through a module isomorphism problem cannot be a low-degree PC reduction.

## What is new relative to the sources

* 1: The trace identity, with an explicit degree-4 certificate for any "rank comparison under invertible linear substitutions". GGPS Proposition 3.1 is the special case $L,L'$ in normal form.
* A: Constant NS degree for every quiver representation isomorphism problem in characteristic 0. This includes conjugacy (GGPS Open Question 7.3, first half) and wild simultaneous conjugacy.
* B: Constant NS degree for general matrix congruence in characteristic 0 (GGPS Open Question 7.3, second half), via Roiter's lemma, proved here over any algebraically closed field of characteristic $\ne2$.
* C: A characteristic-$p$ upper bound governed by $p^{v_p(r-r')}$.
* D: An exact reduction of onto-FPHP to the GGPS matrix systems. This locates the characteristic-$p$ difficulty.
* E: An unconditional separation, in PC degree, between tensor isomorphism and all module isomorphism problems.

None of these appears in the supplied papers or in our earlier repository results. The closest is "unboxed NS/PC degree $\Theta(\deg\varphi)$ in characteristic 0", which concerns a different system.

## Enumeration-only data

`certcheck.cpp` (C++, `g++ -O2 -std=c++17`, under 1 s) runs two checks over $\mathbb F_{1000003}$:

1. The exact identity of Lemma 1. In 200 trials, $G,G',H,H'$ are random matrices (not inverse to each other), $L,L'$ have random ranks with explicit generalized inverses, and $s,t\le7$. Result: 200/200 OK.
2. The identities of Theorem D for 0/1 perfect matchings: $XX^{\mathsf T}=X^{\mathsf T}X=I$, $XN=N'X$ and $XNX^{\mathsf T}=N'$. Result: 50/50 OK.

These are sanity checks only.

## Open questions

1. (Characteristic $p$ lower bound.) For $p\mid m-n$, does $\mathrm{ontoFPHP}^m_n$, and hence $\mathrm{Conj}(I_m\oplus0_n,\,0_m\oplus I_n)$, require PC degree $\Omega(\min(p^{v_p(m-n)},\min(m,n)))$? If so, Theorems C and D give a sharp threshold.
2. (Size for congruence and general quivers.) Can the distinguishing module $Y$ in Theorems A and B always be chosen with $\dim Y=O(\sum_in_i)$? That would make the certificates polynomial size.
3. (PC+Inv.) Does Lemma 1 extend to systems where $G$ and $G'$ have entries of unbounded degree? For instance, $\Lambda^k$ with $k$ growing, giving degree $O(1)$ in PC+Inv over every characteristic.
4. (Beyond modules.) Which isomorphism problems that are TI-complete under polynomial-time reductions, but not module problems, still have constant-degree refutations? For alternating matrix space isometry this would need a low-degree PC form of the Futorny–Grochow–Sergeichuk reduction from tensor isomorphism. GGPS Lemmas 6.15–6.16 give such forms only for block arrays with $O(1)$ blocks.
