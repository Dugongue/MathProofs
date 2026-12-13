# Families of rational lines in large dimension over arbitrary number fields

**Theorem.** Let $K$ be a number field, $B$ a projective $K$-scheme and $W\to B$ a projective morphism. For every sufficiently large $d$ there exist a smooth degree-$d$ hypersurface $X\subset\mathbb P^N_K$ and a closed immersion $p:B\hookrightarrow X$ such that

$$
 N=d^3/3+O_{W,B}(d^2)
$$

and for every $b\in B(K)$ there is an explicit bijection between $W_b(K)$ and the $K$-lines of $X$ through $p(b)$. The map from a point of $W_b$ to a line works over every extension of $K$. Thus $X$ is Fano and $N/d^2$ tends to infinity. No real place is required.

The bijection concerns rational points. There can be extra geometric lines. This distinction lets the ambient dimension grow even when the prescribed fibres are empty.

## 1. Anisotropic forms

For every positive integer $j$ there exists a degree-$j$ form $G_j$ in $j^2$ variables over $K$ with no nontrivial zero over $K$. Fix a nonarchimedean place, a uniformizer $\pi\in K$ there, and a monic lift to the ring of integers of an irreducible polynomial of degree $j$ over the residue field. Let $A_j$ be the norm form of the resulting degree-$j$ extension in its power basis. Its reduction is a finite field norm. For a nonzero vector $z$ of length $j$ the valuation of $A_j(z)$ is therefore $j\min_i v(z_i)$, by factoring out the common power of $\pi$. Put

$$
 G_j(z_0,\ldots,z_{j-1})=\sum_{\ell=0}^{j-1}\pi^\ell A_j(z_\ell).
$$

The valuations of the nonzero summands are distinct modulo $j$, so a nonempty sum cannot vanish.

## 2. The marking and the equations

Embed $B$ into a projective space and re-embed that space by a Veronese map of degree $e\ge2$ at least the number of its homogeneous coordinates. Choose the first new coordinate $x_0$ to be the restriction of $A_e$ to those coordinates by padding with zeroes, and complete it to a basis of forms of degree $e$. Thus all rational marks lie in $x_0\ne0$. Denote the new coordinates by $x_0,\ldots,x_{s-1}$. Fix homogeneous quadrics $E_1,\ldots,E_l$ defining the Veronese variety scheme-theoretically. It contains no line, since the hyperplane bundle there pulls back to $\mathcal O(e)$ and would have degree one on a line.

Embed $W$ into $B\times\mathbb P^{m-1}$ with coordinates $y_1,\ldots,y_m$ on the second factor. In the product of the ambient spaces choose bihomogeneous equations

$$
 H_1(x,y),\ldots,H_t(x,y),\qquad \deg H_i=(a_i,b_i)
$$

cutting out $W$ set-theoretically. Use the same choices for every $d$.

Choose positive integers $n_1,\ldots,n_l$ with $n_1>s$ and $n_{i+1}>2n_i$. Take a fixed integer $J$ larger than $s$, all $2n_i$ and all $b_i$. Choose $C>tm+\max_i a_i+2$, using zero for the maximum over an empty list. For sufficiently large $d$ set $k=d-C\ge J$. Give the $tm$ pairs $(i,r)$, $1\le i\le t$, $1\le r\le m$, distinct integers $m_{ir}$ in $[k+1,k+tm]$.

## 3. The hypersurface

Use the coordinates $(x,y,U)$, where $U$ consists of blocks $U_j$ of length $j^2$, $J\le j\le k$. Among these coordinates distinguish $s+m$ different ones called $u_i$ for $0\le i<s$ and $v_r$ for $1\le r\le m$. Define

$$
\begin{aligned}
 F={}&\sum_{i=0}^{s-1} u_i x_i^{d-1}+\sum_{r=1}^{m}v_r y_r^{d-1}
    +\sum_{i=1}^l x_0^{d-2n_i} E_i(x)^{n_i}\\
    &+\sum_{j=J}^k x_0^{d-j}G_j(U_j)
    +\sum_{i,r}x_0^{d-a_i-m_{ir}} H_i(x,y)y_r^{m_{ir}-b_i}+P .
\end{aligned}
$$

Here $P$ is a general form of degree $d$ in the $(k+1)$st power of the ideal of $U=0$. All exponents are nonnegative. The marked copy of $B$ is embedded in $y=U=0$ and satisfies $F=0$.

The partial derivatives in $u_i,v_r$ at $U=0$ are $x_i^{d-1},y_r^{d-1}$ respectively. At every geometric point with some normal coordinate $z\ne0$, perturbations include $z^{d-1}$ times every linear form and hence span all first jets. A singularity at a specified such point imposes $N+1$ independent affine conditions on the perturbation. The point varies in dimension $N$, so a nonempty open set of perturbations gives geometric smoothness. Since $K$ is infinite there is such a perturbation over $K$. Finally

$$
 N=s+m-1+\sum_{j=J}^{d-C}j^2=d^3/3+O_{W,B}(d^2).
$$

## 4. Directions at a rational mark

Normalize the mark to $x=\xi$ with $\xi_0=1$. A line through it is represented in this affine chart by

$$
 x=\xi+\tau c,\qquad c_0=0,\qquad y=\tau w,\qquad U=\tau h,
$$

with $(c,w,h)$ nonzero up to common scaling. Suppose $F$ vanishes on the line.

Only the $u_i$ terms contribute to powers $1,\ldots,s$. For each $i$ with $\xi_i\ne0$ write $\lambda_i=c_i/\xi_i$ and $B_i=h_{u_i}\xi_i^{d-1}$. For $\xi_i=0$ the term starts at degree $d$. Dividing the first $s$ coefficients by the corresponding nonzero binomial coefficients gives

$$
 \sum_{i : \xi_i\ne0}B_i\lambda_i^j=0\qquad(0\le j<s).
$$

Grouping equal values of $\lambda_i$, the Vandermonde matrix for the distinct values shows that each group sum of the $B_i$ is zero. Thus the entire contribution from the $u_i$ terms vanishes in every degree below $d$.

Since $E_i(\xi)=0$, the polynomial $E_i(\xi+\tau c)^{n_i}$ has support in degrees $[n_i,2n_i]$. These intervals are disjoint and below $J$. No other surviving terms occur there. Thus each $E_i(\xi+\tau c)$ vanishes identically. A nonzero $c$ would give a line on the Veronese variety, so $c=0$.

In degrees $J,\ldots,k$ the only contributions are $G_j(h_{U_j})$ in their respective degrees. The forms are anisotropic, so $h=0$. Now $w\ne0$. All remaining equations are

$$
 H_i(\xi,w)\,w_r^{m_{ir}-b_i}=0
$$

in distinct degrees $m_{ir}$. A nonzero coordinate of $w$ shows that every $H_i(\xi,w)$ vanishes. This is exactly $[w]\in W_b(K)$. The converse follows by setting $c=h=0$, and works over every field extension.

## 5. Arithmetic consequence

Whenever the integers are Diophantine in $K$, the Davis–Putnam–Robinson–Matiyasevich theorem and [Poonen's compactification theorem](https://arxiv.org/pdf/0712.1782) give a single projective family over $\mathbb P^1$ whose rationally soluble fibres on nonnegative integers form a computably enumerable complete set. Indeed, first realize the set by projection from an affine variety, take projective closure over $\mathbb P^1$, then apply Poonen's Theorem 1.3 to preserve exactly the original rational points in the image. The theorem above transfers the same complexity to rational line incidence along a fixed rational curve on a smooth Fano hypersurface.

Adding a component $\mathbb P^1\times D$ to $W$, with $D$ finite, everywhere locally soluble and without a $K$-point, supplies local lines at every parameter. For such a $D$, choose a finite-dimensional subspace of $K^\times/K^{\times 2}$ larger in dimension than every local square-class space, and take the disjoint union of the spectra of the quadratic extensions given by its nonzero classes. Weak approximation produces arbitrarily many independent classes using valuation parities. The local dimensions are bounded since they are two at odd finite places, finite above two and at most one at infinity. The forward construction of Section 4 preserves the local lines regardless of whether the forms $G_j$ stay anisotropic locally.

The geometric assertion above uses no Diophantine hypothesis. For the arithmetic input over general number fields, see the preprint of [Jaswal and Ryan](https://hexagonmath.org/pdf/2612.01489v1), which uses a recent abc bound outside the totally real case.
