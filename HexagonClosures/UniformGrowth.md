# Uniform maximal growth for the first two blocks above the square

We prove [Conjecture 8.9 of *Growth Exponents of Bounded ℓ-ary Partition Functions*, Hexagon 2612.07617v2](https://hexagonmath.org/pdf/2612.07617v2#page=38) for every base $\ell\ge3$. The main idea is to keep the counts at the ends of the carry interval, as well as the sliding sum of all the counts. At a periodic input the end counts give identities with shifted indices. The signs of the errors in these identities distinguish the maximizing words from arbitrary words.

## Statement

Let $b(n)$ count expansions in powers of $\ell$ with digits from zero to $k$. Put $k=a\ell+r$, $0\le r<\ell$, and $j=a-\ell$. Assume $\ell^2\le k\le\ell^2+2\ell$. The joint spectral radius of the carry matrices equals the largest real root of the polynomial below. The word in the last column attains it, with the spectral radius of the word product raised to the reciprocal of its length. The upper growth exponent $\limsup_{n\to\infty}\log b(n)/\log n$ is the base-$\ell$ logarithm of that root.

| Case | $(j,r)$ | Polynomial | Word |
|---|---|---|---|
| A | $(0,0)$ | $x^4-\ell x^3-2x^2+\ell x-(\ell-1)$ | 01 |
| D | $(1,0)$ | $x^3-(\ell+2)x^2+\ell x-(\ell-1)$ | 1 |
| B | $(1,1)$ | $x^4-(\ell+1)x^3-4x^2+\ell x-(\ell-2)$ | 12 |
| C | $(2,0)$ | $x^4-(\ell+1)x^3-(\ell+5)x^2+(\ell+1)x-(\ell-2)$ | 12 |
| Quadratic | $j<r\le\ell-2$ | $x^2-(a+1)x+\ell-1-r$ | $j+1$ |

For the remaining divisible case $r=\ell-1$ the answer is $a+1$ and every digit attains it. The quadratic cases are also Theorem 8.20 of the cited paper. We include their short carry proof.

## 1. From arbitrary products to cyclic sums

Read target digits from low to high. For target digit $e$ use the matrix

$$
(A_e)_{st}=\mathbf 1_{\{0\le e+\ell t-s\le k\}},
\qquad 0\le s,t\le m=\lceil k/(\ell-1)\rceil-1.
$$

This is the transition from carry $s$ to carry $t$. The state interval is closed since $m+k<\ell(m+1)$. In the larger matrices of the paper, every state above $m$ can only stay or decrease, and a self-loop has weight at most one. Such states do not affect our answer. Indeed the extra block is triangular with products growing at most polynomially by counting strict decreases. A path can enter the closed interval only once, hence its contribution to the exponential growth is bounded by the larger of one and the growth rate there.

The joint spectral radius is the upper limit of the largest norm of a length-$q$ product raised to the power $1/q$, for any fixed matrix norm.

Each row allows $a$ or $a+1$ consecutive outgoing carries. Call a row long if it allows $a+1$, equivalently if $(e-s)\bmod\ell\le r$. For a nonnegative row of counts $f$ let $T=\sum_s f_s$, and use primes for the next step $f'=fA_e$. Then

$$
T'=aT+L_e,\qquad L_e=\sum_{s\ {\rm long}} f_s. \tag{1}
$$

All states communicate. Starting at zero, arbitrary chosen digits from $[0,k]$ in $q$ places give all integer values from zero to $k(\ell^q-1)/(\ell-1)$ by induction using overlapping or adjacent intervals. For large $q$ this includes $t\ell^q$ for every state $t$. Conversely repeated chosen zeros return any state to zero. The zero loop pads lengths. Thus some common length allows a path between any ordered pair, with suitable target digits.

Consequently an upper bound $\lambda_*$ on the normalized spectral radii of **all periodic words** bounds the joint spectral radius. Append a bounded length return path to any entry of a product, making a diagonal entry at least as large in a longer product. A nonnegative matrix has spectral radius at least each diagonal entry, by taking powers. The fixed matrix size then gives the norm bound. Conversely a periodic product supplies a lower bound by repetition. The largest $(0,0)$ entry among length-$q$ products is exactly the maximum of $b(n)$ below $\ell^q$. Arbitrary entries can be bridged to this entry by bounded length paths at both ends. This proves the assertion about the upper exponent as well.

Fix any period of length $p$. Let $\lambda$ be its normalized spectral radius. Row sums give $a\le\lambda\le a+1$. Start with a nonnegative left Perron vector of the period product and extend the rows $f_i$ before digit $e_i$ in both directions by $f_{i+p}=\lambda^p f_i$. All totals are positive. Set

$$
t=1/\lambda,\qquad M_i=T_{i-1},\quad N_i=T_{i-2},\qquad
[X]=\sum_{i=0}^{p-1} t^i X_i.
$$

For any quantity homogeneous of degree one in the counts with periodic digit rules, $[X']=\lambda[X]$ and $[X_{\rm prev}]=t[X]$. In particular $[M]=t[T]$, $[N]=t^2[T]$. In local estimates we omit indices, use primes for time $i+1$, and remember $M'=T$, $N'=M$. Each entry of $f$ is at most $M$.

For $j<r\le\ell-2$, the first $\ell$ children of every parent include exactly $\ell-1-r$ short rows at the next step. Thus $T''\le(a+1)T'-(\ell-1-r)T$. Summing gives the quadratic upper bound. With constant target $e=j+1$ all carries reached from zero stay at most $a+1$ by the transition formula. The first child is zero or one, so after the first $\ell$ children the extra residues are in $[0,j+1]$, all long. Equality holds in the recurrence starting at zero, giving the larger root since the smaller one is less than one and the totals grow. For $r=\ell-1$ all rows are long.

## 2. End counts

In cases A–D the states run from zero to $a+1$, except in B and C at $\ell=3$, where they run to $a+2$. Write

$$
u=f_0,\quad v=f_1,\quad w=f_a,\quad z=f_{a+1},\quad H=f_{a+2},
\qquad D=M-v,\quad E=M-w,
$$

with missing entries zero. Interior entries $f_2,\ldots,f_{a-1}$ all equal $M$, except that in C at base three $f_2=M-I$ for a possible deficit $I$. Put $I=0$ otherwise. These facts and all updates follow from the sliding sum

$$
f'_b=\sum_{e+\ell b-k\le s\le e+\ell b} f_s. \tag{2}
$$

In particular $u'=\sum_{s\le e}f_s$, $D'=\sum_{s>\ell+e} f_s$, $E'=\sum_{s<e-r}f_s$, and $z'=\sum_{s\ge\ell+e-r} f_s$. In the two exceptional cases $H'$ equals $z+H,H,0$ at digits $0,1,2$ respectively. In C at base three $I'=H$ at digit zero and vanishes otherwise.

Call the digits of the proposed word good, and all others bad. We will use residuals $R_i$ defined for a transition from time $i-1$ to time $i$, writing $R'$ for the transition from the current digit to the next. In each case $[R]\ge0$, with equality on the proposed word. When charging a loss at time $i+s$ to time $i$, its weight relative to time $i$ is $t^s$. This remains true across period boundaries by the scaling of the rows.

## 3. Case D, the constant digit one

Put $d=2M-L_e$ and let $k_0=u+z$ at digit one and zero otherwise. Here and below the local symbols $d,k_0$ are counts. At digit one $d=D+E$. At bad digits $d$ is $M-u$ for zero, $M-z$ for two and $M$ otherwise. Let $b=t/(1-t)\le1/3$ and set

$$
R'=d'-k_0+b(k_0'-k_0-2M+d).
$$

For two good digits, (2) gives $d'=u+z$ and $k_0'=u+z+2M-D-E$, so $R'=0$.

For a good digit followed by a bad one, $d'\ge(a-2)M$ since $u'=u+v$, $z'=w+z$ and the other entries include the $a-2$ interior entries of $f$. More precisely $d'\ge(a-2)M+\min(u+v,w+z)$, so $d'-k_0\ge(a-3)M$ because $u,z\le M$. To bound the whole residual when $d'=T-u'$, write

$$
R'=(a-2)M+w-u-b(u+z+v+w)
\ge(a-3-3b)M\ge0.
$$

The other end interchanges $u,z$ and $v,w$, and $d'=T$ only increases the bound.

For two bad digits $d'\ge M$. Indeed $T-u'$ includes $f_\ell=M$ since $e<\ell$, and $T-z'$ includes $f_{\ell-1}=M$. Hence $R'\ge(1-2b)M$. Finally, after a bad digit zero and before a good digit, $k_0'=u+M+w+z\ge2M$, since $u+w\ge M$ by applying (2) at the preceding step (the two sums cover every incoming state). After a bad digit $e\ge2$ before a good digit, $d'\ge u+v$ and $k_0'\ge u+v+M$. From (2), $D\le2N$ so $v\ge M/2$. This again gives $R'\ge0$.

Summation yields $(1+bt)[d]\ge2bt[M]$. Substituting $[d]=(a+2t-\lambda)[T]$ gives the cubic in the table evaluated at $\lambda$ at most zero.

## 4. Case A, the pair zero and one

Put $\beta=L_e-M$ and $d=N-\beta$. At digit zero set $(k_0,S,O)=(u,E,z)$ and at one set $(k_0,S,O)=(z,D,u)$. Then $\beta=k_0-S$. At bad digits set all three counts to zero, again giving $\beta=k_0-S=0$. Put $b=t/(1-t^2)$ and $c=t^2/(1-t^2)$, so $b=t(1+c)$, $c=bt$. Define

$$
R'=d'-S+b(S'-O)+c(O'-k_0).
$$

When good digits alternate, (2) gives $d'=S$, $S'=O$, $O'=k_0$. For example after zero we have $u'=u$, $D'=z$, $E'=0$, $z'=w+z$. After one we have $u'=u+v$, $D'=0$, $E'=u$, $z'=z$. Thus $R'=0$ on alternating pairs. Repeating a good digit gives

$$
R'=(1+c)(M-S-k_0)-(b-c)O. \tag{3}
$$

If the preceding digit was good, $M-S-k_0\ge O$. For current zero after zero this follows from $S=0$ and $u+z\le M$, since the preceding row has disjoint contributions from indices zero and $a,a+1$. For current zero after one, write the previous row with index $-$, so $S=u_-$, $u=u_-+v_-$ and $z=z_-$. Now $M=T_-\ge\ell N+v_-+z_-$ and $u_-\le N$. This proves the bound. Reflection $s\mapsto a+1-s$ exchanges digits zero and one in (2), giving the other two cases.

At a bad digit $R$ is at least

$$
N(1-1/\ell-b-c)
$$

if preceded by two good digits, since the preceding $S$ is at most $N/\ell$ (it is zero or one entry from two steps back). If preceded by a bad digit it is $N$. If preceded by a good digit immediately following a bad one we will account for the possible subtraction of that good digit's $S$ below. Even after paying the two terms involving $O,k_0$, the bound with this subtraction removed is at least $N(1-b-c)$.

To check the charges, start at a bad digit $e\ge2$. Then $D'=z'=0$, $u'-E'=f_e=M$. For a following one we have $R'\ge0$, $S'=0$, and (3) at a further one is nonnegative since $k_0'=0$. For a following zero we have $R'=bS'$ with $S'=E'$. This pays the entire subtraction $-S'$ at a subsequent bad digit in discounted units. For a subsequent zero, (3) gives $R''\ge-(1+c)S'$ since $u'\le M'$ and $O'=0$. Since $b=t(1+c)$, this loss is fully paid as well. All charges are disjoint and $1-1/\ell-b-c\ge1-1/\ell-1/(\ell-1)>0$. Thus $[R]\ge0$.

Multiplying the summed identity by $t$ gives $t[R]=[d]-t[S]+b([S]-t[O])+c([O]-t[k_0])$. Thus the sum simplifies to $[d]-ct[\beta]\ge0$, using $k_0=\beta+S$ and the shifts. Equivalently

$$
(1-t^2+t^3)[d]\ge t^3[N].
$$

With $[d]=(a+t+t^2-\lambda)[T]$ this gives the quartic in row A evaluated at $\lambda$ at most zero.

## 5. Case B, the first pair one and two

Use the same $b=t/(1-t^2)$ and $c=bt$ as in Section 4. Here $a\ge4$, so $b\le4/15$ and $c\le1/15$. Write $U=u+H$, $Z=z$. Even in base three $H\le M/3$, since $H'\le M+H$, $M'\ge4M$ and we can take the maximum of $H/M$ around the cycle. Also $D'\le2M+H$ by (2), so $v\ge5M/12\ge H$.

Put $\beta=L_e-3M$, $d=2N-\beta$. At the two good digits use

$$
\begin{array}{c|cccc}
e& k_0&O&S&P\\ \hline
1&U&Z&D&E\\
2&Z&U&E&D
\end{array}
\qquad\text{so that}\qquad
\beta=k_0-S-P.
$$

At a bad digit use $P=O=0$ and retain the actual $\beta$. For $\ell\ge4$, $\beta+M$ is $u$ at zero, $z$ at three and zero at larger digits. For $\ell=3$ the only bad digit is zero and $\beta+M=u+z+H$. These identities follow by listing the two long residues.

Define

$$
R'=d'-P+b(P'-O)+c(O'-\beta-P-M). \tag{4}
$$

Here are the details of the good transitions. From (2),

$$
\begin{array}{c|cccc}
e& U'&Z'&D'&E'\\ \hline
1&U+v&M+w+z+H&z+H&0\\
2&u+v+M&w+z+H&H&u
\end{array}
$$

For $1,2$ the three differences in (4) are $0,H,0$ respectively. For $2,1$ they are $H,-H,H$. Hence there is no loss, and in an alternating cycle $H$ vanishes. For repeats the residuals are

$$
\begin{aligned}
1,1:\quad &(1+c)(M-u+D-E+z)-bz,\\
2,2:\quad &(1+c)(M-z+E-D+u)-bu .
\end{aligned} \tag{5}
$$

They are always at least $-(1+c)P$. If the previous digit was good they are nonnegative. To see this, denote entries before that previous digit by an index $-$. For $1,1$, $u+E\le4N\le M$ by the table. For $2,2$ after a two, $z+D\le 2N+2H_-\le M$. After a one use
$M=u_-+v_-+(a-2)N+w_-+z_-+H_-\ge u_-+v_-+2N+w_-+z_-+H_-$, giving
$M-z-D\ge u_-+v_-+N-z_--H_-\ge0$.

At any bad digit the residual is at least $2N/5$. For bases at least four we have $d\ge2N$. At base three, if preceded by one or two, $d$ is $3N-H_-$ or $3N$ respectively by the table. After a good digit the subtractions in (4) are at most
$N+(4b/3+7c/3)N$ since $\beta_-+P_-+N=k_{0,-}-S_-+N$. After a bad digit the only possible subtraction is at most $7cN/3$. In this last case at base three, (2) at zero gives
$d=2N+v_--z_--H_-\ge 2N/3$.
These bounds prove the claim.

It remains to pay for a transition from a bad to a good digit. In bases at least four, $d'\ge0$. Indeed for target zero now, $D'=w+z$, $E'=0$, $u'=u$, $z'=2M+w+z$, giving $\beta'\le2M$ for either next good digit. For current $e\ge3$ we have $D'=z'=0$, and $u'-E'=f_{e-1}+f_e\le2M$. Thus $R'\ge bP'-cM$. At base three after zero,
$U'=u+z+H$, $Z'=2M+w+z+H$, $D'=w+z+H$ and $E'=0$. Here $d'$ is $2M+w-u$ or zero and $O'\ge\beta+M$, so the same bound holds. The positive $bP'$ covers the entire possible negative term in (5) at the next step because $b=t(1+c)$. The remaining cost $tcM$ at the bad digit is at most $c(a+1)N/a<2N/5$. Hence $[R]\ge0$.

Summing (4) gives $[d]\ge ct([\beta]+[M])$, or

$$
(1-t^2+t^3)[d]\ge t^3(2[N]+[M]).
$$

With $[d]=(a+3t+2t^2-\lambda)[T]$ this gives the quartic in row B evaluated at $\lambda$ at most zero.

## 6. Case C, the second pair one and two

Here $a=\ell+2\ge5$. Use $Z=z+H$, $D_*=D-H$, $E_*=E+I$. We have

$$
Z\le M,\qquad H\le M/5,\qquad I\le M/25,\qquad v\ge2M/5. \tag{6}
$$

For $\ell\ge4$ these follow immediately from (2), as $H=I=0$ and $D'\le3M$. In base three first use $H'\le M+H$ to get $H\le M/4$, then $I\le M/20$ and $D'\le3M+H$ to get $v\ge7M/20$. At zero,
$Z'=2M+w+2Z$ and $T=u+v+3M-I+w+Z$, so $T-Z'=u+v+M-I-Z\ge0$ by $Z\le5M/4$. At one, $Z'=M+w+Z+H\le T$, and at two $Z'=w+Z\le T$. Thus $Z\le M$ throughout, improving the bounds via $H'\le Z$, $I'\le H$, $D'\le 2M+Z$ to (6). Also $D_*\ge0$, since every contribution to $H'$ is among those to $D'$.

Define $d=2M-L_e$ and use

$$
\begin{array}{c|cccc}
e&d&k_0&O&S\\ \hline
1&D_*&u&Z&E_*\\
2&E_*&Z&u&D_*
\end{array}
\qquad \beta=O-S.
$$

At bad digits put $k_0=\beta=0$. For $\ell\ge4$, $d$ is $M-u$ at zero, $M-z$ at three and $M$ at larger digits. At base three the bad digit zero has $d=M-u-z$.

Use the constants

$$
b=\frac{t(1+t)}{1+t-t^2},\qquad
c=\frac{t^2}{1+t-t^2},\qquad
A=1-b+2c,\qquad B=b-c.
$$

Thus $b=t(1+c)$, $c(1+t)=bt$, $0<c\le1/25$, $b\le21/100$, $0<B\le1/5$, $79/100\le A\le1$. Define

$$
R'=d'-k_0+b(k_0'-2M-\beta)+c(\beta'-k_0+d+\beta). \tag{7}
$$

### Good transitions

Equation (2) gives the following table.

$$
\begin{array}{c|cccc}
 e & u' & Z' & D_*' & E_*'\\ \hline
1 & u+v & M+w+Z+H & w+z & u\\
2 & u+v+M-I & w+Z & Z & u+v
\end{array}
$$

Substitution into (7) gives

$$
\begin{array}{c|l}
(e,e')& R'\\ \hline
(1,2)& B I+bH\\
(2,1)& -B(I+H)\\
(1,1)& A(M+\beta-k_0)-B d+(1+c)I-(1+B)H\\
(2,2)& A(M+\beta-k_0)-B d-(1+c)H+B I .
\end{array} \tag{8}
$$

In particular the alternating cycle has zero residual since both $I$ and $H$ vanish on it.

Suppose that the preceding digit was also good. If it was two, $I=H=0$, so the alternating transitions give zero. If it was one, $I=0$ and $H=H_-$, where a minus sign below a variable denotes the preceding state. For a negative transition $2,1$ here we can use the preceding $1,2$ residual, which supplied at least $bH_-$. This covers $t B H_-$, with no other use of that credit.

All repeats in (8) preceded by a good digit are nonnegative. In checking this use $M\ge5N$, with $N$ the preceding value of $M$, and $I=0$.

* For $1,1$ preceded by one, $k_0\le2N$, $S\le N$, $d\le2N$, $H\le N/5$. The positive term is at least $2AN$, which pays both subtractions.
* For $1,1$ preceded by two, $k_0\le3N$, $S\le2N$, $H=0$ and $O=w_-+Z_-\ge d=Z_-$. Thus $M+\beta-k_0\ge d$.
* For $2,2$ preceded by two, $k_0\le2N$, $S\le N$, $H=0$ and $d\le2N$.
* For $2,2$ preceded by one, $k_0+S=N+2w_-+2Z_-\le5N$. More precisely

$$
M-k_0-S\ge u_-+v_-+2N-I_--w_--Z_-\ge v_--I_-\ge9N/25 .
$$

Here $O=u_-+v_-\ge d=u_-$ and $H\le N/5$. Since $A\ge79/100$, the margin pays $(1+c)H$.

### Bad digits

At any bad digit we claim $R\ge3N/10$. In bases at least four, after a good digit $d\ge M-3N\ge3N$ by the table, since $a\ge6$. The total subtraction in (7) is at most $(1+c+2b+B)N$ by $k_{0,-}\le N$, $\beta_-\le N$, $d_-\ge0$. After a bad digit $d\ge2N$, since in $T_- -u$ the indices $\ell,\ldots,a-1$ of the preceding row contribute $2N$, and in $T_- -z$ the indices $2,\ldots,\ell-1$ contribute $(\ell-2)N$. The subtraction is then at most $2bN$.

In base three after a good digit, $d$ is $2N-I_-$ or $2N$ according as the preceding digit was one or two. Hence $R\ge(2-1/25-1-c-2b-B)N\ge3N/10$. After a bad digit we have $d=v_-+N-I_-\ge(1+2/5-1/25)N$ and the subtraction is at most $2bN$. In particular $d\ge0$ throughout.

### The cost after a bad digit

Suppose the current digit is bad and the next good. We bound $R'$ together with $tR''$ if the next two digits are good and (8) could give a loss there. In particular we always leave any positive $1,2$ residual available for the later $2,1$ transition discussed above.

For $\ell\ge4$, (7) gives
$R'\ge d'+b k_0'-(2b+c(a+1))M$ since $\beta'\ge-M'$. For a repeat, $R''\ge-Ak_0'-B d'$ because $S'\le M'$. These subtractions are covered by the first two terms in $R'$ since $b\ge tA$ and $1\ge tB$. The cost at the bad digit is at most $t(2b+c(a+1))M$. Here $a\ge6$, $t\le1/a$, $c\le1/a^2$, $b=t(1+c)\le(1+1/36)/a$ and $M\le(a+1)N$. Thus the cost is at most $(1+1/a)(2(1+1/36)/a+(a+1)/a^2)N<N$. The bounds above for these bases gave $R\ge N$ at every bad digit.

In base three the current bad digit must be zero, so

$$
u'=u,\quad Z'=2M+w+2Z,\quad D_*'=M+w,\quad E_*'=H,\quad H'=Z,\quad I'=H.
$$

If the next digit is one, then $d'=M+w$, $k_0'=u$, $\beta'=Z'-H\ge0$. Hence $R'\ge(1-2b)M$. For a repeat, (8) gives
$R''\ge-Au-B(M+w)-(1+B)Z\ge-13M/5$.
Thus even with the repeat the total is nonnegative.

If the next digit is two, $\beta'=u-M-w$, $d'=H$, $k_0'=2M+w+2Z$. In particular

$$
R'\ge b(w+2Z)-2cM.
$$

For a following one the extra loss is at most $tB(Z+H)\le6M/125$. For a following two use

$$
M'+\beta'-k_0'=2u+v-w-Z-I\ge-w-Z
$$

by (6), giving $R''\ge-A(w+Z)-BH-(1+c)Z$. The term $b(w+2Z)$ covers $tA(w+Z)+t(1+c)Z$. Thus in either case the combined loss in units at the next digit is at most $2cM+6M/125\le16M/125$. In units at the bad digit this is at most $(16/125)tM\le(16/125)(6/5)N<3N/10$.

The accounting is disjoint. Each bad digit pays for the first good digit following it and any loss on the next good transition. Within longer good runs only the consecutive transitions $1,2$ and $2,1$ may need to be paired. This proves $[R]\ge0$.

In $t[R]$ the coefficients of $[k_0]$ and $[\beta]$ are $-t+b-ct$ and $-bt+c+ct$, both zero. Thus summing (7) gives $(1+ct)[d]\ge2bt[M]$. Substituting $[d]=(a+2t-\lambda)[T]$ gives the quartic in row C evaluated at $\lambda$ at most zero.

## 7. Identifying the root

In cases A–D the indicated cycle gives equality throughout the cyclic sums. For A and B the residual is zero on every alternating step, with $H=0$ on the cycle in B. In C both extra counts vanish on the cycle, and in D every transition repeats the good digit. Thus each polynomial has a root given by the proposed product, in $[a,a+1]$.

For completeness the four polynomials can be written, respectively, as

$$
\begin{array}{c|l}
A&(x-a)(x^3-x+1)-(x^2+x-1)\\
B&(x-a)(x^3-x+1)-(3x^2+2x-3)\\
C&(x-a)(x^3+x^2-x+1)-2(x^2+x-2)\\
D&(x-a)(x^2-x+1)-2(x-1).
\end{array}
$$

Each has the form $(x-a)U(x)-V(x)$ where $V/U$ is decreasing on $x\ge a$. Indeed in A and B the logarithmic derivative $xU'/U$ is at least three there, while $xV'/V<3$. In C we have $xU'/U>5/2$ and $xV'/V\le2$ for $x\ge5$. In D, $xU'/U>2$ and $xV'/V<2$ for $x\ge4$. These inequalities follow by clearing positive denominators. Hence the root in $[a,a+1]$ is the largest real root, and the cyclic inequalities bound every product by that root after normalization. Section 1 now gives both claims.
