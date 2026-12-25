# Rank-two completions and configurations of points on the projective line

Throughout, $K$ is an arbitrary field. A *binary partial matrix* $M$ on a row set $R$ and a column set $C$ has, at each position, an observed entry $0$ or $1$, or no entry. A *completion* of $M$ over $K$ is a matrix $X\in K^{R\times C}$ of rank at most $2$ that agrees with every observed entry.

## 1. The reduction

For $u,v\in K^2$ put $[u,v]=u_1v_2-u_2v_1$. Then $[gu,gv]=\det(g)[u,v]$ for $g\in GL_2(K)$, and with $J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}$ we have $[u,v]=u^{\mathsf T}Jv$ and $g^{\mathsf T}Jg=\det(g)J$.

The *zero graph* of $M$ has vertex set $R\sqcup C$ and an edge $\{i,j\}$ for each observed $0$ at $(i,j)$; its connected components are the *labels*, and $\lambda(v)$ is the label of the vertex $v$. The *one graph* $H$ has the same vertex set and an edge for each observed $1$.

**Lemma 1.1.** Let $X\in K^{R\times C}$ have rank $2$. The families $(u_i)_{i\in R}$, $(v_j)_{j\in C}$ in $K^2$ with $[u_i,v_j]=X_{ij}$ for all $i,j$ form a single free orbit of $GL_2(K)$ acting by $g\cdot(u,v)=(gu,\det(g)^{-1}gv)$.

*Proof.* Such families correspond bijectively to factorizations $X=AB$ with $A\in K^{R\times2}$ (rows $u_i^{\mathsf T}$) and $B\in K^{2\times C}$ (columns $Jv_j$). As $\operatorname{rank}X=2$, the columns of $A$ form a basis of the column space of $X$ and then $B$ is determined; so the factorizations form one free orbit of $(A,B)\mapsto(Ah^{-1},hB)$, $h\in GL_2(K)$. With $h=(g^{\mathsf T})^{-1}$ this is $u\mapsto gu$ and $v\mapsto J^{-1}g^{-\mathsf T}Jv=\det(g)^{-1}gv$, using $g^{\mathsf T}Jg=\det(g)J$. ∎

**Proposition 1.2.** Assume:

- (h1) every row and every column of $M$ contains an observed $1$, and some observed entry is $0$;
- (h2) the one graph $H$ is connected;
- (h3) there are three labels $\lambda_0,\lambda_1,\lambda_\infty$ such that each pair of them is joined by an observed $1$ (some observed $1$ at $(i,j)$ has $\{\lambda(i),\lambda(j)\}$ equal to that pair).

Let $\mathrm{Valid}(K)$ be the set of maps $\kappa$ from the labels to $\mathbb P^1(K)$ such that

- (i) $\kappa(\lambda_0)=0$, $\kappa(\lambda_1)=1$, $\kappa(\lambda_\infty)=\infty$;
- (ii) $\kappa(\lambda(i))\ne\kappa(\lambda(j))$ for every observed $1$ at $(i,j)$;
- (iii) for every cycle $i_1j_1i_2j_2\cdots i_kj_k$ of $H$ in some fixed cycle basis (rows $i_a$, columns $j_a$, $i_{k+1}=i_1$) and any representatives $\rho_\lambda\in K^2\setminus0$ of the points $\kappa(\lambda)$,
$$\prod_{a=1}^k[\rho_{\lambda(i_a)},\rho_{\lambda(j_a)}]=\prod_{a=1}^k[\rho_{\lambda(i_{a+1})},\rho_{\lambda(j_a)}].\tag{B}$$

Then sending a completion $X$ to the normalized configuration of the lines spanned by its factorization vectors is a bijection from the completions of $M$ over $K$ onto $\mathrm{Valid}(K)$.

*Proof.* Each vertex of the cycle occurs exactly once on each side of (B), so rescaling a representative multiplies both sides by the same factor; (B) does not depend on the representatives.

*Rank.* Let $X$ be a completion. $X\neq0$ by (h1). If $X=ab^{\mathsf T}$ had rank $1$, an observed zero at $(i,j)$ would give $a_ib_j=0$, while the ones in row $i$ and column $j$ give $a_i\neq0\neq b_j$. So $X$ has rank $2$.

*From completions to configurations.* Take a factorization $(u,v)$ of $X$ (Lemma 1.1). Every $u_i$ and $v_j$ is nonzero, since it occurs in a bracket equal to $1$. An observed $0$ means $[u_i,v_j]=0$, i.e. $u_i$ and $v_j$ span the same line; so the line is constant on labels. An observed $1$ forces distinct lines. By Lemma 1.1 the resulting configuration is determined up to $PGL_2(K)$; by (h3) the lines of $\lambda_0,\lambda_1,\lambda_\infty$ are pairwise distinct, and $PGL_2(K)$ acts simply transitively on ordered triples of distinct points, so there is exactly one normalized configuration $\kappa_X$ satisfying (i), and it satisfies (ii). For (iii), choose $(u,v)$ realizing $\kappa_X$ and write $u_i=s_i\rho_{\lambda(i)}$, $v_j=t_j\rho_{\lambda(j)}$. Each one-edge gives $s_it_j[\rho_{\lambda(i)},\rho_{\lambda(j)}]=1$. Multiply these equations over the edges $(i_a,j_a)$ and, separately, over the edges $(i_{a+1},j_a)$ of the cycle: both products of scalars equal $\prod_as_{i_a}\prod_at_{j_a}$, which gives (B). So $\kappa_X\in\mathrm{Valid}(K)$.

*From configurations to completions.* Fix $\kappa\in\mathrm{Valid}(K)$ and representatives $\rho$. We look for scales $s\in(K^\times)^R$, $t\in(K^\times)^C$ with $s_it_j[\rho_{\lambda(i)},\rho_{\lambda(j)}]=1$ on all one-edges; the brackets are nonzero by (ii). Fix a spanning tree of $H$ (by (h2)) and a root scale $\mu\in K^\times$; the tree equations then determine all scales. A non-tree edge closes a fundamental cycle, and the computation above shows that, given the tree equations, its equation holds iff (B) holds for that cycle. The cycle space of $H$ is spanned by any cycle basis, and (B) for a sum of cycles follows from (B) for the summands, so all equations hold. The solutions are exactly $(\mu s^0,\mu^{-1}t^0)$, $\mu\in K^\times$, for one solution $(s^0,t^0)$. The matrix $X_{ij}=[s_i\rho_{\lambda(i)},t_j\rho_{\lambda(j)}]$ has rank $\le2$, equals $1$ at the observed ones, and $0$ at the observed zeros because both ends of a zero have the same label. So it is a completion with $\kappa_X=\kappa$, and replacing $\mu$ by $\mu'$ does not change $X$.

*Injectivity.* If $\kappa_X=\kappa_{X'}=\kappa$, then both $X$ and $X'$ have factorizations of the form $(s\rho,t\rho)$ whose scales solve the same equations, so they differ by some $\mu$ and $X=X'$. ∎

**Remark 1.3 (reading the configuration off a completion).** If rows $i,i'$ span the row space of a completion $X$ and $D(a,b)$ denotes the $2\times2$ minor of $X$ on rows $i,i'$ and columns $a,b$, then $D(a,b)=[u_i,u_{i'}]\,[v_a,v_b]$ (the minor of $U^{\mathsf T}JV$ is $\det U\cdot\det J\cdot\det V$). Hence, for columns $c_\infty, c_0,c_1$ in the labels $\lambda_\infty,\lambda_0,\lambda_1$, the point of column $j$ in the normalized configuration is the cross-ratio
$$\kappa_X(\lambda(j))=\frac{D(j,c_0)\,D(c_1,c_\infty)}{D(j,c_\infty)\,D(c_1,c_0)} .$$
Indeed this expression is invariant under rescaling the $v$'s and under $GL_2(K)$, and for $v_{c_0}=(1,0)$, $v_{c_1}=(1,1)$, $v_{c_\infty}=(0,1)$, $v_j=(1,\tau)$ it equals $(-\tau)\cdot1/(1\cdot(-1))=\tau$.

## 2. Six patterns built from three hexagons

All patterns below have rows $r_1,\dots,r_9$ and columns $c_1,\dots,c_8$, and the same $19$ observed ones:

- hexagon $A$ on the cycle $r_1c_1r_2c_2r_3c_3$: ones at $(r_1,c_1),(r_2,c_1),(r_2,c_2),(r_3,c_2),(r_3,c_3),(r_1,c_3)$;
- hexagon $B$ on the cycle $r_4c_2r_5c_4r_6c_5$: ones at $(r_4,c_2),(r_5,c_2),(r_5,c_4),(r_6,c_4),(r_6,c_5),(r_4,c_5)$;
- hexagon $C$ on the cycle $r_7c_7r_8c_8r_9c_6$: ones at $(r_7,c_7),(r_8,c_7),(r_8,c_8),(r_9,c_8),(r_9,c_6),(r_7,c_6)$;
- the bridge $(r_2,c_6)$.

They share the seven zeros $(r_1,c_6),(r_2,c_7),(r_3,c_1),(r_3,c_8),(r_4,c_6),(r_5,c_7),(r_6,c_1)$, and each of the rows $r_7,r_8,r_9$ has one further zero, in one of the columns $c_3,c_4,c_5$, the three columns being distinct. There are six such patterns, named by which columns carry the zeros of $(r_7,r_8,r_9)$:

| pattern | zeros of $r_7,r_8,r_9$ in columns |
|---|---|
| $M_{11}$ | $c_4,c_5,c_3$ |
| $M_{14}$ | $c_4,c_3,c_5$ |
| $M_{37}$ | $c_5,c_3,c_4$ |
| $M_a$ | $c_5,c_4,c_3$ |
| $M_b$ | $c_3,c_4,c_5$ |
| $M_c$ | $c_3,c_5,c_4$ |

For example $M_{37}$ is (a blank means no observed entry):

| | $c_1$ | $c_2$ | $c_3$ | $c_4$ | $c_5$ | $c_6$ | $c_7$ | $c_8$ |
|---|---|---|---|---|---|---|---|---|
| $r_1$ | 1 | | 1 | | | 0 | | |
| $r_2$ | 1 | 1 | | | | 1 | 0 | |
| $r_3$ | 0 | 1 | 1 | | | | | 0 |
| $r_4$ | | 1 | | | 1 | 0 | | |
| $r_5$ | | 1 | | 1 | | | 0 | |
| $r_6$ | 0 | | | 1 | 1 | | | |
| $r_7$ | | | | | 0 | 1 | 1 | |
| $r_8$ | | | 0 | | | | 1 | 1 |
| $r_9$ | | | | 0 | | 1 | | 1 |

Each pattern has $29$ observed entries.

**Labels.** The zero graph has seven components: $\infty=\{r_3,r_6,c_1,c_8\}$, $0=\{r_1,r_4,c_6\}$, $1=\{r_2,r_5,c_7\}$, $X=\{c_2\}$, and $Y,Z,W$, consisting of $c_3,c_4,c_5$ respectively together with the row among $r_7,r_8,r_9$ whose extra zero lies in that column. Write $\sigma_0,\sigma_1,\sigma_2$ for the labels of $r_7,r_8,r_9$; for $M_{11}$, $(\sigma_0,\sigma_1,\sigma_2)=(Z,W,Y)$, for $M_{14}$ $(Z,Y,W)$, for $M_{37}$ $(W,Y,Z)$, for $M_a$ $(W,Z,Y)$, for $M_b$ $(Y,Z,W)$, for $M_c$ $(Y,W,Z)$.

**Hypotheses.** Every row and column has an observed one, and zeros exist: (h1). The one graph has $17$ vertices and $19$ edges; it is connected, since $A$ and $B$ share $c_2$ and the bridge joins $A$ to $C$: (h2). Its cycle rank is $19-17+1=3$, and the hexagons $A,B,C$ are three independent cycles, so they form a cycle basis. The labels $0,1,\infty$ are pairwise joined by the ones at $(r_2,c_6)$, $(r_1,c_1)$, $(r_2,c_1)$: (h3). So Proposition 1.2 applies.

**Coordinates.** Use $\rho_0=(1,0)$, $\rho_1=(1,1)$, $\rho_\infty=(0,1)$ and $\rho_\tau=(1,\tau)$; then $[(1,a),(1,b)]=b-a$, $[(1,a),(0,1)]=1$, $[(0,1),(1,b)]=-1$. Let $x,y,z,w$ be the coordinates of the labels $X,Y,Z,W$.

*Distinctness (ii).* Reading off the label pairs of the $19$ ones:

| one-edges | condition |
|---|---|
| $(r_2,c_2),(r_3,c_2),(r_4,c_2),(r_5,c_2)$ | $x\notin\{1,\infty,0\}$ |
| $(r_1,c_3),(r_3,c_3)$ | $y\notin\{0,\infty\}$ |
| $(r_5,c_4),(r_6,c_4)$ | $z\notin\{1,\infty\}$ |
| $(r_4,c_5),(r_6,c_5)$ | $w\notin\{0,\infty\}$ |
| $(r_7,c_6),(r_7,c_7)$ | $\sigma_0\notin\{0,1\}$ |
| $(r_8,c_7),(r_8,c_8)$ | $\sigma_1\notin\{1,\infty\}$ |
| $(r_9,c_8),(r_9,c_6)$ | $\sigma_2\notin\{0,\infty\}$ |
| $(r_1,c_1),(r_2,c_1),(r_2,c_6)$ | frame pairs, automatically distinct |

In particular $x,y,z,w$ are finite.

*Balance (iii).* With $i_1j_1i_2j_2i_3j_3$ as listed:

- $A$: $[0,\infty][1,X][\infty,Y]=[1,\infty][\infty,X][0,Y]$, i.e. $-(x-1)=-y$: $\;y=x-1$.
- $B$: $[0,X][1,Z][\infty,W]=[1,X][\infty,Z][0,W]$, i.e. $-x(z-1)=-(x-1)w$: $\;x(z-1)=(x-1)w$.
- $C$: $[\sigma_0,1][\sigma_1,\infty][\sigma_2,0]=[\sigma_1,1][\sigma_2,\infty][\sigma_0,0]$, i.e. $(1-\sigma_0)(-\sigma_2)=(1-\sigma_1)(-\sigma_0)$: $\;\sigma_2(\sigma_0-1)=\sigma_0(\sigma_1-1)$.

**Lemma 2.1 (elimination).** For each pattern $\sigma$, the map $X\mapsto(x,z)$ is a bijection from the completions of $M_\sigma$ over $K$ onto
$$C'_\sigma(K)=\{(x,z)\in K^2:\ G_\sigma(x,z)=0,\ x\notin\{0,1\},\ z\ne1,\ \text{and the extra conditions below}\},$$
with inverse given by $y=x-1$, $w=x(z-1)/(x-1)$:

| $\sigma$ | $G_\sigma(x,z)$ | extra conditions |
|---|---|---|
| $M_{11}$ | $x^2z-x^2-xz^2+2x-1$ | $z\ne0$, $xz\ne2x-1$ |
| $M_{14}$ | $xz^2-x^2z+xz+x-2z$ | $x\ne2$, $z\ne0$ |
| $M_{37}$ | $xz^2-x^2z+x^2-2x+z$ | $x\ne2$, $z\ne0$, $xz\ne2x-1$ |
| $M_a$ | $x^2z-2x^2-xz^2+xz+2x-1$ | $xz\ne2x-1$ |
| $M_b$ | $1-z$ | $x\ne2$ |
| $M_c$ | $(x-1)(2x-2z-1)$ | $x\ne2$, $z\ne0$, $xz\ne2x-1$ |

*Proof.* By Proposition 1.2 the completions correspond to $(x,y,z,w)\in K^4$ satisfying the distinctness conditions and the three balance equations. Since $x\ne1$, the equations of $A$ and $B$ are equivalent to $y=x-1$ and $w=x(z-1)/(x-1)$. Then $y-1=x-2$ and $w-1=(xz-2x+1)/(x-1)$. Substituting, $(x-1)\big(\sigma_2(\sigma_0-1)-\sigma_0(\sigma_1-1)\big)$ equals:

- $M_{11}$ ($\sigma=(z,w,y)$): $(x-1)^2(z-1)-z(xz-2x+1)=x^2z-x^2-xz^2+2x-1$;
- $M_{14}$ ($\sigma=(z,y,w)$): $x(z-1)^2-z(x-2)(x-1)=xz^2-x^2z+xz+x-2z$;
- $M_{37}$ ($\sigma=(w,y,z)$): $z(xz-2x+1)-x(z-1)(x-2)=xz^2-x^2z+x^2-2x+z$;
- $M_a$ ($\sigma=(w,z,y)$): $(x-1)(xz-2x+1)-x(z-1)^2=x^2z-2x^2-xz^2+xz+2x-1$;
- $M_b$ ($\sigma=(y,z,w)$): $x(z-1)(x-2)-(x-1)^2(z-1)=(z-1)\big(x^2-2x-(x-1)^2\big)=1-z$;
- $M_c$ ($\sigma=(y,w,z)$): $(x-1)\big(z(x-2)-(xz-2x+1)\big)=(x-1)(2x-2z-1)$.

The distinctness conditions translate as follows: $y\ne0\iff x\ne1$; $y\ne1\iff x\ne2$; $w\ne0$ and $w\ne\infty$ hold automatically given $x\notin\{0,1\}$, $z\ne1$; $w\ne1\iff xz\ne2x-1$. The conditions $\sigma_0\notin\{0,1\}$, $\sigma_1\ne1$, $\sigma_2\ne0$ give the extra conditions of the table (for $M_{11}$: $z\ne0$, $w\ne1$, $y\ne0$; for $M_{14}$: $z\ne0$, $y\ne1$; for $M_{37}$: $w\ne1$, $y\ne1$, $z\ne0$; for $M_a$: $w\ne1$; for $M_b$: $y\ne1$; for $M_c$: $y\ne1$, $w\ne1$, $z\ne0$). ∎

## 3. The three rational patterns

**Proposition 3.1.** For every field $K$:

- (a) The completions of $M_a$ correspond bijectively to $m\in K\setminus\{0,1\}$ with $m^2-m+1\ne0$, via $m=(z-1)/(x-1)$, $x=-1/(m(m-1))$, $z=1+m(x-1)$.
- (b) $M_b$ has no completion.
- (c) If $\operatorname{char}K=2$, $M_c$ has no completion. Otherwise its completions correspond bijectively to $x\in K\setminus\{0,1,2,\tfrac12,\tfrac32\}$, via $z=x-\tfrac12$.

*Proof.* (a) Put $d=x-1$ and $z=1+md$. Then $G_a=x^2(z-2)-xz(z-1)+2x-1=x^2(md-1)-xmd(1+md)+2x-1=xmd^2-xm^2d^2-d^2=-d^2(m^2x-mx+1)$. So for $x\ne1$, $G_a=0$ iff $xm(m-1)=-1$, which forces $m\notin\{0,1\}$ and $x=-1/(m(m-1))\ne0$. Now $x\ne1\iff m^2-m+1\ne0$; $z\ne1\iff m\neq0$ (given $x\ne1$); and $w=xm=-1/(m-1)$, so $w\ne1\iff m\ne0$.
(b) $G_b=1-z$ while $z\ne1$ is required.
(c) Here $x\ne1$, so $2x-2z-1=0$. In characteristic $2$ this reads $1=0$. Otherwise $z=x-\frac12$; the conditions are $x\notin\{0,1,2\}$, $z\notin\{0,1\}$ (i.e. $x\notin\{\frac12,\frac32\}$) and $xz\ne2x-1$, i.e. $2x^2-5x+2=(2x-1)(x-2)\ne0$, which is already implied. ∎

**Corollary 3.2.** Over $\mathbb F_q$, $q=p^k$, the numbers of completions are
$$N_a(q)=\begin{cases}q-4,&q\equiv1\ (3)\\ q-2,&q\equiv2\ (3)\\ q-3,&3\mid q\end{cases}\qquad N_b(q)=0,\qquad N_c(q)=\begin{cases}q-5,&p\ge5\\ q-3,&p=3\\ 0,&p=2.\end{cases}$$

*Proof.* The roots of $m^2-m+1$ are never $0$ or $1$. If $p\ne3$ they are the roots of $(m^3+1)/(m+1)$ other than $-1$ (note $m=-1$ gives $3\ne0$), i.e. the elements of order $6$ of $\mathbb F_q^\times$ for odd $q$, and the elements of order $3$ for even $q$; there are $2$ if $q\equiv1\pmod3$ and none if $q\equiv2\pmod 3$. If $p=3$, $m^2-m+1=(m+1)^2$ has one root. For $M_c$: the five values $0,1,2,\frac12,\frac32$ are distinct for $p\ge5$, and for $p=3$ they reduce to $\{0,1,2\}$ ($\frac12=2$, $\frac32=0$). ∎

The patterns $M_{11}$, $M_{14}$, $M_{37}$ lead to elliptic curves; see [Pattern eleven](PatternElevenAndElevenTorsion.md) and [Patterns fourteen and thirty-seven](PatternsFourteenAndThirtySeven.md).
