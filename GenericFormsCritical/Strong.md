# Strong Lefschetz in every characteristic for sufficiently many general forms

Let $k$ be an infinite field, $n\ge3$, $s=n-2$ and $c=\lceil(s+1)/2\rceil$. Put
$$
 N(j)=\binom{j+s}{s},\qquad P(j)=\binom{j+s+1}{s+1},
$$
both zero for $j<0$.

**Theorem.** Fix $0\ne x\in R_1$ in $R=k[x_1,\ldots,x_n]$. For every $d\ge1$ and
$$
 r\ge C=P(c+1)=\binom{n+c}{n-1},
$$
the quotient $A$ by $r$ general degree-$d$ forms has the strong Lefschetz property with Lefschetz element $x$. Thus every map $x^a:A_{T-a}\to A_T$ for $a\ge1$ has maximal rank, simultaneously. The bound is independent of $d$ and the characteristic.

Our proof studies the catalecticant pairing one power of $x$ at a time. For the compression and product estimates we use [the basic argument](Proof.md) and [the all-degree result](AllDegrees.md).

## Reduction to truncated multiplication

Write $R=S[x]$ where $S$ has $s+1$ variables. Thus $N$ counts the monomials in $S$ and $P$ counts those in $R$. We have $P(c+1)\ge 2^{s+1}$, since the factors in
$$
 \frac{P(2v+c+1)}{P(v)}
 =\prod_{j=1}^{s+1}\frac{2v+c+1+j}{v+j}
$$
give a ratio decreasing to $2^{s+1}$ by the scalar test (2) of [AllDegrees](AllDegrees.md) in dimension parameter $s+1$. Indeed $2(c+1)\ge s+2$. Hence the quotient vanishes from $2d-1$ onwards by that theorem. Also, if $d\le T<2d$ and $h=2d-T<c$, then with $e=T-d$ we have $P(T)/P(e)\le P(2e+c+1)/P(e)\le C$, so the quotient vanishes there as well.

For $T<d$ multiplication by $x^a$ is injective, and for $a>T$ the source is zero. It remains to consider $1\le a\le T$, $d\le T<2d$ and $h\ge c$. Write $B=R/(x^a)$. We will prove maximal rank for
$$
 M:B_e^r\longrightarrow B_T,\qquad (g_j)\longmapsto\sum_j f_jg_j.
$$
Surjectivity gives $(A/x^a A)_T=0$. Injectivity implies that in any equality $x^a g=\sum_j f_jg_j$ in $R_T$, each $g_j$ is divisible by $x^a$, so $g$ belongs to the ideal. Either case proves the required rank.

## Filtered catalecticants

Work over an algebraic closure. For $\lambda\in B_T^*$, also viewed as an element of $R_T^*$, write $\lambda_b$ for its component on $x^b S_{T-b}$ for $0\le b<a$. All higher components are zero. For $0\le i\le e$, $0\le j\le d$, let $p_{ij}$ be the rank of the multiplication pairing defined by $\lambda$ on
$$
 x^i R_{e-i}\times x^j R_{d-j}.
$$
Set $p_{e+1,j}=0$. Stratify the space of functionals by all these ranks. On each stratum write
$$
 k_i=p_{i0}-p_{i+1,0},\quad
 u_i=N(e-i)\quad(0\le i\le I=\min(e,a-1)),\qquad
 v_b=N(T-b)\quad(0\le b<a).
$$
Then $0\le k_i\le u_i$ and $\sum_i k_i=p_{00}=k_*$, the rank on $B_e\times B_d$.

For a given $b$ choose $i$ with
$$
 0\le i\le\min(I,b),\qquad h+2i-b\ge c\quad\text{or}\quad i=e, \tag{1}
$$
where the index bounds apply in both cases. Set $j=b-i$. These conditions imply $0\le j\le d$. We claim that with $\lambda_{b+1},\ldots,\lambda_{a-1}$ fixed, the possible components $\lambda_b$ have dimension at most
$$
 v_b k_i/u_i. \tag{2}
$$

Indeed, the pairing with rank $p_{ij}$ is the pairing in degrees $E=e-i$ and $D=d-j$ for the functional $\lambda(x^b\,\cdot)$ on $R_{T-b}$. It depends only on the components with index at least $b$. Let $K_E,K_D$ be its kernels and $U,V$ their images on reduction modulo $x$ in $S_E,S_D$. The codimension of $U$ in $S_E$ equals $p_{ij}-p_{i+1,j}$, the dimension contributed by the first row layer modulo all higher row layers. Restricting the column space cannot increase this contribution, since it induces a surjection on the quotients of the two row images. Thus $\operatorname{codim}U\le k_i$.

A tangent variation of $\lambda_b$ in the indicated rank locus annihilates $UV$ by the bordered-minor argument. This calculation applies even if the possible components form a constructible subset, by bounding it inside the locally closed rank locus with higher components fixed. Now $D-E=h+2i-b$ and $V\supseteq U S_{D-E}$ by multiplication of kernels. When $E>0$, (1) gives the normalized product estimate in $S$,
$$
 \dim(UV)\ge\dim(U^2 S_{D-E})\ge v_b\dim(U)/u_i.
$$
For $E=0$ the same inequality is immediate since $U$ is either zero or the constants. This proves (2). Applying the fiber dimension bound from highest to lowest component, the affine stratum has dimension at most
$$
 \sum_{b=0}^{a-1} v_b\min_{i\text{ satisfying }(1)} k_i/u_i. \tag{3}
$$

## Comparing the layers

Write $U_*=\sum_i u_i=\dim B_e$, $V_*=\sum_b v_b=\dim B_T$ and $L=\max(C,V_*/U_*)$. For arbitrary $z_i\ge0$ we prove
$$
 \sum_b v_b\min_{i\in J_b} z_i\le L\sum_i u_i z_i, \tag{4}
$$
where the eligible indices in (1) form a nonempty interval $J_b$ with endpoints
$$
 l_b=\min\{e,\max(0,\lceil(b-h+c)/2\rceil)\},
 \qquad r_b=\min(e,b).
$$
Here $b<a$ ensures the upper endpoint is at most $I$, and $h\ge c$ ensures $l_b\le r_b$.

It suffices to prove that for each interval $[p,q]\subseteq[0,I]$ the sum of $v_b$ over $J_b\subseteq[p,q]$ is at most $L\sum_{i=p}^q u_i$. Indeed, apply this to the disjoint interval components of $\{i:z_i>y\}$ and integrate over $y\ge0$.

If $p=0$ and $q=I$ the assertion follows by definition of $L$. For $p=0$ and $q<I$, only $b\le q$ contribute. The ratios $v_i/u_i$ increase weakly with $i$ since
$$
 \frac{N(T-i)}{N(e-i)}
 =\prod_{j=1}^s\left(1+\frac{d}{e-i+j}\right).
$$
Hence the ratio of the prefix sums is at most $V_*/U_*$, including any extra nonnegative numerator terms beyond $I$.

For $p>0$ charge each contributing $v_b$ to $i=l_b$. For $0<i<e$ the only possible values are $b=h-c+2i-1$ and $b=h-c+2i$. Writing $w=e-i\ge1$, their total is at most
$$
 2N(2w+c+1)\le \frac{2N(c+3)}{N(1)} N(w)\le C u_i.
$$
The first inequality after the displayed upper bound follows from the scalar test for the decreasing ratio with padding $c+1$. The last follows from
$$
 \frac{2N(c+3)}{N(1)P(c+1)}
 =\frac{2(s+c+3)}{(c+2)(c+3)}\le1,
$$
since $s\le2c-1$. If $i=e>0$ the contributing terms have $b\ge T-c-1$, so their sum is at most $\sum_{j=0}^{c+1}N(j)=P(c+1)=Cu_e$. This proves (4).

## Incidence and conclusion

With $z_i=k_i/u_i$, (3) and (4) bound each affine rank stratum by $Lk_*$. A nonzero functional has positive rank since every monomial in $B_T$ factors in the indicated degrees. Projectivization lowers the dimension bound by one. The incidence of tuples in $R_d^r$ and projective functionals annihilating the image of $M$ therefore has dimension at most the maximum over the strata of
$$
 rP(d)-1+(L-r)k_*,
$$
since each generator independently satisfies $k_*$ linear constraints. When $rU_*\ge V_*$, the hypothesis $r\ge C$ gives $r\ge L$, so a general tuple has no projective annihilator. Otherwise $L=V_*/U_*$ and $k_*\le U_*$, so the general projective annihilator has dimension at most $V_*-rU_*-1$ by the fiber dimension theorem. This proves injectivity in the other range.

All the required opens intersect, since only finitely many pairs $(T,a)$ were left after the initial reductions. They are defined by minors over the ground field and have points there by infinitude of the field. This proves the theorem. $\square$