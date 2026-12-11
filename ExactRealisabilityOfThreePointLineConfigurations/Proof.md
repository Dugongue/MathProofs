# Exact realisability of three-point-line configurations — proofs

Status: informal, not independently audited. Throughout, K is an infinite field of arbitrary characteristic. Points of P²(K) are written with capital letters and their representative vectors in K³ with the corresponding lower-case letters. For two distinct points P, Q, the line through them is PQ.

## 0. Definitions

**Triple systems.** A *triple system* T = (E, 𝒯) is a finite set E with a set 𝒯 of 3-element subsets (*declared lines*, or *triples*) such that two triples share at most one element. Equivalently: a partial linear space all of whose lines have exactly 3 points; or a partial Steiner triple system.

**Realisations.** A map φ : E → P²(K) is
- a *faithful realisation* if it is injective, every triple is collinear, and for every triple t and every e ∉ t, φ(e) does not lie on the line through φ(t);
- an *exact realisation* if it is injective and three elements are collinear **if and only if** they form a triple.

**Lemma 0.1.** (a) Exact ⟹ faithful. (b) In an exact realisation no four points are collinear. (c) If |E| ≥ 4 and three elements are collinear exactly when they form a triple, injectivity is automatic. (d) If E is not a single triple, exact realisations of T are exactly the representations over K of the simple rank-3 matroid M(T) whose rank-2 flats with ≥ 3 elements are the triples.

*Proof.* (a) If e ∉ t lay on the line of t, then e together with two elements of t would be a collinear non-triple. (b) Four collinear points give four collinear triples, which must all be declared; two of them share two elements, contradicting linearity. (c) If φ(a) = φ(b), then {a, b, c} is collinear for every c, so all these sets are triples, and two of them share a and b. (d) is the definition of a matroid representation in rank 3. ∎

Write Real^ex(K) and Real^f(K) for the decision problems "does T have an exact (resp. faithful) realisation over K?".

**Duality.** Under projective duality an exact realisation of T is the same as an arrangement of |E| distinct lines whose triple points are exactly the triples of T and all of whose other intersection points are double points.

**Virtual points.** In a realisation, the meet of two lines that are each spanned by realised elements is called a *virtual point* when it is not itself a realised element. Exactness constrains realised elements only. A virtual point may lie on any number of lines spanned by elements. The whole construction rests on this.

## 1. The concurrency gadget

**Definition 1.1.** Let A₁, B₁, A₂, B₂, A₃, B₃ be six distinct elements. The *concurrency gadget* C(A₁B₁, A₂B₂, A₃B₃) adds three new elements X, Y, W and the seven triples

  A₁A₂X, B₁B₂X, A₂A₃Y, B₂B₃Y, A₃A₁W, B₃B₁W, XYW.

It is the Desargues configuration with its centre removed. The centre will be a virtual point.

**Lemma 1.2 (soundness).** Let T be a triple system containing C(A₁B₁, A₂B₂, A₃B₃). Suppose there are triples t₁, t₂, t₃ with A_i, B_i ∈ t_i and t_i ∩ {A_j, B_j} = ∅ for j ≠ i. Then in every faithful realisation the three lines λ_i := line(t_i) are concurrent.

*Proof.* We list the facts used. Each follows from faithfulness because the relevant pair lies in a declared triple that does not contain the third element.
- (f1) A_j ∉ λ_i and B_j ∉ λ_i for j ≠ i, since A_i, B_i ∈ t_i and A_j, B_j ∉ t_i. Hence λ₁, λ₂, λ₃ are pairwise distinct.
- (f2) X ∉ A₂A₃, because A₂A₃ is the line of the triple A₂A₃Y and X is not in that triple.
- (f3) B₃ ∉ B₁B₂, because B₁B₂ is the line of B₁B₂X.
- (f4) The ten points are pairwise distinct.

Let O = λ₁ ∩ λ₂. Then O ≠ A₁: otherwise A₁ ∈ λ₂, against (f1). In the same way O ∉ {B₁, A₂, B₂}. So o = α₁a₁ + β₁b₁ = α₂a₂ + β₂b₂ with all four coefficients nonzero. Rescale the representatives so that

  o = a₁ + b₁ = a₂ + b₂.

Then a₁ − a₂ = b₂ − b₁ is nonzero and lies on both A₁A₂ and B₁B₂. These are distinct lines, being the lines of two distinct declared triples, so x ∝ a₁ − a₂.

W lies on A₃A₁ and differs from A₁ and A₃ (f4), so w = αa₁ + βa₃ with α, β ≠ 0. Rescale a₃ so that w ∝ a₁ + a₃. The line XW contains w − x ∝ (a₁ + a₃) − (a₁ − a₂) = a₂ + a₃, which also lies in span(a₂, a₃). The subspaces span(x, w) and span(a₂, a₃) are distinct by (f2), so they meet in a single line, and Y (which lies on A₂A₃ and on the line XW) satisfies y ∝ a₂ + a₃.

Now W ∈ B₃B₁ gives a₁ + a₃ = (o − b₁) + a₃ ∈ span(b₁, b₃), so o + a₃ ∈ span(b₁, b₃). Likewise Y ∈ B₂B₃ gives o + a₃ ∈ span(b₂, b₃). By (f3) these 2-dimensional subspaces are distinct and meet in span(b₃). So o + a₃ ∈ span(b₃), and o ∈ span(a₃, b₃): the point O lies on λ₃. ∎

This is the projective dual of Lemma 1.1 of the source package (DesarguesForcingAndTheConcurrenceWallAtThree): there seven points and nine lines force a collinearity, here nine points and seven lines force a concurrence.

**Lemma 1.3 (completion).** Let λ₁, λ₂, λ₃ be distinct lines through a point V. Let A_i ≠ B_i be points of λ_i ∖ {V}, with A₁A₂ ≠ B₁B₂, A₂A₃ ≠ B₂B₃, A₃A₁ ≠ B₃B₁. Put X = A₁A₂ ∩ B₁B₂, Y = A₂A₃ ∩ B₂B₃, W = A₃A₁ ∩ B₃B₁. Then X, Y, W are collinear.

*Proof.* Scale so that v = a_i + b_i for i = 1, 2, 3. Then x ∝ a₁ − a₂ = b₂ − b₁, y ∝ a₂ − a₃ = b₃ − b₂ and w ∝ a₃ − a₁ = b₁ − b₃, and (a₁ − a₂) + (a₂ − a₃) + (a₃ − a₁) = 0. ∎

## 2. Typed schemes and their compilation

**Definition 2.1 (typed scheme).** A *typed scheme* S consists of finite sets of points and lines with an incidence relation. The points are split into *anchors*, *privates* and *virtual points*, and the following hold.
- (T1) Two distinct lines share at most one point.
- (T2) Each private lies on exactly one line. Each line λ contains exactly three non-virtual points; call this set C(λ). Either C(λ) consists of three anchors and λ contains no virtual point, or C(λ) contains at least two privates. In the second case two privates p_λ, q_λ ∈ C(λ) are fixed and called the *gadget pair* of λ.
- (T3) Every virtual point lies on 2, 3 or 4 lines (its *degree*). Virtual points of degree 3 or 4 are *gadget points*.

By (T1), two lines through a common virtual point share no non-virtual point.

**The schedule.** For a gadget point v of degree 3 on lines λ₀, λ₁, λ₂ (in a fixed order), use one gadget

  G_v = C(p₀q₀, p₁q₁, p₂q₂),

where (p_i, q_i) is the gadget pair of λ_i. For degree 4 on λ₀, …, λ₃, use two gadgets

  G_v = C(p₀q₀, p₁q₁, p₂q₂) and G′_v = C(p₀q₀, q₁p₁, p₃q₃).

Note the swap q₁p₁ in G′_v. The pair of lines (λ₀, λ₁) is used twice, once with the *straight* matching (cross lines p₀p₁, q₀q₁) and once with the *crossed* matching (p₀q₁, q₀p₁). Every other pair of lines through v is used at most once.

**Definition 2.2 (compilation).** T(S) has as elements the anchors, the privates, and three new elements for each gadget. Its triples are C(λ) for every line λ, together with the seven triples of every gadget.

**Lemma 2.3.** T(S) is a triple system (any two triples share at most one element).

*Proof.* For two lines λ ≠ μ, |C(λ) ∩ C(μ)| ≤ 1 by (T1).

C(λ) against a gadget triple: a gadget triple is either XYW, which consists of new elements, or {u, u′, Z}, where u, u′ are gadget privates of two different lines and Z is new. A private lies on one line only, so u and u′ are not both in C(λ).

Two gadget triples: the triples of one gadget form a linear space (the Desargues configuration minus its centre). Two triples from different gadgets share no new element. They could share two old elements only if they used the same cross pair {u, u′}. The cross pair determines the two lines λ ∋ u and μ ∋ u′, and hence their unique common point v, so both triples come from the gadgets at v. There the schedule uses each matching of each pair of lines at most once, so different triples use different cross pairs. ∎

**Definition 2.4 (typed realisation).** A *typed realisation* of S assigns a point of P²(K) to every point of S, virtual ones included, and a line to every line of S, such that:
- (R1) every incidence of S holds;
- (R2) distinct lines of S go to distinct lines;
- (R3) anchors and privates go to pairwise distinct points, and an anchor or private lies on a line of S iff it is incident with it in S.

Nothing is required of virtual points beyond (R1): they may coincide with each other, or lie on further lines.

It is *good* if moreover:
- (R4) three anchors are collinear only if they form C(λ) for some line λ;
- (R5) there is no *concurrent gadget triangle*. A gadget triangle is a triple of lines λ, μ, ν of S that pairwise meet, in S, in three distinct gadget points; it is concurrent if the three meets occupy one position.

**Lemma 2.5 (soundness of compilation).** Every faithful realisation of T(S) (in particular every exact one) extends to a typed realisation of S.

*Proof.*
- Send each line λ to the line through the three collinear points C(λ).
- (R2): two distinct lines give distinct declared triples, and in a faithful realisation the line of a triple contains no further element.
- (R3) is faithfulness.
- Virtual points of degree 2 go to the meet of their two lines.
- At a gadget point of degree 3, apply Lemma 1.2 to G_v with t_i = C(λ_i). The hypothesis t_i ∩ {p_j, q_j} = ∅ holds because p_j, q_j are privates of λ_j ≠ λ_i. So λ₀, λ₁, λ₂ are concurrent.
- At degree 4, G_v and G′_v make λ₀, λ₁, λ₂ concurrent and λ₀, λ₁, λ₃ concurrent. Since λ₀ ≠ λ₁, all four pass through λ₀ ∩ λ₁. Send v there. ∎

**Lemma 2.6 (completeness of compilation).** Suppose positions are given for all anchors, virtual points and lines of S, satisfying (R1), (R2), (R3) restricted to anchors, (R4) and (R5). Place every private at a generic point of its line, and every gadget element by the formulas
  X = A₁A₂ ∩ B₁B₂, Y = A₂A₃ ∩ B₂B₃, W = A₃A₁ ∩ B₃B₁.
For generic choices this is an exact realisation of T(S).

*Proof.* **Parameters.** On each line λ fix vectors α_λ, β_λ spanning it, and put a private at α_λ + π β_λ, with π ∈ K. This covers λ minus one point. The point left out can be chosen as we like, and is never the position of a virtual point of λ. The parameter space is Π = K^N, which is irreducible.

A gadget element has vector (a₁ × a₂) × (b₁ × b₂), which is polynomial in the parameters. For each set T of three elements the determinant D_T is a polynomial on Π. For each pair the condition "distinct" is the non-vanishing of some 2 × 2 minor. Since K is infinite, finitely many nonzero polynomials on K^N have a common non-zero. So it suffices to show:
- (i) every declared triple is collinear on a dense open set;
- (ii) for every two elements, some minor is not identically zero;
- (iii) D_T ≢ 0 for every undeclared T.

To prove that a polynomial is not identically zero, it suffices to exhibit one parameter value where it is nonzero. We use *specialisations*: we evaluate at a parameter value placing one private at the virtual point v of its line. This is legitimate because v lies in the parametrised part of the line.

(i) C(λ) is collinear by construction, and so are the cross triples {A₁, A₂, X}. XYW is collinear by Lemma 1.3, wherever its open nondegeneracy conditions hold, and these are among the conditions of (ii) and (iii).

**Dependence and motion.** Write σ(Z) for the set of privates on which an element Z depends:
- σ(anchor) = ∅;
- σ(p) = {p};
- σ(X) = {A₁, B₁, A₂, B₂} for a gadget element X with cross lines L₁ = A₁A₂ and L₂ = B₁B₂.

Every gadget element X is determined by an unordered pair of lines {λ, μ} meeting at a gadget point v, together with a matching, straight or crossed. Then σ(X) is the union of the gadget pairs of λ and μ. Each cross line of X contains one gadget private of λ and one of μ.

- (M1) Moving a private p alone moves it along its line, over a dense subset.
- (M2) Moving one private of L₂ alone, say B₁, rotates L₂ about B₂, so X slides along L₁ over a dense subset (B₂ ∉ L₁ generically). Moving a private of L₁ alone slides X along L₂.
- (M3) If a private of L₁ and a private of L₂ are moved together, both cross lines rotate about two distinct fixed points, and X ranges over a dense subset of P².

Let T = {Z, Z′, Z″}. Call Z *free over T* if each cross line of Z contains a private outside σ(Z′) ∪ σ(Z″). If Z is free over T and Z′ ≠ Z″, then D_T ≢ 0 by (M3).

(ii) **Distinctness.**
- Two anchors: distinct by (R3).
- An anchor or private against a private p: move p along its line, by (M1).
- Two gadget elements X, X′ with different pairs of lines: one of X's two lines, say λ, is not a line of X′. Each cross line of X contains a gadget private of λ, which is not in σ(X′). Moving those two privates moves X over a dense subset of P² by (M3), with X′ fixed. Hence X ≠ X′.
- The two matchings of one pair: pp′ ∩ qq′ and pq′ ∩ qp′ are two diagonal points of the quadrangle p, q, q′, p′. These are distinct in every characteristic.
- A gadget element X against an anchor, or against a private not in σ(X): X is free.
- X against a private u ∈ σ(X), say u = A₁ ∈ L₁: X = u would put u on L₂ = B₁B₂. Then u, B₁ ∈ λ would give B₂ ∈ λ, which is false.

(iii) **Undeclared triples.** We sort them by the number of gadget elements.

*No gadget element.*
- Three anchors: non-collinear by (R4). An all-anchor triple C(λ) is declared.
- Two anchors and a private p on λ: by (M1) this would force both anchors onto λ. A line carrying a private carries at most one anchor, by (T2).
- One anchor a and two privates p ∈ λ, p′ ∈ λ′: if λ = λ′, the triple is C(λ) (declared) or a ∉ λ (non-collinear, since then a ∉ pp′ = λ by (R3)). If λ ≠ λ′, moving p would force p′ ∈ λ identically.
- Three privates: if all lie on one line, the triple is C(λ). Otherwise move a private whose line contains neither of the other two.

*One gadget element X, with Z′, Z″ anchors or privates.* X is free unless Z′, Z″ cover both privates of one cross line, and then T is that declared cross triple.

*Two gadget elements X, X′ and an anchor or private R.*
- (a) Different pairs of lines with no common line: R cannot cover both privates of a cross line of X (they lie on different lines), so X is free.
- (b) Pairs {λ, μ} and {λ, μ′}, μ ≠ μ′: X is free unless R is in the gadget pair of μ; X′ is free unless R is in the gadget pair of μ′. Both cannot happen.
- (c) The same pair {λ, μ} with its two matchings: X = pp′ ∩ qq′ and X′ = pq′ ∩ qp′, where p, q ∈ λ, p′, q′ ∈ μ and v = λ ∩ μ. This is Lemma 2.7.

*Three gadget elements.* Z is free over T unless both lines of its pair occur among the pairs of the other two. If two of the three have the same pair, the third has a different pair (each pair has only two matchings), contains a line outside the first pair, and is free. If all three pairs are different and none is free, an elementary check shows the pairs are {λ, μ}, {μ, ν}, {ν, λ}: a gadget triangle. This is Lemma 2.8.

The two remaining cases are Lemmas 2.7 and 2.8, proved next; the proof is completed after them.

**Lemma 2.7 (quadrangle).** With X, X′ as in (c) and R an anchor or private, D_{X,X′,R} ≢ 0.

*Proof.* Specialising q ↦ v sends X = pp′ ∩ qq′ to pp′ ∩ μ = p′, and X′ = pq′ ∩ qp′ to pq′ ∩ μ = q′. Specialising p ↦ v sends X to q′ and X′ to p′. Symmetrically, specialising a private of μ to v sends {X, X′} to {p, q}.

R does not occupy the position of v: anchors cannot by (R3), and privates are generic. So R misses λ or μ. If R ∉ μ, specialise a private of λ different from R. The triple becomes {p′, q′, R}, which is non-collinear since R ∉ μ = p′q′. If R ∈ μ, then R ∉ λ; specialise a private of μ different from R, and get {p, q, R}, non-collinear. ∎

**Lemma 2.8 (triangle).** Let λ, μ, ν be distinct lines pairwise meeting in gadget points v₁ = λ ∩ μ, v₂ = μ ∩ ν, v₃ = ν ∩ λ. Let X, X′, X″ be gadget elements for the pairs λμ, μν, νλ. Call the triangle *even* if the matchings can be relabelled to all be straight, and *odd* otherwise.
- (a) If the three lines are not concurrent, D ≢ 0.
- (b) If they are concurrent and the triangle is odd, D ≢ 0.
- (c) If they are concurrent and the triangle is even, the triple is collinear.

Swapping the labels on one line flips the two matchings that involve it. So the parity is well defined, and every odd triangle can be relabelled to have exactly one crossed matching. Write p_λ, q_λ etc. for the gadget pairs.

*Proof.* (c) is Lemma 1.3, applied to the triangles (p_λ, p_μ, p_ν) and (q_λ, q_μ, q_ν).

For (a) and (b), specialise q_λ ↦ v₁ (in case (b), v₁ = v₂ = v₃ = v). The element X′ does not move. Since X = p_λp_μ ∩ q_λq_μ and q_λq_μ becomes μ, X goes to p_μ. The line through p_μ and X′ is p_μp_ν, since X′ ∈ p_μp_ν and X′ ≠ p_μ. So the specialised triple is collinear iff the specialised X″ lies on p_μp_ν.

*Even, non-concurrent.* X″ = p_νp_λ ∩ q_νq_λ goes to p_νp_λ ∩ q_νv₁. It lies on p_μp_ν iff it equals p_ν (the two lines p_νp_λ and p_μp_ν meet only at p_ν). That happens iff p_ν ∈ q_νv₁, iff v₁ ∈ ν, which says the three lines are concurrent. So the specialised triple is non-collinear.

*Odd* (one crossed matching, put on νλ): X″ = p_νq_λ ∩ q_νp_λ goes to p_νv₁ ∩ q_νp_λ.
- Non-concurrent: it lies on p_μp_ν iff it equals p_ν, iff p_ν ∈ q_νp_λ, iff p_λ ∈ ν. A generic p_λ is not on ν.
- Concurrent: p_νv = ν, so X″ goes to ν ∩ q_νp_λ = q_ν, and q_ν ∉ p_μp_ν.

In all three cases the triple is non-collinear after specialisation. ∎

**Finishing the proof of Lemma 2.6.** Gadget triangles at distinct points (Lemma 2.8(a)) are harmless. By (R5), a concurrent gadget triangle has v₁ = v₂ = v₃ as points of S, so it lies at one gadget point v. Indeed, if two of the meets coincide in position, the three lines are concurrent and all three meets coincide.

At degree 3 the only triangle is λ₀λ₁λ₂, with one matching per pair: that is G_v itself, and its XYW is declared.

At degree 4 the used (pair, matching) data, relative to the labels (p_i, q_i), are:
- 01: straight and crossed;
- 02, 12, 03: straight;
- 13: crossed (the swap in G′_v).

The pair 23 is unused, so the only triangles are 012 and 013.
- In 012, the even choice is all straight, which is G_v. The other choice (01 crossed) is odd.
- In 013, the even choice (01 crossed, 13 crossed, 03 straight) is G′_v. The other choice is odd.

So every even concurrent triangle is the XYW of a gadget, and is declared. ∎

**Remark 2.9 (why degree ≤ 4).** Every even concurrent triangle of used matchings is forced collinear by Desargues, so it must be the XYW of a gadget. The natural extensions of the schedule break this.
- If a triangle contains two pairs that are each used twice, flipping both matchings gives a second even triangle.
- Extending the degree-4 schedule by a third gadget on (λ₂, λ₃, λ₄) creates the single-matching triangles 023 and 123. Both being odd would need s₀₂s₀₃s₂₃ = s₁₂s₁₃s₂₃ = −1. But G_v and G′_v force s₀₂s₁₂ = s₀₁ and s₀₃s₁₃ = −s₀₁. Multiplying gives +1 = −1, so one of the two triangles is even and undeclared.

We do not claim that no schedule exists at degree ≥ 5. We simply cap the degree at 4 and use copies for fan-out.

## 3. Arithmetic on a virtual number line

Fix a line ℓ with C(ℓ) = {I, e, f}, where I is an anchor and e, f are privates. *Value points* are virtual points on ℓ.

In a typed realisation, every value point that lies on a further line not through I differs from I. The values live in ℓ ∖ {I}, an affine line. Its affine structure is determined by I, so the relations below do not depend on any choice of coordinate or of line at infinity:
- x + t = y + s is invariant under u ↦ αu + β;
- (x − o)(t − o) = (y − o)(s − o) scales by α².

**Definition 3.1 (ADD4(x, t; y, s)).** For four distinct value points, add anchors c, d, virtual points U, U′, and six lines:

| line | points | C(line) |
|---|---|---|
| L₁ | y, c, U | c + 2 privates |
| L₂ | t, d, U | d + 2 privates |
| L₃ | x, c, U′ | c + 2 privates |
| L₄ | s, d, U′ | d + 2 privates |
| L₅ | c, d, I | the three anchors (no virtual point) |
| m | I, U, U′ | I + 2 privates |

**Lemma 3.2 (soundness).** In every typed realisation, x + t = y + s.

*Proof.*
- Make m the line at infinity (m ≠ ℓ by (R2)). The anchors c, d are not on m by (R3), so they are affine.
- L₅ = cd passes through I, so d − c ∥ ℓ, and d − c ≠ 0.
- U ≠ I: otherwise L₁, which contains y ∈ ℓ, would be parallel to ℓ through y, so L₁ = ℓ, against (R2).
- y ≠ I, since I ∉ L₁ by (R3). Likewise t, x, s ≠ I.
- L₂ is the line through d with direction U ≠ I, so it meets ℓ in exactly one point. The point y + (d − c) lies on ℓ, and (y + d − c) − d = y − c has direction U. Hence t = y + (d − c).
- In the same way s = x + (d − c).
- Therefore t − y = s − x. ∎

**Lemma 3.3 (completion).** Let x, t, y, s ∈ ℓ ∖ {I} satisfy x + t = y + s, with δ := t − y ≠ 0 and x ≠ y. Let a finite configuration 𝒪 of points and lines be given. Then ADD4 can be placed with all its incidences so that:
- c and d avoid every point and line of 𝒪;
- the new lines avoid every anchor of 𝒪 and differ from every line of 𝒪 and from each other;
- c lies exactly on L₁, L₃, L₅, d exactly on L₂, L₄, L₅, and I on no new line except L₅ and m;
- the only collinear triple of anchors involving c or d is {c, d, I};
- the gadget triangles (ℓ, L₁, L₂) and (ℓ, L₃, L₄) are not concurrent.

*Proof.* Choose m generic through I and make it the line at infinity. Choose c generic, and put d = c + δ, U = direction of y − c, U′ = direction of x − c. Put L₁ = yc, L₃ = xc, L₅ = cd, L₂ = the line through d in direction U, L₄ = the line through d in direction U′. Then t − d = y − c and s − d = x − c, so t ∈ L₂ and s ∈ L₄. Also I ∈ L₅, since δ ∥ ℓ.

Own conditions:
- c ∈ L₂ = td iff t ∈ cd = L₅ iff t = I, which is false. In the same way c ∉ L₄, d ∉ L₁ (iff y = I) and d ∉ L₃.
- I ∈ L₁ iff c ∈ ℓ, which is false; I ∈ L₂ iff d ∈ ℓ, which is false.
- The new lines are pairwise distinct: x ≠ y gives L₁ ≠ L₃ and U ≠ U′, the latter gives L₂ ≠ L₄, and the remaining pairs are separated by the non-incidences just listed.
- y ≠ t (δ ≠ 0) and x ≠ s, so neither triangle is concurrent.

External conditions: c ranges over a dense open subset of P², and so does d = c + δ. Each new line moves with c (or, for m, with the generic choice of m), so it avoids any fixed point and differs from any fixed line. Lines through I are invariant under translation by δ, so d ∈ IZ iff c ∈ IZ, which c avoids. ∎

**Definition 3.4 (MUL4(x, t; y, s; o)).** For five distinct value points, add an anchor c, virtual points d, U, U′, and six lines:

| line | points | C(line) |
|---|---|---|
| L₁ | y, c, U | c + 2 privates |
| L₂ | t, d, U | 3 privates |
| L₃ | x, c, U′ | c + 2 privates |
| L₄ | s, d, U′ | 3 privates |
| L₅ | o, c, d | c + 2 privates |
| m | I, U, U′ | I + 2 privates |

Here d is a gadget point of degree 3 (on L₂, L₄, L₅), and so are U and U′.

**Lemma 3.5 (soundness).** In every typed realisation, (x − o)(t − o) = (y − o)(s − o) on ℓ ∖ {I}.

*Proof.*
- Make m the line at infinity. As before, x, y, t, s, o ≠ I, U, U′ ≠ I, and c is affine.
- If d ∈ m, then d = U, since otherwise L₂ = dU = m. Likewise d = U′. Then L₁ = cU = cU′ = L₃, against (R2). So d is affine.
- d ≠ c: otherwise the anchor c would lie on L₂, against (R3).
- d lies on L₅ = co, so d = o + k(c − o) for some k ∈ K (o ≠ c since c ∉ ℓ).
- If k ≠ 0, the homothety h with centre o and ratio k sends c to d, sends L₁ to the parallel line through d (which is L₂), and fixes ℓ. So t = h(y), that is, t − o = k(y − o).
- If k = 0, then d = o, and L₂ is a line through o not parallel to ℓ, so t = o, and again t − o = k(y − o).
- In the same way s − o = k(x − o).
- Multiplying out, (x − o)(t − o) = k(x − o)(y − o) = (y − o)(s − o). ∎

**Lemma 3.6 (completion).** Use coordinates on ℓ ∖ {I} with o = 0. Let t = ky and s = kx, with k ∉ {0, 1}, x, y ≠ 0 and x ≠ y. Then MUL4 can be placed with all its incidences and the external conditions of Lemma 3.3, with c lying exactly on L₁, L₃, L₅, and with none of the gadget triangles (ℓ,L₁,L₂), (ℓ,L₃,L₄), (ℓ,L₂,L₄), (ℓ,L₂,L₅), (ℓ,L₄,L₅), (m,L₂,L₄) concurrent.

*Proof.* Choose m generic through I and make it the line at infinity. Choose c generic, and put d = kc, U = direction of y − c, U′ = direction of x − c. Let L₁ = yc, L₃ = xc, L₅ = oc ∋ d, L₂ = the line through d parallel to L₁, and L₄ = the line through d parallel to L₃. Then t − d = k(y − c) and s − d = k(x − c), so t ∈ L₂ and s ∈ L₄.

Own conditions:
- d ∈ L₁ iff kc ∈ yc ∩ oc = {c} iff k = 1, which is excluded. So L₂ ∥ L₁ are distinct, and c ∉ L₂. Likewise c ∉ L₄.
- I lies on none of L₁, …, L₅, as their directions differ from that of ℓ (c ∉ ℓ).
- The lines are pairwise distinct: L₁ ≠ L₃ (x ≠ y); L₁ ≠ L₅ (y ≠ o); L₃ ≠ L₅ (x ≠ o); L₂ ≠ L₄ (U ≠ U′); L₂ ≠ L₅ and L₄ ≠ L₅ (y, x ≠ o).
- No triangle is concurrent: y ≠ t and x ≠ s (k ≠ 1, x, y ≠ 0); d ∉ ℓ (k ≠ 0); U ≠ U′.

External conditions: as in Lemma 3.3 (c generic, d = kc generic, m generic). ∎

**Relations.** With an *origin copy* o (a value point at position O) and a *unit copy* ε (at position E):
- ADD(a, b; c): a + b = c is realised as ADD4(a, b; c, o). By Lemma 3.3 its side conditions are δ = b − c = −a ≠ 0 and a ≠ c, i.e. **a, b ≠ 0**.
- MUL(a, b; c): c = ab is realised as MUL4(b, a; ε, c; o), i.e. (x, t; y, s) = (b, a; 1, c) with k = a. Its side conditions are **a, b ∉ {0, 1}**.
- COPY(v ↦ v′) is realised as ADD4(v, α; β, w) followed by ADD4(w, β; α, v′), with fresh value points α, β, w. Soundness gives w = v + α − β and v′ = w + β − α = v. The side conditions are α ≠ β and β ≠ v.

## 4. Offset programs

Let F = {f₁, …, f_r} ⊂ ℤ[x₁, …, x_n]. We introduce variables τ₁ < τ₂ < … in order of creation, and order τ-monomials lexicographically. For V ∈ ℤ[x][τ], lead(V) is its largest τ-monomial with nonzero coefficient, the coefficient being an element of ℤ[x]. V is *good* if lead(V) ≠ 1 and its coefficient is ±1.

**Facts.**
- (G1) If V is good, then for every field K and every x ∈ K^n, V(x, ·) is a nonconstant polynomial in τ. So V(x, τ) ∉ {0, 1} for τ in a nonempty Zariski-open set.
- (G2) A product of good polynomials is good.
- (G3) If V is good, or V ∈ ℤ[x], and τ_new is newer than every τ in V, then V ± τ_new and τ_new − V are good, with lead τ_new.
- (G4) If σ ∈ ℤ[τ] is good and g ∈ ℤ[x], then g + σ is good.

**Lemma 4.1 (normal form).** In polynomial time one constructs a list R_F of relations ADD, MUL, COPY over variables including O and E, with the following properties.
- (a) Every assignment in a field with O = 0, E = 1 that satisfies R_F yields a zero of F.
- (b) Every zero of F in K^n extends to such an assignment in which every ADD summand is ≠ 0, every MUL factor is ∉ {0, 1}, and every COPY satisfies α ≠ β, β ≠ v.
- (c) The variables in each relation are pairwise distinct, every variable occupies at most 3 slots in all, and at least one MUL occurs.

*Proof.* Take arithmetic circuits for the f_j over x_i, the constant 1, +, − and ×. For every node computing g ∈ ℤ[x], create two variables G and Σ, with intended values G = g(x) + σ(τ) and Σ = σ(τ), where σ ∈ ℤ[τ] is good.

- **Input x_i.** G = X_i and Σ = T_i are free; intended values X_i = x_i + τ_i, T_i = τ_i.
- **Constant 1.** Σ = T_c is free, and G = E + T_c via ADD (summands 1 and τ_c).
- **Negation.** Use ADD(G, N; O) and ADD(Σ, N′; O), giving N = −G and N′ = −Σ (summands good).
- **Sum of (G, Σ) and (H, Θ).** With a fresh τ_b, set G₁ = G + T_b, S = G₁ + H, Σ₁ = Σ + T_b, Σ′ = Σ₁ + Θ. Every summand is good: G₁ has lead τ_b by (G3).
- **Product.** With a fresh τ_a:
  - P₁ = G·H;
  - P₂ = P₁ + T_a;
  - Q₁ = G·Θ;
  - P₃ = P₂ − Q₁, as ADD(Q₁, P₃; P₂);
  - Q₂ = H·Σ;
  - R = P₃ − Q₂, as ADD(Q₂, R; P₃);
  - Q₃ = Σ·Θ;
  - Σ′ = T_a − Q₃, as ADD(Q₃, Σ′; T_a).

  Intended values:
  - P₃ = G·h + τ_a;
  - R = gh − σθ + τ_a;
  - Σ′ = τ_a − σθ.

  Every factor and summand is good, by (G2), (G3) and (G4).
- **Output f_j.** Replace the output variable of the relation defining G_j by Σ_j. This imposes G_j = Σ_j.
- **Fan-out.** Insert COPY trees, with fresh free α, β, so that every variable occupies at most 3 slots and no relation repeats a variable. A copy node uses one slot as output and at most two as inputs. Add one dummy MUL of two fresh offsets.

(a) By induction, G − Σ = g(X − T) for every node, in every assignment with O = 0 and E = 1:
- inputs: X_i − T_i;
- constant: (E + T_c) − T_c = 1;
- sums: (G + T_b + H) − (Σ + T_b + Θ);
- products: R − Σ′ = GH − GΘ − HΣ + ΣΘ = (G − Σ)(H − Θ).

COPY gives v′ = v. So x_i := X_i − T_i satisfies f_j(x) = G_j − Σ_j = 0.

(b) Given a zero x, every summand and factor is a good polynomial in τ, and the COPY conditions are nonconstant in the fresh α, β. By (G1), a generic choice satisfies them all, and in every characteristic, since all leading coefficients are ±1. ∎

## 5. The scheme S_F and the theorem

**Construction.** Given F, build R_F (Lemma 4.1). Also apply COPY to O and E, so that every relation receives its own origin copy o and unit copy ε, still with ≤ 3 slots per variable.

S_F consists of:
- the line ℓ, with C(ℓ) = {I, e, f};
- one value point on ℓ for every variable;
- for every ADD4 and MUL4 occurring in the realisations of ADD, MUL and COPY (§3), a fresh copy of the corresponding gadget of lines, anchors, privates and virtual points.

**Lemma 5.1.** S_F is a typed scheme of size polynomial in the bit size of F.

*Proof.* (T1):
- Within one gadget, the meets are L₁∩L₂ = L₁∩m = L₂∩m = U, L₃∩L₄ = L₃∩m = L₄∩m = U′, and L₁∩L₃ = L₁∩L₅ = L₃∩L₅ = c. In ADD4, L₂∩L₄ = L₂∩L₅ = L₄∩L₅ = d and L₅∩m = I. In MUL4, L₂∩L₄ = L₂∩L₅ = L₄∩L₅ = d and L₅∩m = ∅. Each line meets ℓ in exactly one point (y, t, x, s, I or o, and I for m).
- Lines of different gadgets share at most a value point (on ℓ) or the anchor I, and never both.

(T2) holds by the tables in §3.

(T3): U, U′ and d have degree 3. A value point lies on ℓ and on one line per slot, so it has degree 1 + (#slots), which is 2 to 4. ∎

**Theorem 5.2 (main).** For every infinite field K: F has a zero in K^n ⟺ T(S_F) has an exact realisation over K ⟺ T(S_F) has a faithful realisation over K.

*Proof.* Exact ⟹ faithful is Lemma 0.1.

**Faithful ⟹ zero.** By Lemma 2.5 we get a typed realisation of S_F.
- Every value point used in a gadget is ≠ I (Lemmas 3.2, 3.5).
- O ≠ E: the dummy MUL has y = ε and L₅ ∋ o. If ε and o had the same position, then L₁ = εc = oc = L₅, against (R2). COPY relations hold (Lemma 3.2), so all origin copies sit at O and all unit copies at E.
- Take the affine coordinate on ℓ ∖ {I} with O = 0 and E = 1. By Lemmas 3.2 and 3.5 the values satisfy R_F.
- By Lemma 4.1(a), F has a zero.

**Zero ⟹ exact.** Extend the zero by Lemma 4.1(b).
- Place ℓ, I, and the value points at their coordinates.
- Place the gadgets one at a time by Lemmas 3.3 and 3.6, each generic with respect to everything placed before. The side conditions they need are exactly those guaranteed in 4.1(b) and in §3.
- This yields positions for anchors, virtual points and lines satisfying (R1), (R2), (R3) for anchors, and (R4). The only collinear anchor triples are the declared {c, d, I}.
- (R5): every gadget triangle of S_F lies within one gadget together with ℓ. Two lines from different gadgets meet only on ℓ, and an S-line meets ℓ at most once, so a triangle with lines from two gadgets would need one line through two value points. The triangles inside one gadget are those listed in Lemmas 3.3 and 3.6, and none is concurrent.
- Lemma 2.6 now gives an exact realisation of T(S_F). ∎

**Theorem 5.3 (exact wall).** For every infinite field K, exact realisability of triple systems — that is, of point configurations whose collinear triples are prescribed and which therefore have no four points collinear — is many-one equivalent to Th_∃⁰(K), by polynomial-time reductions that do not depend on K. The same holds for every realisability notion between faithful and exact.

*Proof.*
- **Upper bound.** An exact realisation is an existential sentence with integer coefficients: a determinant = 0 for each triple, and the product of all other 3 × 3 determinants times a new variable = 1.
- **Lower bound.** A parameter-free existential sentence reduces to the solvability of one finite system F over ℤ: disjunctions by products, inequations by Rabinowitsch. Then apply Theorem 5.2. For an intermediate notion N, an exact realisation is an N-realisation, and an N-realisation is faithful. ∎

## 6. Corollaries

1. **ℚ.** Exact realisability over ℚ is Σ⁰₁-complete: Th_∃⁰(ℚ) is undecidable because ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130). The same holds over totally real number fields (arXiv 2612.08971).
2. **ℝ.** Exact realisability over ℝ is ∃ℝ-complete. Equivalently, realisability of simple rank-3 matroids all of whose lines have at most 3 points is ∃ℝ-complete; the source of hardness is not long lines. (Kim–de Mesmay–Miltzow prove ∃ℝ-completeness for rank-3 matroids with a von Staudt number line carrying all variables.)
3. **Algebraically closed fields** (any characteristic). Exact realisability is equivalent to Hilbert's Nullstellensatz problem over the prime field, i.e. to Th_∃⁰(K).
4. **Dual: arrangements with only double and triple points.** Given a triple system on a set of lines, deciding whether some arrangement of distinct lines over K has exactly the given triples as triple points and only double points otherwise is ≡ Th_∃⁰(K). Over ℝ it is ∃ℝ-complete; over ℚ it is undecidable.
5. **Faithful = exact on hard instances.** For the instances T(S_F), a faithful realisation exists iff an exact one does. So the "virtual lines" of the source construction are an artefact of the method, not of the problem.
6. **Fields as invariants.** Real^ex(K) ⊆ Real^ex(L) ⟺ Th_∃⁰(K) ⊆ Th_∃⁰(L), for infinite fields K and L. This is immediate from the fact that both reductions in Theorem 5.3 are the same for every field. ⇐: T realisable over K ⟹ its sentence holds in K, hence in L ⟹ T is realisable over L. ⇒: φ ∈ Th_∃⁰(K) ⟹ T(S_F) is realisable over K, hence over L ⟹ φ ∈ Th_∃⁰(L).

## 7. What this does not give

- **Bounded point degree.** In T(S_F) the anchor I and the privates e, f of ℓ lie on unboundedly many triples. An exact theorem with both line size 3 and bounded point degree (the exact analogue of Theorem A's degree ≤ 8) is open.
- **Bidegree (3, 3)**, i.e. geometric (n₃)-configurations, is not reached.
- **Extremal problems.** No-four-in-line, orchard, general-position subsets and Erdős–Szekeres-type questions concern existence and size, not decision complexity. No completeness theorem settles them.
- **Order types.** Oriented versions were hard long before: uniform order types (no three collinear) are ∃ℝ-complete by Mnëv and Shor. The new content is unoriented.
- **Realisation spaces.** Over a solution x the fibre of our construction (offsets, helper positions, privates) is a nonempty Zariski-open subset of an affine space. We do not claim stable equivalence or a Murphy's law for these realisation spaces.
