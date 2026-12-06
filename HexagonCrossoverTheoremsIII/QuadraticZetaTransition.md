# The parameter scale and positive-root transition for quadratic-power Duursma zeta polynomials

Let \(m\ge2\) and \(q>0\) with \(q\ne1\). Let \(P_{m,q}(T)\) be the Duursma zeta polynomial of the formal weight enumerator \(W_{m,q}(x,y)=(x^2+(q-1)y^2)^m\). Its critical circle is \(|T|=q^{-1/2}\).

**Theorem.** If \(0<|q-1|\le 3/(16m)\), then all \(2m-2\) zeta zeros are simple and on the critical circle. For a fixed \(c>0\) put \(q_m=1+c/m\). There is a unique constant \(c_*\in(2,4)\) satisfying
\[
 \frac{c_*}{2}\int_0^1 e^{-c_* x(1-x)}\,dx=1.
 \tag{1}
\]
For \(c<c_*\), the zeta polynomial \(P_{m,q_m}\) has no positive real zeros for all sufficiently large \(m\). For \(c>c_*\), it has exactly two positive real zeros for all sufficiently large \(m\), both simple and off the critical circle. They satisfy
\[
 T_\pm=q_m^{-1/2}\exp\!\left(\frac{\pm s_c+o(1)}{2m}\right),
\]
where \(s_c>0\) is the unique positive zero of
\[
 G_c(s)=\int_0^1
   \left(1-\frac c2(1-y^2)\right)e^{-c(1-y^2)/4}\cosh(sy/2)\,dy .
 \tag{2}
\]
Consequently the largest symmetric open interval about \(q=1\) on whose puncture the circle property holds has radius \(\Theta(m^{-1})\). Its radius \(\rho_m\) satisfies \(\liminf_m m\rho_m\ge3/16\) and \(\limsup_m m\rho_m\le c_*\). The constant \(c_*\) is the positive-real-zero transition on the scale \(q-1=c/m\).

## Coefficients and uniform circle stability

Put \(u=q-1\), \(g=m-1\), and \(N=2g\). The normalized zeta polynomial \(Q(z)=P_{m,q}(z/\sqrt q)/P_{m,q}(0)\) is reciprocal of degree \(N\) and has constant and leading coefficients \(1\). These facts follow from MacWilliams invariance and the functional equation, with \(P_{m,q}(0)=1/(2m-1)\). The coefficient form of Duursma's transform for this family gives
\[
 a_k:=[z^k]Q(z)=q^{-k/2}\sum_{r=0}^{g}D_{m,r}u^r
        \left(\binom{k}{2r}-u\binom{k}{2r+1}\right),
 \qquad
 D_{m,r}=\frac{(2r+1)!!}{\prod_{j=1}^{r}(2m-2j-1)} .
 \tag{3}
\]
The empty product is one. For completeness the normalized weight coefficient with offset \(2r\) is \(\binom m{r+1}u^r/\binom{2m}{2r+2}\), and the normalized odd offsets vanish. Dividing the former coefficient by \(1/(2m-1)\) gives \(D_{m,r}u^r\). The inverse transform from offset \(2r\) to zeta coefficient \(k\) multiplies it by \(\binom{k+1}{2r+1}-q\binom{k}{2r+1}\). Pascal's identity gives (3). [Long](https://hexagonmath.org/2612.00543v1) · [Chinen and Imamura](https://www.rs.tus.ac.jp/sutjmath/_userdata/57-1/04-chinen-imamura.pdf)

For a finite sequence \(b\) set \(\mathrm{TV}(b)=\sum_{k=1}^N|b_k-b_{k-1}|\). Write \(v=|u|\) and \(b_k=q^{k/2}a_k\). Every \(\binom{k}{d}\) is nondecreasing in \(k\). The signed sum (3) therefore implies
\[
 \max_k|b_k|\le M,\qquad
 \mathrm{TV}(b)\le M-1,
\quad
 M=\sum_r D_{m,r}v^r\left(\binom{N}{2r}+v\binom{N}{2r+1}\right).
\]
Cancellation of the odd factors in the falling factorial for the binomial coefficient proves
\[
 D_{m,r}\binom{N}{2r}=(2r+1)\binom gr,\qquad
 D_{m,r}\binom{N}{2r+1}=(N-2r)\binom gr .
\]
Thus \(M=(1+v)^g+4gv(1+v)^{g-1}\). If \(m v\le d=3/16\), the binomial bound \((1+v)^g\le 1/(1-gv)\) gives \(M\le(1+4d)/(1-d)=28/13\). The monotone sequence \(q^{-k/2}\) has maximum at most \(1/(1-d)=16/13\) and total variation at most \(d/(1-d)=3/13\). For \(q<1\) these estimates follow from \((1-v)^g\ge1-gv\). For \(q>1\) one uses \(1-(1+v)^{-g}\le gv\). The product estimate for total variation now gives
\[
 \mathrm{TV}(a)\le \frac{16}{13}\left(\frac{28}{13}-1\right)
                   +\frac3{13}\frac{28}{13}
                 =\frac{324}{169}<2.
 \tag{4}
\]

This variation bound implies the circle property for any real reciprocal polynomial \(Q\) of even degree \(N\) with \(a_0=a_N=1\). Indeed
\[
 (1-z)Q(z)=1-z^{N+1}+\sum_{k=1}^N(a_k-a_{k-1})z^k .
\]
At \(\theta_j=(2j+1)\pi/(N+1)\) for \(j=0,\ldots,N\), the first two terms sum to \(2\) and the error has modulus less than \(2\). The value of \((1-e^{i\theta_j})Q(e^{i\theta_j})\) is real, since it equals \(2(-1)^j\sin(\theta_j/2)\) times the real number \(e^{-ig\theta_j}Q(e^{i\theta_j})\). It is therefore positive. The latter real continuous function has alternating signs at the \(N+1\) sample points. The \(N\) open intervening arcs give \(N\) distinct unit-circle roots, exhausting the degree and proving simplicity. Applying this argument to (4) proves the first part of the theorem.

## Uniform limit on the transition scale

Now \(u=c/m\) with fixed \(c>0\). Uniformly for \(0\le k\le2m-2\), writing \(x=k/(2m)\), formula (3) gives
\[
 a_k \longrightarrow f_c(x):=\bigl(1-2c x(1-x)\bigr)e^{-c x(1-x)}
 \tag{5}
\]
in the sense that the maximum absolute difference tends to zero. For each fixed \(r\), the term before multiplication by \(q^{-k/2}\) converges uniformly to
\[
 \bigl(2r+1-2c x\bigr)\frac{(c x^2)^r}{r!}
\]
by the fixed-size falling-factorial expansion. To justify summing, the absolute even-binomial and odd-binomial terms are bounded respectively by \((2r+1)c^r/r!\) and \(2c\,c^r/r!\). This follows from the preceding exact formulas at \(N\) and the inequality \(\binom gr\le m^r/r!\). These bounds are summable independently of \(m,k\). Finally \(q^{-k/2}=e^{-cx}+o(1)\) uniformly. Summing the exponential series gives (5).

Define the entire function
\[
 H_{m,c}(s)=\frac{e^{-g s/(2m)}}{2m}Q(e^{s/(2m)}).
\]
From (5) and the uniform convergence of Riemann sums on each compact set of complex \(s\),
\[
 H_{m,c}(s)\ \longrightarrow\ \int_0^1 f_c(x)e^{s(x-1/2)}\,dx=G_c(s)
 \tag{6}
\]
locally uniformly on the complex plane. The equality follows by the symmetry under \(x\mapsto1-x\) and changing variable \(y=2x-1\) on the upper half. Positivity and convergence for real \(s\) suffice away from zeros, while the complex uniform convergence controls multiplicities near a limiting zero.

At \(s=0\) an integration of the derivative of \((x-\tfrac12)e^{-cx(1-x)}\) gives
\[
 G_c(0)=1-\frac c2\int_0^1 e^{-c x(1-x)}\,dx
       =D'(\sqrt c/2),\qquad
 D(a)=e^{-a^2}\int_0^a e^{v^2}\,dv .
\]
Here \(D'(a)=1-2aD(a)\). The value \(G_c(0)\) is positive for \(0<c\le2\), since the integral is strictly less than one. For \(c=4\) it is negative. In fact \(\int_0^1e^{y^2}dy\ge1+1/3+1/10>e/2\). At any positive zero of \(D'\), one has \(D''=-2D<0\). Each crossing is strictly downward, so there is exactly one such zero, and (1) has the stated unique solution.

If \(0<c\le2\), the integrand defining \(G_c(s)\) is nonnegative and positive off a finite set for real \(s\), so \(G_c\) is strictly positive on the real axis. If \(c>2\), write \(b=\sqrt{1-2/c}\). The multiplier of \(\cosh(sy/2)\) in (2) is negative for \(0\le y<b\) and positive for \(b<y\le1\). For \(s>0\) the ratio \(\cosh(sy/2)/\cosh(sb/2)\) is strictly increasing in \(s\) for \(y>b\) and strictly decreasing for \(y<b\), because \(y\tanh(sy/2)\) increases with nonnegative \(y\). It follows that \(G_c(s)/\cosh(sb/2)\) has positive derivative for \(s>0\). It diverges to \(+\infty\), by restricting the positive integral to a closed interval above \(b\) and bounding the negative part by its unweighted magnitude. Thus for \(c<c_*\) there are no real zeros, while for \(c>c_*\) there is exactly one positive simple real zero \(s_c\), with a negative partner by evenness.

## Complete positive-real count

It remains to exclude zeros escaping the bounded \(s\) region in (6). For any fixed \(c>0\), choose constants \(0<\alpha<\gamma<1\) so close to \(1\) that \(f_c\) is strictly positive on \([\alpha,1]\). Uniform convergence in (5) shows that all \(a_k\) with \(k/(2m)\ge\alpha\) are at least some fixed \(p>0\) for large \(m\), and all coefficients in absolute value are at most some fixed \(B\). For \(s\ge0\), the contribution to \(Q(e^{s/(2m)})\) from \(k/(2m)\ge\gamma\) is at least a fixed positive constant times \(m e^{s\gamma}\). Every negative contribution is from \(k/(2m)<\alpha\) and together they are at most \(2mB e^{s\alpha}\) in absolute value. Thus a fixed \(S\) depending on \(c\) suffices for positivity of \(Q(e^{s/(2m)})\) for all real \(s\ge S\) and all large \(m\). Reciprocity gives the same conclusion for \(s\le-S\). Increasing \(S\) if necessary captures the two limiting roots when they exist.

If \(c<c_*\), uniform convergence on \([-S,S]\) preserves strict positivity, giving the claimed zero count. If \(c>c_*\), take two disjoint small complex disks centered at \(\pm s_c\), in each of which \(G_c\) has exactly one zero counted with multiplicity. Equation (6) and Rouché's theorem give one zero in each disk for all large \(m\). The coefficients are real, so each of the two zeros is real by conjugation and uniqueness within its disk. The remaining compact part of the real segment has no zeros by uniform convergence. The two real \(s\) values therefore account for every positive real zeta zero, and the displayed locations follow by taking arbitrarily small disks. Since the limiting \(s\) values are nonzero, these zeros are off the critical circle. Every \(c>c_*\) excludes \(q=1+c/m\) from this interval for all large \(m\). Taking the infimum over these constants proves the asserted limit superior.

## Relation to earlier work

Long proves the circle property in an \(m\)-dependent neighborhood of one and classifies the special value \(q=2\). The quantitative neighborhood here works simultaneously in every degree. The rescaled positive-root result identifies when a reciprocal pair leaves the circle at \(q=1+c/m\), including its limiting positions. The calculation uses the quadratic-power family only. [Long](https://hexagonmath.org/2612.00543v1) · [Chinen and Imamura](https://www.rs.tus.ac.jp/sutjmath/_userdata/57-1/04-chinen-imamura.pdf)
