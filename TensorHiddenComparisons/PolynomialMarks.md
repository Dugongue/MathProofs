# Prescribing a common subspace for projective pencils

This note uses the notation and hypotheses of [Deterministic tensor transporter recovery under errors in three modes](../TensorProjectivePencils/PencilImages.md).

## Choosing a common marked subspace by finite-field polynomials

In the setting of the preceding pencil argument, one can replace the enumeration of possible subspaces by a deterministic construction of a single marked subspace in each of the first two positions. The cost of prescribing the maps on these subspaces becomes $q^{O_q(a+1)}(n+1)^{O_q(1)}$. The cost of the final one-mode problem can still have a quadratic exponent.

Keep the notation of the pencil argument, writing $H_Y(d)$ to indicate the dependence on the rank cutoff $4d+2a$. Let $d_0$ be the parameter used to construct the short list $\mathcal L_Y$ and put
$$
 R=4d_0+7a,\qquad
 I_R(T)=\big(\operatorname{span}\{\phi\in Y^*:\operatorname{rank}T_\phi\le R\}\big)^\perp .
$$
Here $T_\phi$ is contraction in $Y$, viewed as a map $X^*\to Z$. The subspace $I_R(T)$ is intrinsic. For every hidden presentation,
$$
              I_R(T)\subseteq H_Y(d_0)\subseteq\mathcal L_Y .
$$

Indeed extend the $y_i$ to a basis and select at most $a$ basis coordinates in the dual whose restrictions to $Y_E$ form a basis of $Y_E^*$. Correct each remaining dual coordinate at the selected coordinates to make it vanish on $Y_E$. These corrected functionals span $Y_E^\perp$ and have contraction rank at most $3a+1$, since the second error disappears and at most $a+1$ diagonal terms remain. Hence $I_R(T)\subseteq Y_E$.

For each low $f$ at $d_0$, the original $B_f$ differs from $\sum_i c_i x_i\otimes z_i$ by rank at most $4d_0+3a$. Assign a functional the values $-c_i$ on the corresponding $y_i$ and zero on the remaining basis elements. Correct it on the selected coordinates to restrict to $f$. Its contraction has rank at most $4d_0+3a+a+2a\le R$. Thus $I_R(T)$ is annihilated by all these $f$, proving the inclusion.

### A test on a small parameter space

Put $m=a+R+1$ and choose $d_1\ge d_0$ of order $O_q(a+1)$ so that
$$
             q^{m+3a}(1-b)^{d_1}<1/4,\qquad b=q^{-1}(1-q^{-1}).
$$
Use the trace construction in the pencil proof to form a list of linear maps $L:k^m\to X^*$, sampling the entire array of entries with additive bias at most
$$
                        \eta=q^{-m-3a-2d_1}/4 .
$$
For each $v\in\mathcal L_Y$ and each $L$, test whether there is a polynomial $P$ in $m$ variables over $k$ of total degree at most $(q-1)R$ with
$$
 P(0)=1,\qquad
 P(t)=0\quad\text{whenever }v\in\operatorname{im} M_{Lt}.
$$
This is a linear system, using only monomials with individual exponents below $q$ since reduction by $x^q=x$ does not increase the degree. It takes time polynomial in $q^m$ and $n+1$. Retain $v$ if **some** $L$ admits no such polynomial. Write $P_Y$ for the span of these retained vectors.

**Claim.** We have
$$
               H_Y(d_1)\subseteq P_Y\subseteq I_R(T) .
$$

If $v\notin I_R(T)$, take a functional $\phi$ of contraction rank at most $R$ with $\phi(v)\ne0$. For any $L$ the kernel of $T_\phi L$ in $k^m$ has codimension at most $R$. On this kernel $\phi$ annihilates the whole image of $M_{Lt}$, so $v$ does not belong to that image. If the kernel is cut out by independent forms $\ell_1,\ldots,\ell_r$, its indicator $\prod_{j=1}^r(1-\ell_j^{q-1})$ supplies the required polynomial. This proves the second inclusion.

Conversely fix a presentation and a nonzero $t\in k^m$. The evaluation map $L\mapsto Lt$ is linearly onto, so the sample of $Lt$ has additive bias at most $\eta$. By the independent-pairs and affine-atom argument in the pencil proof, the sample probability that $Lt$ annihilates $X_E$ but $H_Y(d_1)$ is not contained in $\operatorname{im}M_{Lt}$ is at most
$$
              q^{3a}\big((1-b)^{d_1}+q^{2d_1}\eta\big).
$$
Here only one contraction is required. Summing over all $t\ne0$ gives probability less than $1/2$. Thus for some listed $L$ the subspace $W=L^{-1}(X_E^\perp)$ has dimension at least $m-a=R+1$ and every nonzero $t\in W$ satisfies $H_Y(d_1)\subseteq\operatorname{im}M_{Lt}$.

For $v\in H_Y(d_1)$, any proposed polynomial for this $L$ would restrict to the indicator of zero on $W$. In coordinates on $W$ the unique reduced polynomial representing this function is $\prod_j(1-x_j^{q-1})$ by interpolation. It has degree at least $(R+1)(q-1)$, whereas linear substitution and reduction cannot increase the degree. This is impossible. Since $H_Y(d_1)\subseteq H_Y(d_0)\subseteq\mathcal L_Y$, every such $v$ is retained. This proves the claim. $\square$

### Prescribing the maps

Consequently $\dim P_Y\le a$ and every transporter takes $P_Y$ inside the target list, because it maps $I_R(T)$ onto the corresponding intrinsic target space. Apply the same procedure to $X$. Prescribe basis images in $P_X,P_Y$ successively by ordinary marked queries, trying the corresponding target lists. For generators fix preceding marks pointwise, complete one witness per attainable next image and supplement these by the generators for the subgroup fixing both spaces pointwise. The usual cancellation argument applies. The construction, candidate counts and number of completions before the final one-mode calls are bounded by $q^{O_q(a+1)}(n+1)^{O_q(1)}$.

The simultaneous correction proof applies to the marked quotients with $d_1$ because $H_Y(d_1)\subseteq P_Y\subseteq Y_E$ and likewise in the first position. One can first correct the quotients by the two $H$ spaces and then project further. The lower bounds on the ranks of both corrected families still follow by further projection modulo the original error supports. Thus each completion uses the one-mode guarantee with parameter at most $3a+2a(4d_1+3a)+a^2$.
