# Line-closed schemes are exactly the Fano schemes of smooth divisors of a fixed ambient

Status: written proofs, not independently audited.

## 0. Conventions and sources

K is an infinite field. A ⊂ P^M_K is a smooth, geometrically integral, projective K-variety of dimension n_A ≥ 2. For a closed subscheme Y ⊂ P^M, F_j(Y) ⊂ Gr(j+1, M+1) is the Fano scheme of j-planes, F(Y) = F_1(Y); a T-point is a relative j-plane contained in Y_T. Since F_j represents a containment functor, F_j(Y ∩ Y') = F_j(Y) ∩ F_j(Y') and Y ⊂ Y' implies F_j(Y) ⊂ F_j(Y'). Subschemes of P^M with Hilbert polynomial t + 1 are exactly lines (Hilb^{t+1}(P^M) = Gr(2, M+1)), so F(Y) = Hilb^{t+1}(Y) depends only on (Y, O_Y(1)). In particular a linear projection which restricts to a closed immersion of Y does not change F(Y).

For a scheme Y of finite type and y ∈ Y, e_y(Y) = dim T_y Y, and κ(Y) = max_e (dim{y : e_y(Y) = e} + e). It is intrinsic; κ(Y) = 2 dim Y for smooth Y; κ(Y × P^r) = κ(Y) + 2r; and κ is monotone under closed immersions (if Y' ⊂ Y then {e_y(Y') ≥ e} ⊂ {e_y(Y) ≥ e}).

Sources:
- [G] D. Ganz, Hexagon 2612.00619, numbered as in v1. Theorem 2.1 and its proof in §2.2: for **every** projective S ⊂ P^M over an infinite field and all d ≫ 0, a general G ∈ H⁰(P^M, I_S(d)) satisfies F(V(G)) = F(S) as schemes. §2.1: for W with very ample L and a ≥ 2, S = W × P^r embedded by L^a ⊠ O(1) has F(S) = W × Gr(2, r+1) for r ≥ 1, in particular F(W × P¹) = W with universal line W × P¹. §2.3: if S ⊂ H and F(S) = F(H) then F_j(S) = F_j(H) for all j ≥ 1; and F_j(W × P^r) = W × Gr(j+1, r+1).
- [SB] our package SchemeOfLinesSharpBounds, Theorem C(2): for N′ ≥ κ(W) + 3 a general linear projection maps S = W × P¹ isomorphically onto its image in P^{N′}.
- [CI] our package LinesOnCompleteIntersections, Lemma A.1 (Kleiman–Altman count for c members), and Theorem A.
- J.-P. Jouanolou, *Théorèmes de Bertini et applications*, Thm 6.10 (Bertini for unramified morphisms, any characteristic).

## 1. The line-closure criterion

For a closed subscheme W ⊂ F(A) let U_W ⊂ W × P^M be the universal line over W, and let S_W ⊂ A be the scheme-theoretic image of U_W in P^M, the subscheme swept out by the lines of W. Call W **line-closed** if F(S_W) = W.

**Lemma 1.1.** W ⊂ F(S_W) always.

*Proof.* U_W → P^M factors through S_W, so U_W ⊂ W × S_W is a W-family of lines in S_W. ∎

**Lemma 1.2 (smooth divisors through a subscheme).** Let S ⊂ A be closed with κ(S) < n_A, and let c ≥ 1 with κ(S) + c ≤ n_A. For d_1, …, d_c ≫ 0, general (G_1, …, G_c) ∈ ∏_i H⁰(P^M, I_S(d_i)) cut out a smooth complete intersection X = A ∩ V(G_1, …, G_c) of A of dimension n_A − c containing S.

*Proof.* This is [CI, Lemma A.1] with P^N replaced by A. Off S: for x ∈ A ∖ S choose G ∈ H⁰(I_S(d−1)) with G(x) ≠ 0; the sections G·x_0, …, G·x_M show that A ∖ S → P(H⁰(I_S(d))^∨) is unramified, so by Jouanolou's Bertini theorem, applied c times, X ∖ S is smooth of pure dimension n_A − c for general choices. Along S: let z ∈ S with e = e_z(S). The differentials of elements of I_{S,z}, restricted to T_zA, span the conormal space of S in A at z, of dimension n_A − e, and for d_i ≫ 0 the global sections of I_S(d_i) surject onto it. X is smooth of dimension n_A − c at z iff the c restricted differentials are independent, which fails on a closed subset of codimension n_A − e − c + 1 in the space of c-tuples. The incidence over the stratum S_e = {e_z = e} has dimension ≤ dim S_e + dim(parameters) − (n_A − e − c + 1), which is less than dim(parameters) because dim S_e + e + c ≤ κ(S) + c ≤ n_A. The projections of these finitely many incidences are not dense. X has pure dimension n_A − c and does not contain a component inside S, since dim S ≤ κ(S)/2 < n_A − c. Since K is infinite, the remaining open set has K-points. ∎

**Theorem 1.3.** Let W ⊂ F(A) be closed.
1. (Necessity, for any subscheme.) If X ⊂ A is any closed subscheme with F(X) = W, then S_W ⊂ X and W is line-closed.
2. (Sufficiency.) If W is line-closed and κ(S_W) + c ≤ n_A, then for all large degrees a general complete intersection X = A ∩ V(G_1, …, G_c) of type (d_1, …, d_c) through S_W is smooth of dimension n_A − c and satisfies
 F(X) = W, and F_j(X) = F_j(S_W) for all j ≥ 1.
 For c = 1 this is a smooth divisor X ∈ |O_A(d)|.
3. (Room.) If a smooth X ⊂ A of dimension n_A − c has F(X) = W, then e_z(S_W) ≤ n_A − c at every z ∈ S_W.

*Proof.* (1) The universal line of F(X) = W lies in W × X, so U_W → P^M factors through X and S_W ⊂ X. Then F(S_W) ⊂ F(X) = W ⊂ F(S_W) by Lemma 1.1.

(2) By [G, Thm 2.1, §2.2] applied to S_W ⊂ P^M, for d_1 ≫ 0 a general G_1 ∈ H⁰(I_{S_W}(d_1)) satisfies F(V(G_1)) = F(S_W) = W. Intersect this nonempty open set with that of Lemma 1.2. Then
 W = F(S_W) ⊂ F(X) = F(A) ∩ F(V(G_1)) ∩ ⋯ ⊂ F(V(G_1)) = W,
so F(X) = W. Since S_W ⊂ X and F(S_W) = F(X), [G, §2.3] gives F_j(X) = F_j(S_W) for all j ≥ 1.

(3) S_W ⊂ X by (1), so T_z S_W ⊂ T_z X, which has dimension n_A − c. ∎

So for a fixed smooth ambient, and up to the gap between e_z ≤ n_A − c and κ ≤ n_A − c, **the Fano schemes of lines of smooth complete intersections in A of large degree are exactly the line-closed closed subschemes of F(A).** For A = P^N and S_W = W × P¹ this recovers [G, Thm 2.1] and [CI, Thm A].

**Example 1.4 (not line-closed).** In A = P², let W ⊂ F(P²) = P^{2∨} be a smooth conic of tangent lines to a conic. Its lines sweep S_W = P², whose F is all of P^{2∨} ≠ W. So W is not F(X) for any X ⊂ P². In P^N, W = F(X) is still impossible for every X: the lines of W sweep a plane, and every line of that plane would lie in X.

## 2. Absolute universality in ambients that contain a linear space

**Corollary 2.1.** Suppose A contains a K-rational linear subspace Λ ≅ P^μ. Then every projective K-scheme W with κ(W) ≤ μ − 3 is the Fano scheme of lines of a smooth divisor X ∈ |O_A(d)| for every d ≫ 0, with universal line W × P¹. More generally, for every c ≤ n_A − κ(W) − 2, W is F of a smooth complete intersection of codimension c in A.

*Proof.* Let S = W × P¹, embedded by L^a ⊠ O(1). By [SB, Thm C(2)] a general projection embeds S into P^μ ≅ Λ ⊂ A, and F(S) = W with universal line W × P¹ ([G, §2.1]; F is intrinsic). Let W ⊂ F(A) be the corresponding subscheme. Then S_W = S, because the universal line W × P¹ → S is an isomorphism, so W is line-closed. Also κ(S) = κ(W) + 2 ≤ μ − 1 < n_A. Apply Theorem 1.3(2). ∎

**Examples.**
1. *Grassmannians.* Gr(k, n) in its Plücker embedding contains the linear space {V : V ⊃ U} ≅ P^{n−k}, for a fixed (k−1)-dimensional subspace U. So every W is the Fano scheme of lines of a smooth hypersurface section of Gr(k, n) as soon as n ≥ k + κ(W) + 3. For instance, every smooth projective variety of dimension w is the scheme of lines on a smooth divisor of Gr(2, 2w + 5).
2. *Quadrics.* A smooth quadric Q ⊂ P^{q+1} over K containing a K-rational P^{⌊q/2⌋} (for example the split quadric Σ x_i y_i (+ z²) = 0) works when ⌊q/2⌋ ≥ κ(W) + 3.
3. *Products.* The Segre product A' × P^μ (A' any smooth projective variety) contains {a'} × P^μ. In particular P^a × P^b works when max(a, b) ≥ κ(W) + 3. The same holds for any smooth projective toric variety, or any smooth projective variety, that contains a K-rational linear P^μ.
4. *Isotropic and other homogeneous varieties* containing large linear spaces are covered in the same way; we do not list them.

On a fixed ambient the necessary condition is W ↪ F(A) as a line-closed subscheme. For example, if A contains no lines then every divisor of A has F = ∅. For Gr(2,5), whose maximal linear spaces are P³'s, Corollary 2.1 only gives κ(W) ≤ 0 (reduced finite W). The exact set of W realised on a small fixed homogeneous A is open (Section 4).

## 3. Pairs, chains and planes

**Corollary 3.1 (every chain of closed immersions).** Let W_1 ⊂ W_2 ⊂ ⋯ ⊂ W_k be closed immersions of projective K-schemes. There are N and a flag of smooth complete intersections
 X_1 ⊂ X_2 ⊂ ⋯ ⊂ X_k ⊂ P^N_K,
with X_k a hypersurface and each X_i a hypersurface section of X_{i+1}, such that F(X_i) = W_i and the inclusions F(X_i) ⊂ F(X_{i+1}) are the given ones.

*Proof.* Embed W_k ⊂ P^m and give each W_i the induced polarization. Then S_i := W_i × P¹ ⊂ S_k := W_k × P¹ (Segre–Veronese, a ≥ 2), F(S_i) = W_i [G, §2.1], and S_{W_i} = S_i. Take N ≥ κ(W_k) + 3 + k with S_k ⊂ P^N (re-embed W_k if needed, as in [SB, Thm C]). Choose X_k ⊃ S_k a smooth hypersurface with F(X_k) = W_k (Theorem 1.3(2) with A = P^N). Inductively, given smooth X_{i+1} ⊃ S_{i+1} of dimension N − (k − i) with F(X_{i+1}) = W_{i+1}, the subscheme W_i ⊂ W_{i+1} = F(X_{i+1}) is line-closed (S_{W_i} = S_i and F(S_i) = W_i), and κ(S_i) + 1 = κ(W_i) + 3 ≤ κ(W_k) + 3 ≤ N − (k − i) = dim X_{i+1}. Apply Theorem 1.3(2) with A = X_{i+1} (smooth, connected, as a positive-dimensional complete intersection) and c = 1. ∎

In particular every pair W ⊂ W′ is realised as F(X) ⊂ F(Y) for a smooth hypersurface Y and a smooth hypersurface section X ⊂ Y.

**Corollary 3.2 (maximal r-planes on complete intersections).** For every projective W, every r ≥ 1 and every c ≥ 1 there is a smooth complete intersection X of codimension c with
 F_r(X) ≅ W, F_j(X) ≅ W × Gr(j+1, r+1) (1 ≤ j ≤ r), F_j(X) = ∅ (j > r).

*Proof.* S = W × P^r has F(S) = W × Gr(2, r+1) and F_j(S) = W × Gr(j+1, r+1) [G, §2.3]. Theorem 1.3(2) with A = P^N, N ≥ κ(W) + 2r + c, gives X ⊃ S with F(X) = F(S), hence F_j(X) = F_j(S) for all j. ∎

For hypersurfaces this is [G, §2.3]; the extension to every codimension is immediate from [CI, Thm A] and [G, §2.3] but is not stated there.

**Corollary 3.3 (maximal k-planes prescribed independently).** Let W_1, …, W_R be arbitrary projective K-schemes. There is a smooth hypersurface (or a smooth complete intersection of any codimension) X such that for each 1 ≤ k ≤ R the open and closed subscheme F_k^max(X) ⊂ F_k(X) of k-planes contained in no (k+1)-plane of X is isomorphic to W_k.

*Proof.* Let S = ⊔_r W_r × P^r in disjoint linear blocks. A family of k-planes has connected fibres and lies in one block, so F_k(S) = ⊔_{r ≥ k} W_r × Gr(k+1, r+1). In the block r = k the k-planes are the fibres {w} × P^k, contained in no (k+1)-plane of S. In blocks r > k every k-plane lies in a (k+1)-plane. Realise S as above; F_j(X) = F_j(S) for all j. ∎

So the Fano schemes of a smooth hypersurface in different dimensions k are constrained only by the incidence maps F_{k,k+1} → F_k, which in our construction are trivial Grassmannian bundles.

## 4. Open questions

1. Close the gap in Theorem 1.3 between e_z(S_W) ≤ n_A − c (necessary) and κ(S_W) ≤ n_A − c (sufficient).
2. For a fixed small homogeneous ambient (Gr(2,5), Q⁴, Q⁵, P² × P²), determine exactly which W are Fano schemes of lines of smooth divisors.
3. Morphisms. Can every morphism W → B be realised by lines, for example as the map sending a line to its intersection point with a fixed subvariety? The natural construction makes many lines pass through one point, and F is then thickened at such cone points (the quadric cone has a double conic of lines). We did not overcome this.
4. Weighted projective spaces (where "line" needs a definition) are not treated.

## Credits

D. Ganz, Hexagon 2612.00619 (Theorem 2.1, §§2.1–2.3). Our packages SchemeOfLinesSharpBounds (Theorem C) and LinesOnCompleteIntersections (Lemma A.1, Theorem A). J.-P. Jouanolou (Bertini for unramified morphisms). S. Kleiman and A. Altman (the incidence count).
