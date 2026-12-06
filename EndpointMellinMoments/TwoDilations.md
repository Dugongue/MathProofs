# The exact real augmentation condition at two modular dilation scales

Fix distinct primes $p,q$ away from the conductor of $E$. Write $a=\log p$, $b=\log q$, and on the Schwartz space $\mathcal S(\mathbb R)$ set $\Delta_a h(x)=h(x+a)-h(x)$ and analogously for $b$. For the normalized Mellin kernel $g_f(x)=e^xf(i e^x/\sqrt N)$ these are the differences produced, up to the choice of sign, by the modular degeneracy maps: the differential $p f(p\,\cdot)$ has kernel $g_f(x+a)$. The kernel $g_f$ is Schwartz by exponential decay at $\infty$ and Fricke reflection at zero; the same decay holds for its derivatives.

**Two-dilation theorem.** For any integer $r\ge1$ and any $g\in\mathcal S(\mathbb R)$ the following equality of spaces holds:
$$
\left\{g\mid \int_{\mathbb R}x^j g(x)\,dx=0\text{ for }0\le j<r\right\}
=\Delta_a^r\mathcal S(\mathbb R)+\Delta_b^r\mathcal S(\mathbb R).
$$
The right side is the actual sum of the two images. No closure is required. For any decomposition $g=\Delta_a^r h+\Delta_b^r k$ in this equality,
$$
\int_{\mathbb R}x^rg(x)\,dx=(-1)^r r!\left(a^r\int_{\mathbb R}h+b^r\int_{\mathbb R}k\right).
$$
In particular the weighted sum on the right has the same value for every such decomposition. One dilation alone would also require zeros of the Fourier transform at all the nonzero frequencies of its period lattice.

**Proof.** Changing variables transfers each difference to the degree-$j$ polynomial against which it is integrated. Its $r$-th difference is zero for $j<r$ and equals $(-a)^rr!$ for $j=r$. This proves one inclusion and the last formula.

For the converse use $\widehat g(\xi)=\int g(x)e^{-ix\xi}\,dx$. The moments imply $\widehat g(\xi)=\xi^r u(\xi)$ near zero with $u$ smooth, by Taylor's formula. Set $m_c(\xi)=(e^{ic\xi}-1)^r$ for $c=a,b$, and $D(\xi)=|m_a(\xi)|^2+|m_b(\xi)|^2$. Multiplicative independence makes zero the only common zero. Away from zero put
$$
\widehat h=\frac{\overline{m_a}}{D}\widehat g,\qquad
\widehat k=\frac{\overline{m_b}}{D}\widehat g.
$$
These functions extend smoothly across zero: write $m_c(\xi)=\xi^r v_c(\xi)$ with $v_c(0)=(ic)^r\ne0$, and cancel $\xi^{2r}$. For large $|\xi|$ the reciprocal of $D$ and each of its derivatives grow at most polynomially. To verify this, take nearest integers $m,n$ to $a\xi/(2\pi),b\xi/(2\pi)$ respectively. The nonzero linear form $mb-na$ has absolute value bounded below by $C(1+|m|+|n|)^{-K}$ for constants depending only on $p,q$, by the theorem on linear forms in logarithms of algebraic numbers. Both integers cannot be zero at large $|\xi|$, and multiplicative independence excludes any other zero of this form. On the other hand its absolute value is bounded above by a fixed constant times the larger of $|a\xi-2\pi m|,|b\xi-2\pi n|$. These distances are each at most $\pi$ and comparable to the corresponding $|e^{ic\xi}-1|$. Thus $D$ is bounded below by an inverse polynomial. Its derivatives are bounded, giving the derivative estimates for the reciprocal. [Matveev, linear forms in logarithms](https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf).

The two extended functions are Schwartz. The exact identity $\widehat g=m_a\widehat h+m_b\widehat k$ and Fourier inversion finish the proof. Real inputs have real solutions by taking real parts.

Let $I$ denote the augmentation ideal acting by these two translations. The theorem gives $I^r\mathcal S=\Delta_a^r\mathcal S+\Delta_b^r\mathcal S$: any mixed product of $r$ differences kills the first $r$ moments under integration. In particular the complex rank statement for a curve of algebraic rank $r$ says that the distinguished primitive $g_f$ belongs to $I^r\mathcal S$ and has nonzero image in $I^r\mathcal S/I^{r+1}\mathcal S$. For $r=0$ the criterion is simply that its integral be nonzero.

The Mellin kernel produced by applying $r$ marked differences to a given function belongs to $I^r\mathcal S$ by construction. To prove BSD one needs this membership for $g_f$ itself and a nonzero top integral. The inverse-transform proof above produces witnesses **after** the lower moments vanish. It cannot be used to deduce that vanishing from endpoint independence.

There is a precise restriction on a direct translation-intertwining proof. On the smooth functions on the compact real identity component of $E$, every orbit under translation by a point is precompact in the smooth topology. If a continuous linear map into $\mathcal S(\mathbb R)$ intertwines that translation with a nonzero real shift, it must vanish. Indeed the forward shift orbit of a nonzero Schwartz function tends pointwise to zero but keeps constant positive supremum norm. It cannot have a convergent subsequence in the Schwartz topology. This rules out transferring the claim by such an intertwiner on the compact endpoint circle. It leaves open correspondences involving the arithmetic of the discrete Mordell–Weil group, heights, or distinguished cycles.
