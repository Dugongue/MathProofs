# Two-summand and curved theorems in higher dimensions

We transfer the one-dimensional results of [Smooth images of two sequences](CurvedImages.md) to $\mathbb R^d$ by projecting onto finitely many directions in general position. Theorem 4.1 is a routine consequence of the radial two-summand theorem; Theorem 4.2 combines the projection with the curved theorem and covers, for example, complex product sets.

$|\cdot|$ denotes Lebesgue measure on $\mathbb R^d$ and $\langle\cdot,\cdot\rangle$ the standard inner product.

## 1. Directions in general position

Fix $2d-1$ unit vectors $\Xi=\{\xi_1,\dots,\xi_{2d-1}\}$ in $\mathbb R^d$ such that any $d$ of them are linearly independent; for example normalise $(1,t,t^2,\dots,t^{d-1})$ for $2d-1$ distinct values of $t$ (Vandermonde). If $w\ne0$, at most $d-1$ elements of $\Xi$ are orthogonal to $w$, since $d$ independent vectors orthogonal to $w$ would force $w=0$. Hence for nonzero $w_1,w_2$ some $\xi\in\Xi$ has $\langle\xi,w_1\rangle\ne0\ne\langle\xi,w_2\rangle$.

*Slab bound.* For a unit vector $\xi$ and measurable $B\subset\mathbb R$, $|\{z\in[0,1]^d:\langle\xi,z\rangle\in B\}|\le\sqrt d\,|B|$. Indeed, some coordinate has $|\xi_\iota|\ge1/\sqrt d$; for fixed other coordinates, $z_\iota\mapsto\langle\xi,z\rangle$ is affine with slope $\xi_\iota$, so the preimage of $B$ has length at most $|B|/|\xi_\iota|$; integrate over the other coordinates.

*The projected sets.* Let $(u_n),(v_n)$ be positive sequences tending to $0$ and $\eta>0$. For $\xi\in\Xi$ let $I_\xi=\langle\xi,[0,1]^d\rangle$, an interval of length at most $\sqrt d$, and let $E_\xi\subset I_\xi$ be the image of the set of Theorem 2.1 of [Smooth images of two sequences](CurvedImages.md), built for $(u_n),(v_n)$ and $\eta'=\eta/(2d^2)$, under the increasing affine bijection $[0,1]\to I_\xi$. The conclusions of Theorem 2.1 are invariant under this map (ratio bounds change by a fixed factor). Put
$$E=\{z\in[0,1]^d:\langle\xi,z\rangle\in E_\xi\text{ for all }\xi\in\Xi\}.$$
It is compact, and by the slab bound $|[0,1]^d\setminus E|\le\sum_\xi\sqrt d\,|I_\xi\setminus E_\xi|\le(2d-1)\sqrt d\cdot\sqrt d\,\eta'<\eta$.

## 2. The affine theorem

**Theorem 4.1.** Let $d\ge1$ and let $X,Y\subset\mathbb R^d$ be infinite. For every $\eta>0$ there is a compact $E\subset[0,1]^d$ with $|E|>1-\eta$ such that
$$a+S(X)+T(Y)\not\subset E$$
for all $a\in\mathbb R^d$ and all invertible linear maps $S,T$ of $\mathbb R^d$. If $X$ and $Y$ are bounded, $E$ can be chosen so that also $a+f(X)+g(Y)\not\subset E$ for all maps $f,g$ that are $C^1$ on neighbourhoods of $\overline X$, respectively $\overline Y$, with invertible derivative at every point of $\overline X$, respectively $\overline Y$.

*Proof.* If $X$ is unbounded, then $S(X)+T(y)$ is unbounded for each $y\in Y$, so it is not contained in $[0,1]^d$; likewise if $Y$ is unbounded. So assume both are bounded. Pick an accumulation point $x^*$ of $X$ and distinct $x_n\in X\setminus\{x^*\}$ with $x_n\to x^*$; passing to a subsequence, $e_n=(x_n-x^*)/|x_n-x^*|\to e$, a unit vector. Pick $y^*$, $y_n$ and $f_n\to f$ in the same way, and put $u_n=|x_n-x^*|$, $v_n=|y_n-y^*|$. Let $E$ be as in §1.

Suppose $a+S(X)+T(Y)\subset E$. Since $Se\ne0\ne Tf$, choose $\xi\in\Xi$ with $c_1=|\langle\xi,Se\rangle|>0$ and $c_2=|\langle\xi,Tf\rangle|>0$. Put $x'=\langle\xi,a+Sx^*+Ty^*\rangle$, $r_n=\langle\xi,S(x_n-x^*)\rangle=u_n\langle\xi,Se_n\rangle$ and $s_n=v_n\langle\xi,Tf_n\rangle$. Since $\langle\xi,Se_n\rangle\to\langle\xi,Se\rangle$, there is $n_0$ with $|r_n|/u_n\in[c_1/2,2c_1]$ and $|s_n|/v_n\in[c_2/2,2c_2]$ for $n\ge n_0$. For all $i,j$,
$$x'+r_i+s_j=\langle\xi,a+Sx_i+Ty_j\rangle\in E_\xi ,$$
contradicting Theorem 2.1(1) (transported to $I_\xi$).

For the addendum, the same argument works with $Df(x^*)e\ne0$ in place of $Se$, since $f(x_n)-f(x^*)=u_n\big(Df(x^*)e_n+o(1)\big)$, so $r_n/u_n\to\langle\xi,Df(x^*)e\rangle$; likewise for $g$. ∎

In particular, similarities $b+tR(X+Y)$ with $R$ orthogonal and $t\neq0$ are covered, with $S=T=tR$.

## 3. The curved theorem

**Theorem 4.2.** Let $d\ge1$ and let $x_n\to x^*$ and $y_n\to y^*$ be sequences in $\mathbb R^d$ with $x_n\ne x^*$, $y_n\ne y^*$, such that the directions $e_n=(x_n-x^*)/|x_n-x^*|$ and $f_n=(y_n-y^*)/|y_n-y^*|$ converge to unit vectors $e$ and $f$. Put $u_n=|x_n-x^*|$, $v_n=|y_n-y^*|$, and suppose $W(U,V)$ or $W(V,U)$ holds for $U=\{u_n\}$ and $V=\{v_n\}$. For every $\eta>0$ there is a compact $E\subset[0,1]^d$ with $|E|>1-\eta$ such that the following holds. Let $G:\Omega\to\mathbb R^d$ be $C^2$ on an open set $\Omega\ni(x^*,y^*)$ of $\mathbb R^d\times\mathbb R^d$ with
$$D_xG(x^*,y^*)\,e\ne0\quad\text{and}\quad D_yG(x^*,y^*)\,f\ne0$$
(for instance, both partial derivatives invertible). Then for every $n_0$ there are $i,j\ge n_0$ with $(x_i,y_j)\in\Omega$ and $G(x_i,y_j)\notin E$.

*Proof.* Build $E$ as in §1, using for each $E_\xi$ the set of Theorem 2.1 with property 2 (for the pair $(u_n),(v_n)$ if $W(U,V)$ holds, and with the roles of the two sequences exchanged if $W(V,U)$ holds). Given $G$, choose $\xi\in\Xi$ with $\langle\xi,D_xG(x^*,y^*)e\rangle\ne0\ne\langle\xi,D_yG(x^*,y^*)f\rangle$ and put $g=\langle\xi,G\rangle$, a real $C^2$ function. Let
$$x'=g(x^*,y^*),\quad r_n=g(x_n,y^*)-x',\quad\zeta_n=g(x^*,y_n)-x',\quad\varepsilon_{n,n'}=g(x_n,y_{n'})-g(x_n,y^*)-g(x^*,y_{n'})+x'.$$
Then $r_n=u_n\big(\langle\xi,D_xG(x^*,y^*)e_n\rangle+o(1)\big)$, so $|r_n|/u_n\to|\langle\xi,D_xG(x^*,y^*)e\rangle|>0$, and likewise $|\zeta_n|/v_n\to|\langle\xi,D_yG(x^*,y^*)f\rangle|>0$. On a convex neighbourhood of $(x^*,y^*)$,
$$\varepsilon_{n,n'}=\int_0^1\!\!\int_0^1D^2_{xy}g\big(x^*+\sigma(x_n-x^*),\,y^*+\tau(y_{n'}-y^*)\big)[x_n-x^*,\,y_{n'}-y^*]\,d\sigma\,d\tau,$$
so $|\varepsilon_{n,n'}|\le\|D^2_{xy}g\|_\infty u_nv_{n'}$ for large $n,n'$. If $G(x_i,y_j)\in E$ for all large $i,j$, then $x'+r_i+\zeta_j+\varepsilon_{i,j}=g(x_i,y_j)\in E_\xi$ for all large $i,j$, contradicting Theorem 2.1(2) transported to $I_\xi$. ∎

**Example (complex products).** Identify $\mathbb C$ with $\mathbb R^2$. Let $X=\{1+2^{-2^n}\omega_n\}$ and $Y=\{1+e^{-n^2}\omega'_n\}$, where $\omega_n,\omega'_n$ are unit complex numbers converging to some $\omega,\omega'$ (for instance constant). Here $U=\{2^{-2^n}\}$ and $V=\{e^{-n^2}\}$ satisfy $W(U,V)$ (Example 1 of [Smooth images of two sequences](CurvedImages.md)). Apply Theorem 4.2 with $G(x,y)=a+T(xy)$, where $xy$ is complex multiplication and $T$ is an invertible real-linear map of $\mathbb R^2$; here $D_xG=T\circ(\text{multiplication by }y^*)$ and $D_yG=T\circ(\text{multiplication by }x^*)$ are invertible because $x^*=y^*=1$. So one compact $E\subset[0,1]^2$ of measure $>1-\eta$ contains no set $a+T(X\cdot Y)$, for any $a\in\mathbb C$ and invertible real-linear $T$; in particular no complex-affine copy $a+s\,X\cdot Y$, $s\in\mathbb C\setminus\{0\}$.

*Remark.* The projection argument uses that the directions of $f(x_n)-f(x^*)$ converge after a linear change. For general bi-Lipschitz maps $f$ of $\mathbb R^d$, $d\ge2$, the projections $\langle\xi,f(x_n)-f(x^*)\rangle$ need not be comparable to $u_n$ for any fixed $\xi$ in a finite set, and the argument does not apply; the bi-Lipschitz two-summand statement of the preprint Hexagon 2612.05234 is one-dimensional.

*Remark on the hypothesis of Theorem 4.2.* The directions $e_n$ must converge along the given sequence itself. Passing to a subsequence to obtain convergence, as in the proof of Theorem 4.1, can destroy the window condition, since $W$ is not inherited by subsets of $U$. For this reason the complex example above assumes that $\omega_n$ and $\omega'_n$ converge; for arbitrary unit numbers $\omega_n$ the argument gives nothing.
