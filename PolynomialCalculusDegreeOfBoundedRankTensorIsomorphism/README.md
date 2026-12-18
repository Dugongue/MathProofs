# Algebraic proof complexity of tensor isomorphism: the degree of bounded-rank and bounded-border-rank isomorphism is polynomial, linear to quadratic

## Headline

**Theorem 1.** Over a finite field $\mathbb F_q$ with the field equations, let $D_q(r)$ be the largest polynomial calculus (PC) degree needed to refute isomorphism of two non-isomorphic tensors of rank at most $r$. Then
$$c\,r\ \le\ D_q(r)\ \le\ 6(q-1)r^2+12$$
for an absolute constant $c>0$, provided $q\le c'r$. Both bounds hold, unchanged, when "rank $\le r$" is replaced by "border rank $\le r$". The upper bound needs only that every flattening has rank at most $r$, and it is a Nullstellensatz (NS) bound. Over any field and without field equations, the lower bound $c\,r$ still holds. The NS degree is at most $3^{6r^2}+12$ for every pair that is non-isomorphic over the algebraic closure.

This answers two of the open questions of Galesi, Grochow, Pitassi and She, *On the algebraic proof complexity of Tensor Isomorphism* (arXiv 2305.19320, hereafter GGPS), up to a quadratic gap:

* **Open Question 7.1**, "the correct value of the PC degree of rank-$r$ TI". GGPS had the lower bound $\Omega(R^{1/8})$ in the rank $R$ (their $\Omega(r^{1/4})$ for $r\times r\times r$ tensors of rank up to $r^2$) against $O(qR^2)$ above. The answer is polynomial and between linear and quadratic in the rank.
* **Open Question 7.4**, "the PC degree of isomorphism of tensors of bounded border rank, and can it be decided in polynomial time". The degree is bounded by the same function of the border rank, and the problem is in polynomial time over finite fields (field size in unary) and over the algebraic closure of $\mathbb Q$.

**Proposition 3.** On the open question from the repository note AlternatingSpaceIsometryNeedsLinearProofDegree about onto-FPHP in characteristic $p$, the PC degree is strictly below the NS degree. For odd $p$, $p\mid m-n$ and $2\le n\le p-1<m$, PC refutes $\mathrm{ontoFPHP}^m_n$ in degree $\le n$, while NS needs exactly $n+1$. Enumeration suggests that the PC degree is $\lceil n/2\rceil+1$.

Status: informal write-up for review, not independently audited. The lower bound is a rank computation on the hard instances of Galesi–Grochow–Pitassi–She; the upper bound generalises their Theorem 4.1 from rank to flattening rank. Still open: NS degree $\Omega(\min(p^a,s))$ for $a\ge2$, PC degree $\Omega(\min(p,s))$, and a conditional IPS lower bound.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Rank-$r$ TI over $\mathbb F_q$ with field equations: $c\,r\le D_q(r)\le 6(q-1)r^2+12$ (for $q\le c'r$). Without field equations, over any field: PC degree $\ge c\,r$, and NS degree $\le 3^{6r^2}+12$ for pairs non-isomorphic over $\overline F$. (GGPS OQ 7.1) | PROVED |
| 2 | Same bounds with "rank $\le r$" replaced by "border rank $\le r$" or by "all three flattening ranks $\le r$". For fixed $b$, isomorphism of tensors of border rank $\le b$ is decidable in polynomial time over $\mathbb F_q$ (time $q^{O(b^2)}\mathrm{poly}$) and over $\overline{\mathbb Q}$ for rational input. (GGPS OQ 7.4) | PROVED |
| 3 | $\mathrm{ontoFPHP}^{m}_n$, $\operatorname{char}F=p$ odd, $p\mid m-n$, $2\le n\le p-1$: PC degree $\le n<n+1=$ NS degree. In general $\mathrm{PC}(m,n)\le k+\mathrm{PC}(m-k,n-k)$ whenever $\binom mk\ne0$ or $\binom nk\ne0$ in $F$, and $\mathrm{PC}(m',2)=2$ for all $m'\ge3$ over every field. | PROVED |
| 4 | Is the PC degree of $\mathrm{ontoFPHP}^m_n$ with $p\mid m-n$ equal to $\Omega(\min(p,s))$? Is the NS degree $\Omega(\min(p^a,s))$ for $a=v_p(m-n)\ge2$? | OPEN (data below) |
| 5 | IPS lower bound for a TI-complete problem conditional on VP $\ne$ VNP | OPEN (obstacle stated) |

GGPS has no Open Question 7.6. Section 7 of arXiv 2305.19320 lists 7.1–7.5 only. Open Question 7.3 was treated in the repository note ConstantDegreeRefutationsForMatrixConjugacyAndCongruence, and 7.5 partly in AlternatingSpaceIsometryNeedsLinearProofDegree.

### Conventions

$F$ is a field. For $T,T'\in F^{n_1}\otimes F^{n_2}\otimes F^{n_3}$, the system $\mathrm{TI}(T,T')$ is that of GGPS. Its variable matrices are $X,X'$ ($n_1\times n_1$), $Y,Y'$ ($n_2\times n_2$) and $Z,Z'$ ($n_3\times n_3$), and its polynomials are:

* the entries $E_{ijk}=\sum_{a,b,c}X_{ia}Y_{jb}Z_{kc}T_{abc}-T'_{ijk}$ of $(X\otimes Y\otimes Z)T-T'$;
* the entries of $XX'-I$, $X'X-I$, $YY'-I$, $Y'Y-I$, $ZZ'-I$ and $Z'Z-I$.

Over $\mathbb F_q$, "with field equations" means adding $w^q-w$ for every variable $w$.

NS degree, PC degree and $(d_1,d_2)$-reductions are as in GGPS Section 2. GGPS Lemma 2.2 (from Buss–Grigoriev–Impagliazzo–Pitassi) says: if $P$ is $(d_1,d_2)$-reducible to $Q$ and $Q$ has a degree-$d$ PC refutation, then $P$ has one of degree $\max(d_2,d_1d)$. PC degree is at most NS degree.

$\operatorname{fr}_i(T)$ is the rank of the mode-$i$ flattening $F^{n_i}\leftarrow(F^{n_j}\otimes F^{n_k})^*$. Write $\operatorname{fr}(T)=\max_i\operatorname{fr}_i(T)$.

### Item 1 and Item 2. Bounded rank and bounded border rank (PROVED)

**Lemma 1.1 (flattening rank, rank, border rank).** $\operatorname{fr}(T)\le\underline{\mathrm R}(T)\le\mathrm R(T)$, where $\underline{\mathrm R}$ is border rank over $\overline F$.

*Proof.* A rank-one tensor has flattenings of rank $\le1$, and flattening rank is subadditive, so $\operatorname{fr}\le\mathrm R$. The set $\{\operatorname{fr}_i\le b\}$ is Zariski closed (vanishing of $(b+1)$-minors) and contains all tensors of rank $\le b$, hence their closure. Flattening rank does not change under field extension. ∎

**Lemma 1.2 (change of basis).** Let $P_i,P'_i$ be invertible constant matrices. Put $\tilde T=(P_1\otimes P_2\otimes P_3)T$ and $\tilde T'=(P'_1\otimes P'_2\otimes P'_3)T'$. The substitution $X=P_1'^{-1}\tilde XP_1$, $X'=P_1^{-1}\tilde X'P'_1$ (and likewise for $Y,Z$) is an invertible linear change of variables. It carries the ideal of $\mathrm{TI}(T,T')$ onto that of $\mathrm{TI}(\tilde T,\tilde T')$, so the two systems have the same NS and PC degrees.

Over $\mathbb F_q$ the field equations are preserved too. If $\tilde w=\sum_kc_kw_k$ with $c_k\in\mathbb F_q$, then $\tilde w^q-\tilde w=\sum_kc_k(w_k^q-w_k)$, because the Frobenius map is additive on $\mathbb F_q[w]$ and fixes $c_k$.

*Proof.* We have $(\tilde X\otimes\tilde Y\otimes\tilde Z)\tilde T-\tilde T'=(P'_1\otimes P'_2\otimes P'_3)\big[(X\otimes Y\otimes Z)T-T'\big]$. Also $\tilde X\tilde X'-I=P'_1(XX'-I)P_1'^{-1}$, and similarly for the rest. Each new generator is a constant linear combination of old ones of the same degree, and conversely. ∎

**Lemma 1.3 (brute force over $\mathbb F_q$).** Let $S\subset\mathbb F_q[w_1,\dots,w_N]$ consist of polynomials of degree $\le e$ with no common zero in $\mathbb F_q^N$. Then $S\cup\{w_i^q-w_i\}$ has an NS refutation of degree $\le(q-1)N+e$.

*Proof.* A polynomial $g$ that vanishes on $\mathbb F_q^N$ is in the ideal of the field equations with an NS representation of degree $\le\deg g$. Indeed, each rewriting $w^k\to w^{k-q+1}$ uses $w^{k-q}(w^q-w)$, of degree $\le\deg g$. The fully reduced polynomial has every exponent $<q$ and vanishes on $\mathbb F_q^N$, so it is $0$.

For $a\in\mathbb F_q^N$ put $\delta_a=\prod_i\big(1-(w_i-a_i)^{q-1}\big)$, of degree $(q-1)N$, so that $\delta_a(b)=[a=b]$ on $\mathbb F_q^N$. Choose $f_a\in S$ with $c_a:=f_a(a)\ne0$. Then
$$1=\sum_ac_a^{-1}\delta_af_a\;-\;\sum_ac_a^{-1}(\delta_af_a-c_a\delta_a)\;+\;\Big(\sum_a\delta_a-1\Big).$$
The last two groups vanish on $\mathbb F_q^N$ and have degree $\le(q-1)N+e$. ∎

Over an arbitrary field we use instead Kollár's effective Nullstellensatz (J. Kollár, *Sharp effective Nullstellensatz*, J. AMS 1988, Theorem 1.5). If $f_1,\dots,f_s\in F[w_1,\dots,w_N]$ of degree $\le e$, with $e\ge3$, have no common zero in $\overline F^N$, then $1=\sum g_if_i$ with $\deg(g_if_i)\le e^N$.

**Theorem 1.4 (upper bound).** Let $T,T'$ satisfy $\operatorname{fr}(T),\operatorname{fr}(T')\le b$.

* (a) Over $\mathbb F_q$ with field equations, if $T\not\cong T'$ over $\mathbb F_q$, then $\mathrm{TI}(T,T')$ has an NS refutation of degree $\le6(q-1)b^2+12$.
* (b) Over any field, if $T\not\cong T'$ over $\overline F$, it has one of degree $\le3^{6b^2}+12$.

*Proof.* Put $d_i=\operatorname{fr}_i(T)$ and $d'_i=\operatorname{fr}_i(T')$. By Lemma 1.2 we may assume the following:

* $T$ is supported in the box $[d_1]\times[d_2]\times[d_3]$ and concise there. That is, its slices $T_a=(T_{abc})_{b\le d_2,c\le d_3}$ for $a\le d_1$ are linearly independent, and similarly in modes 2 and 3.
* $T'$ is supported and concise in $[d'_1]\times[d'_2]\times[d'_3]$.

"$\equiv$" means NS-derivable with every term of the stated degree.

*Step 1 (vanishing blocks, degree 5 and 8).* Fix $k>d'_1$. Then $T'_{k\cdot\cdot}=0$, so the $n_2\times n_3$ matrix $M^{(k)}=\sum_{a\le d_1}X_{ka}\,Y_{\cdot,[d_2]}T_aZ_{\cdot,[d_3]}^{\mathsf T}$ has every entry an axiom $E_{k\cdot\cdot}$. Compute $Y'M^{(k)}Z'^{\mathsf T}$ and write $Y'Y=I+(Y'Y-I)$ and $Z'Z=I+(Z'Z-I)$. This gives
$$\Big[\sum_{a\le d_1}X_{ka}T_a\Big]\oplus0\;=\;Y'M^{(k)}Z'^{\mathsf T}-(\text{terms with a factor }(Y'Y-I)\text{ or }(Z'Z-I)),$$
and every term has degree $\le5$. The $T_a$ are linearly independent, so there are constants $\lambda^{(a_0)}_{bc}$ with $\sum_{b,c}\lambda^{(a_0)}_{bc}(T_a)_{bc}=[a=a_0]$. Hence
$$X_{ka}\equiv0\qquad(k>d'_1,\ a\le d_1)\quad\text{in degree }5.$$
Next, $(X'\otimes Y'\otimes Z')T'-T$ equals
$$-(X'\otimes Y'\otimes Z')\big[(X\otimes Y\otimes Z)T-T'\big]+\big[(X'X-I)\otimes Y'Y\otimes Z'Z+I\otimes(Y'Y-I)\otimes Z'Z+I\otimes I\otimes(Z'Z-I)\big]T,$$
so it is $\equiv0$ in degree 6. Repeating the argument with the roles of $(T,X,Y,Z)$ and $(T',X',Y',Z')$ exchanged, multiplying by $Y$ and $Z$ instead, gives
$$X'_{ka}\equiv0\qquad(k>d_1,\ a\le d'_1)\quad\text{in degree }8.$$
The same holds in modes 2 and 3.

*Step 2a (unequal flattening ranks, degree $\le9$ plus a small refutation).* Suppose $d_1<d'_1$. For $i,j\le d'_1$, the $(i,j)$ entry of $XX'-I$ is $\sum_kX_{ik}X'_{kj}-\delta_{ij}$. For $k>d_1$ we have $X'_{kj}\equiv0$, since $j\le d'_1$. Multiplying by $X_{ik}$ removes those terms, so
$$\sum_{k\le d_1}X_{ik}X'_{kj}-\delta_{ij}\equiv0\qquad(i,j\le d'_1)\quad\text{in degree }9.$$
This is the system $AB=I_{d'_1}$ with $A$ of size $d'_1\times d_1$ and $B$ of size $d_1\times d'_1$, in $\le2b^2$ variables. It has no solution over any field, by rank. The case $d_1>d'_1$ uses $X'X-I$ symmetrically, and modes 2 and 3 are the same.

*Step 2b (equal flattening ranks).* Suppose $d_i=d'_i$ for all $i$. The small system $\Sigma$ has variables the blocks $X_{[d_1][d_1]}$, $X'_{[d_1][d_1]}$, $Y_{[d_2][d_2]}$, $Y'_{[d_2][d_2]}$, $Z_{[d_3][d_3]}$ and $Z'_{[d_3][d_3]}$, so at most $6b^2$ variables. Its polynomials are:

* $E_{ijk}$ for $i,j,k$ in the box. These are original axioms, and they involve only the block variables because $T$ lives in the box.
* $\sum_{k\le d_1}X_{ik}X'_{kj}-\delta_{ij}$ and $\sum_{k\le d_1}X'_{ik}X_{kj}-\delta_{ij}$ for $i,j\le d_1$. As in Step 2a, these are $\equiv0$ in degree $\le9$, using $X'_{kj}\equiv0$ and $X_{kj}\equiv0$ for $k>d_1\ge j$.
* The same for $Y$ and $Z$.

If $\Sigma$ had a zero over a field $K\supseteq F$, the blocks would be invertible with $(X_{11}\otimes Y_{11}\otimes Z_{11})T_{\rm box}=T'_{\rm box}$. Then $X_{11}\oplus I$, $Y_{11}\oplus I$ and $Z_{11}\oplus I$ would be an isomorphism $T\cong T'$ over $K$. So $\Sigma$ has no zero over $\mathbb F_q$ in case (a), and none over $\overline F$ in case (b).

*Step 3 (assembling).* Refute the small system ($AB=I$ or $\Sigma$, degree $\le3$, at most $6b^2$ variables) by Lemma 1.3 in degree $\le6(q-1)b^2+3$, or by Kollár in degree $\le3^{6b^2}$. Then replace each small polynomial $s$ by its derivation $s=\sum u_kf_k$ with $\deg(u_kf_k)\le9$. A term $h\,s$ of degree $\le D$ becomes $\sum hu_kf_k$ of degree $\le D-\deg s+9\le D+8$. The field equations of the block variables are original axioms. ∎

**Theorem 1.5 (lower bound).** There is an absolute constant $c>0$ such that, over every field $F$, for infinitely many $r$ there are tensors $T,T'$ with the following properties:

* both have rank $\le r$ (hence border rank and all flattening ranks $\le r$);
* they are non-isomorphic over $\overline F$;
* $\mathrm{TI}(T,T')$ needs PC degree $\ge c\,r$;
* over $F=\mathbb F_q$ with $4q<c\,r$, the bound $c\,r$ still holds after the field equations are added.

*Proof.* We use the instances of GGPS Theorem 5.2. Berkholz and Grohe (ICALP 2015 and SODA 2017) give non-isomorphic graphs $G,H$ on $n$ vertices, of maximum degree 3 and with equally many edges $m\le3n/2$. Over every field, their GI system (GGPS Definition 5.1, with Boolean axioms) needs PC degree $\ge c_0n$.

The reduction has two steps:

* GGPS Proposition 5.4 maps $G$ to the $m\times(3m+n)$ matrix $M(G)=[I_m\,I_m\,I_m\,D(G)]$.
* GGPS Proposition 5.5 maps a $k\times N$ matrix $M$ to the tensor $r(M)$ of format $(k+2N)\times N\times(1+2N)$. Its first frontal slice is $M$ padded by zeros, and the other $2N$ frontal slices each have a single nonzero entry.

Both steps are $(2,4)$-reductions, so by composition the TI variables are replaced by polynomials of degree $\le4$ in the GI variables $z$. GGPS Theorem 5.2 concludes that $\mathrm{TI}(r(M(G)),r(M(H)))$ needs PC degree $\ge c_1n$.

*Rank.* The first slice contributes $\operatorname{rank}M(G)=m$, and each single-entry slice contributes $1$. So $\mathrm R(r(M(G)))\le m+2(3m+n)=7m+2n\le12.5\,n$, and likewise for $H$. Put $r=\lfloor12.5\,n\rfloor$. Then $c_1n\ge(c_1/12.5)\,r$.

*Field equations.* Over $\mathbb F_q$, add $w^q-w$ for every TI variable $w$. Under the substitution $w\mapsto\rho(z)$, with $\deg\rho\le4$ and coefficients in the prime field, the polynomial $\rho^q-\rho$ vanishes on $\{0,1\}^{\rm vars}$, because $\rho(b)\in\mathbb F_q$. By the first paragraph of the proof of Lemma 1.3 with $q=2$, it is in the ideal of the Boolean axioms $z^2-z$ with a derivation of degree $\le\deg(\rho^q-\rho)\le4q$.

So the composed reduction from GI to $\mathrm{TI}$ with field equations is a $(4,\max(8,4q))$-reduction. Lemma 2.2 gives $c_0n\le\max(8,4q,4D)$ for any refutation degree $D$. Hence $D\ge c_0n/4$ once $4q<c_0n$ and $n$ is large. ∎

**Corollary 1.6 (Items 1 and 2).** For fixed $q$, $D_q(r)$, and its analogue $D^{\rm br}_q(b)$ for border rank $\le b$, satisfy
$$c\,r\le D_q(r)\le6(q-1)r^2+12,\qquad c\,b\le D^{\rm br}_q(b)\le6(q-1)b^2+12.$$
Here $c>0$ is absolute and $r,b\ge r_0(q)$.

*Proof.* The upper bounds are Theorem 1.4 with Lemma 1.1. The lower bounds are Theorem 1.5, since rank $\le r$ implies border rank $\le r$. ∎

In terms of the number $N_{\rm var}$ of variables of the concise system, the lower bound is $\Omega(N_{\rm var}^{1/2})$ and the upper bound is $O(qN_{\rm var})$. GGPS had $\Omega(N^{1/8})$ for their Section 6 instances.

**Corollary 1.7 (polynomial time, OQ 7.4).** Fix $b$. Given $T,T'$ with border rank $\le b$, isomorphism can be decided in time polynomial in the input:

* over $\mathbb F_q$, in time $q^{O(b^2)}\cdot\mathrm{poly}(n_1n_2n_3\log q)$;
* over $\overline{\mathbb Q}$, for rational input, in time polynomial in the bit size.

*Proof.* Compute the flattenings and their ranks by Gaussian elimination. If they differ, reject. Otherwise compute bases adapted to the column spaces, which is the change of basis of Lemma 1.2, and extract the concise boxes $T_{\rm box},T'_{\rm box}$ of size $\le b\times b\times b$. By the proof of Theorem 1.4, $T\cong T'$ iff $T_{\rm box}\cong T'_{\rm box}$: block-diagonal extension gives one direction, and the vanishing blocks of Step 1 give the other.

* Over $\mathbb F_q$, enumerate $GL_{d_1}\times GL_{d_2}\times GL_{d_3}$.
* Over $\overline{\mathbb Q}$, the small system $\Sigma$ has at most $6b^2$ variables and at most $b^3+6b^2$ cubic equations. By Kollár's theorem it has no common zero iff $1$ lies in the span of $\{u\,s:s\in\Sigma,\ u\text{ a monomial},\ \deg(us)\le3^{6b^2}\}$. That is a linear system over $\mathbb Q$ whose number of rows and columns depends only on $b$, solvable in time polynomial in the bit size. ∎

Over $\mathbb Q$ itself the question stays open. TI in a fixed format over $\mathbb Q$ is decidable (Sarkisyan 1982, cited in the repository note FixedFormatRationalTensorRankIsUndecidable). And no NS or PC refutation exists at all when $T\not\cong_{\mathbb Q}T'$ but $T\cong_{\overline{\mathbb Q}}T'$, since GGPS define refutation as unsolvability over $\overline F$.

### Item 3. Onto-FPHP in characteristic p: PC beats NS (PROVED)

The system $\mathrm{ontoFPHP}^m_n$ and the notion of a matching $\rho$ with monomial $x_\rho$ are as in the repository note AlternatingSpaceIsometryNeedsLinearProofDegree (Conventions there). Write $P_i=\sum_jx_{ij}-1$ for the pigeon axioms and $H_j=\sum_ix_{ij}-1$ for the hole axioms. $\mathrm{PC}(m,n)$ is the least PC refutation degree.

**Lemma 3.1.** Over every field, $\mathrm{PC}(m',2)\le2$ for $m'\ge3$.

*Proof.* Let the holes be $a,b$.

* For pigeons $k\ne i$: $x_{ka}P_i=x_{ka}x_{ia}+x_{ka}x_{ib}-x_{ka}$, and $x_{ka}x_{ia}$ is an injectivity axiom. So $x_{ka}x_{ib}\equiv x_{ka}$.
* Symmetrically, $x_{ib}P_k$ gives $x_{ib}x_{ka}\equiv x_{ib}$.

Hence $x_{ka}-x_{ib}$ is derived, in degree 2. Now take three distinct pigeons $l,k,i$. Multiplying by $x_{la}$ gives $x_{la}x_{ka}-x_{la}x_{ib}$. The first term is an axiom, and the second is $\equiv x_{la}$ by the first bullet. So $x_{la}\equiv0$ for every $l$. Then $H_a\equiv-1$. ∎

**Lemma 3.2 (restriction).** Let $\tau$ be a $k$-matching. If the instance on the pigeons and holes outside $\tau$, which is $\mathrm{ontoFPHP}^{m-k}_{n-k}$, has a PC refutation of degree $D$, then $x_\tau$ has a PC derivation of degree $\le k+D$ from $\mathrm{ontoFPHP}^m_n$.

*Proof.* Multiply every line by $x_\tau$. Each axiom of the restricted instance, times $x_\tau$, equals $x_\tau P_i$ or $x_\tau H_j$ up to multiples of the injectivity and functionality axioms $x_\tau x_e$ with $e$ meeting $\tau$. Each of these is derivable in degree $\le k+1$. The multiplication rule commutes with multiplication by $x_\tau$. ∎

**Lemma 3.3 (counting).** For $k\le n$, $\sum_{|\rho|=k}x_\rho\equiv\binom mk$ and $\equiv\binom nk$, both in PC degree $k$.

*Proof.* For a $k$-set $S$ of pigeons, $\prod_{i\in S}(\sum_jx_{ij})\equiv1$ in degree $k$. Inductively, $Q\cdot\sum_jx_{ij}=Q\,P_i+Q$, and $Q\,P_i$ is $P_i$ multiplied by monomials of degree $\le k-1$. Expanding and deleting non-injective terms, the left side is $\sum_{\operatorname{dom}\rho=S}x_\rho$. Sum over $S$. The hole side is the same. ∎

**Proposition 3.4.** $\mathrm{PC}(m,n)\le k+\mathrm{PC}(m-k,n-k)$ whenever $\binom mk\ne0$ or $\binom nk\ne0$ in $F$.

In particular, let $\operatorname{char}F=p$ be odd, $p\mid m-n$, $m>n$ and $2\le n\le p-1$. Then
$$\mathrm{PC}(m,n)\le n<n+1=\mathrm{NS}(m,n).$$

*Proof.* By Lemma 3.2 every $x_\tau$ with $|\tau|=k$ is $\equiv0$ in degree $k+\mathrm{PC}(m-k,n-k)$. Lemma 3.3 then gives $\binom mk\equiv0$ (or $\binom nk\equiv0$), hence $1\equiv0$.

For the special case take $k=n-2$. Then $\mathrm{PC}(m-n+2,2)=2$ by Lemma 3.1, since $m-n+2\ge p+2\ge3$. Also $\binom n{n-2}=n(n-1)/2\ne0$ mod $p$, because $1\le n-1<n<p$ and $p$ is odd. The NS value $n+1$ is Theorem 1 of the repository note AlternatingSpaceIsometryNeedsLinearProofDegree (the case $s<p$). ∎

So the NS lower-bound technique of that note, symmetric designs, cannot be transferred to PC unchanged. Enumeration below shows the PC degree well below $n$.

### Item 4. Onto-FPHP: what remains (OPEN)

For $s<p$ we now know $\mathrm{NS}=s+1$ and $\mathrm{PC}\le s$, but no PC lower bound beyond the trivial $\mathrm{PC}\ge2$ (degree 1 fails because the linear system $\sum_jx_{ij}=1=\sum_ix_{ij}$ has the solution $x_{ij}=1/n$ in characteristic $p$).

Enumeration (below) gives $\mathrm{PC}=2,3,3,\ge4$ for $s=2,3,4,5$, which is consistent with $\mathrm{PC}=\lceil s/2\rceil+1$, a Razborov-type $s/2$. If that holds, restriction (Lemma 3.2) propagates it to $\mathrm{PC}\ge\lceil\min(s,p-1)/2\rceil+1$ for all $s$. That would answer the PC question positively, with constant $1/2$.

No PC lower-bound method available to us applies. The framework of Mikša and Nordström (arXiv 1505.01358) is characteristic-free, while $\mathrm{ontoFPHP}^{n+1}_n$ has degree 1 in every characteristic. So any proof must use $p\mid m-n$, for example through the feasible fractional point $x_{ij}=1/n$, which exists exactly when $p\mid m-n$ and $p\nmid n$.

For NS with $a\ge2$ we tried to construct designs from $p$-group actions (Smith-theory counting: invariant weights on bijections $[m]\to[n]\sqcup D$, $|D|=p^a$). This provably fails. A $P$-equivariant bijection, needed for the total weight to be nonzero mod $p$, forces the pigeons sent to $D$ to have stabilisers containing no element that acts freely on $D$, and that is exactly what the vanishing of the local conditions needs. So $p$-group-invariant weights cannot give designs, and any lower bound beyond $p$ needs signed or non-invariant weights.

### Item 5. IPS for a TI-complete problem conditional on VP ≠ VNP (OPEN)

A conditional IPS lower bound needs some coefficient of every certificate, after a projection, to compute a VNP-hard polynomial. For systems with an explicit hard axiom, such as $\{f\,y-1,\ y\}$, a derivative argument works: from a certificate $C$, $f=\big(-C_{t_2}|_{y=0}-\partial_yA\big)/\partial_{t_1}A$ with Strassen division, so IPS size $\ge$ circuit size of $f$ up to a polynomial factor. TI systems, however, have constant coefficients and cubic axioms, with no parameter through which the permanent could enter. We found no instance family where it is forced. GGPS Theorem 1.1-type degree bounds do not transfer: with $O(n^2)$ variables and degree $\Theta(n)$, the size–degree tradeoff gives only $\exp(\Omega(1))$, and TI has no Boolean axioms.

## What is new relative to the sources

* 1: The observation that GGPS's own Theorem 5.2 instances have tensor rank $O(n)$, which raises the lower bound for rank-$r$ TI from $\Omega(r^{1/8})$ (in the rank) to $\Omega(r)$. Also the lower bound with field equations, and the upper bound with $6(q-1)b^2$ in terms of flattening rank, with a complete NS derivation of the block reduction (Step 1) that GGPS Theorem 4.1 only sketches.
* 2: The answer to GGPS Open Question 7.4: the same linear-to-quadratic degree bounds for border rank, and polynomial-time decision over finite fields and $\overline{\mathbb Q}$.
* 3: The first separation of PC from NS degree for onto-FPHP in characteristic $p$ (Lemma 3.1 with restriction and counting).
* 4–5: The $p$-group obstruction for designs, and the data.

## Enumeration-only data

`pcdeg.cpp` (C++, `g++ -O2 -std=c++17`) decides whether $\mathrm{ontoFPHP}^m_n$ has a PC refutation of degree $\le d$ over $\mathbb F_p$. It computes exactly the degree-$d$ PC closure in the span of matching monomials of size $\le d$. This is exact, because the Boolean, functionality and injectivity axioms commute with multiplication under multilinearisation and deletion of non-matchings. Every run took under two minutes. NS values are from the note AlternatingSpaceIsometryNeedsLinearProofDegree.

| $p$ | $m$ | $n$ | $v_p(m-n)$ | NS | PC |
|---|---|---|---|---|---|
| 3 | 5 | 2 | 1 | 3 | 2 |
| 5 | 7 | 2 | 1 | 3 | 2 |
| 7 | 9 | 2 | 1 | 3 | 2 |
| 11 | 13 | 2 | 1 | 3 | 2 |
| 3 | 6 | 3 | 1 | 3 | 3 |
| 5 | 8 | 3 | 1 | 4 | 3 |
| 7 | 10 | 3 | 1 | 4 | 3 |
| 11 | 14 | 3 | 1 | 4 | $>2$ |
| 3 | 7 | 4 | 1 | 3 | 3 |
| 5 | 9 | 4 | 1 | 5 | 3 |
| 7 | 11 | 4 | 1 | 5 | 3 |
| 3 | 13 | 4 | 2 | 3 | 3 |
| 3 | 8 | 5 | 1 | 3 | 3 |
| 5 | 10 | 5 | 1 | 5 | $>3$ |
| 7 | 12 | 5 | 1 | 6 | $>3$ |
| 2 | 4 | 2 | 1 | 2 | 2 |
| 2 | 8 | 4 | 2 | 4 | 3 |
| 2 | 12 | 4 | 3 | 4 | 3 |
| 2 | 9 | 5 | 2 | 4 | 4 |

For $s<p$ the PC degree is $2,3,3,\ge4$ at $s=2,3,4,5$, matching $\lceil s/2\rceil+1$. At degree 2, for $n\ge3$, the PC closure contains no linear polynomial beyond the span of the axioms (14 of 44 linear pivots for $(11,4)$, $p=7$). So the gain over NS appears only from degree 3 on. In characteristic 2 with $a\ge2$, PC is below NS at $(8,4)$ and $(12,4)$, but not at $(9,5)$.

## Open questions

1. (GGPS OQ 7.1, sharpened.) Over fixed $\mathbb F_q$, is $D_q(r)=\Theta(r)$ or $\Theta(r^2)$? An $\Omega(r^2)$ bound needs instances of concise size $r$ whose degree is linear in the number of variables. An $O(r)$ bound needs refutations that do not branch on whole matrices.
2. (Without field equations.) Over $\overline F$, is the NS or PC degree for rank $\le r$ bounded by a polynomial in $r$? Ours and GGPS's bound is $2^{O(r^2)}$.
3. (OQ 7.4 over $\mathbb Q$.) Is isomorphism of rational tensors of border rank $\le b$ (or of $b\times b\times b$ rational tensors) in polynomial time for fixed $b$?
4. (Onto-FPHP, PC.) Is $\mathrm{PC}(\mathrm{ontoFPHP}^{n+\delta}_n)=\lceil n/2\rceil+1$ for $p\mid\delta$ and $n<p$?
5. (Onto-FPHP, NS, $a\ge2$.) Is the NS degree $\Omega(\min(p^a,s))$? Any design beyond degree $p$ must use weights that are not invariant under a $p$-group (Item 4).
6. (IPS.) Is there a TI-complete system family with a VP $\ne$ VNP-conditional IPS lower bound? Item 5 names the obstacle.
