# Recovering a periodic sequence from sparse zeros of a derivative

Let $f$ be a nonzero complex periodic sequence of period $q$ and mean zero. For $\Re s>1$ and complex $\alpha$ define
$$
 F_{\alpha,f}(s)=\sum_{n\ge2} f(n)(\log n)^\alpha n^{-s}.
$$
We use real logarithms of positive numbers. For positive integer orders this is an ordinary derivative up to sign. The omission of the constant term specifies the convention also at order zero. The continuation will be entire.

## 1. Inverse theorem

Let $f,g$ have a common period $q$, taking a common multiple if needed. Put $B=\lfloor q/2\rfloor$. Suppose $\alpha\ne0$ and there are zeros $s_j$ of $F_{\alpha,f}$ and $t_j$ of $F_{\beta,g}$ with
$$
   X_j=1-\Re s_j\longrightarrow\infty,\qquad
   |s_j-t_j|=o\left(B^{-X_j}(\log X_j)^{-2}\right).        \tag{1}
$$
Then $\alpha=\beta$ and $g$ is a scalar multiple of $f$. In particular, sharing any sequence of zeros tending arbitrarily far left suffices. No lower density is required. For $q\ge4$ the little-oh in (1) cannot in general be replaced by big-oh, even for real coefficients and a fixed positive order.

For Dirichlet characters the scalar ambiguity disappears by evaluating the sequences at one. In particular the differentiated series of two distinct nonprincipal primitive characters cannot share zeros arbitrarily far left at any fixed positive orders. In contrast, the undifferentiated $L$-functions of all nonprincipal primitive characters of the same parity share the same progression of trivial zeros.

The proof uses both ends of the finite Fourier spectrum. The slope of the zero sequence records the ratio of its two endpoint frequencies. Differentiation introduces a small displacement from which the absolute frequencies can also be recovered. Subtracting the two series after matching their first frequencies then proves uniqueness.

## 2. A two-term reflection estimate

Define
$$
 c_j=\sum_{n=1}^q f(n)e^{-2\pi ijn/q},\qquad
 h_\epsilon=\min\{j\ge1:c_{\epsilon j}\ne0\},\qquad
 C_\epsilon=c_{\epsilon h_\epsilon},\quad \epsilon=\pm1.
$$
As $c_0=0$ and the Fourier transform is invertible, both indices exist and $h_++h_-\le q$. Set
$$
 \omega=\pi/2,\quad
 \kappa_\epsilon=\log\frac q{2\pi h_\epsilon}+i\epsilon\omega,\qquad
 w=1-s,\quad X=\Re w,\quad L=\log w.
$$
In the right half-plane use principal logarithms. Put
$$
 T_{\alpha,f}(w)=\frac{qF_{\alpha,f}(1-w)}{\Gamma(w)},\quad
 Z_\epsilon(w)=C_\epsilon e^{\kappa_\epsilon w}(L+\kappa_\epsilon)^\alpha,
 \quad M_f(w)=\max_{\epsilon=\pm1}|Z_\epsilon(w)|.
$$
The scale $M_f$ also depends on the order, fixed whenever this notation is used. For $X$ large and all $\Im w$,
$$
 T_{\alpha,f}(w)=Z_+(w)+Z_-(w)+O(M_f(w)/X).              \tag{2}
$$
The constants are uniform for orders in compact subsets of $\mathbb C$.

Here are details for complex coefficients, including the case where the frequencies differ. Let $F(s)=\sum f(n)n^{-s}$ with the sum starting at one. By the [Hurwitz reflection formula](https://dlmf.nist.gov/25.11.E9), for $X>1$
$$
 \frac{q F(1-w)}{\Gamma(w)}
 =\sum_{\epsilon=\pm1} e^{\kappa_\epsilon w}
          \sum_{n\ge h_\epsilon} c_{\epsilon n}(n/h_\epsilon)^{-w}.
$$
Each inner sum is $C_\epsilon+O(e^{-cX})$ for some $c>0$, also after any fixed bounded complex shift of $w$. For any positive integer $m>\Re\alpha$ and $\mu=m-\alpha$,
$$
 F_{\alpha,f}(1-w)=\frac1{\Gamma(\mu)}
  \int_0^\infty u^{\mu-1}(-\partial_u)^m F(1-w+u)\,du .       \tag{3}
$$
This follows first by integrating the absolutely convergent series when $\Re w<0$. The function $F$ is entire by the zero mean and the Hurwitz representation. The exponential decay of its positive derivatives far to the right proves locally uniform convergence everywhere, giving the continuation.

For $|u|\le3$, the gamma ratio is $e^{-uL}(1+O(|w|^{-1}))$ by [Stirling's formula](https://dlmf.nist.gov/5.11). Thus $q F(1-w+u)/\Gamma(w)$ is the sum of
$$
 e^{\kappa_\epsilon w} e^{-u(L+\kappa_\epsilon)}
       (C_\epsilon+O(|w|^{-1}+e^{-cX})).
$$
The errors inside parentheses are analytic with the same bounds on their first $m$ derivatives on $[0,2]$ by Cauchy's estimate. On this interval (3) therefore gives the two powers in (2), using the gamma integrals extended to infinity. The error from this extension is bounded by a constant times $\max|e^{\kappa_\epsilon w}|(1+|L|)^m |w|^{-2}$. The differentiated errors integrated near zero cost $O(M_f(|w|^{-1}+e^{-cX}))$ since $|L|^m(\Re L)^{-\Re\mu}\asymp |L|^{\Re\alpha}$.

For clarity, on $2\le u\le X-3$ use
$$
             |\Gamma(w-u)/\Gamma(w)|\le(C/|w|)^u ,
$$
obtained by integrating the digamma estimate and using
$\int_0^u\log(1-v/X)\,dv\ge-u$. The reflected inner series and their derivatives are bounded there. The exponential factors cost at most a constant to the power $u$, and gamma differentiation at most $O((1+|L|)^m)$. Thus this part satisfies the same bound as the extension error. Finally the undivided integral on $u\ge X-3$ has polynomial growth in $|w|$ by Euler summation on fixed vertical strips followed by exponential decay on the right. Stirling gives
$$
 |\Gamma(w)|\,\max|e^{\kappa_\epsilon w}|
     \gg |w|^{X-1/2} e^{-C X}
$$
by choosing the sign contributing $e^{\omega|\Im w|}$. This absorbs any fixed polynomial as $X$ grows, uniformly even for large imaginary parts. These bounds prove (2). On any radius-one disk about $w$ the scale changes by at most a bounded factor, so we also have
$$
                         |T_{\alpha,f}'(w)|\ll M_f(w).     \tag{4}
$$

## 3. Reading the first frequencies

Write $d=\kappa_+-\kappa_-=\log(h_-/h_+)+i\pi$. Suppose along any sequence with $X\to\infty$ we have
$$
                 T_{\alpha,f}(w)=o(M_f(w)/\log^2 X).
$$
The two terms in (2) must then have asymptotically equal moduli and opposite phases. Since their logarithmic powers have ratio tending to one, taking real parts of the logarithm of their ratio first gives
$$
 \Im w=\frac{\Re d}{\pi}X+O(1),\qquad
                         e^{dw}\longrightarrow-C_-/C_+ . \tag{5}
$$
In particular $|w|\asymp X$. Fix a logarithm $b$ of $-C_-/C_+$. Taking the branch near one for the correcting factor and expanding the logarithms gives, for integers $j$ tending to positive infinity,
$$
 dw=b+2\pi i j-\frac{\alpha d}{L}
       +\frac{\alpha d(\kappa_++\kappa_-)}{2L^2}
       +o(|L|^{-2}).                                     \tag{6}
$$
Indeed the correction is $\alpha(\log(L+\kappa_-)-\log(L+\kappa_+))$ up to the stated error.

For each sufficiently large $j$ there is exactly one zero near $w_j^0=(b+2\pi i j)/d$, and these account for all sufficiently far left zeros in the $s$ coordinate. To see this, divide by $Z_-$ and use (2) on any sufficiently small fixed circle about $w_j^0$. The normalized function differs from $1-\exp(d(w-w_j^0))$ by $o(1)$ uniformly there. Apply Rouché and then (6) to exclude additional zeros. In particular all the distant zeros are simple.

Now put $w=1-s_j$ in (1). Formula (4) gives
$$
       |T_{\beta,g}(w)|=o\big(M_g(w) B^{-X}/\log^2 X\big).
$$
Hence (5) and (6) apply simultaneously to both sequences at exactly the same arguments. Equation (5) gives equality of $d$ and of the coefficient ratio. Taking the same logarithm $b$ in (6), the two integers there must agree eventually since the corrections tend to zero. Comparing first-order terms gives $\alpha=\beta$. Comparing second-order terms gives equality of $\kappa_++\kappa_-$ since $\alpha\ne0$. The two frequencies therefore agree separately.

Rescale $g$ to match both coefficients. Then $M_g=M_f$. If $p=f-g$ is nonzero, its two first indices are strictly larger than those of $f$ and at least one is at most $B$. For this sign the ratio between the corresponding exponential moduli for $p$ and $f$ is
$$
                (h_\epsilon(f)/h_\epsilon(p))^X\ge B^{-X}.
$$
The logarithmic powers have comparable moduli, and the two terms for $f$ are comparable by (5). Thus $M_p(w)\gg B^{-X}M_f(w)$. Linearity shows $T_{\alpha,p}(w)=o(M_p(w)/\log^2 X)$. Applying the same simultaneous comparison to $p$ and $f$ forces their two first indices to agree, a contradiction. This proves the inverse assertion.

## 4. Sharpness and the imaginary displacement of Dirichlet zeros

Here is a more precise perturbation formula. Fix a real $\alpha\ne0$. Suppose $f,p$ have the same parity $\delta\in\{1,-1\}$, so $f(-n)=\delta f(n)$ and likewise for $p$. Their first positive Fourier indices are $h<d$ respectively. In this section $d$ denotes the second index. Suppose $f$ has real Fourier coefficients, which for odd parity means it is purely imaginary as a sequence. Put $C=c_h(f)$ and $D=c_d(p)$. For the distant zeros in the $w$ coordinate, let $W$ be a zero for $f$ and $W'$ the nearby zero for $f+p$. Then $W$ is real and
$$
 W'-W=-\frac{D}{C}\left(\frac hd\right)^W
             \frac{\alpha\log(d/h)}{\log^2 W}\,(1+o(1)).    \tag{7}
$$

For the proof put
$$
 a_j=\log(q/(2\pi j)),\qquad
 M_j=( (\log w+a_j)^2+\omega^2)^{1/2},\qquad
 \beta_j=\arctan\frac{\omega}{\log w+a_j}.
$$
Use the branches real for sufficiently large real $w$. Let $\Psi=\cos$ for even parity and $\Psi=\sin$ for odd parity, and let $K=2$ or $2i$ respectively. On fixed-radius disks about the positive real axis at large $X$, (2) reads
$$
 \frac{T_{\alpha,f}(w)}{KC e^{a_h w} M_h^\alpha}
                =\Psi(\omega w+\alpha\beta_h)+O(1/X),
$$
with the analogous formula for $p$ using $d,D$. The normalized errors are analytic and their first two derivatives obey the same bound on smaller disks. Conjugation and the uniqueness in §3 make $W$ real. At $W$ the derivative of the displayed normalized function equals $\omega\Psi'(\omega W+\alpha\beta_h)+O(1/W)$ and has modulus tending to $\omega$. In the formula for $p$ the argument changes by
$$
 \alpha(\beta_d-\beta_h)=\frac{\alpha\omega\log(d/h)}{\log^2 W}(1+o(1)).
$$
Thus after dividing both functions by the same factor $KC e^{a_h w}M_h^\alpha$, the perturbation at $W$ is its trigonometric derivative times this change, times $(D/C)(h/d)^W(1+o(1))$. Its derivative is $O((h/d)^W)$ in a fixed neighborhood. Rouché on a circle of radius a sufficiently large fixed multiple of $(h/d)^W/\log^2 W$ puts $W'$ inside, and first-order Taylor expansion gives (7).

Take $f(n)=\cos(2\pi n/q)$ and $p(n)=\cos(2\pi Bn/q)$, for $q\ge4$. Then $h=1,d=B$, with $C,D$ nonzero. Formula (7) proves the asserted sharpness at every such period.

**Application to primitive characters.** Let $\chi$ be a nonreal primitive character of conductor $q$. Normalize its periodic sequence by a nonzero scalar so that $c_1=1$. The [primitive Gauss sum identity](https://dlmf.nist.gov/27.10) gives $c_j=\overline{\chi(j)}$. Split these Fourier coefficients into their real and imaginary parts, writing the normalized sequence as $f+p$ with $c_j(f)=\Re\overline{\chi(j)}$ and $c_j(p)=i\Im\overline{\chi(j)}$. Both sequences have parity $\chi(-1)$. Let
$$
          d=\min\{j\ge2: \Im\chi(j)\ne0\}.
$$
For the zeros $\rho=1-W'$ of the derivative of order $\alpha$, (7) yields
$$
      \Im\rho=
        -\alpha\,\Im\chi(d)\,\log d\
          \frac{d^{-W}}{\log^2 W}\,(1+o(1)).              \tag{8}
$$
Here $W$ is the real comparison zero above. Equivalently replace $W$ by $1-\Re\rho$ in the right hand side since their difference tends to zero.

For the ordinary first derivative the existence of a unique zero in each distant trivial strip is part of [Akatsuka and Suriajaya, Theorem 1.2](https://arxiv.org/pdf/1604.08015#page=2). Formula (8) determines the eventual side and size of the departure from the axis for every fixed nonzero real order. In particular precisely one of the conjugate characters has infinitely many such zeros in $0<\Im s\le T$ for every $T>0$, while the other has only finitely many there. For the latter assertion the far left zeros are all below the axis and the first nonzero Dirichlet term excludes zeros sufficiently far right. The remaining closed rectangle is compact.
