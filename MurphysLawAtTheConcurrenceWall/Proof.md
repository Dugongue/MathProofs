# Murphy's law at the concurrence wall — proofs

Informal mathematics, self-checked once, not independently audited. No computation is used
as proof. Inputs: the companion packages ModularCutConcurrenceWallInEveryRank (5e724bc)
and SchemeOfLinesSharpBounds (1e039be, its Theorem A and Theorem B; the impossibility range
5 ≤ d ≤ N−1 of Theorem B is C. Yu, arXiv:2610.38812, Cor. 6.4, unrefereed); the hexagon
paper arXiv:2612.00619 (every projective scheme is a scheme of lines), cited; and standard
commutative algebra (minimal Cohen presentations).

## 0. Realisation functors

For a ruler program S (companion package, §0) and a ring A, an A-realisation assigns to
each point an A-point of P² (a rank-1 direct summand of A³, or a unimodular vector up to a
unit) and to each line an A-point of the dual plane. It must satisfy every declared
incidence (pairing = 0) and every declared distinctness, read as: the cross product of the
two inputs is unimodular. Declared non-incidences of the frame are read as: the pairing is
a unit. This defines a functor R_S on rings.

## 1. Exact Murphy's law, counted in assertions

**Theorem 1.** For f_1, …, f_m ∈ Z[t_1, …, t_n] let S be the program of the companion
Theorem 4 with the m assertions F_j ∈ m. Then

  R_S ≅ PGL_3 × Spec Z[t_1, …, t_n]/(f_1, …, f_m)   as functors on rings,

and for the same program without assertions, R_S ≅ PGL_3 × A^n.

*Proof.* The frame is four sections with all 3×3 minors units, and PGL_3 acts simply
transitively on such frames, so frames ≅ PGL_3. After normalising the frame, a free point
on ℓ that is distinct from ∞_h is a unimodular (t, 0, 1)·unit, which gives A^1. The
companion proof lists the cross products. Each has a coordinate equal to the constant ±1, so
every join and meet is a morphism defined on the whole parameter space, and every declared
distinctness holds identically over every ring. The objects are therefore polynomial
functions of t, and F_j = (f_j(t), 0, 1). The assertion F_j ∈ m (m is x = 0) is the
equation f_j(t) = 0, exactly, with no extra factor. ∎

**Corollary 2.** Every affine scheme of finite presentation over Z with a presentation
by m equations is, up to the factor PGL_3, the realisation scheme of a program with exactly
m assertions. Every projective scheme of finite type over Z is covered by opens of this
kind. Realisation schemes in this model are affine over PGL_3, so the statement for a
projective scheme is local.

Prior art: Mnëv's universality, Lafforgue's construction, and the scheme-theoretic form
of Lee–Vakil (arXiv:1202.3934) together with Vakil's Murphy's law (math/0411469). They
realise every singularity type on incidence schemes, up to smooth equivalence and in the
matroid model. What is new here is the exact isomorphism in the program model and the
count: each equation costs exactly one non-constructive incidence, and everything else is
constructive.

## 2. No Murphy's law below the wall

**Proposition 3.** (a) A program with no assertion has realisation scheme PGL_3 × A^n. A
program whose curved steps are all residually linear (companion package
CurvedIncidenceWallAtTwo, 893b336, Theorem 1) has realisation scheme PGL_3 × U, with U open
in A^n. (b) In the matroid model, if the generator number γ(M) is at most 2, the
realisation space is empty or smooth and irreducible (companion Theorem 1).

So every non-smooth germ of a realisation space needs at least one step with three
generators. Murphy's law (every singularity type occurs) holds at the first concurrence
and fails identically below it.

## 3. A lower bound: the concurrence demand of a germ

For a local ring O that is essentially of finite type over a field κ, with κ-rational
closed point, write Ô ≅ κ[[x_1, …, x_e]]/I with e = embdim O (a minimal Cohen
presentation, so I ⊆ (x)²). Put

  ε(O) := μ(I) = dim_κ I/(x)I,

the minimal number of equations of the germ. It is independent of the presentation, and
it is unchanged by adjoining power-series variables: ε(Ô[[y]]) = ε(Ô).

**Lemma 4.** If Ô = κ[[z_1, …, z_M]]/J for some J (not necessarily a minimal
presentation), then μ(J) = ε(O) + (M − e) ≥ ε(O).

*Proof.* J contains M − e elements whose linear parts are independent, namely the kernel
of the map on cotangent spaces. Dividing by them is a formal change of coordinates that
yields a minimal presentation κ[[x]]/I. Their images in J/(z)J are independent, and they
span the kernel of J/(z)J → I/(x)I. ∎

**Theorem 5.** Let S be a program with c assertions over Z, κ a field, and q a κ-rational
point of R_S ⊗ κ. If Ô_{R_S ⊗ κ, q} ≅ Ô_{W,p}[[y_1, …, y_N]] for a scheme W of finite type
over κ and a κ-point p, then c ≥ ε(O_{W,p}).

*Proof.* Let Z_0 be the realisation scheme of S with its assertions deleted. It is smooth.
The frame gives PGL_3. A free point on a line is an open subset of a P¹-bundle. Joins and
meets are morphisms on the open set where the declared distinctness holds, so they add no
dimensions and keep smoothness. Each assertion "P ∈ L" is the single equation
⟨P, L⟩ = 0 in local trivialisations, so R_S ⊗ κ = V(g_1, …, g_c) ⊂ Z_0 ⊗ κ. The complete local ring of
Z_0 ⊗ κ at q is a power-series ring, and the ideal of R_S there has at most c generators.
Apply Lemma 4 and the invariance of ε under adjoining y. ∎

So the **concurrence demand** c(W) (the least number of assertions realising
PGL_3 × W, or W stably at the germ level) satisfies

  max_p ε(O_{W,p}) ≤ c(W) ≤ the least number of equations in a presentation of W.

The two bounds agree whenever some point needs as many equations as a global presentation
uses. Examples: the fat point x² = 0 has c = 1; the coordinate cross xy = yz = zx = 0 in
A³ and the planar fat point (x², xy, y²) have c = 3. In particular the minimal number of
non-constructive incidences needed to encode a scheme is not bounded: a germ with ε = c
needs c of them.

## 4. Schemes of lines on the concurrence scale

arXiv:2612.00619 shows that every projective scheme is the Fano scheme F_1(X) of lines of
some smooth hypersurface X ⊂ P^N. Theorem A of SchemeOfLinesSharpBounds (1e039be) says:
at a line of a smooth hypersurface of degree d ≥ 3, F_1(X) is cut out locally by at most
d − 3 equations of order ≥ 2 in a minimal embedding, i.e. ε ≤ d − 3, and the bound is
attained. In concurrence language:

**Corollary 6.** (a) Every germ of a scheme of lines on a smooth hypersurface of degree d
has concurrence demand ≤ d − 3, and d − 3 is attained.
(b) Hence if a projective scheme W is a scheme of lines F_1(X) with X of degree d, then
d ≥ 3 + max_p ε(O_{W,p}). So the concurrence demand of W bounds from below the degree of
every hypersurface realising it as a scheme of lines.
(c) Cubic hypersurfaces have F_1 of demand 0 (smooth). For quartics every singular point
of F_1 has demand exactly 1 (a hypersurface singularity). The first smooth hypersurface
whose scheme of lines needs one non-constructive incidence because it is non-reduced is
the Fermat quartic threefold, (N, d) = (4, 4). By Theorem B of 1e039be, non-reduced F_1
occurs exactly for d ≥ N ≥ 4.

*Proof.* (a) is Theorem A of 1e039be written with ε. (b) follows from (a). (c): d = 3 gives
ε ≤ 0; d = 4 gives ε ≤ 1, and a non-reduced (hence singular) point has ε ≥ 1. The rest is
Theorem B of 1e039be. ∎

Part (b) is new only as a reformulation. Its use is that the two hardness scales, the
degree of a scheme-of-lines realisation and the number of non-constructive incidences in an
incidence realisation, are both governed by the same local invariant ε.

## 5. Scope

- Theorem 1, Corollary 2, Proposition 3, Lemma 4, Theorem 5: proved (standard algebra
  named).
- Corollary 6 rests on Theorem A of 1e039be (our own, unaudited) and Theorem B of 1e039be,
  whose impossibility range 5 ≤ d ≤ N−1 is Yu's unrefereed corollary.
- Exact value of c(W) when the local and global bounds differ: open. For example, is
  c(W) = max_p ε for every affine W, as happens for set-theoretic versus ideal-theoretic
  complete intersections?
- Matroid model: whether c(W) agrees with the matroid count is open (companion package,
  open question 1).
