# Independent check of the balanced-list lemma behind thin rectangular matrix multiplication, and an exponent corollary

**Source.** JetBrains Research, Algorithms and Complexity Theory Lab, *NOF lower bounds for polynomially many players*, Section 3 ([ai-complexity-notes, Paper 3](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players)). Below, "P3" means that manuscript. P3 itself states that its Section 3 adapts the polynomial-product splittings, the matched-sector separation and the common-slope analysis of Uznański (arXiv 2610.10494). So the inner exponent $1/2$ does not originate in this package or in P3's bookkeeping. P3's own contribution is a finite scheme with polynomial bit overhead for one product.

**What P3 claims (Theorem 3.1).** For every fixed $0<\theta<1/2$, an $N\times m$ by $m\times N$ product with $m\le N^\theta$ costs $N^2\,\mathrm{poly}_\theta(\log N,w)$ RAM operations. In rank form, $R(\langle N,N^\theta,N\rangle)\le N^2(\log N)^{C_\theta}$. In exponent language this is $\alpha\ge 1/2$ for the dual exponent of matrix multiplication. Classical bounds give only $\alpha>0.32$, so it is a strong claim. Everything here concerns whether P3's proof of it holds together.

**Verdict.** We re-derived every inequality of Lemma 3.2 and found no error. We also re-derived the two split identities, the inequalities of the sector-separation Lemma 3.3(1)–(2), and the parameter chain in the proof of Theorem 3.1, again with no error found. Section 5 lists what we did not check. Conditionality is unchanged: Theorem 3.1 still rests on Uznański's framework being sound as P3 transcribes it. Our check reduces that to the specific points listed in Section 5.

---

## 1. The rule calculus

The resources are the terminal tensors $D_X(q),D_Y(q),D_Z(q)$ and the convolution tensors $C_{ij}(r,s)=\sum_{a<r,\,b<s}x^{(i)}_a x^{(j)}_b x^{(k)}_{a+b}$, with $C_{ij}(1,s)=D_i(s)$ and $C_{ij}(r,1)=D_j(r)$. Put $z(T)$ for the dimension of the $Z$ leg. Up to the identification $C_{ji}(s,r)=C_{ij}(r,s)$, the intermediate tensors fall into three families:
$$A(x,y)=C_{XY}(x+1,y+1),\quad B(x,s)=C_{XZ}(x+1,s),\quad B'(x,s)=C_{YZ}(x+1,s),$$
with $z(A(x,y))=x+y+1$ and $z(B(x,s))=s$. Note that $C_{ZX}(r,s)=B(s-1,r)$.

Every rule preserves log-volume (P3, eq. (3.1)). For a split sharing an input leg, the frequencies are forced to be $p_j=z(T_j)/z(P)$, and the entropy goes to the outer pool. For a split sharing $Z$, every sector has $z(T_j)=z(P)$, any rational $p$ is allowed, and the entropy goes to the inner pool $D_Z$. Volume is the rank currency: supply makes $A(x,y)$ from exactly $z(A)$ scalar products, and every later step is a restriction or a polynomial-degree degeneration, so rank is controlled by volume up to $\mathrm{poly}(h)$ factors.

### 1.1 Rule (2), checked

Take $\deg a,\deg b\le d=s-1$ and $\deg f\le r-1$. Set $p=a+tb$, which has length $s+1$ and top coefficient $p_s=b_d$, and $h=b-b_dt^d$, which has length $s-1$. The map is invertible via $b=h+p_st^{s-1}$ and $a=p-tb$. On the output side, $fa+t\,fb=fp$, and
$$H'=fb-[t^{r+s-1}](fp)\,t^{r+s-2}=fh+p_st^{s-1}\bigl(f-f_{r-1}t^{r-1}\bigr),$$
which has degree at most $r+s-3$. Rescale $h\mapsto e^{-1}h$ and the dual of the second output by $e$. The only surviving power is $e^1$, on the $p_s$ term, so $[e^0]$ is $(fp,fh)$, that is, $C(r,s+1)$ and $C(r,s-1)$ sharing $f$. Lengths: $2s=(s+1)+(s-1)$ on the $j$ leg and $2(r+s-1)=(r+s)+(r+s-2)$ on the output.

### 1.2 Rule (3), checked

Take a second input of length $3s+r-1$, with blocks $[0,s)$, $[s,2s+r-1)$ and $[2s+r-1,3s+r-1)$, and an output range of length $3s+2r-2$, with blocks $s+r-1$, $s$ and $s+r-1$. Give the middle input block weight $e$ and the middle output block weight $e^{-1}$. If $a+b$ lies in the middle output block, then $b\ge s$ and $b<2s+r-1$, so $b$ is in the middle input block. Hence every exponent is $\ge0$. A first-block $b$ forces $a+b<s+r-1$ and a last-block $b$ forces $a+b\ge 2s+r-1$, so the outer blocks pair only with the outer output blocks. The middle survivors are $(r-1-u,\,s+u+v,\,s+r-1+v)$ for $u<r$ and $v<s$. That is $C_{ik}(r,s)$ with the shared coordinate reversed. Volume check for $i=X$, $j=Y$: $3s+2n=2(n+s)+s$ with $n=r-1$.

### 1.3 Disposal and the initial $D_Z(2)$

Disposal (rule (4)) is as stated in P3. The initial copies of $D_Z(2)$ are not spelled out in P3, which says only that they come "from $A(1,3)$ at scale $5$". They are rule (3) sharing $X$ with $r=2$, $s=1$: $A(1,3)=C_{XY}(2,4)\to 2\,D_Y(2)+D_Z(2)$ with $p=(2/5,2/5,1/5)$. At tensor power $5$ the type class $(2,2,1)$ yields $D_Y(2)^{\otimes4}\otimes D_Z(2)$. So that step is also valid.

## 2. Lemma 3.2, re-derived

**Duality.** The rule columns $(w_r;\,g_r-\eta c_r)$ form a set of linear constraints. Either some finite nonnegative combination has $\sum\lambda_rw_r=0$ and $\sum\lambda_r(g_r-\eta c_r)>0$, or $v$ satisfies $\sum_Tw_{r,T}v(T)+g_r\le\eta c_r$ for every finite subsystem. This is Farkas's lemma for a finitely generated cone, which is closed. The rational approximation, the symmetrisation and the extra supply of $D_X,D_Y$ are correct as written. From the balance identity, $u_X+u_Y=c_0$.

**Compactness.** Disposal gives $v\ge0$. Supply gives $v(A(x,y))\le\eta\ln(x+y+1)$. Rule (3) sharing $X$ gives $\mathcal B(x,s)\le\mathcal A(x,3s+x-1)$. So each coordinate lies in a fixed compact interval. Each inequality involves finitely many coordinates and is closed, so Tychonoff gives a global solution. Averaging over the $X\leftrightarrow Y$ swap keeps it a solution, because the rule set is swap-closed.

**The inequalities used.** Write $\mathcal A=z\,v$ on $A$, $\mathcal B=z\,v$ on $B$, and $F(n,s)=e^{v(B(n,s))}$. Each line is obtained from the named rule by substituting the volumes.

| Source rule | Inequality | Check |
|---|---|---|
| (2) sharing $X$ on $A(n,y)\otimes D_X(2)$, $y\ge1$ | $2\mathcal A(n,y)\ge\mathcal A(n,y+1)+\mathcal A(n,y-1)$ | $p=\frac{n+y+2}{2(n+y+1)},\frac{n+y}{2(n+y+1)}$ |
| (2) sharing $X$ on $B(n,s)\otimes D_X(2)$, $s\ge2$ | $2\mathcal B(n,s)\ge\mathcal B(n,s+1)+\mathcal B(n,s-1)$ | volumes $2s=(s+1)+(s-1)$ |
| (3) sharing $X$, $j=Y$ | $\mathcal A(n,3s+n-1)\ge2\mathcal A(n,s-1)+\mathcal B(n,s)$ | $3s+2n=2(n+s)+s$ |
| (3) sharing $X$, $j=Z$ | $\mathcal B(n,3s+n)\ge2\mathcal B(n,s)+\mathcal A(n,s-1)$ | $3s+n=2s+(n+s)$ |
| (2) sharing $Z$ on $C_{ZX}(s,n+1)\otimes D_Z(2)$ | $2F(n,s)\ge F(n+1,s)+F(n-1,s)$ | optimise $p$: $v(P)\ge\ln\sum e^{v(T_j)}$, and $D_Z(2)$ contributes $\ln2$ |
| (3) sharing $Z$, $C_{ZX}(s,3n+s+2)$ | $F(3n+s+1,s)\ge3F(n,s)$ | third sector $C_{ZY}(s,n+1)$ has the same value as $B(n,s)$ after symmetrisation |
| boundary | $\mathcal A(n,0)=0$, $\mathcal B(n,1)=\ln(n+1)$, $F(0,s)=1$ | $A(n,0)=D_Y(n+1)$, $B(n,1)=D_Z(n+1)$, $B(0,s)=D_X(s)$ |

**Common slope.** Nonnegative concave sequences have nonnegative, nonincreasing differences that converge to a slope. Dividing the two coupled lines by $s$ gives $a_{\mathcal A}\ge a_{\mathcal B}$ and $a_{\mathcal B}\ge a_{\mathcal A}$, so both slopes equal some $a(n)$. Put $R(s)=\mathcal A(n,s-1)+\mathcal B(n,s)$. The coupled lines give $R(3s+n)\ge 3R(s)$, and $s\mapsto3s+n$ multiplies $s+n/2$ by $3$, so
$$R(s)\le\lim_t R(s_t)/3^t=(2s+n)a(n).$$

**Bounds on $D_n:=\sup_s(\mathcal B(n,s)-s\,a(n))$.** Both $\mathcal A(n,s-1)-(n+s)a$ and $\mathcal B(n,s)-sa$ are nondecreasing. Comparing at $s'=\max(y+1,s)$ gives
$$\ln(n+1)-a(n)\le D_n\le(n+1)a(n),\qquad ya(n)\le\mathcal A(n,y)\le(n+y+1)a(n)-D_n,\qquad \mathcal B(n,s)\le s\,a(n)+D_n.$$
Take $y=\lceil n\ln n\rceil$ in the supply bound. Then $a(n)\le\eta\,(1+\tfrac{n+1}{y})\ln(n+y+1)=\eta\ln n+o(\ln n)$, so $D_n\ge(1-\eta)\ln n-o(\ln n)>0$ for large $n$.

**The $F$ ratio.** The forward differences of $F(\cdot,s)$ are at least $L_s$, and $F(n,s)\le(n+\tfrac{s+1}2)L_s$. Hence $F(n+1,s)/F(n,s)\ge1+1/(n+\frac{s+1}2)$.

**Telescoping.** Put $a_n=\mathcal A(n,n)/(2n+1)$ and $b_n=\mathcal B(n,2n)/(2n)$. We re-derived
$$a_{n+1}-a_n\ge\frac{D_n}{(2n+1)(2n+2)}+\frac{D_{n+1}}{(2n+2)(2n+3)},\qquad b_{n+1}-b_n\ge\ln\Bigl(1+\frac1{2n+3/2}\Bigr)-\frac{D_n}{2n(n+1)}.$$
The second uses $\mathcal B(n,2n+2)\ge\mathcal B(n,2n)+2a(n)$, whose normalised form is $\frac{2na-\mathcal B(n,2n)}{2n(n+1)}\ge-\frac{D_n}{2n(n+1)}$. For an interior index, the coefficient of $D_n$ is
$$\frac1{2n+1}\Bigl(\frac1{2n+2}+\frac1{2n}\Bigr)-\frac1{2n(n+1)}=\frac{2}{2n(2n+2)}-\frac1{2n(n+1)}=0.$$
The final boundary term is positive and the initial one is $O(1)$. So $a_N+b_N\ge\frac12\ln N-O(1)$.

From the other side, $a_N\le\eta\ln(2N+1)$. Summing the $a$-recursion alone gives $\sum_{n\le N}D_n/(4n^2)\lesssim\eta\ln N$, so $\liminf D_N/N\le4\eta+o(1)$. Along that subsequence, $b_N\le a(N)+D_N/(2N)\le\eta\ln N+O(1)$, so $a_N+b_N\le2\eta\ln N+o(\ln N)$. With $\eta<1/4$ this contradicts the lower bound. **Lemma 3.2 holds.**

## 3. Lemma 3.3(1)–(2) and the main parameter chain

**Shared input.** Since $u\in[0,Q-B)^D$ and the tags $g\in[0,B)^D$, both $g_t+u$ and $g_j+v$ lie in $[0,Q)^D$, so the test mod $Q$ is an exact equality. The scalar degree equals $\|g_t\|^2+2g_j\cdot(g_j-g_t)-\|g_j\|^2=\|g_t-g_j\|^2$. The bounds $(1-1/L)^D\ge1/2$ (because $D=O(h/(R\log h))$ and $L\approx h^2$), $K\le B^D\le BK$ and $\ln I=(1+\frac1{4R})\ln B^D$ are correct.

**Shared output.**
- With $X_i=(B+T)a+u$ and $Y_i=g+(A-1-a)T+(T-1-u)$, we get $X_i+Y_i=g+Ba+AT-1$. $X$ rises by $1$ inside a block and by $B+1$ across blocks, while $Y$ falls by $1$ at every step.
- $\max(X+Y)=AB+2AT-3=Q-2B-8B/L-3<Q$.
- The potentials give $E_{i+1,p}-E_{i,p}=(X_{i+1}-X_i)(2Y_p-Y_i-Y_{i+1})$. This is negative for $i<p$ and positive for $i\ge p$, and $E_{pp}=0$, so $E_{ip}=0$ only at $i=p$.
- $(g,a)$ is recovered from $k-(AT-1)=g+Ba$.
- The count $KA^D$ and the inner gain $(1-\frac1{4R})\ln B^D$ follow.

**Theorem 3.1 chain.** The constants are chosen in the order: list, $\tau$ with $\theta c/2<\tau<\eta c$, $R$, $\sigma\in(c/2,\tau/\theta)$, $\delta$, $q$, $h$. This order is consistent:
- $C_2$ depends only on the list; $C_6$ and $C_7$ do not depend on $q$ or $R$.
- $\log b\ge q\tau h\ge\theta\log N$ needs $\tau>\theta\sigma$, which holds.
- $\log a,\log d\le qh(\sigma-\delta)$ needs $R,h,q$ large, which is fine.
- $M\ge2^{2\delta qh}\ge I$ needs $2\delta q>C_7$, which is fine.
- The left/right volume ratio is between $1$ and $\mathrm{poly}_R(h)$ at each of the constantly many steps.
- Pools never run short, because the initial $2^{C_1h}$ exceeds the per-block consumption.

The rank bound $N^2(\log N)^{C_\theta}$ follows from volume conservation alone. It uses neither the spectator-ratio argument nor Lemma 3.3(3), which are needed only for RAM time.

## 4. Corollary (exponent interpolation)

**Corollary C.** Assume P3 Theorem 3.1, in its rank form over a field $F$; over every field this is Theorem B of `JetComplexity_RectangularRankAllFields_20261225`. Let $\omega_F$ be the exponent of square matrix multiplication over $F$. Then for every $k\in[1/2,1]$,
$$\omega_F(1,k,1)\le 2+(2k-1)(\omega_F-2).$$
More precisely, for every $\theta\in(0,1/2)$ and every $k\in[\theta,1]$,
$$R_F(\langle N,\lceil N^k\rceil,N\rangle)\le N^{\,2+\frac{k-\theta}{1-\theta}(\omega_F-2)+o(1)}.$$
The same bounds hold for every permutation of the three dimensions.

*Proof.* Put $\lambda=\frac{1-k}{1-\theta}\in[0,1]$, so that $\lambda\theta+(1-\lambda)=k$. Up to rounding, which costs constant factors, we have $\langle N,N^k,N\rangle=\langle N^\lambda,N^{\lambda\theta},N^\lambda\rangle\otimes\langle N^{1-\lambda},N^{1-\lambda},N^{1-\lambda}\rangle$. Rank is submultiplicative. The first factor has rank $\le N^{2\lambda}(\log N)^{C_\theta}$ by Theorem 3.1. The second has rank $\le N^{(1-\lambda)\omega_F+o(1)}$. The exponent is $2\lambda+(1-\lambda)\omega_F=2+(1-\lambda)(\omega_F-2)$ and $1-\lambda=\frac{k-\theta}{1-\theta}$. Let $\theta\uparrow1/2$ to get the first display. Rank is invariant under permuting the dimensions of $\langle a,b,c\rangle$. $\square$

*Status.* This is a corollary: standard convexity (Lotti–Romani style) applied to P3's endpoint $\omega(1,\theta,1)=2$ for $\theta<1/2$. It is conditional on P3 Theorem 3.1. Its only new content is that the endpoint now carries a polylog rank bound, valid over every field, rather than an $N^{o(1)}$ bound.

## 5. What remains unchecked

1. Whether the scalar Laurent degree and the vector-test Fourier filter compose as a degeneration when they are applied inside a tensor power together with the split variable $e$. We checked nonnegativity of each degree separately. P3 keeps full Laurent arrays, so negative powers never truncate. The rank argument needs only that $[e^0]$ of a product of nonnegative-degree substitutions is the product of the $[e^0]$ terms, and that holds.
2. The alignment on the shared leg after the reversed-coordinate sector of rule (3). P3 handles it by fresh, word-aligned variables. We consider it correct, but it is not written out symbol by symbol.
3. Lemma 3.3(3) and the spectator ratios in the proof of Theorem 3.1. These bear only on RAM time. The rank statement does not depend on them.
4. Whether Uznański's original argument has any gap that P3 inherits. P3's version is self-contained and is what we checked.

We did not exhibit a dual certificate showing that rules (1)–(4) cannot pass $\eta=1/4$, that is, inner exponent $1/2$. Whether the calculus is sharp at $1/2$ is open.

## Credits

The source construction and Theorem 3.1 are by JetBrains Research, Algorithms and Complexity Theory Lab (AI-generated, AI-checked), adapting Uznański (arXiv 2610.10494). The convexity of rectangular exponents is classical (Lotti–Romani; Huang–Pan). Farkas's lemma and Tychonoff's theorem are standard.
