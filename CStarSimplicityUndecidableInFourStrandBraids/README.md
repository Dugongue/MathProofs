# C*-simplicity is undecidable for subgroups of four-strand braid groups; Hanner fails in Schatten classes

## Headline

**Theorem 1.** There are fixed pure four-strand braids $h_1,\dots,h_r$ and a computable sequence of braids $\beta_j$ with the following property. If $j$ is in a fixed c.e.-complete set, then $\langle h_1,\dots,h_r,\beta_j\rangle\cong F_r\times\mathbb Z$. Otherwise it is acylindrically hyperbolic and torsion-free. Consequently every property sitting between "torsion-free acylindrically hyperbolic" and "trivial centre" is $\Pi^0_1$-hard for finitely generated subgroups of $B_n$, $n\ge4$. This covers C\*-simplicity, the unique trace property, trivial amenable radical, ICC (equivalently, the group von Neumann algebra is a II$_1$ factor) and non-inner-amenability. In $B_3$, and in $F_2\times F_2$ where subgroup membership is already undecidable, C\*-simplicity is decidable (Theorem 2).

**Theorem 3.** The many-function complex Hanner inequality, proved for commutative $L_p$ in the repository note CrossBranchResolutions/HANNER, fails in Schatten classes for every $p\in(0,2)\cup(2,4)$. Anticommuting matrices violate it, and the violation ratio tends to exactly $2^{p/2-1}/\Gamma(1+p/2)$.

**Honest ranking.** Theorem 1 is a sharp undecidability classification with a 3/4-strand threshold. It is new as far as I know, and its proof is short given our braid machinery, so it belongs around #20–30. Theorem 3 is a clean negative answer and is new as far as I know, but the question it answers is not a famous named one, so it belongs around #25–35. The Artin C\*-simplicity classification (Theorem 5) is mostly an assembly of published acylindrical-hyperbolicity results. It does not rank in the top 50.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Fixed subgroup plus one varying braid in $B_4$: $F_r\times\mathbb Z$ on a c.e.-complete set, torsion-free acylindrically hyperbolic otherwise. Every property between these two is $\Pi^0_1$-hard. | PROVED (uses the Kazachkov-based repository note IdentityAndGroupProblemsAreUndecidableInFourStrandBraids, treated as established) |
| 2 | C\*-simplicity and unique trace are decidable for f.g. subgroups of $B_3$ and of $F_2\times F_2$ | PROVED |
| 3 | Exact Clifford formula. The Steinhaus many-function Hanner inequality fails in $S_p$ for all $p\in(0,2)\cup(2,4)$, with limiting ratio $2^{p/2-1}/\Gamma(1+p/2)$ | PROVED |
| 4 | Anticommuting families satisfy the Rademacher (real-sign) version for every $p$ and the Steinhaus version for $p\ge4$. They are therefore no obstruction there. | PROVED |
| 5 | C\*-simplicity of Artin groups: a finite normal subgroup lies in the cone-vertex parabolic. The criterion "no spherical irreducible component" is shown for every Artin group whose non-spherical irreducible components are non-complete with torsion-free cone parabolic, 2-dimensional, or affine. This includes all FC-type and hence all coherent Artin groups. | PROVED, relying on cited theorems (largely an assembly) |
| 6 | For the same class, the amenable radical equals the centre and $A/Z(A)$ is C\*-simple | PROVED, relying on cited theorems (Calvez–Wiest for spherical components) |

Throughout, an Artin group $A_\Gamma$ is given by a finite simple graph $\Gamma$ with labels $m_{uv}\ge2$ on edges. A missing edge means no relation. $R_m$ denotes the right-angled Artin group of the $m$-cycle. A group is *C\*-simple* if its reduced C\*-algebra is simple. It has the *unique trace property* if that algebra has a unique tracial state. The *amenable radical* is the largest amenable normal subgroup. $K(G)$ is the largest finite normal subgroup of an acylindrically hyperbolic group.

Facts used from the literature:

- **(BKKO)** E. Breuillard, M. Kalantar, M. Kennedy, N. Ozawa, *C\*-simplicity and the unique trace property for discrete groups* (Publ. IHÉS 2017, arXiv 1410.2518):
  - Theorem 1.3: unique trace holds iff the amenable radical is trivial, and C\*-simple groups have unique trace.
  - Theorem 1.4: for $N\lhd G$, $G$ is C\*-simple iff both $N$ and $C_G(N)$ are.
  - Theorem 1.6 (Poznansky): a linear group is C\*-simple iff its amenable radical is trivial.
- **(DGO)** Dahmani–Guirardel–Osin, Theorem 2.32, as restated in Minasyan–Osin, Theorem 3.10. For an acylindrically hyperbolic $G$ the following are equivalent:
  - $K(G)=1$;
  - $G$ is ICC, i.e. $L(G)$ is a II$_1$ factor;
  - $G$ is not inner amenable;
  - $C^*_r(G)$ is simple with unique trace.
- **(MO)** A. Minasyan, D. Osin, *Acylindrical hyperbolicity of groups acting on trees* (Math. Ann. 2015, arXiv 1310.6289), Theorem 2.12. Let $G$ be a graph product of nontrivial groups over a finite graph with at least two vertices that is not a join. If $H\le G$ lies in no proper parabolic subgroup and is not virtually cyclic, then $H$ is acylindrically hyperbolic.

---

## 1. Undecidability of C\*-simplicity in four-strand braid groups

### 1.1 Input from our braid notes

From the repository note IdentityAndGroupProblemsAreUndecidableInFourStrandBraids (Sections 2–5), with $s=0$:

- $G=R_5$ is the right-angled Artin group of the pentagon $a,b,c,d,e$, with consecutive letters commuting, including $e,a$.
- $E\subseteq\mathbb N$ is any c.e. set, accepted by a fixed counter machine. The note gives a computable $n_j=s_0+M2^j$ and a terminal index $t$ with $j\in E$ iff $n_j$ lies in the component of $t$ in the progression graph.
- $U\le G$ is the fixed free subgroup with basis $z_i$ $(0\le i\le r_0)$ and $w_i$ $(1\le i\le r_0)$, where $r_0\ge1$ is the number of machine rules. We have $z_0=bc^{-1}$ and $w_1=a\,b^{\alpha_1}c^{-\beta_1}d^{-1}$.
- $y=x_t$, where $x_n=b^neb^{-n}$. The subgroup $H=\langle U,y\rangle$ is free on the basis of $U$ together with $y$. This is Kazachkov's terminal freeness, as quoted in Section 3 of the note. Its rank is $r\ge3$.

**(I1)** If $n$ is in the component of $t$, then $x_n=uyu^{-1}$ for a word $u$ in $U$ (note, Section 3). In particular $x_n\in H$.

**(I2)** If not, there is a homomorphism $\varphi:\langle H,x_n\rangle\to\mathbb Z$ with $\varphi(H)=0$ and $\varphi(x_n)=1$ (note, Section 4). In particular $x_n\notin H$.

**(I3)** There is an injective homomorphism $\iota:R_5\to PB_4$, by Koberda's theorem (note, Section 5).

### 1.2 The construction

Let $\Delta^2$ be the full twist. It generates the centre of $B_4$, which is infinite cyclic.

**Lemma 1.1.** $\langle\iota(R_5),\Delta^2\rangle=\iota(R_5)\times\langle\Delta^2\rangle\cong R_5\times\mathbb Z$.

*Proof.* $\Delta^2$ is central of infinite order. Suppose $\Delta^{2k}=\iota(g)$. Then $g$ is central in $R_5$ because $\iota$ is injective. The centre of $R_5$ is trivial, since no vertex of the pentagon is adjacent to all others. So $g=1$ and $k=0$. $\square$

Fix braids $h_1,\dots,h_r$, the images under $\iota$ of the basis of $H$. Put $\beta_j=\iota(x_{n_j})\,\Delta^2$, which is computable from $j$. Let $K_j=\langle h_1,\dots,h_r,\beta_j\rangle\le PB_4$.

**Theorem 1.**

(a) If $j\in E$, then $K_j=\iota(H)\times\langle\Delta^2\rangle\cong F_r\times\mathbb Z$.

(b) If $j\notin E$, then $K_j$ is torsion-free and acylindrically hyperbolic. Hence:
- $K(K_j)=1$;
- $K_j$ is C\*-simple with unique trace;
- $K_j$ is ICC, so $L(K_j)$ is a II$_1$ factor;
- $K_j$ is not inner amenable.

(c) Let $\mathcal P$ be any property of groups that holds for all torsion-free acylindrically hyperbolic groups and fails for $F_r\times\mathbb Z$. Take $E$ c.e.-complete. Then $\{j: K_j\in\mathcal P\}=\mathbb N\setminus E$, so $\mathcal P$ is $\Pi^0_1$-hard (co-c.e.-hard) for finitely generated subgroups of $B_4$. Examples of $\mathcal P$:
- C\*-simple;
- unique trace;
- trivial amenable radical;
- trivial centre;
- ICC, i.e. $L(K)$ a factor;
- not inner amenable;
- acylindrically hyperbolic.

The same holds in $B_n$ for $n\ge4$, using $B_4\le B_n$ on the first strands. It also holds in any group containing $R_m\times\mathbb Z$ with $m\ge5$, by the same argument with $s=m-5$.

*Proof.*

(a) By (I1), $\iota(x_{n_j})\in\iota(H)$. Hence $\Delta^2=\iota(x_{n_j})^{-1}\beta_j\in K_j$, and so $K_j=\langle\iota(H),\Delta^2\rangle$. Lemma 1.1 shows this is the internal direct product. $H$ is free of rank $r$.

(b) Put $n=n_j$ and $L=\langle H,x_n\rangle\le R_5$. Let $\varphi$ be as in (I2). Inside $\iota(R_5)\times\langle\Delta^2\rangle$, the graph $\Gamma_\varphi=\{(\iota g,\Delta^{2\varphi(g)}):g\in L\}$ is a subgroup and contains every generator of $K_j$. Hence $K_j\le\Gamma_\varphi$. The projection of $K_j$ to the first factor contains $\iota(H)$ and $\iota(x_n)$, so it is onto $\iota(L)$. The projection $\Gamma_\varphi\to\iota(L)$ is bijective, so $K_j=\Gamma_\varphi\cong L$.

Next, $L$ lies in no proper parabolic subgroup $fA_Sf^{-1}$, $S\subsetneq\{a,b,c,d,e\}$. Conjugation preserves the exponent-sum vector in $\mathbb Z^5$. Every element of $fA_Sf^{-1}$ therefore has exponent sums supported in $S$. But:
- $w_1\in L$ has exponent sum $+1$ in $a$ and $-1$ in $d$;
- $z_0=bc^{-1}$ has $+1$ in $b$ and $-1$ in $c$;
- $y$ has $+1$ in $e$.

So $S$ would contain all five vertices.

$L$ contains a free group of rank $r\ge3$, so it is not virtually cyclic. The pentagon is not a join, because its complement is a pentagon and hence connected. By (MO) Theorem 2.12, $L$ is acylindrically hyperbolic. $L$ is torsion-free, being a subgroup of a right-angled Artin group, so $K(L)=1$. (DGO) gives the listed properties.

(c) $F_r\times\mathbb Z$ has infinite cyclic centre, which is an amenable normal subgroup. So it has none of the listed properties:
- not C\*-simple and no unique trace, by (BKKO) Theorem 1.3;
- not ICC;
- inner amenable;
- not acylindrically hyperbolic, since acylindrically hyperbolic groups have finite amenable radical.

Torsion-free acylindrically hyperbolic groups have all the listed properties by (DGO), and trivial centre in particular. For longer cycles, Section 3 of the note gives the same $U,y$ together with letters $v_{i,l}$, which have exponent sums $\pm1$ in $c_{l-1},c_l$. The exponent-sum argument then again gives full support, and the $m$-cycle with $m\ge5$ is not a join. $\square$

*Remark.* Subgroups of $B_4$ are linear (Bigelow, Krammer). By (BKKO) Theorem 1.6, C\*-simplicity and the unique trace property therefore coincide on them. Theorem 1 does not give a matching upper bound. Whether "C\*-simple" is $\Pi^0_1$ on all finite tuples of $B_4$ is left open (Q2).

## 2. Decidable cases: three strands and $F_2\times F_2$

**Theorem 2.** There are algorithms which, given finitely many elements of $B_3$, or of $F_2\times F_2$, decide whether the subgroup $K$ they generate is C\*-simple. By (BKKO) Theorem 1.6 this is equivalent, for these linear groups, to the unique trace property. We use the convention that the trivial group is C\*-simple.

*Proof for $F\times F$, $F=F_2$.* Let $p_1,p_2$ be the coordinate projections. The subgroups $p_i(K)\le F$ are generated by the coordinates of the generators. Stallings folding decides whether each is trivial, infinite cyclic or nonabelian. Let $R$ be the amenable radical of $K$. Then $p_i(R)$ is an amenable normal subgroup of $p_i(K)$.

*Case 1: both $p_i(K)$ are nonabelian.* Amenable subgroups of free groups are cyclic. A nontrivial normal cyclic subgroup of a non-cyclic free group does not exist. So $p_1(R)=p_2(R)=1$, hence $R=1$, and $K$ is C\*-simple by (BKKO) 1.6.

*Case 2: some $p_i(K)$ is trivial.* Then $K$ embeds in $F$. It is C\*-simple iff it is trivial or non-cyclic.

*Case 3: say $p_1(K)=\langle g\rangle\cong\mathbb Z$.* Compute a root and coordinates, so that $K\le\langle g\rangle\times F\cong\mathbb Z\times F$. Then apply the next paragraph.

*$K\le\mathbb Z\times F$, $q$ the projection to $F$.*
- If $q(K)$ is cyclic, $K$ is abelian, and C\*-simple iff trivial.
- If $q(K)$ is nonabelian, then $Z_K:=K\cap(\mathbb Z\times1)$ is central in $K$. If $Z_K\neq1$, $K$ is not C\*-simple. If $Z_K=1$, then $K\cong q(K)$ is nonabelian free and so C\*-simple.

$Z_K$ is computable. The repository note ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups, Section 4, computes the central kernel of a finitely generated subgroup of $F\times\mathbb Z^d$: take a Stallings basis of $q(K)$, lift it, and take the central differences of the original generators.

*Proof for $B_3$.* Use $B_3=\langle x,y\mid x^2=y^3\rangle$ and $\rho:B_3\to C_2\times C_3$, $x\mapsto(1,0)$, $y\mapsto(0,1)$. The kernel $\Gamma$ contains the centre $\langle x^2\rangle$. Moreover $\Gamma/\langle x^2\rangle$ is the kernel of $C_2*C_3\to C_2\times C_3$, which is free of rank 2. The central extension splits, so $\Gamma\cong F_2\times\mathbb Z$, effectively (same Section 4 of the note). Compute Schreier generators of $K_0=K\cap\Gamma$, a normal subgroup of $K$ of index at most 6.

Let $R,R_0$ be the amenable radicals of $K,K_0$. Then $R\cap K_0\le R_0$. Also $R_0$ is characteristic in $K_0$, hence normal amenable in $K$, so $R_0\le R$. Thus $R_0=R\cap K_0$. If $R_0=1$, then $R$ embeds in $K/K_0$ and so is finite. But $B_3$ is torsion-free, so $R=1$. Hence $R=1$ iff $R_0=1$. $R_0=1$ is decided by the $\mathbb Z\times F$ procedure above. Conclude by (BKKO) 1.6. $\square$

**Corollary (threshold).** Compare Theorems 1 and 2:
- In $B_3$, C\*-simplicity of finitely generated subgroups is decidable. In $B_n$, $n\ge4$, it is $\Pi^0_1$-hard.
- Inside $F_2\times F_2$ (a subgroup of $B_4$ by Akimenkov's theorem), membership is undecidable by Mikhailova's theorem, yet C\*-simplicity is decidable.

So the operator-algebraic undecidability needs the pentagon (non-join) geometry, not just incoherence.

## 3. The many-function Hanner inequality fails in Schatten classes

For complex $d\times d$ matrices let $\|X\|_p^p=\operatorname{tr}|X|^p$. Let $\xi_1,\dots,\xi_n$ be independent and uniform on the unit circle. The *Steinhaus Hanner inequality* in $S_p$ is

$$
\mathbb E\,\Big\|\sum_i\xi_iA_i\Big\|_p^p\ \ \ge\ \ \mathbb E\,\Big|\sum_i\xi_i\|A_i\|_p\Big|^p\qquad(1\le p\le2),
\tag{H}
$$

with $\le$ for $p\ge2$. The repository note CrossBranchResolutions/HANNER proves (H) for commuting families, i.e. for functions in $L_p$, for all $n$ and $1\le p\le2$, with the reverse for $p\ge2$. Commuting normal matrices are simultaneously diagonalizable, so (H) holds for them.

**Theorem 3 (exact Clifford formula).** Let $n\ge2$ and let $\gamma_1,\dots,\gamma_n$ be pairwise anticommuting Hermitian unitaries of size $N=2^{\lfloor n/2\rfloor}$, for example from the Jordan–Wigner construction. Put $S=\sum_i\xi_i$. For every $p>0$,

$$
\mathbb E\operatorname{tr}\Big|\sum_i\xi_i\gamma_i\Big|^p=\frac N2\,\mathbb E\Big[\big(n+\sqrt{n^2-|S|^2}\big)^{p/2}+\big(n-\sqrt{n^2-|S|^2}\big)^{p/2}\Big],
\qquad
\mathbb E\Big|\sum_i\xi_i\|\gamma_i\|_p\Big|^p=N\,\mathbb E|S|^p .
$$

As $n\to\infty$ the ratio of the left side to the right side tends to

$$
\rho(p)=\frac{2^{p/2-1}}{\Gamma(1+p/2)} .
$$

We have $\rho(p)<1$ for $p\in(0,2)\cup(4,\infty)$, $\rho(p)>1$ for $p\in(2,4)$, and $\rho(2)=\rho(4)=1$. Hence for every $p\in(0,2)$, and in particular every $p\in[1,2)$, inequality (H) fails for anticommuting families with $n$ large. For every $p\in(2,4)$ the reverse inequality fails.

*Proof.* Write $\xi_i=a_i+\mathrm i b_i$ with $a,b\in\mathbb R^n$ and $a_i^2+b_i^2=1$. Put $P=\sum a_i\gamma_i$ and $Q=\sum b_i\gamma_i$. These are Hermitian, with

$$
P^2=|a|^2,\qquad Q^2=|b|^2,\qquad PQ+QP=2\langle a,b\rangle .
$$

For $X=P+\mathrm iQ$, $X^*X=P^2+Q^2+J=n+J$ with $J=\mathrm i(PQ-QP)$ Hermitian. Using $QP=2\langle a,b\rangle-PQ$,

$$
PQPQ=2\langle a,b\rangle PQ-|a|^2|b|^2,\qquad QPQP=2\langle a,b\rangle QP-|a|^2|b|^2 .
$$

Hence

$$
(PQ-QP)^2=PQPQ+QPQP-2|a|^2|b|^2=4\langle a,b\rangle^2-4|a|^2|b|^2 .
$$

Therefore $J^2=4D^2$ with $D^2=|a|^2|b|^2-\langle a,b\rangle^2\ge0$. Also $\operatorname{tr}J=0$ since $\operatorname{tr}(PQ)=\operatorname{tr}(QP)$. If $D>0$, then $J/2D$ is a traceless Hermitian involution, so $J$ has eigenvalues $\pm2D$, each of multiplicity $N/2$. This also holds trivially if $D=0$. So $X^*X$ has eigenvalues $n\pm2D$, each with multiplicity $N/2$.

Next, $\sum\xi_i^2=|a|^2-|b|^2+2\mathrm i\langle a,b\rangle$. Hence

$$
\Big|\sum\xi_i^2\Big|^2=(|a|^2+|b|^2)^2-4D^2=n^2-4D^2 .
$$

The variables $\xi_i^2$ are again independent and uniform on the circle. So $2D$ has the law of $\sqrt{n^2-|S|^2}$, which gives the left formula. The right formula holds because $\|\gamma_i\|_p=N^{1/p}$.

*Limit.* Put $q=p/2$ and divide both sides by $Nn^q$.

- Left side: it equals $\tfrac12\mathbb E[(1+\sqrt{1-|S|^2/n^2})^q+(1-\sqrt{1-|S|^2/n^2})^q]$. The integrand is bounded and continuous in $u=|S|^2/n^2\in[0,1]$, and $\mathbb E u=1/n\to0$. So this tends to $\tfrac12(2^q+0)=2^{q-1}$.
- Right side: it equals $\mathbb E(|S|^2/n)^q$. By the complex central limit theorem, $|S|^2/n\to\mathrm{Exp}(1)$ in law. All moments are bounded, because $\mathbb E|S|^{2m}\le m!\,n^m$ (count the index pairings). So the variables are uniformly integrable, and $\mathbb E(|S|^2/n)^q\to\int_0^\infty x^qe^{-x}dx=\Gamma(1+q)$.

*Sign.* Let $g(q)=\log\Gamma(1+q)-(q-1)\log2$. It is strictly convex, and $g(1)=g(2)=0$. Hence $g<0$ on $(1,2)$ and $g>0$ off $[1,2]$. Since $\rho=e^{-g}$, the claimed signs follow. $\square$

**Proposition 4.**

(a) For anticommuting families, the Rademacher version (real signs $\varepsilon_i$ in place of $\xi_i$) of (H) holds for every $n$ and $p$.

(b) As $n\to\infty$, the Steinhaus version for $p\ge4$ holds asymptotically, since $\rho(p)\le1$ there.

*Proof.* (a) $(\sum\varepsilon_i\gamma_i)^2=n$, so the left side is $Nn^{p/2}$. The right side is $N\,\mathbb E|\sum\varepsilon_i|^p$. Since $\mathbb E|\sum\varepsilon_i|^2=n$, Lyapunov's (Hölder's) inequality gives $\mathbb E|\sum\varepsilon_i|^p\le n^{p/2}$ for $p\le2$, with the reverse for $p\ge2$. These are exactly the directions (H) predicts. (b) is Theorem 3. $\square$

So the Clifford obstruction sees exactly the window $(2,4)$ above $2$. This matches the threshold $p\ge4$ in Ball–Carlen–Lieb's two-function Schatten Hanner inequality, but in a different (many-function, complex) form. The failure is invisible to real signs.

## 4. C\*-simplicity of Artin groups

Call $A_\Gamma$ *irreducible* if the Coxeter graph is connected, i.e. the graph of pairs with $m_{uv}\neq2$, counting non-edges as $\infty$. Every Artin group is the direct product of its irreducible components (standard parabolic subgroups). A *cone vertex* of $\Gamma$ is one adjacent to all other vertices.

**Lemma 5.1.** Let $A_\Gamma$ be irreducible with $\Gamma$ not complete. Let $C$ be the set of cone vertices. Then every finite normal subgroup of $A_\Gamma$ lies in the standard parabolic subgroup $A_C$. In particular it is trivial whenever $A_C$ is torsion-free. This includes:
- $|C|\le3$ (spherical, or 2-dimensional);
- $C$ spanning a spherical or affine type;
- $A_\Gamma$ of type FC.

*Proof.* Let $u$ be a non-cone vertex. Then $A_\Gamma=A_{\Gamma\setminus u}*_{A_{\mathrm{lk}(u)}}A_{\mathrm{st}(u)}$. Both inclusions are proper by van der Lek's theorem, since distinct vertex sets give distinct standard parabolics. So the action on the Bass–Serre tree $T_u$ is minimal (Minasyan–Osin, Lemma 4.14).

A finite normal subgroup $K$ fixes a vertex (Serre). Its fixed subtree is invariant under $A_\Gamma$, by normality, so by minimality it is all of $T_u$. Hence $K\le A_{\mathrm{lk}(u)}$. Intersecting over all non-cone $u$ and using van der Lek's intersection theorem $A_X\cap A_Y=A_{X\cap Y}$ gives $K\le A_{\bigcap_u\mathrm{lk}(u)}$. A non-cone $u\notin\mathrm{lk}(u)$, and every cone vertex lies in every link, so $\bigcap_u\mathrm{lk}(u)=C$.

Torsion-freeness in the listed cases comes from the $K(\pi,1)$ theorems:
- Deligne for spherical type;
- Charney–Davis for FC and 2-dimensional types;
- Paolini–Salvetti for affine type.

Any rank-3 clique is spherical or 2-dimensional. $\square$

**Theorem 5.** Let $\mathcal K$ be the class of Artin groups each of whose non-spherical irreducible components is one of:
- (i) non-complete, with torsion-free cone parabolic;
- (ii) 2-dimensional;
- (iii) of affine type.

For $A\in\mathcal K$ the following are equivalent:
1. $A$ is C\*-simple;
2. $A$ has unique trace;
3. $A$ has trivial amenable radical;
4. $A$ is ICC;
5. $Z(A)=1$;
6. $A$ has no spherical irreducible component.

The class $\mathcal K$ contains all Artin groups of type FC. A complete irreducible FC graph is spherical, and an FC cone parabolic is spherical. In particular it contains every coherent Artin group, i.e. every group satisfying condition 4 of the repository note ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups, since every clique there carries at most one label $>2$ and is therefore spherical.

*Proof.* The chain 1⇒2⇒3⇒(4 and 5) is general: (BKKO) 1.3, and the FC-centre and the centre are amenable normal subgroups. For 5⇒6: an irreducible spherical component has infinite cyclic centre (Brieskorn–Saito, Deligne), which is central in $A$.

For 6⇒1, each non-spherical irreducible component is acylindrically hyperbolic:
- (i) by Kato–Oguni (arXiv 2406.09432; non-complete irreducible Artin groups);
- (ii) by Vaskou (2-dimensional irreducible of rank at least 3; in rank 2, 2-dimensional components are dihedral and hence spherical);
- (iii) by Calvez (Euclidean Artin–Tits groups).

Each component has trivial finite radical: in case (i) by Lemma 5.1, in cases (ii) and (iii) by torsion-freeness. So each is C\*-simple by (DGO). A finite direct product of C\*-simple groups is C\*-simple by (BKKO) 1.4. Take $N=G_1$; then $C_G(N)=Z(G_1)\times G_2=G_2$. $\square$

**Corollary 6.** For $A\in\mathcal K$, the amenable radical of $A$ equals $Z(A)$, the product of the centres of the spherical components, and $A/Z(A)$ is C\*-simple.

*Proof.* $A/Z(A)=\prod_{\text{sph}}A_i/Z(A_i)\times\prod_{\text{non-sph}}A_j$. A rank-one factor $A_i/Z(A_i)$ is trivial. For rank at least 2, $A_i/Z(A_i)$ is acylindrically hyperbolic by Calvez–Wiest (*Acylindrical hyperbolicity and Artin–Tits groups of spherical type*, Geom. Dedicata 2017).

Its finite radical is trivial. Indeed, let $N$ be a finite normal subgroup with preimage $\tilde N$. Then $\tilde N$ is torsion-free and virtually $\mathbb Z$, hence $\tilde N=\langle x\rangle$ with $x^k$ generating $Z(A_i)$. Conjugation acts on $\langle x\rangle$ by $\pm1$. The sign $-1$ would invert the central element $x^k$, which is impossible. So $x$ is central and $N=1$.

Hence every factor is C\*-simple, and so is the product, by (BKKO) 1.4. If $R$ is the amenable radical, then $R/Z(A)$ is an amenable normal subgroup of a C\*-simple group, hence trivial. $\square$

*Status remark.* Theorem 5 and Corollary 6 are assembled from published acylindrical-hyperbolicity theorems. My only addition is Lemma 5.1, which removes the finite-radical issue for non-complete graphs without assuming torsion-freeness of the whole group. The general classification, for irreducible non-spherical Artin groups with complete graph in rank at least 4 that are neither 2-dimensional nor affine, remains open. It would imply the open trivial-centre conjecture for that class (see Q1).

## What is new relative to the sources

1. **Theorem 1.** Our braid note gives undecidability of membership, identity and group problems. Mikhailova-type results give undecidable membership. Classical Adian–Rabin concerns Markov properties of finitely presented groups, and C\*-simplicity is not Markov, since every group embeds in a C\*-simple group and in a non-C\*-simple one. The new ingredient is the graph-of-$\varphi$ trick: it turns the membership dichotomy into $F_r\times\mathbb Z$ versus a torsion-free acylindrically hyperbolic group, inside a fixed $B_4$. I know of no prior undecidability result for C\*-simplicity or unique trace of subgroups of a fixed braid or linear group.
2. **Theorem 2.** It uses only standard tools. The contrast with membership in $F_2\times F_2$ and the 3/4-strand threshold appear to be new observations.
3. **Theorem 3.** The closest known results are:
   - the commutative many-function theorem in the repository note CrossBranchResolutions/HANNER, and the Jenkins–Tkocz $p\ge2$ case;
   - Ball–Carlen–Lieb, two-function real Hanner in $S_p$ for $p\le4/3$ and $p\ge4$;
   - Heinävaara's later partial extension for two functions.

   None treats the many-function complex Schatten form. The failure on $[1,4/3]$ shows the many-function complex form is strictly stronger than two-function real Hanner there.
4. **Proposition 4.** The Rademacher check is elementary. It is included to locate the obstruction.
5. **Theorem 5 and Corollary 6.** The closest known results are Kato–Oguni, Vaskou, Calvez, Chatterji–Martin, Charney–Morris-Wright and Calvez–Wiest, combined with DGO. Lemma 5.1 is a small new step.

## Enumeration-only data

All in C++ (`g++ -O2 -std=c++17`), each run under two minutes; programs are kept beside this report.

- `schatten_hanner.cpp`, output in `schatten_hanner.out`: random search plus hill climbing over complex $2\times2$ and $3\times3$ matrices. For $n=2$ functions, no violation of (H) beyond quadrature error, about $10^{-4}$, at $p\in\{1,1.2,4/3,1.5,1.7,1.9,2.5,3\}$. For $n=3$, $d=2$, violations of 3.4% at $p=1$ and 0.4% at $p=2.5,3$.
- `schatten_hanner_n3.cpp`, output in `schatten_hanner_n3.out`: re-evaluating the optimizers on a $200\times200$ phase grid confirms ratios 0.9626 ($p=1$), 0.9905 ($p=1.5$) and 0.9972 ($p=1.9$). The diagonal (commuting) control gives ratios $\ge1-10^{-4}$, consistent with the commutative theorem.
- `pauli_check.cpp`, output in `pauli_check.out`: the Pauli triple $\sigma_x,\sigma_y,\sigma_z$, i.e. $n=3$, $N=2$ in Theorem 3, on a $1000^2$ grid. Ratios:

  | $p$ | 1 | 4/3 | 1.5 | 1.9 | 2 | 2.5 | 3 | 4 | 6 |
  |---|---|---|---|---|---|---|---|---|---|
  | ratio | 0.9575 | 0.9702 | 0.9778 | 0.9959 | 1 | 1.0155 | 1.0209 | 1 | 0.871 |

  So already three $2\times2$ matrices appear to violate (H) on all of $[1,2)\cup(2,4)$. This is not proved for fixed $n=3$, only for large $n$.
- `clifford_check.cpp`, output in `clifford_check.out`: Monte Carlo evaluation of the exact formula of Theorem 3 for $n=3,5,10,40,200$. It matches the Pauli grid values at $n=3$ and approaches $\rho(p)$ as $n$ grows.

## Open questions

- **Q1.** Is every irreducible non-spherical Artin group with complete defining graph C\*-simple? A positive answer gives the trivial-centre conjecture for that class. Already open: rank-4 complete graphs with all labels 3 except hyperbolic configurations that are neither affine nor 2-dimensional.
- **Q2.** Is $\{(g_1,\dots,g_k)\in B_4^k:\langle g_i\rangle\text{ C\*-simple}\}$ in $\Pi^0_1$, so that Theorem 1 is sharp? Equivalently for linear groups: is "trivial amenable radical" co-c.e. for f.g. subgroups of $B_4$?
- **Q3.** Is C\*-simplicity decidable for f.g. subgroups of every coherent Artin group, extending Theorem 2 beyond $B_3$ and $F_2\times F_2$? Is it decidable in $F_2\times F_2\times F_2$?
- **Q4.** Does the two-function Steinhaus Hanner inequality $\mathbb E\|A+\xi B\|_p^p\ge\mathbb E\,|\|A\|_p+\xi\|B\|_p|^p$ hold in $S_p$ for $1\le p\le2$? Numerically no counterexample was found.
- **Q5.** Does the many-function Steinhaus Hanner inequality hold in $S_p$ for $p\ge4$, in the $\le$ direction? Theorem 3 is consistent with this.
- **Q6.** Does the Pauli triple violate (H) for every $p\in[1,2)\cup(2,4)$? This would need a hand proof for fixed $n=3$.

## Credits

- Breuillard, Kalantar, Kennedy, Ozawa: Theorems 1.3, 1.4, 1.6 (the last due to Poznansky).
- Dahmani, Guirardel, Osin: Theorem 2.32.
- Minasyan, Osin: Theorem 2.12 and Lemma 4.14.
- Kazachkov: arithmetic realization and terminal freeness, arXiv 2611.37215, treated as established.
- Koberda: RAAGs in mapping class groups.
- Bigelow, Krammer: linearity of braid groups.
- Akimenkov: $F_2\times F_2$ in $B_4$.
- Mikhailova: membership in $F_2\times F_2$.
- Stallings: foldings.
- Gordon, Wise, Droms: coherence criteria.
- Jankiewicz, Schreve: RAAGs in Artin groups.
- van der Lek: parabolic subgroups.
- Serre: fixed points of finite groups on trees.
- Brieskorn, Saito, Deligne: spherical Artin groups.
- Charney, Davis: $K(\pi,1)$ for FC and 2-dimensional types.
- Paolini, Salvetti: affine $K(\pi,1)$.
- Kato, Oguni: arXiv 2406.09432.
- Vaskou: acylindrical hyperbolicity of 2-dimensional Artin groups.
- Calvez: Euclidean Artin–Tits groups.
- Calvez, Wiest: central quotients of spherical type.
- Chatterji, Martin: FC type.
- Charney, Morris-Wright: non-join graphs.
- Jenkins, Tkocz: arXiv 2207.09122.
- Ball, Carlen, Lieb: sharp uniform convexity and smoothness inequalities for trace norms.
- Heinävaara: Schatten-class Hanner.
- Jordan, Wigner: Clifford representations.
- Repository notes used: IdentityAndGroupProblemsAreUndecidableInFourStrandBraids (Sections 2–5), ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups (Section 4 and condition 4), CrossBranchResolutions/HANNER.
