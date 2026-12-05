# Helicity estimate for the Hopf pullback seven-manifold

## Published question

Let M be the pullback of the Hopf bundle S³ → S⁷ → S⁴ along a degree-one map S² × S² → S⁴. Does there exist a Lipschitz f from ℝ⁷ to M with positive limsup of R⁻⁷ times the signed volume integral on B_R? A positive answer would give the first simply connected nonformal Gromov-elliptic manifold sought in [Berdnikov–Guth–Manin, Question 1.3](https://doi.org/10.1017/fmp.2023.33). This is the particular example singled out by [Manin–Prywes, Section 1.7(2)](https://arxiv.org/html/2410.19121v4#S1.SS7). Their June 2026 revision leaves it open.

The exterior-algebra obstruction permits M. Its real cohomology is concentrated in degrees 0, 2, 5 and 7, with dimensions 1, 2, 2 and 1. Two degree-two generators map to dx₁ ∧ dx₂ and dx₁ ∧ dx₃. Their degree-five Poincaré duals map to signed complementary coordinate forms.

## Sufficient condition for a signed-volume bound

For every Lipschitz map f from ℝ⁷ to M, let a and b be the pullbacks of the normalized area forms from the two base spheres. Suppose either a or b differs from a constant two-form by dα for a globally bounded flat one-form α. Then, for any fixed smooth volume form on M,

$$
\left|\int_{B_R} f^*\mathrm{vol}_M\right|=O(R^{20/3})\qquad(R\ge 1).
$$

The constant can depend on the Lipschitz bound and the bound on α. Consequently a map satisfying the hypothesis has zero asymptotic degree. The hypothesis includes maps for which one base area pullback is periodic with a full-rank lattice of periods, even when the full map has no periods. On the torus a closed two-form differs from its constant cohomology representative by the derivative of a bounded one-form. For bounded flat forms, the bounded primitive follows by smoothing at a fixed radius, using the translation homotopy to compare the original and smoothed forms, and then using smooth de Rham theory on the torus.

## Proof

Normalize the sphere orientations and choose an angular three-form on M with differential the product of the two pulled-back sphere forms and with nonzero integral on each fibre. The sign of its fibre integral depends on the Euler class convention. The product of this angular form with the two sphere forms has nonzero integral on M. It follows that the pullback of any prescribed smooth volume form differs from a scalar multiple of c ∧ dc by the derivative of a bounded six-form, where c is the pullback of the angular form. This changes the signed integral on B_R by O(R⁶). The relations for the bounded forms a, b, c are

$$
da=db=0,\qquad a^2=b^2=0,\qquad dc=ab.
$$

Take a = A + dα with A constant. Since d(α ∧ (a+A)) = −A², the constant four-form A² admits a bounded primitive. Convolving the primitive gives a smooth bounded primitive of the same constant form. The integral on any coordinate four-dimensional ball is O(R³) by Stokes, whereas the corresponding coefficient would contribute a term proportional to R⁴. Therefore A² = 0. Either A is zero or it has rank two.

Set c′ = c − α ∧ b. Then dc′ = A ∧ b. Because b² = 0, the following identities hold:

$$
c'\wedge dc'=c\wedge dc-c\wedge d\alpha\wedge b
=c\wedge dc+d(c\wedge\alpha\wedge b).
$$

The exact difference changes the B_R integral by O(R⁶). If A is zero, this finishes the estimate. For rank two, choose linear coordinates s,t,y₁,…,y₅ with A = ds ∧ dt. Linear changes distort surface and volume bounds by fixed factors.

In these coordinates, write c′ = c₀ + ds ∧ c_s + dt ∧ c_t + ds ∧ dt ∧ c_st, where all coefficients displayed are pure y-forms. Write b₀ for the pure y part of b. The pure y parts of dc′ and db give d_y c₀ = d_y b₀ = 0. Their mixed components give

$$
b_0=\partial_s c_t-\partial_t c_s+d_yc_{st},\qquad
\partial_s b_0=d_y b_s,\qquad \partial_t b_0=d_y b_t.
$$

Convolve coefficients only in y against a smooth compactly supported nonnegative kernel of mass one at scale r ≥ 1. Denote smoothed quantities by a superscript (r). The last two identities show that the planar derivatives of b₀^(r) are bounded by O(1/r). Averaging the first identity over a square in the s,t plane of side L gives a vector-valued average bounded by O(1/L + 1/r). The difference between b₀^(r) at the centre and this average is O(L/r). Set L = √r to obtain a uniform O(r⁻¹/²) bound for b₀^(r). These estimates hold weakly and can be justified by also smoothing temporarily in s and t, with constants independent of that smoothing scale.

Since b₀ is d_y-closed, the translation homotopy gives b₀ − b₀^(r) = d_yβ_r with ||β_r||∞ = O(r). One explicit construction integrates contractions of translated b₀ along each segment connecting the origin to a translation vector in the kernel support and then integrates against the kernel. Because d_y c₀ = 0,

$$
ds\wedge dt\wedge c_0\wedge (b_0-b_0^{(r)})
=-d(ds\wedge dt\wedge c_0\wedge\beta_r).
$$

The terms involving s or t derivatives vanish after wedging with ds ∧ dt. The contribution to the B_R integral is O(rR⁶). This boundary bound can also be obtained by using a fixed-width smooth cutoff of the ball and absorbing its collar contribution. The helicity density after replacing b₀ by b₀^(r) is bounded by O(r⁻¹/²) since c₀ is bounded. Thus the integral is O(rR⁶ + r⁻¹/²R⁷). Set r = R^(2/3) to get O(R^(20/3)).

## Scope and attempted approaches

- The angular-form estimate is an informal proof. There is no Lean certificate. The bounded primitive hypothesis is an additional restriction on the map. The exponent is not asserted to be sharp for this class.
- The estimate freezes one base area form up to a bounded primitive. Ordinary weak convergence to a constant at large scales gives no bound on the primitives required by the proof.
- A periodic positive-degree construction through a flat torus would contradict [formality under domination](https://arxiv.org/abs/2306.12364). The estimate above reaches some maps with only one periodic base area pullback. It leaves genuinely aperiodic base pullbacks without bounded primitive decompositions open.
- An affirmative route via bounded forms remains available. A map from the Sullivan model sending a₁,a₂ to a,b and b₁₁,b₁₂,b₂₂ to 0,c,0 needs exactly the displayed differential identities. Its top class is a nonzero multiple of the helicity class. Bounded forms with positive asymptotic helicity would yield a wrapping map by the quantitative shadowing and Stokes argument used in [Berdnikov–Guth–Manin, Section 5](https://doi.org/10.1017/fmp.2023.33). The construction of such bounded forms remains open in this attempt.
