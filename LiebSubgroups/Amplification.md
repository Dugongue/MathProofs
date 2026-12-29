# Logarithmic amplification by varying one packet at a time

## 1. Statement

Let $f_i$ be unit symmetric tensors of a common degree $d\ge2$ in a complex finite dimensional Hilbert space $V$, and let $\rho_i$ be their one-slot reduced density matrices. We use the packet normalization in [Blocks, Section 1](Blocks.md). Equivalently, identify a unit symmetric tensor $f$ of degree $p$ with the polynomial
$$
                     \langle\overline z^{\otimes p},f\rangle/\sqrt{p!}
$$
of unit Fischer norm. The inner product is conjugate linear in the first variable, and the Fischer squared norm of $z^\alpha$ is $\alpha!$, with distinct monomials orthogonal. We use the same letter for a tensor and its associated polynomial. Define
$$
   F=\left\|\prod_{i=1}^m f_i\right\|^2,\qquad
   c_{ij}=\operatorname{Tr}(\rho_i\rho_j),\qquad
   W_{ij}=|\langle f_i,f_j\rangle|.
$$

**Amplification theorem.** Suppose $w_{ij}=w_{ji}\in[0,2]$ for $i\ne j$, with $w_{ii}=0$ and
$$
                         \sum_j w_{ij}c_{ij}\le1 \quad\text{for every }i .
$$
Then, using natural logarithms,
$$
                 \log F\ \ge\ \frac{\log d}{10000}
                                   \sum_{i<j}w_{ij}c_{ij}.         \tag{1}
$$
This holds for arbitrary unit symmetric tensors. Section 5 gives a further estimate for symmetrized products of linear forms that allows one to use (1) on pairs with small overlap of the spaces of their omitted products.

## 2. A deletion estimate for linear factors in the presence of other factors

Let $L=\prod_{i\in I}\ell_i$ where $\ell_i(z)=x_i^Tz$ with $x_i$ unit, $p=|I|$, and let $B$ be any nonzero homogeneous polynomial. Write
$$
  G=LB/\|LB\|,\quad G_i=G/\ell_i,\quad
  \delta_i=1-\|G_i\|^2,\qquad \Delta=\sum_{i\in I}\delta_i .
$$
Multiplication by a unit linear form increases squared norms weakly, by using that form as first coordinate. Thus $0\le\delta_i\le1$.

**Localized estimate.** For arbitrary $a_{ij}=a_{ji}\in[0,2]$ with zero diagonal such that $\sum_{j\in I}a_{ij}|x_i^*x_j|^2\le10$ for all $i\in I$,
$$
             \sum_{i<j,\ i,j\in I}a_{ij}|x_i^*x_j|^2\le2500\Delta .
                                                                  \tag{2}
$$
Importantly the right hand side only involves deletions among the specified linear factors.

We first establish the required derivative bound. Let
$$
                      R=\frac{(\nabla L)B}{\|LB\|}.
$$
Then $\|R\|^2\le p$, regardless of the degree $q$ of $B$. To verify this, use the two-factor contraction identity from [Blocks, equation (2)](Blocks.md). For unit norm homogeneous polynomials $L,B$ it gives
$$
       \|LB\|^2=\sum_{r=0}^{\min(p,q)}
           \binom pr\binom qr\operatorname{Tr}(\rho_{L,r}\rho_{B,r}),
$$
with the degree-zero term equal to one. The expression is homogeneous in the original polynomials after multiplying by their squared norms. The vector of partial derivatives of a degree $p$ unit polynomial corresponds to $\sqrt p$ times its tensor with one slot marked. Summing the unnormalized $r$-slot densities of the partial derivatives gives $p\rho_{L,r}$ for $r\le p-1$, by tracing out the marked slot. Applying the same identity to each derivative times $B$ and summing therefore replaces $\binom pr$ by $p\binom{p-1}r=(p-r)\binom pr$. Every summand is nonnegative, proving the bound. The case $p=0$ is immediate.

For the rest of (2) we detail the two-direction projection argument of [Characters, Section 1](Characters.md), related to [Sra, Section 6](https://arxiv.org/pdf/2612.21528#page=43), since only local hypotheses are needed. Let $h_i$ be the component of $G_i$ of degree zero in $\ell_i$, and set
$$
                p_i=\|h_i\|^2,\qquad t_i=x_i\otimes h_i .
$$
The distribution of the degree in $\ell_i$ of $G$, weighted by squared norms of its orthogonal components, is supported on integers $s\ge1$. Its mass at one is $p_i$, and $\|G_i\|^2$ is the average of $1/s$ by factorial weights. Thus $1-p_i\le2\delta_i$. Call $i$ good if $\delta_i<1/200$. We claim for distinct good labels
$$
                \operatorname{Re}\langle t_i,t_j\rangle
                                 \le-\tfrac12 |x_i^*x_j|^2.        \tag{3}
$$

Rephase the two unit vectors so that their overlap is $u\ge0$. This does not change the desired inner product, since a change in the total product contributes a common phase. If $u=1$ both degrees are always at least two, impossible. Use plane coordinates $x,y$ in which the two linear forms are $x,ux+sy$ with $s=\sqrt{1-u^2}$. Split $G$ into orthogonal pieces of total plane degree $l\ge2$, treating the other coordinates as a coefficient space. Each piece contains both factors. In degree $l$ the projections onto degree one in the respective forms are rank one on the plane factor. The modulus of the inner product of unit generators is
$$
                  u^{l-2}|1-l(1-u^2)|,
$$
by comparing $xy^{l-1}$ with $(ux+sy)(-sx+uy)^{l-1}$. The sum of the two projection probabilities on a normalized piece is at most one plus this modulus, by the eigenvalues of the sum of two rank-one projections.

Suppose $u\ge1/2$. In degree two the piece contains both factors, giving each probability $(1-u^2)/(1+u^2)\le3/5$. For $l\ge3$ and $(l-1)s^2\le1/4$, the first probability alone is at most $1-u^{2(l-1)}\le1/4$. Indeed division by $x$ does not increase the norm and leaves a multiple of $ux+sy$, perpendicular to the pure power of $-sx+uy$. The squared length of the unit pure $y$ power projected off this latter line is $1-u^{2(l-1)}$. In the remaining degrees put $b=ls^2>1/4$. When $b\le1$ the displayed modulus is at most $3/4$. When $b>1$ it is at most $(b-1)e^{-b/2+s^2}\le 2e^{-3/4}<19/20$, using $s^2\le3/4$ and maximizing at $b=3$. In every case $p_i+p_j\le1+19/20$, contradicting $p_i+p_j\ge2-2(\delta_i+\delta_j)>1.98$.

Thus $u<1/2$. In degrees $l\ge3$ the modulus is at most $3/4$, using $u(2-3u^2)\le2/3$ when $l=3$ and $(l-1)/2^{l-2}$ otherwise. The total squared mass of those degrees is at most $4(2-p_i-p_j)<8/100$. On the normalized degree-two piece the inner product of the corresponding $t_i,t_j$ equals $-u^2(1-u^2)/(1+u^2)$ by projecting the quotients onto the perpendicular lines. On each normalized higher piece its modulus is at most $u^l$, since the two perpendicular lines have overlap of modulus $u$ and division does not increase the norm. The pieces remain orthogonal across degrees after division. Since $-(3/5)(1-8/100)+4/100<-1/2$, this proves (3).

By the product rule $R=\sum_{i\in I}x_i\otimes G_i$ and $\langle t_i,R\rangle=p_i$, since every other quotient still contains $\ell_i$. Expanding the nonnegative squared norm of $R-\sum_{i\ {\rm good}}t_i$ using (3) gives
$$
  \sum_{i<j\ {\rm good}}|x_i^*x_j|^2
       \le p-\sum_{i\ {\rm good}}p_i
       \le \#\{\text{bad labels}\}+2\Delta .
$$
There are at most $200\Delta$ bad labels. Their incident weighted sum is at most ten times their number, while good pairs cost at most twice the unweighted bound. This gives (2).

## 3. Pure states with controlled expected row sums

Set $D_i=\sum_jw_{ij}\rho_j$ and $r_i=\operatorname{Tr}(\rho_iD_i)\le1$. Choose independent random unit vectors $x_i$ with
$$
                    \mathbb E x_i x_i^*=\rho_i,\qquad
                    x_i^*D_i x_i=r_i\quad\text{almost surely}.   \tag{4}
$$
Indeed the Hermitian matrix $\rho_i^{1/2}(D_i-r_i I)\rho_i^{1/2}$ has trace zero. In an orthonormal basis obtained by Fourier mixing an eigenbasis, all its diagonal entries are zero because every mixing coefficient has the same modulus. If $u_s$ are the resulting basis vectors, take $x_i=\rho_i^{1/2}u_s/\|\rho_i^{1/2}u_s\|$ with probability $\|\rho_i^{1/2}u_s\|^2$, omitting zero probabilities. This proves (4).

Fix any subset $I$ of the labels and put $b_{ij}=w_{ij}|x_i^*x_j|^2$ there. For $i\ne j$ in $I$, conditional on $x_i,x_j$, the expected sum of all entries of row $i$ in $I$ other than $b_{ij}$ is at most $r_i\le1$, by independence and (4). The same holds for $j$. Delete every edge touching a row of sum greater than ten. Because $b_{ij}\le2$, Markov's inequality and a union bound show that this particular edge survives with conditional probability at least $1-2/8=3/4$. The expected surviving weight is therefore at least
$$
                 \frac34\sum_{i<j,\ i,j\in I}w_{ij}c_{ij}.
$$
Using the surviving weights in (2), with $a_{ij}$ equal to $w_{ij}$ on surviving edges and zero elsewhere, proves
$$
           \mathbb E\Delta\ \ge\ \frac3{10000}
                   \sum_{i<j,\ i,j\in I} w_{ij}c_{ij}.          \tag{5}
$$
This holds with any fixed nonzero homogeneous spectator $B$.

## 4. Interpolating the packet degrees

For $0\le t\le1$ use the full polynomial $f_i$ independently with probability $t$ and the linear form $\ell_i(z)=x_i^Tz$ from (4) otherwise. Let $J(t)$ be the expectation of the logarithm of the squared Fischer norm of their product. This is a polynomial in $t$ since the ensembles are finite. In particular $J(1)=\log F$ and $J(0)\ge0$ by repeated multiplication by unit linear forms.

Hold all choices except label $i$ fixed, with remaining product $B$. Write $F_0=\|B\|^2$, $F_1=\|\ell_i B\|^2$, $F_d=\|f_i B\|^2$, and $\overline F_1=\mathbb E_{x_i}F_1$. The two-factor identity in Section 2 implies
$$
                     F_d\ge F_0+d(\overline F_1-F_0)
$$
since the one-slot term is multiplied by $d$ and all higher terms are nonnegative. Put $\delta_i=1-F_0/F_1$ in the linear case. Jensen's inequality gives $\mathbb E_{x_i}\delta_i\le1-F_0/\overline F_1$. Consequently
$$
 \begin{aligned}
 \log F_d-\mathbb E_{x_i}\log F_1
 &\ge\log(F_d/\overline F_1)\\
 &\ge\log(1+(d-1)(1-F_0/\overline F_1))\\
 &\ge(\log d)\mathbb E_{x_i}\delta_i,
 \end{aligned}
$$
using the chord bound for the logarithm on $[1,d]$.

Differentiating the product of the independent choice probabilities gives $J'(t)$ as the sum of the expected changes in the last display, one per label. For $t<1$ and $I$ the random set of linear labels, this yields
$$
 J'(t)\ge\frac{\log d}{1-t}\,
            \mathbb E\sum_{i\in I}\delta_i
       \ge\frac{3\log d}{10000}(1-t)\sum_{i<j}w_{ij}c_{ij}.
$$
The last step uses (5) conditional on $I$ with the product of the full packets as spectator, and the probability $(1-t)^2$ for both ends of a pair to be linear. Integration proves (1), even with $3/20000$ in place of $1/10000$.

## 5. Overlap of the spaces of omitted products

Now assume $f_i$ is the normalized symmetrization of a product of unit vectors $v_{i1},\ldots,v_{id}$. Let $Q_i$ be the orthogonal projection on the span of all symmetrized products obtained by omitting one slot from this list. Thus $Q_i$ acts on $\operatorname{Sym}^{d-1}V$ and has rank at most $d$. Include all omitted products even if the original list is linearly dependent. Then
$$
                  W_{ij}^2\le \operatorname{Tr}(Q_iQ_j)c_{ij}.   \tag{6}
$$
Indeed flatten $f_i$ as a matrix $B_i$ from $\overline{\operatorname{Sym}^{d-1}V}$ to $V$, so $B_i B_i^*=\rho_i$, $B_i=B_i\overline Q_i$. The latter relation follows by grouping the symmetrization by its first slot. Thus $X=B_i^*B_j=\overline Q_iX\overline Q_j$, so
$$
 |\operatorname{Tr}X|^2
  =|\langle\overline Q_i\overline Q_j,X\rangle_{\rm HS}|^2
  \le \operatorname{Tr}(Q_iQ_j)\|X\|_{\rm HS}^2.
$$
Here $|\operatorname{Tr}X|=W_{ij}$ and $\|X\|_{\rm HS}^2=c_{ij}$.

For a unit vector $v$ let $N(v)$ be the sum over the $d-1$ slots of the projection $vv^*$ acting in that slot, restricted to the symmetric subspace. For every raw vector $v_{ja}$ one has
$$
          \operatorname{Tr}(Q_iQ_j)
                    \le1+\operatorname{Tr}(Q_i N(v_{ja})).       \tag{7}
$$
In fact the omitted products of block $j$ that retain slot $a$ span a subspace of codimension at most one in the range of $Q_j$. They are divisible by the form $v_{ja}^Tz$. In coordinates having that form first, $N(v_{ja})$ counts its degree. Hence $N(v_{ja})$ dominates the projection onto this subspace. The remaining projection has rank at most one, proving (7).

Equivalently put $R_j=d^{-1}\sum_a v_{ja}v_{ja}^*$ and let $H_i$ be the sum of all one-slot partial traces of $Q_i$, viewed as an operator on the full tensor power by extension by zero. Then $H_i\succeq0$, $\operatorname{Tr}H_i=(d-1)\operatorname{rank}Q_i\le d^2$, and averaging (7) gives
$$
           \operatorname{Tr}(Q_i Q_j)\le1+\operatorname{Tr}(H_iR_j).
$$
Thus whenever $\operatorname{Tr}(Q_iQ_j)>2$, the trace pairing $\operatorname{Tr}(H_iR_j)$ exceeds one. No lower bound on the positive eigenvalues of $\rho_i$ or $\rho_j$ is needed.

## 6. Linear amplification for small expected row sums

Here is a sharpening useful when the weighted matrix has already been made small. For $d>200$, if $0\le w_{ij}=w_{ji}\le2$ with $w_{ii}=0$ and
$$
                          r_i=\sum_j w_{ij}c_{ij}\le1/d,
$$
then
$$
                     \log F\ge\frac d{256}\sum_{i<j}w_{ij}c_{ij}. \tag{8}
$$

For this estimate choose a different ensemble for each linear replacement. In an eigenbasis of $\rho_i$ take the coordinates of $x_i$ to be the square roots of the eigenvalues times independent uniform fourth roots of unity. Then $x_i$ is unit and $\mathbb E x_i x_i^*=\rho_i$. For independent such choices,
$$
                   \mathbb E|x_i^*x_j|^4\le4c_{ij}^2 .
$$
In fact a scalar linear combination of these independent phases has fourth moment at most twice the square of the sum of squared coefficient moduli, by pairing indices in the expansion. Apply this first with $x_j$ fixed to get $2(x_j^*\rho_i x_j)^2$. In an eigenbasis of $\rho_i$ write $x_j^*\rho_i x_j$ as a nonnegative weighted sum of squared linear forms in the phases of $x_j$. The triangle inequality in $L^2$ and the same scalar bound show that its $L^2$ norm is at most $\sqrt2$ times its mean $c_{ij}$.

For a fixed linear set $I$, let $U_i=\sum_{j\in I}w_{ij}|x_i^*x_j|^2$ and $s_i=\mathbb E U_i\le r_i$. The triangle inequality gives $\mathbb E U_i^2\le4s_i^2$. Discard the edges incident to any row $i$ for which $U_i>16s_i$. A zero mean gives a zero row almost surely. Otherwise the expected weight lost at that row is at most $\mathbb E U_i^2/(16s_i)\le s_i/4$. Summing over rows counts each discarded edge at least once and counts each original edge twice in $\sum_i s_i$. The remaining unordered sum therefore has expectation at least
$$
                      \frac12\sum_{i<j,\ i,j\in I} w_{ij}c_{ij}.
$$

Call a linear label good if $\delta_i\le1/d$. For two good labels the proof of (3) still applies, because $\delta_i+\delta_j\le2/d<1/100$. Before using the derivative bound in Section 2, move every bad linear factor into the spectator polynomial. The normalized product $G$ and the good deletion losses are unchanged. In the expansion with the resulting derivative vector, the upper bound on its squared norm is now just the number of good labels. Consequently
$$
       \sum_{i<j\ {\rm good}}|x_i^*x_j|^2
                               \le\sum_{i\ {\rm good}}(1-p_i)
                               \le2\sum_{i\ {\rm good}}\delta_i .
$$
Thus the remaining weighted sum is at most $4\sum_{\rm good}\delta_i$ plus $16/d$ per bad label, since the retained row sums are at most $16/d$. It follows that
$$
         \mathbb E\sum_{i\in I}\min(\delta_i,1/d)
                \ge\frac1{32}\sum_{i<j,\ i,j\in I} w_{ij}c_{ij}.
$$

Finally the first two lines of the estimate for $\log F_d-\mathbb E_{x_i}\log F_1$ in Section 4 give, by monotonicity and concavity,
$$
  \log F_d-\mathbb E_{x_i}\log F_1
   \ge\mathbb E_{x_i}\log(1+(d-1)\delta_i)
   \ge\frac d4\mathbb E_{x_i}\min(\delta_i,1/d).
$$
The last inequality uses the chord up to $\delta_i=1/d$ and $\log(2-1/d)>1/4$. Interpolation as in Section 4 gives $J'(t)\ge(d/128)(1-t)\sum_{i<j}w_{ij}c_{ij}$. Integration proves (8).
