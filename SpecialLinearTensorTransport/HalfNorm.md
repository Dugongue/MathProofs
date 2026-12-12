# Orientation on a cyclic quotient and cancellation over even residue degrees

Fix $k=\mathbb F_q$ of odd characteristic. For a local finite-dimensional commutative unital algebra $A$ with radical $J$ write $F=A/J$, $d=[F:k]$. The input can be a raw multiplication cube and the target arbitrary, as in [Frobenius](Frobenius.md). Use the comparison equation $hT(x,y)=T'(fx,gy)$.

**Results.** For local factors of even residue degree, the following algorithms for all attainable triples of determinants work with ordinary TI over $k$.

* On Frobenius factors the cost is deterministic polynomial with no width bound.
* On general factors [Prime](Prime.md) gives always-correct expected $q^{O(r)}\operatorname{poly}(N)$ cost for geometric third contraction deficit $r$ and side $N$.
* Alternatively [TwoLayers](TwoLayers.md) gives always-correct expected $q^{O(a+b_*)}\operatorname{poly}(N)$ cost with the same deterministic cases as there. Here $a=\dim_k A^*/JA^*$ and $b_*$ bounds the dimensions over $k$ of the simple types needed on the generic first cokernel.

For arbitrary residue degrees these same bounds hold with the orthogonal orientation oracle of [Spin](Spin.md). Equivalently one can use special-linear TI on the smoothable Gorenstein multiplication cubes of that note. With ordinary TI alone one obtains the full image of the determinant triples **modulo simultaneous sign**. In the latter computation identify $(x,y,z)$ with $(-x,-y,-z)$, without forgetting any other ratios.

These statements extend to products by taking the maximum cost over local factors, using the local hypotheses for each. In particular the even-degree result allows odd-degree factors whenever they are already handled individually. The centroid conversion of [TwoSocle, Section 5](TwoSocle.md) applies to concise minimum-border-rank cubes with geometrically invertible contractions in the first two modes. For [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5), the hard split-residue examples of [Spin](Spin.md) still have degree one.

## 1. Half a norm

First suppose $A$ is Frobenius. Fix one of the polynomially many residue isomorphisms $\sigma:F\to F'$. In the notation of [Frobenius, Section 2](Frobenius.md), let $D$ be the product of the residue determinants on the layers, $u$ the semilinear socle multiplier, and $l=\dim_F A$ using the coefficient field. Equivalently $l=\dim_k A/d$. Equations (2) and (3) there give
$$
             D^2=C_\sigma u^l,\qquad
             \det_k\phi=c_\sigma D^H,\qquad
             H=1+q+\cdots+q^{d-1},
$$
where both constants are computable. Indeed take determinants of all pairing identities and multiply over **ordered** pairs. The exponent sum is the sum of all layer dimensions.

For even $d$, $H$ is even. Test the value of $w=u^{H/2}$ by the same binary tensor powering on the socle line over the residue field as in Section 3 there, with exponent $H/2$. At most $2(q-1)$ values are possible, since $w^2\in k^\times$. One can list them by solving the quadratic for each nonzero scalar in $k$ via the split-algebra procedure there, skipping nonsquares in $F'$ (tested by exponentiation). Each feasible value gives
$$
                   \det_k\phi=c_\sigma C_\sigma^{H/2}w^l .
$$
Testing just $\operatorname{Norm}(u)$ could lose information here. For arbitrary $d$ this latter test does suffice to compute $(\det_k\phi)^2$ exactly. The exact orientation-oracle algorithm for arbitrary $d$ in the Frobenius case is [Spin](Spin.md).

## 2. A fixed cyclic module

For non-Frobenius factors run [Prime, Sections 1 and 2](Prime.md) or [TwoLayers, Sections 1–3](TwoLayers.md) through the prescriptions, before the determinant evaluation. These operations use no square root. Prescribe also the residue map, for example first in the stabilizer chain by prescribing the image of a residue generator. Take their prime extension $E/k$ of degree $p>N$ odd. The residue of $A_E$ is $K=F\otimes_k E$, a field of degree $d$ over $E$ by coprimality.

On any completed path one knows the target $L'$ of $L=A_E\lambda\subset M_E=(A^*)_E$, the induced determinant on $M_E/L$ in fixed quotient bases and the top image of $\lambda$ modulo $J'_E M'_E$. As in [Prime, Section 3](Prime.md), choose any $\lambda'\in L'$ with this top image. For each feasible unital comparison $\phi$ the extended dual map $m=(\phi^{-1})^*$ satisfies
$$
                     m\lambda=u\lambda',\qquad u\in 1+J'_E .
$$
Both generators define perfect symmetric pairings on their cyclic modules by
$B_\lambda(x\lambda,y\lambda)=\lambda(xy)$. Hence
$$
                 (\det_E(m|_L))^2=\det B_\lambda/\det B_{\lambda'} .
                 \tag{1}
$$
Together with the known quotient determinant and basis corrections this already determines $(\det_k\phi)^2$. The prime extension is used only for the auxiliary computations. The full dual determinant is in $k$.

For even $d$, refine (1) to a calculation over $K$. Identify the coefficient field inside $A_E$ by the fixed space of the $|K|$-power map, which projects isomorphically to $K$. Indeed sufficiently high iterates kill the radical and give a section since the power map induces the identity on $K$. The prescribed residue map gives the coefficient-field comparison $\tau:K\to K'$.

There is a perfect symmetric $K$-bilinear pairing $\beta$ on $L$ uniquely defined by
$$
          \operatorname{Tr}_{K/E}(a\beta(x,y))= B_\lambda(ax,y)
                        \qquad(a\in K).
$$
This follows from trace nondegeneracy and balance of $B_\lambda$ under the coefficient field. The analogous construction on the target gives $\beta'$. The comparison transports $\beta$ to the pairing $\beta'(u^{-1}\cdot,\cdot)$ with scalar map $\tau$, by the change-of-generator rule in [Prime](Prime.md) applied also to $ax$. Multiplication by $u^{-1}$ has determinant one over $K'$ by unipotence. If $D$ is the determinant of the semilinear matrix part on $L$ in chosen coefficient-field bases, we have
$$
             D^2=\tau(\det\beta)/\det\beta'.
$$
Thus with $H_E=(|E|^d-1)/(|E|-1)$ even, the desired determinant over $E$ is the computable basis and $\tau$ factor times $(D^2)^{H_E/2}$. All powers used here have polynomial bit length. This calculation does not enumerate any element list over $E$.

## 3. One orthogonal sign for an arbitrary residue field degree

Use the underlying $k$-spaces of $L,L'$ with nonsingular symmetric pairings
$$
                   \operatorname{Tr}_{E/k} B_\lambda,\qquad
                   \operatorname{Tr}_{E/k} B_{\lambda'} .
$$
Nondegeneracy follows by scaling one argument over $E$ and using the trace pairing. Retain the original comparison conditions, including the actual forced action $m$ on the cyclic subspace. On a **separate copy** add a map $S:L\to L'$ required to be an isometry of the traced pairings. Require
$$
 S(ax)=\phi_E(a) S(x)\quad (a\in A_E,\ x\in L),\qquad
                  S(\lambda)\equiv\lambda' \pmod{J'_E L'} .
$$
These are ordinary system constraints together with the orthogonal designation. Include the module operation, its radical image and the distinguished quotient vector. In particular $S$ is $E$-linear.

Every path comparison extends. Indeed in the finite abelian group $1+J'_E$ of odd order choose $b$ with $b^2=u^{-1}$. Then $S=bm|_L$ works by balance and the pairing change formula. Conversely any such $S$ differs from $m|_L$ by multiplication by an element of $1+J'_E$. This follows on the cyclic generator by the congruence and then everywhere by the module operation. Thus
$$
               \det_k S=\operatorname{Norm}_{E/k}\det_E(m|_L)
$$
in the bases obtained by expanding the chosen $E$-bases over $k$. The two options in (1) have opposite norms since $p$ is odd. Equivalently one may use the full dual determinant over $k$ after restriction of scalars and divide off the known quotient and adaptation factors. Its two possible values are the $p$-th powers of the two possible original dual determinants in $k$, again opposite.

Put the traced forms in common coordinates by elementary congruence over the fixed field, recording basis determinants. One may diagonalize, scale entries to $1$ or a fixed nonsquare, and turn two copies of that nonsquare into two ones using a sum of two squares (two subsets of size $(q+1)/2$ must meet after translation and negation). Feasibility guarantees the forms agree after normalization. Ask the orientation oracle for each desired sign in these coordinates. To test the negative sign precompose the marked orthogonal copy on the source by a fixed reflection, transporting all its data as well. This realizes exactly the two tests in [Spin](Spin.md), with just one orthogonal copy.

## 4. Accounting

Use the identity stabilizer chain and greedy cross completion of [Prime, Section 4](Prime.md). If a completed path allows both signs, keep both and include the terminal identity path in the tests. Indeed for the self problem every element is a product of representatives and a terminal element. Every recorded value is attained, and the representatives together with all terminal values therefore generate the whole determinant image. For the squared calculation only the squared image is needed. A feasible cross completion translates the subgroup. These steps cost only polynomial overhead beyond the stated bounds and preserve the sampling estimates, since every test on a realized path is exact.

For the full multiplication tensor each unital determinant $e$ contributes $(e,e,e)$ before the unit choices, component permutations and basis corrections of [Frobenius, Section 4](Frobenius.md). This explains why the uncertainty after squaring concerns just a **common** sign. All these operations commute with passing to the quotient by that sign.

The argument uses finite field descent and exact arithmetic. For the distinction between auxiliary comparison fields and the field of the input see also [OpenAI, *Adelic comparison for tensors and Hodge filtrations*, introduction](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). No arithmetic hypothesis is needed here.

