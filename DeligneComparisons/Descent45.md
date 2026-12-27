# Cubic leading coefficients with common semistable ramification

Let $A/\mathbb Q$ be a principally polarized abelian variety of dimension $g$, and let $\chi$ be a primitive Dirichlet character of order three, of conductor $a$, cutting out the cyclic cubic field $F$. Assume the results and functional-equation hypotheses of §10.4 of OpenAI, [Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture](https://github.com/openai/math/blob/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/paper.pdf), December 25, 2026, through equation (10.5), including the stated BSD inputs. In particular the functional equations of $A$ and its twist must have the usual local epsilon factors.

**Theorem.** Suppose $A$ is semistable at every $p\mid a$. With the normalization of Definitions 10.2–10.4 of that paper,

$$
X_\chi=(a/G_\chi)^g L^*(A,\chi,1)/(\Omega_{\mathbb Q}(A)D)
\in\mathbb Q(\zeta_3)^\times,\qquad X_{\bar\chi}=\overline{X_\chi}.
$$

Here $G_\chi=\sum_{j\bmod a}\chi(j)\exp(2\pi i j/a)$, $D$ is the determinant of the Hermitian height on an Eisenstein basis of the free trace-zero point lattice, and $L^*$ uses all finite factors. This replaces coprimality in Theorem 10.6 by semistability at common primes, without a newform hypothesis. Corollary 10.7 there already treats the indicated newform varieties without any reduction restriction.

**Proof.** Put $r=\operatorname{rank} A(\mathbb Q)$, $d=\operatorname{ord}_{s=1}L(A,\chi,s)$, and let $N'$ be the part of the conductor of $A$ prime to $a$. For each $p\mid a$ let $s_p$ be the dimension of the maximal split subtorus in the reduction and put $s=\sum_{p\mid a}s_p$. Write $\sim$ for equality up to a nonzero rational square. Define

$$
S_K=\frac{\#\mathrm{Sha}(A/K)}{|A(K)_{\rm tors}|^2}\prod_{v\nmid\infty} c_v(A/K).
$$

At ramified primes the local extension is totally ramified of degree three. By Betts and Dokchitser, [Finite quotients of lattices and Tamagawa numbers of semistable abelian varieties](https://arxiv.org/abs/1405.3151), Corollary 3.2.4 and Theorem 3.2.3(c), the Tamagawa ratio is $3^{s_p}|\mathfrak B_p[3]|$ in their notation. The 3-primary part of $\mathfrak B_p$ has a perfect alternating pairing, so its cyclic elementary divisors come in equal pairs. Indeed a maximal-order element pairs primitively with another, splitting off a nondegenerate pair, and one proceeds on the orthogonal complement. Thus $|\mathfrak B_p[3]|$ is square. By Lemma 10.5 and the discussion following it in *Artin twists*, the other Tamagawa ratios and the ratio of orders of the two Tate–Shafarevich groups are squares. Consequently $S_F/S_{\mathbb Q}\sim3^s$.

Invariant minimal differentials stay minimal under unramified extension and under extension at semistable primes, by base change for the identity component of a semistable Néron model. Hence $\Omega_F/\Omega_{\mathbb Q}^3=a^{-g}$ by the same discriminant calculation as in Theorem 10.6.

For the epsilon comparison at a common prime the normalized Weil–Deligne representation has **unramified Weil part** of determinant one, possibly with nonzero monodromy. After twisting by the ramified character the inertia invariants vanish, so the monodromy determinant in the local epsilon factor is one. The twisted factor is therefore the $2g$-th power of the local character root number, exactly as in Theorem 10.6. Before twisting, the root number is $(-1)^{s_p}$. Indeed the unramified part contributes trivial phase, and the remaining determinant has phase the determinant of minus Frobenius on the toric character space by the semistable Weil–Deligne description. Nonreal eigenvalues occur in conjugate pairs, eigenvalue $-1$ contributes $+1$, and the $+1$ multiplicity is $s_p$. Away from $a$ the unramified twist rule applies. Multiplying with the additive character conventions of Theorem 10.6 gives

$$
\epsilon(A,\chi)=(-1)^{r+s}\chi(N')(G_\chi/\sqrt a)^{2g},
$$

since $\epsilon(A)=(-1)^r$. Thus (10.5), dropping the square of the point-lattice index, gives

$$
X_\chi^2\sim(-1)^{d+r+s}\chi(N')3^{r+d+s}=(-3)^{r+d+s}\chi(N').
$$

Both factors on the right are squares in $\mathbb Q(\zeta_3)$, since $(1+2\zeta_3)^2=-3$ and squaring permutes the cube roots of unity. The conjugation assertion follows from the Gauss sums, the real regulator and conjugation of the Dirichlet series followed by continuation.

In particular at $d=0$ this gives a simultaneous conjugate pair for the normalized central values, with $D=1$. The proof uses the matching parity of the split toric dimension in two distinct comparisons. Omitting either the untwisted local root number or the ramified Tamagawa correction would leave a spurious square class. The argument gives no formula at common primes of arbitrary additive reduction.
