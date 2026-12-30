# Simultaneous linear sections and generalized jets of smooth complete intersections

Work over an algebraically closed field of characteristic zero. Let $f_1,\ldots,f_c$ be homogeneous of degrees $d_i\ge2$ on $V=k^n$, with $\max d_i\ge3$, cutting out a smooth projective complete intersection of codimension $c$. Write $M=k^m$ and
$$
 B(t)=\sum_i\binom{t+d_i-2}{d_i-1},\qquad
 h=\#\{i:d_i=\max_j d_j\}.
$$

**Theorem.** If $n\ge B(m)-m+1+c-h$, then the map
$$
 \Phi: \operatorname{Hom}(M,V)\longrightarrow
 \bigoplus_i\operatorname{Sym}^{d_i} M^*,\qquad T\longmapsto (f_i\circ T)_i
$$
is dominant. More precisely the locus of nonsurjective differential has codimension at least $n-B(m)+m-c+h$.

For one hypersurface this gives $n\ge\binom{m+d-2}{d-1}-m+1$. In the notation of [Starr, Theorem 1.1 and Question 1.2](https://arxiv.org/abs/math/0607133), take projective dimensions $N=n-1$ and $k'=m-1$. This yields the sufficient bound $N\ge\binom{d+k'-1}{k'}-k'-1$ for dominance on moduli, saving $2k'$ compared with the displayed bound of that theorem. Indeed injective maps form a dense open, and passing to projective sections and quotienting by changes of coordinates preserves dominance. The argument gives no claim of optimality.

## The pencil estimate

Write $F=(f_i)_i$. For $a\in k^c$ nonzero set
$$
 Z_a=\{x\in V: \textstyle\sum_i a_i\,df_i(x)=0\}.
$$
We claim that the projective parameter locus $[a]$ with $\dim Z_a\ge u$ has dimension at most $c-1-u$ for every integer $u\ge0$.

Indeed the closed rank locus $R_j=\{x: \operatorname{rank} dF_x\le j\}$ for $0\le j<c$ is conical, and its intersection with $F^{-1}(0)$ is the origin by smoothness and the codimension hypothesis. The map $F$ on $R_j$ is finite. In its reduced graded coordinate ring the quotient by the positive-degree elements $f_i$ has finite dimension. Lifting homogeneous vector space generators of the quotient gives module generators over $k[f_1,\ldots,f_c]$ by induction on degree. Each component of $R_j$ therefore has dimension at most $j$, since the generic differential on that component has rank equal to the image dimension in characteristic zero. In the incidence $(x,[a])$ with $x\in Z_a$, the stratum of rank $j$ thus contributes at most $j+c-j-1=c-1$ dimensions. Taking fibres in $[a]$ proves the claim.

## A single contraction

Put $E=\bigoplus_i\operatorname{Sym}^{d_i-1} M$. For $T$ write $K_T\subset E$ for the kernel of
$$
 w\longmapsto \sum_i \langle w_i,df_i(T\,\cdot)\rangle\in V^*,
$$
pairing symmetric powers in the $M$ variables. Fix an $s$-plane $S\subset M$, $1\le s\le m$, and put $E_S=\bigoplus_i\operatorname{Sym}^{d_i-1} S$. The incidence of $(T,[w])$ with $[w]\in\mathbb P(E_S)$ and $w\in K_T$ has dimension at most
$$
                   nm-n+B(s)-1+c-h.                       \tag{1}
$$

Stratify by the largest degree $D$ with some active $w_i$ for $d_i=D$, and let $b$ be the number of indices of degree $D$. The space allowing only degrees at most $D$ has dimension $B_{\le D}(s)$ defined by the corresponding subsum. Choose $l\in M^*$ such that the vector
$$
 a_i=\langle w_i,l^{D-1}\rangle\quad(d_i=D),\qquad a_i=0\quad(d_i\ne D)
$$
is nonzero. A finite list of $l$ suffices, by spanning with pure powers. On each such chart $w\mapsto a$ is induced by a surjection onto the coordinate $b$-space. Stratify further by $u=\dim Z_a$. The pencil estimate bounds the codimension imposed on $[w]$ from below by $\max(0,u-c+b)$, even when the coordinate $b$-space is special.

Write $T=T'+v\otimes l$, with $T'$ in a fixed linear complement. For fixed $T'$ and $w$, the equations in $v$ have degree-$(D-1)$ parts $\sum_i a_i df_i(v)$. Thus their affine solution set has dimension at most $u$. Indeed the closure of any positive-dimensional component meets infinity in a set of dimension one less, contained in $\mathbb P Z_a$. Counting parameters now gives the upper bound
$$
 nm-n+B_{\le D}(s)-1+u-\max(0,u-c+b)
 \ \le\ nm-n+B_{\le D}(s)-1+c-b.
$$
If $D$ is maximal then $b=h$. Otherwise the omitted highest-degree terms already cost at least $h$ dimensions. This proves (1).

## The support of the obstruction

A nonzero functional $\lambda=(\lambda_i)\in\bigoplus_i\operatorname{Sym}^{d_i}M$ annihilating $d\Phi_T$ satisfies
$$
 W_\lambda:=\{(\iota_l\lambda_i)_i:l\in M^*\}\subset K_T,
$$
by testing variations $v\otimes l$. Here contraction is dual to multiplication by $l$. If $s=\dim W_\lambda$, the annihilator in $M$ of the kernel of this contraction map is an $s$-plane $S$. Each $\lambda_i$ belongs to $\operatorname{Sym}^{d_i} S$, as seen in coordinates adapted to the kernel. Consequently $W_\lambda\subset E_S$ and $s\ge1$.

Allowing $S$ to vary in (1) costs $s(m-s)$ dimensions. Over every such bad $T$ of support size $s$ the fibre in $(S,[w])$ contains at least the projective $(s-1)$-space $\mathbb P W_\lambda$ with $S$ fixed. Thus this locus of $T$ has codimension at least
$$
                 n-B(s)-s(m-s)+s-c+h.
$$
For $t\ge1$, $B(t+1)-B(t)\ge t+1$ because some degree is at least three. Hence $B(m)-B(s)\ge(m-s)(s+1)$, proving the asserted codimension. Full differential rank at a general point gives dominance.

## Application to generalized jets

Take $r\ge2$ and $m=\sum_i d_i^r$. Suppose $n\ge B(m)-m+1+c-h$. For the affine cone $X$ and **every** finite local $k$-algebra $A$ of residue field $k$ and embedding dimension at most $r$, the scheme $J_A(X)$ of $A$-points is an integral complete intersection of dimension $(n-c)\dim_k A$. Its fibre above the origin has codimension at least
$$
 U=\sum_i\sum_{s\in\{0,\ldots,d_i-1\}^{r-1}}\max_j s_j .
$$

Indeed fix $A$ of length $L$. By [Sharp thresholds for iterated jets, Theorem 1 and §§1–2](../JetThresholdsAndApplications/SharpJets.md), a nonempty open of tuples on $M$ satisfies the origin-fibre bound $(m-c)L-U$. Dominance gives an injective $T$ meeting this open. Restricting the origin fibre on $V$ to $T(M)\otimes A$ costs at most $(n-m)L$ dimensions on every component since the fibre is homogeneous and all components contain zero. The result is exactly the origin fibre for the restricted equations, giving the desired bound on $V$. This argument may choose a different $T$ for each $A$.

The cone is integral and smooth off the origin by projective smoothness and intersection of any two putative projective components in these dimensions ($n\ge2c+1$). Over its smooth part the mapping scheme is smooth and irreducible of dimension $(n-c)L$ by successive lifts through one-dimensional socle extensions. Each component has at least that dimension by the $cL$ equations, so $U\ge1$ excludes any component over zero. Expected codimension and generic smoothness imply a reduced complete intersection.

Individual power truncations in $r$ parameters give the iterated jets in [Mustaţă, Question 5.10](https://arxiv.org/abs/1404.7731). For a hypersurface this improves the sufficient linear-section bound by $m-1$ ambient variables. The unrestricted threshold $n=d^r$ in degree at least three is not established here.
