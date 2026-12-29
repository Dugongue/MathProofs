# An ordinary immanant gap and the alternating group

Let $A$ be Hermitian positive semidefinite of order $n$. Put $P=\operatorname{per} A$, $D=\prod_i a_{ii}$ and
$$
 d_{G,\chi}(A)=\frac{1}{\chi(1)}\sum_{\pi\in G}\chi(\pi)\prod_i a_{i,\pi(i)} .
$$
Write $d_\lambda$ for the ordinary immanant normalized by the degree of the irreducible symmetric-group character indexed by $\lambda\vdash n$.

**Theorem.** For all sufficiently large $n$ the following hold uniformly in $A$.

1. For every $\lambda\ne(n)$,
$$
                    P-d_\lambda\ \ge\ \frac{P-D}{800n}.                \tag{1}
$$
2. For every irreducible character $\chi$ of the alternating group,
$$
                    P-d_{A_n,\chi}\ \ge\ \frac{P-D}{1600n}.          \tag{2}
$$

Part 2 uses the [twisted immanant estimate](Gaussian.md). The order $1/n$ of the gap in (1) is sharp up to constants. Take a correlation matrix with just one correlated pair and use the character $(n-1,1)$. Its normalized value on a transposition is $1-2/(n-1)$.

The ordinary upper bound $d_\lambda\le P$ in all orders is the subject of [Sra](https://arxiv.org/abs/2612.21528) and [Kunisky](https://hexagonmath.org/abs/2612.02081). Here the ordinary argument uses analytic representation-theoretic results of [Sra, Sections 2 and 5](https://arxiv.org/pdf/2612.21528#page=7). It needs neither an all-orders ordinary upper bound as a hypothesis nor the finite certificates in that work. The proof keeps the loss from the final two-row shape, bounds a high exchange by a logarithmic frame estimate, and absorbs an unknown worst ratio at smaller orders. This gives an asymptotic result without an explicit starting order. The all-orders alternating question and the arbitrary-subgroup question remain outside the conclusion.

## 1. Two analytic estimates

A zero diagonal entry forces a zero row. Otherwise positive diagonal congruence reduces everything to $a_{ii}=1$, by multiplying all permutation monomials by the same positive factor. Write $A=(v_i^*v_j)$, with unit vectors $v_i$. On a nonempty sublist $W$ define
$$
 P_W=\operatorname{per} A[W],\quad
 r_i(W)=P_{W\setminus\{i\}}/P_W,\quad
 \Delta(W)=\sum_{i\in W}(1-r_i(W)),\quad
 K_W=\sum_{i\in W}r_i(W)v_i v_i^* .
$$
Use $P_\varnothing=1$. The permanent is the squared Fischer norm of the product of the linear forms $\ell_i(z)=v_i^T z$, equivalently the expectation of the squared modulus under standard complex Gaussian measure. This follows by matching the factors in the Gaussian moment. Multiplying by a unit linear form does not decrease the norm, by factorial weights in coordinates with this form first. In particular $P_W\ge1$.

We give weaker versions of estimates from [Sra, Sections 6 and 7](https://arxiv.org/pdf/2612.21528#page=43), with short analytic proofs to specify the dependencies. For $N=|W|$ we use
$$
        K_W\preceq (3+2\log N)I,\qquad
        \Delta(W)\ge1/100\ \text{ if }A[W]\text{ is singular}.        \tag{3}
$$

### The frame

Suppress $W$. Normalize the product $f=\prod_i\ell_i/\sqrt{P_W}$ and put $f_i=f/\ell_i$. Let $m_i$ be the random degree in coordinate $\ell_i$ of $f$, distributed according to squared norms of the homogeneous components. Then $m_i\ge1$ and the factorial weights give $r_i=\|f_i\|^2=\mathbb E(1/m_i)$. Tilt standard complex Gaussian measure by $|f|^2$. For a sample $Z$ of the tilted law, $|\ell_i(Z)|^2$ has the mixture of gamma laws of shape $m_i+1$ and unit rate, by integrating the orthogonal coordinates and phase. In particular its inverse has expectation $r_i$.

For any unit $w$ set $s_i=|v_i^*w|^2$ and
$$
             B(t)=\sum_i\mathbb E\log^+\frac{ts_i}{|\ell_i(Z)|^2},
$$
with zero summand for $s_i=0$. The relative entropy of $Z+\sqrt t\,\overline w$ with respect to the original tilted law equals $t-B(t)$. Indeed $Z$ is invariant under global phase, so the quadratic Gaussian cost is $t$ and the circular mean of $\log |a+be^{i\theta}|^2$ is $\log\max(|a|^2,|b|^2)$. These logarithms are integrable against a polynomial times a Gaussian. Thus $B(t)\le t$.

Tonelli and $\int_0^\infty\log^+(tu)t^{-2}\,dt=u$ give
$$
                  w^*K_Ww=\int_0^\infty B(t)t^{-2}\,dt.
$$
For $t\le 1/N$ the mixture densities on $[0,t]$ are bounded by $x$ at $x$, so $B(t)\le Nt^2/4$. For $t\ge N$ use $B(t)\le N+N\log(t/N)$. On the middle interval use $B(t)\le t$. Integrating gives the first bound in (3).

### Deletion loss at a singular matrix

Let $h_i$ be the part of $f_i$ of degree zero in $\ell_i$, $p_i=\|h_i\|^2=\Pr(m_i=1)$, $t_i=v_i\otimes h_i$, and $\delta_i=1-r_i$. Then $1-p_i\le2\delta_i$. We prove that if $\Delta<1/100$, then all overlaps $u=|v_i^*v_j|$ for $i\ne j$ are less than $1/2$ and
$$
               \operatorname{Re}\langle t_i,t_j\rangle\le-u^2/2.       \tag{4}
$$

For a pair, rephase so the overlap is $u$. The case $u=1$ forces $p_i=p_j=0$. Otherwise decompose $f$ by total degree $m\ge2$ in the plane of the two forms, using the remaining variables as a coefficient space. In a fixed degree the two projections onto occupancy one have one-dimensional ranges on the plane factor. The modulus of the inner product of unit generators is
$$
                  u^{m-2}|1-m(1-u^2)|.
$$
Indeed, in plane coordinates $x,y$ take the forms $x,ux+sy$, $s=\sqrt{1-u^2}$, and compare $xy^{m-1}$ with $(ux+sy)(-sx+uy)^{m-1}$. Thus the sum of the two projection probabilities on a normalized component is at most one plus this modulus.

Suppose $u\ge1/2$. In degree two the component contains both factors, so each probability is $(1-u^2)/(1+u^2)\le3/5$. For $m\ge3$ with $(m-1)s^2\le1/4$, the probability for $i$ alone is at most $1-u^{2(m-1)}\le1/4$. Indeed the quotient by $x$ is divisible by $ux+sy$, hence perpendicular on the plane factor to $(-sx+uy)^{m-1}$, and division by $x$ does not increase norm. Projecting this quotient onto the pure $y$ power gives the assertion. For the remaining $m\ge3$, put $a=ms^2$. If $a\le1$, the modulus is at most $3/4$. If $a>1$, it is at most
$$
               (a-1)e^{-a/2+s^2}\le2e^{-3/4}<19/20
$$
by maximization at $a=3$. In every case $p_i+p_j\le 1+19/20$, contradicting $p_i+p_j\ge2-2\Delta$.

Now $u<1/2$. In degrees $m\ge3$ the same modulus is at most $3/4$. For $m=3$ use $u(2-3u^2)\le 2/3$, and for $m\ge4$ use $(m-1)/2^{m-2}$. Hence the total squared mass of these degrees is at most $4(2-p_i-p_j)\le8\Delta$. On a normalized degree-two component the cross inner product in (4) is exactly $-u^2(1-u^2)/(1+u^2)$, by projection of each quotient onto the line perpendicular to its missing form. In degree $m\ge3$ its modulus is at most $u^m$, since the two perpendicular directions have overlap of modulus $u$ and both projected quotients have norm at most one. The degrees stay orthogonal after division. Thus the real part is at most $[-(3/5)(1-8\Delta)+4\Delta]u^2\le-u^2/2$, as required.

Product differentiation gives $R=\nabla f=\sum_i v_i\otimes f_i$, with $\|R\|^2=N$ and $\langle t_i,R\rangle=p_i$ because every other quotient contains $\ell_i$. Expanding $\|R-\sum_i t_i\|^2\ge0$ and applying (4) yields
$$
            \sum_{i\ne j}|a_{ij}|^2\le2\sum_i(1-p_i)\le4\Delta .
$$
If $A[W]$ is singular then $A[W]-I$ has eigenvalue $-1$ and its squared Frobenius norm is at least one. This contradiction proves (3).

## 2. Shape estimates

Fix $A$ and maximize $d_\lambda$ over all shapes **except** $(n)$, choosing a maximizer of least height $H$. We may take $n\ge3$. Write $\lambda=(p,\beta)$, $L=\beta_1$, $m=|\beta|=n-p$. If $H\ge3$, [Sra, Proposition 2.1](https://arxiv.org/pdf/2612.21528#page=8) forces the last row length to be at least $H$. Indeed otherwise it bounds the chosen value by a convex combination of values on diagrams of height $H-1$ obtained by redistributing the last row. Every such diagram retains the other rows and is still eligible. Consequently $H\le p$ also in this case, and $n\le p^2$ in both cases.

We recall the precise inputs from [Sra, Lemmas 2.2 and 2.3 and Section 2.6](https://arxiv.org/pdf/2612.21528#page=12). They are projection identities and inequalities for any fixed list. Merging the first two rows gives $\lambda^+=(p+L,\beta_2,\ldots)$. Put $S=d_\lambda/P$, $R=d_{\lambda^+}/P$ and let $(x)_k$ denote **falling** factorials. With $c_i=\beta'_i$ the nonincreasing column heights of the tail, there are $u_k\ge0$ for $0\le k\le L$ such that
$$
 \begin{aligned}
 S&=\sum_k(-1)^k E_k u_k,\qquad R\ge\sum_k Z_k u_k,\\
 E_k&=\frac{(p+L-2)_k}{(p)_k},\quad
 Z_k=\prod_{i=1}^k\left(1+\frac{W_k}{c_i+L-i}\right),\qquad
 W_k=2p+L-k-1,\\
 b_j&=\sum_{k\ge j}\binom{k}{j}\frac{(W_k)_j}{(p)_j}u_k .
 \end{aligned}                                                     \tag{5}
$$
Here $b_j$ are the normalized exchange moments in that work. The zeroth is $P^{-1}\mathbb E_B P_B d_\beta(A[B^c])$ for a uniform $p$-subset $B$. This uses only the product lower bound on the merged coefficients. The construction of the masses requires no extremal hypothesis.

For a two-row shape $(p,q)$ with $p\ge q$ we have $c_i=1$ and $L=q$. Pairing factors of $E_k$ and $Z_k$ for $i=1,\ldots,k$ gives
$$
 \frac{p+q-1-i}{2p+2q-k-i}\frac{q+1-i}{p+1-i}\le 2/3.
$$
Indeed the last factor is at most one, and $3(p+q-1-i)\le2(2p+2q-k-i)$ since $k\le\min(p,q)$. For even $k\ge2$, $E_k\le4Z_k/9$, so (5) gives
$$
     d_{(p,q)}\le(P+H_q)/2,\qquad H_q=\mathbb E_{|B|=q}P_BP_{B^c}.
$$
By [the permanent cut expansion](https://arxiv.org/pdf/2612.21528#page=6),
$$
         1-H_q/P\ge (n-q)\Delta([n])/[n(n-1)] .
$$
Indeed after multiplying both cross blocks by $t$, the coefficient of $t^{2j}$ is nonnegative by the partial-trace swap formula. Averaging over the cut and dividing by $P$ gives a probability generating polynomial in $t^2$ with mass $H_q/P$ at zero. Its mean is $q(n-q)\Delta([n])/[n(n-1)]$ by counting directed nonloop arrows leaving the cut, and the index is at most $q$. In particular every two-row shape has gap at least $\Delta([n])P/(4n)$.

For $H\ge3$, after the first merge all further merges weakly increase the normalized immanant. At any such step the first two lengths $p',L'$ satisfy $p'\ge p+L$ and $L'\le L$. Hence every factor of $E_k$ is at most two, and every factor of $Z_k$ is at least two, since its denominator is at most $H+L$ and the numerator $W_k\ge2p'-1$. Stopping at two rows proves
$$
                   R\le1-\Delta([n])/(4n).                          \tag{6}
$$

For the first merge it suffices to consider even $k\ge2$ with $E_k>Z_k$. We give deliberately coarse bounds
$$
                  k>p/10,\qquad m>p^2/100.                        \tag{7}
$$
If $k\le p/10$, each factor of $E_k$ is at most $20/9$, whereas each factor of $Z_k$ is at least $1+(2p+L-k-1)/(p+L-2)>20/9$. Suppose now $m\le p^2/100$ and $k>p/10$. Replace the first $k$ heights by their mean $r\le m/k<p/10$. This decreases $Z_k$ weakly because the original denominators majorize the new ones and $\log(1+W_k/x)$ is convex. Thus
$$
   \frac{E_k}{Z_k}
     \le \prod_{i=1}^k
           \frac{p+L-1-i}{2p+2L+r-k-1-i}\frac{r+L-i}{p+1-i}
     \le(2/3)^k \prod_{i=1}^k\left(1+\frac{p/10}{p+1-i}\right).
$$
Since $r\ge1$, the first fraction is bounded as in the two-row case. The average logarithm of the remaining factors is bounded by that of all $p$ factors, in turn bounded by $\int_0^1\log(1+1/(10x))\,dx=\log(11/10)+(\log11)/10<\log(3/2)$, the last comparison following by taking tenth powers. This proves (7).

## 3. Summing high exchanges with an unknown smaller-order bound

Let $M_j$ denote the supremum of $d_\nu/P$ over all correlation matrices of orders at most $j$ and all ordinary shapes, including the row. It is finite by compactness, $P\ge1$ and finiteness of the set of shapes. In particular $M_j\ge1$. We use [Sra, Lemmas 5.1 and 5.2](https://arxiv.org/pdf/2612.21528#page=41) with the following explicit change. In the tagging argument take $d_\eta(A[T\setminus I])\le M_{n-1}P_{T\setminus I}$ in place of dominance at the smaller order. This substitution multiplies the resulting bound by $M_{n-1}$ once. The uncorrected skew-dimension bound there applies to any tail of width at most $p$. Thus
$$
  b_k\le M_{n-1}\,
      \frac{(p)_k^2}{(k!)^3}
      \prod_{i=0}^{k-1}\frac{(m/p+i)^2}{m-i}\ U_{p,k},             \tag{8}
$$
where for a uniform $p$-subset $B$, $T=B^c$,
$$
 \begin{aligned}
 g_I&=\sqrt{|I|!}\operatorname{Sym}\bigotimes_{i\in I}v_i,\\
 U_{p,k}&=\frac{1}{P}\mathbb E_B
      \sum_{I\subset T,\ |I|=k}P_{T\setminus I}
                         \langle g_I,\rho_k(B)g_I\rangle .
 \end{aligned}
$$
Here $\operatorname{Sym}$ is the orthogonal symmetrizer and $\rho_k(B)$ is the unnormalized marginal of $|g_B\rangle\langle g_B|$ on $k$ slots. In particular $\operatorname{tr}\rho_k(B)=P_B$. Formula (8) follows directly by bounding the tagged dimension factor by
$\binom mk(f^{\beta/(k)}/f^\beta)^2$, where $f^\alpha$ counts standard tableaux, and using
$(m)_k f^{\beta/(k)}/f^\beta\le (p)_k\prod_{i<k}(m/p+i)/k!$
with $i$ starting at zero.

For completeness, the terminal contraction of [Sra, Section 9.3](https://arxiv.org/pdf/2612.21528#page=59) suffices here with a scalar metric. Write $\Lambda=3+2\log n$. Starting from $T$, sum over all ordered distinct removals of $k$ labels, putting the factor $r_i(W)v_i v_i^*$ in the next tensor slot when $i$ is removed from the current list $W$. Summing backwards using (3) bounds the resulting positive operator by $\Lambda^k I$. The scalar ratios telescope to $P_{T\setminus I}/P_T$. On the symmetric subspace all $k!$ orders of a fixed set give the same compression, so together they supply exactly
$$
           (P_{T\setminus I}/P_T)|g_I\rangle\langle g_I|.
$$
Pair with $\rho_k(B)$ and use $P_TP_B\le P$ from the cut expansion. This proves $U_{p,k}\le\Lambda^k$.

By (5), $E_k u_k\le b_k$ since $W_k\ge p+L-2$. Therefore $S-R$ is at most the sum of (8) over the indices in (7). In this range $p\ge\sqrt n$, $p/10<k\le p$ and $p^2/100<m\le p^2$. For all sufficiently large $n$, $m-i\ge p^2/200$ and $m/p+i\le2p$. Using $k!\ge(k/e)^k$, the bound (8) is at most
$$
               M_{n-1}\left(\frac{C\log n}{\sqrt n}\right)^k
$$
for an absolute constant $C$. Combining with (6), including also the direct two-row bound, gives for all nonrow shapes
$$
  \frac{d_\lambda}{P}\le1-\frac{\Delta([n])}{4n}
                 +\epsilon_n M_{n-1},\qquad
 \epsilon_n=n\left(\frac{C\log n}{\sqrt n}\right)^{\sqrt n/10}.        \tag{9}
$$
Here and below $n$ is large enough that the base in parentheses is less than one.

Since $M_{n-1}\ge1$, (9) implies $M_n\le(1+\epsilon_n)M_{n-1}$. The series $\sum_n\epsilon_n$ converges, so the $M_n$ are uniformly bounded. In fact each $\epsilon_n$ decays faster than every inverse power. For a singular correlation matrix, (3) and (9) now give
$$
                     P-d_\lambda\ge P/(800n)
$$
for every nonrow shape and all sufficiently large orders. This is the only place the smaller-order bound is needed.

## 4. From singular matrices to all matrices

Fix a sufficiently large $n$ and a nonrow $\lambda$. For a correlation matrix different from the identity, $P>1$ by cutting off a correlated pair. Consider
$$
                       (d_\lambda-1)/(P-1).
$$
This extends continuously to the identity with value $\chi^\lambda((12))/\chi^\lambda(1)$, by the degree-two transposition terms in the off-diagonal entries. All other nonconstant terms are of degree at least three, while the degree-two denominator is the sum of squared moduli over unordered pairs. The value at the identity is at most $1-2/(n-1)$. Indeed the transposition class sum acts by the sum of box contents, by the Jucys–Murphy formula. Moving a bottom corner to the first row increases that sum, and among nonrows the shape $(n-1,1)$ gives the maximum.

If (1) fails then the maximum of the ratio is attained away from the identity, and the singular bound excludes singular maximizers. At a positive definite maximizer take an index with a nonzero off-diagonal column $w$, and write $B$ for the complementary principal matrix. Vary its diagonal entry to $x\ge w^*B^{-1}w>0$. The ratio after normalization to a correlation matrix is
$$
                \frac{d_\lambda(A_x)-x}{P(A_x)-x}.
$$
This is a quotient of affine functions with positive denominator, attaining its maximum at the interior point $x=1$. It is constant and hence has the same value at the singular endpoint. This contradiction proves (1).

## 5. Alternating-group characters

Use the index-two restriction rule and [Frobenius's split character formula as recalled by Itoh, Section 3](https://arxiv.org/pdf/1504.04689#page=7). For $\lambda\ne\lambda'$ the restriction is irreducible and the corresponding function on $A_n$ is
$$
                       (d_\lambda+d_{\lambda'})/2 .
$$
At least one shape is a nonrow, giving (2) by (1), including for the trivial alternating character.

For $\lambda=\lambda'$ the restriction splits into two characters of degree $f^\lambda/2$. The symmetric character vanishes on odd permutations. The two normalized functions on $A_n$ are
$$
                           d_\lambda\pm T_\lambda ,
$$
where $T_\lambda$ is the sum weighted by the difference of the two characters divided by $f^\lambda$. More explicitly, let $h_1,\ldots,h_r$ be the distinct odd diagonal hook lengths of $\lambda$, $z=\prod_j h_j$ and $\sigma$ a permutation with these cycle lengths. The difference vanishes off this cycle type and on $\pi\sigma\pi^{-1}$ equals a constant of modulus $\sqrt z$ times $\operatorname{sgn}\pi$. The centralizer has order $z$ and consists of even permutations. Therefore
$$
 |T_\lambda|=
 \frac{1}{f^\lambda\sqrt z}\left|
       \sum_{\pi\in S_n}\operatorname{sgn}(\pi)
               \prod_i a_{\pi(i),\pi(\sigma(i))}\right|.
$$
By [the twisted immanant estimate](Gaussian.md) this is at most $e^{-0.07n}(P-D)$ for all sufficiently large $n$. Combining with (1) proves (2). These two restriction cases exhaust the irreducible characters of $A_n$ by induction and reciprocity.
