# Mapping degree sets and Hilbert's tenth problem over Q

Status: informal written proof, self-checked and checked once by an independent pass that found no failing step. Not refereed. It builds on [Proof.md](Proof.md), §3, and uses the facts (F0)–(F3) proved there. Steps marked (H) there are standard handle theory at sketch level.

## Setting

Fix p ≥ 5, q ≥ p + 3, Y = S² × S^p × S^q, N = p + q + 2. For closed oriented N-manifolds, D(M, Y) is the set of degrees of maps M → Y.

Let G = (G_1, …, G_s) be symmetric integer n × n matrices, with quadratic forms Q_k(w) = wᵀ G_k w.

- K_G is the 4-complex (S²_1 ∨ … ∨ S²_n) ∪ e⁴_1 ∪ … ∪ e⁴_s, where e⁴_k is attached along
  α_k = Σ_i (G_k)_{ii}·η_i + ε Σ_{i<j} (G_k)_{ij}·[ι_i, ι_j] ∈ π₃(⋁S²).
  Here η_i is the Hopf map into S²_i, and ε = ±1 is the universal sign with [ι, ι] = 2εη.
- M_G is the closed simply connected N-manifold built from K_G exactly as M_I is built from K_I in [Proof.md](Proof.md), §3, with S²_1 in the role of S²_y. So M_G and Y are the two ends of a cobordism W ≃ X′ = Y ∪_{S²} K_G.

(F4′) For h: ⋁S² → S² with degrees w = (w_1, …, w_n): h_*(α_k) = Q_k(w)·η. This is η ∘ (wι) = w²η together with bilinearity of the Whitehead product.

So maps K_G → S² correspond to integer vectors w with Q_k(w) = 0 for all k, and every such w is realized.

## Theorem (exact degree set)

  D(M_G, Y) = T(G) := { w_1 : w ∈ Z^n, Q_k(w) = 0 for all k }.

T(G) contains 0 and is closed under multiplication by integers.

Proof.
- ⊆. Let g: M_G → Y have degree D. As in the proof of Theorem 3.1, facts (F0)–(F2) give g*x = a|_M with a ∈ H²(W), g*z_p = λ z_p|_M and g*z_q = μ z_q|_M. That argument does not use D = ±1. Let w ∈ Z^n = H²(K_G) be the restriction of a, so a|_Y = w_1·x. By (F3), D = ±λμ w_1, the sign depending on orientations. The map h = pr_{S²} ∘ g ∘ j: K_G → S² has degrees w, so w is a common zero by (F4′). Then ±λμw is a common zero with first coordinate D.
- ⊇. Let w be a common zero. By (F4′) there is h: K_G → S² with degrees w. Let φ be the self-map of S² equal to h on S²_1; it has degree w_1. Put r = φ × id × id on Y and r = (h, pt, pt) on K_G. These agree on S²_1, so r: X′ → Y is defined, and r_*[Y] = w_1[Y]. Transport r to W and restrict to M_G. By (F3) the degree is w_1. ∎

## Corollaries

**C1 (every fixed nonzero degree is undecidable).** For each integer k ≠ 0, the set of G with k ∈ D(M_G, Y) is Σ⁰₁-complete.

Proof. Let S be a system of quadratic equations xᵀA_l x + b_lᵀx + c_l = 0 over Z in x ∈ Z^m, with A_l symmetric integral and b_l even (double the equation if needed). Put Q_l(w_1, w′) = k²·w′ᵀA_l w′ + k·w_1·b_lᵀw′ + c_l·w_1². These are quadratic forms with symmetric integer matrices. At w_1 = k one gets k² times the left side of S at w′. So k ∈ T(G) exactly when S is solvable over Z. Solvability of quadratic systems over Z is Σ⁰₁-complete: every Diophantine equation reduces to a quadratic system by naming products, and Diophantine sets are the computably enumerable sets (Matiyasevich, Davis, Putnam, Robinson). ∎

For k = ±1 this reproves the consequence of Theorem 3.1 (Σ⁰₁-completeness of degree-one maps onto Y) from that theorem alone, on the family M_G, without the bilinear theorem of hexagon:2612.00484.

**C2 (nonzero degree is Hilbert's tenth problem over Q).** The problem "does M_G admit a map of nonzero degree to Y" is many-one equivalent to Hilbert's tenth problem over Q.

Proof. Nonzero degree means a common zero with w_1 ≠ 0. Dividing by w_1, this is a rational solution y of the system Q_k(1, y) = 0. Conversely, any quadratic system over Q with integer coefficients is the dehomogenization of such forms, and every polynomial system over Q reduces to a quadratic one by naming products. Both translations are computable. ∎

Consequences.
- An algorithm deciding nonzero-degree maps between simply connected closed manifolds would decide Hilbert's tenth problem over Q.
- If Z is Diophantine in Q, as announced by Bhargava and Burungale, the nonzero-degree problem is Σ⁰₁-complete.

**C3 (the Duan–Wang question).** Duan and Wang (arXiv math/0402119) ask whether one can decide if there is a map of degree k ≠ 0, in particular k = 1. On the family (M_G, Y): for each fixed k ≠ 0 there is no algorithm (C1), and for unspecified k ≠ 0 the question is exactly Hilbert's tenth problem over Q (C2).

**C4 (which sets occur).** Every set T(G) is a mapping degree set between simply connected closed manifolds. Equivalently, for every system S of quadratic equations with integer coefficients (even linear coefficients, symmetric integral quadratic parts), the set {0} ∪ { t ≠ 0 : S has a solution with all coordinates in (1/t)Z } is a mapping degree set: homogenize S with the variable w_1. This is stated for quadratic systems only; naming products in a higher-degree system changes the denominators.

## Not established

- Whether some T(G) is non-computable. Each fixed k is hard uniformly in G (C1), but that does not give one G with undecidable membership.
- Whether every computably enumerable set containing 0 is a mapping degree set. Mapping degree sets are computably enumerable, and D(M, N) is closed under multiplication by the self-map degrees of M and of N, so a general realization needs manifolds without self-maps of large degree. The family here has D(Y, Y) = Z and only produces sets closed under integer multiples.
- An upper bound: whether the nonzero-degree problem for all simply connected manifolds reduces to Hilbert's tenth problem over Q.
