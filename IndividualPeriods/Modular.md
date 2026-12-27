# Individual coefficient values for modular triple products

Let $f_1,f_2,f_3$ be normalized cuspidal newforms over $\mathbb Q$ of weight two, with arbitrary levels and nebentypus. Let $M_f$ be the rank-two modular realization whose good geometric Frobenius polynomial is $1-a_p(f)X+\epsilon_f(p)pX^2$. Let $\chi$ be a Dirichlet character and take a coefficient field $E$ containing the coefficients and character values. Write $\sim_E$ for equality of invertible vectors in $E\otimes_{\mathbb Q}\mathbb C$ up to one diagonal element of $E^\times$.

**Theorem.** For $W=M_{f_1}\otimes M_{f_2}\otimes M_{f_3}\otimes\chi$ one has

$$
\frac{L(W,2)}{(2\pi i)^8 c^+(W)}\in E.
$$

This uses all finite Euler factors and permits repeated forms and shared bad primes. The statement is simultaneous in every embedding. There is no nonvanishing condition. It also holds over a smaller coefficient field whenever the indicated realization descends there. In particular the normalized values are either all zero or all nonzero and the conjugates of one element. The integer $2$ is the sole critical integer by the Hodge pair $(1,2)$.

The analytic input is [Chen, *Algebraicity of critical values of triple product L-functions in the balanced case*, Theorems 1.1–1.2](https://arxiv.org/pdf/2108.02111). We give the determinant translation, including the coefficient rationality of the comparison between normalized newforms and periods. It is important to pair the form with its contragredient and to keep the determinant character even for a single coefficient embedding.

## Degree one and the two modular-curve models

Write $f^*$ for the form with conjugate Fourier coefficients. In families this operation commutes with conjugation of the coefficient embeddings, since the contragredient has unramified eigenvalues $a_p(f)/\epsilon_f(p)$ and is determined by them. We recall our model conventions to distinguish the rationality of a differential from the geometric Frobenius convention.

Use the model $X_1(N)$ for a point of order $N$ and the model $X_1^\mu(N)$ for an embedding of $\mu_N$. See [Darmon, Diamond and Taylor, §§1.4–1.7, especially Theorems 1.29, 1.33 and 1.41](https://wstein.org/edu/2011/581g/misc/Darmon-Diamond-Taylor-Fermats_Last_Theorem.pdf). On the point model the new eigenspace with holomorphic line spanned analytically by $f(z)\,dz$ gives $M_f$, by Eichler–Shimura and dualizing the Tate module with geometric Frobenius. On the multiplicative model its holomorphic line is spanned by

$$
\omega_{f^*}=2\pi i f^*(z)\,dz.
$$

Indeed quotienting by the level subgroup and taking the Cartier-dual level on the dual isogeny interchanges the two models over $\mathbb Q$. Analytically this is the Fricke transformation $z\mapsto-1/(Nz)$, up to a diamond operator. It interchanges the two newform lines by the newform functional equation. No assertion that its analytic pseudo-eigenvalue is rational is needed. On the multiplicative model the displayed differential itself is defined over the coefficient field by the $q$-expansion principle. In particular $M_{f^*}$ there has differential $\omega_f$. The involution on the complex curve is $z\mapsto-\bar z$.

The cup product identifies $M_{f^*}$ with $M_f^\vee\otimes\mathbb Q(-1)$ over the coefficient field. Nondegeneracy follows already by integrating a holomorphic differential against its complex conjugate. Also

$$
M_{f\otimes\eta}\simeq M_f\otimes\eta,\qquad
\det M_f\simeq \mathbb Q(-1)\otimes\epsilon_f
$$

for Dirichlet $\eta$, where the left side of the first identity uses the primitive newform of the twist. Here and below the Artin convention gives eigenvalue $\eta(p)$ at geometric Frobenius. For clarity the first identity follows from equality of good traces and Faltings' isogeny theorem. The twist is a summand of the first cohomology of a Weil restriction from a finite Galois extension, using the regular representation. Chebotarev and semisimplicity give an isomorphism after a coefficient completion. Faltings identifies the corresponding Hom space with the scalar extension of the rational space of homomorphisms with coefficients and projectors. Invertibility is a nonempty polynomial open condition on this vector space, hence holds at a coefficient-field point. This gives the comparison at every realization. Apply this with $\eta=\epsilon_f^{-1}$ to the contragredient. The resulting pairing $M_f\otimes M_f\to\mathbb Q(-1)\otimes\epsilon_f$ is alternating. Indeed in the absolutely irreducible modular Galois realization the determinant is the indicated character by the Frobenius polynomials, and Schur's lemma makes the space of such pairings one-dimensional. Alternation transfers back by comparison.

## One simultaneous Petersson identity

Put $\delta=(2\pi i)^{-1}$. Choose Betti bases ordered by signs $+,-$ and a de Rham basis ending in $\omega_{f^*}$. Write the Betti-to-de-Rham comparison as

$$
C_f=\begin{pmatrix}a&b\\ c&d\end{pmatrix},\qquad \Delta=ad-bc.
$$

All entries denote vectors over the embeddings. The de Rham-to-Betti column of $\omega_{f^*}$ is $(-b,a)^t/\Delta$. By the cup identification the other holomorphic differential $\omega_f$ is, up to an $E^\times$ factor, the functional killing the last basis vector, tensored with a de Rham Tate generator. Indeed the two holomorphic lines pair to zero. In the dual Betti basis tensored with the Betti Tate generator this gives the column $(a,b)^t/\delta$. Applying the involution gives $(-a,b)^t/\delta$ because the Tate sign is negative. The resulting differential is analytically $\overline{\omega_{f^*}}$. Thus

$$
\int_{X_1^\mu(N)(\mathbb C)}
\omega_{f^*}\wedge\overline{\omega_{f^*}}
\sim_E \frac{ab}{\Delta\delta}.
$$

The factor two in this determinant is rational. The scalar identifying the dual differential comes from a map of de Rham lines over $E$, which is why this formula is simultaneous.

Let $P(f)$ be Chen's Tamagawa pairing (1.1). The last integral is $\sim_E (2\pi i)^3P(f)$. In detail it is $-8\pi^2 i$ times the unnormalized classical Petersson integral over $\Gamma_1(N)$ for $f^*$, which equals that for $f$ by reflection. The normalized adelic vector times its reflected contragredient gives $y^2|f(z)|^2$ on the classical quotient. With level $K_1(N)$ the finite level has full unit determinant image, so strong approximation identifies the adelic average with the classical average. Changing finite index subgroups does not change this average. The classical hyperbolic volume is a rational multiple of $\pi$, while the Tamagawa volume of $\operatorname{PGL}_2$ is two. This accounts for the additional power of $\pi$.

For a primitive character $\eta$ of conductor $q$ write $\tau(\eta)=\sum_{u\bmod q}\eta(u)e^{2\pi i u/q}$. For the trivial character take one. The determinant identity above gives

$$
\Delta\sim_E\delta\,\tau(\epsilon_f).
$$

Indeed the cyclotomic de Rham vector $\sum_u\bar\eta(u)\zeta_q^u$ evaluates at $\zeta_q\mapsto\zeta_q^v$ to $\eta(v)\tau(\bar\eta)$. Thus the Artin comparison is $\tau(\bar\eta)^{-1}\sim_E\tau(\eta)$. Combining the formulas yields

$$
\boxed{\Delta ab\sim_E \tau(\epsilon_f)^2 P(f).}
$$

The same dual differential computation gives the degree-one critical-value assertion directly. The Mellin integral of $\omega_f$ between zero and infinity is $L(f,1)$ up to sign. Its path lies in the positive part and gives a rational absolute period after clearing a torsion divisor by Manin–Drinfeld. Explicitly, the Abel–Jacobi image of the cusp difference is torsion, so an integral multiple of the path has the same integrals of all holomorphic differentials as one integral cycle. Average the cycle under the involution using invariance of the path in homology. More precisely, the path and the cycle agree on holomorphic and, by complex conjugation of integrals, antiholomorphic differentials, so the average preserves the integrals. The positive coordinate of the dual column $(a,b)^t/\delta$ in the Tate-twisted dual is $b/\delta$. Hence $L(f,1)/((2\pi i)b)$ is a single element of $E$, possibly zero. This argument also applies to every primitive newform twist.

## Triple determinant and descent

First take $\chi=1$. In the tensor de Rham quotient by $F^2$ retain the four words with at most one lower coordinate. On the Betti side take the four words with an even number of negative signs. The comparison determinant is

$$
c^+(W)\sim_E\prod_{j=1}^3\Delta_j a_j b_j .
$$

To see this, eliminate the lower-left entries by lower unipotent operations, which preserve the filtration and have quotient determinant one. Each remaining matrix is

$$
\operatorname{diag}(a,\Delta/b)
\begin{pmatrix}1&1\\0&1\end{pmatrix}
\operatorname{diag}(1,b/a).
$$

For each factor the left diagonal contributes $a^3\Delta/b$ and the right contributes $(b/a)^2$. The middle tensor minor has determinant of absolute value two by expansion in the all-positive column. Each $a,b$ is nonzero by Hodge decomposition.

Apply Chen with split cubic algebra, three weights two, $m=w=0$. The unitary central point $1/2$ corresponds to motivic $2$ by local-global compatibility for the modular Weil–Deligne parameters, including their monodromy. The theorem gives equivariance after division by

$$
(2\pi i)^8 G(\epsilon_{f_1}\epsilon_{f_2}\epsilon_{f_3})^2\prod_j P(f_j).
$$

Here $G$ uses the finite epsilon-factor convention of Chen. This denominator agrees with the predicted one up to $E^\times$. Indeed Chen's (1.4) gives multiplicativity modulo a diagonal unit. For the character with unramified eigenvalues $\eta(p)$ the restriction to finite units is inverse to the Dirichlet character. Thus for an automorphism acting on roots of unity by exponent $u$, both $G(\eta)$ and $\tau(\eta)$ acquire the factor $(\sigma\eta)(u)^{-1}$ relative to the Gauss sum of $\sigma\eta$. Their ratio is equivariant. This argument allows the conductor of a product to drop. The boxed formula now completes the comparison.

Equivariance here says that applying any automorphism of $\mathbb C$ to the normalized value gives the component at the transformed embedding. The stabilizer of one embedding has fixed field its image of $E$. Extending each other embedding to an automorphism therefore gives precisely one diagonal element of $E$. A Dirichlet twist is absorbed into the first primitive newform by the realization isomorphism above. Finally if a realization descends to $E_0\subset E$, compute its periods in bases over $E_0$. In a normal closure the diagonal element obtained upstairs is constant over embeddings extending any given embedding of $E_0$, hence fixed by the group over $E_0$. This proves descent.

## A nonzero coefficient pair with a specified period

Let $f$ be the normalized weight-two form of level eleven and trivial character, and set $\omega=2\pi i f(z)\,dz$. Let $\chi$ have conductor seven and $\chi(3)=\zeta$, a primitive cube root of unity. For the modular symbol from $g0$ to $g\infty$, $g\in\operatorname{SL}_2(\mathbb Z)$ with bottom row $(c,d)$, write $h_{c/d}$ for the integral of $\omega$ on its positive projection under reflection $z\mapsto-\bar z$. The index is in $\mathbb P^1(\mathbb F_{11})$, by the coset description of $\Gamma_0(11)$. Then

$$
\frac{L(f\otimes\chi,1)}{h_4/\tau(\bar\chi)}
=-2(1-3\zeta).
$$

In the other embedding the same formula holds with $\zeta$ replaced by $\zeta^2$. The choice of period matters here. The denominator is a representative of Deligne's denominator, specified by a rational positive cycle and the cyclotomic vector used above.

Here is a verification. Reflection gives $h_{-r}=h_r$. Reversing an edge gives $h_r+h_{-1/r}=0$, and traversing an ideal triangle gives

$$
h_{c/d}+h_{d/(-c-d)}+h_{(-c-d)/c}=0.
$$

These are the usual Manin relations, obtained by right multiplication by the matrices sending the oriented edge to its reverse and cycling the three sides, respectively. Hence $h_1=0$, $h_3=-h_4$, $h_2=-h_5$, and the triangle at $(2,1)$ gives $h_2=-2h_4$. In particular $h_4\ne0$. Otherwise only $h_0=-h_\infty$ could be nonzero. The two cusps of $X_0(11)$ are distinguished by whether the denominator is divisible by eleven, so these remaining contributions would cancel on every closed cycle. The symbols span relative homology by the ideal triangulation, and the nonzero holomorphic differential on the genus-one curve cannot vanish on the entire positive homology line. Indeed the two real homology generators have periods independent over $\mathbb R$. The symbol for $h_4$ has equal cusp endpoints on the quotient, so it gives an absolute positive cycle after projection. The inverse comparison column gives $h_4\sim_{\mathbb Q}(2\pi i)b$ for the trivial nebentypus form.

Let $I_a$ be the positive projected integral from $a/7$ to infinity. Subdividing these paths through $0$, through $1/3,0$, and through $1/2,0$, respectively, gives

$$
I_1=h_0-h_8=h_0+h_4,\qquad
I_2=h_0+h_2-h_4=h_0-3h_4,\qquad
I_3=h_0+h_5-h_6=h_0 .
$$

The character is even, so the sum of the six unprojected integrals weighted by $\bar\chi(a)$ is twice the corresponding three-term projected sum. Fourier twisting makes the former sum $-\tau(\bar\chi)L(f\otimes\chi,1)$, by integrating from the rational cusp to infinity. Equivalently integrate first from height $y>0$ and let $y$ decrease to zero, using the Mellin integral of the twisted cusp form. Since $\bar\chi(2)=\zeta$ the claim follows. This is an individual coefficient calculation in degree one, independent of the triple-product analytic input.

## Removing lower factors

For $f,g$ as above the coefficient assertion follows for $\operatorname{Sym}^2 M_f\otimes M_g\otimes\chi$ whenever $L(g\otimes\epsilon_f\chi,1)\ne0$ in one embedding. Likewise it follows for $\operatorname{Sym}^3 M_f\otimes\chi$ whenever $L(f\otimes\epsilon_f\chi,1)\ne0$ in one embedding. Indeed the removed pieces of the corresponding triple are $M_g\otimes\det M_f\otimes\chi$ once and $M_f\otimes\det M_f\otimes\chi$ twice, respectively, by the alternating decomposition and the rank-two Clebsch–Gordan formula. Their normalized values are nonzero diagonal elements by the degree-one result. Division works in every component. These conclusions concern individual coefficient values and do not infer a symmetric-power value by dividing by zero. In the cubic case compare Chen's Remark 1.7.

The triple-product argument uses the existing analytic theorem. General higher-weight motives and the vanishing-denominator cases of the final division remain outside this argument.
