# The tensor atlas: global phase diagrams for tensor, group, algebra and polynomial isomorphism

**Summary.** We draw multi-parameter complexity phase diagrams for isomorphism problems in the "tensor world":
- 3-tensor isomorphism (TI) by format;
- p-groups by class, exponent and prime;
- Lie algebras, associative algebras and polynomial maps by length and layer dimension.

Main findings:
- **Universal band.** Natural families share one diagram along a single "block knob" μ, the dimension of the layer on which a full general linear group acts: five families unconditionally, and two (parabolic, coclass) assuming algorithms for those cases that have not been independently audited. The diagram reads: polynomial time for μ ≲ √log N, TI-complete for μ ≥ N^ε, and in between a band. Assuming only that TI has no 2^{k^{o(1)}}-time algorithm (randomized algorithms excluded too, for the families whose block algorithm is randomized), the band contains a **dense chain of pairwise distinct polynomial-time degrees**: the degree is an order-embedding of the rationals in (0,1).
- **Realisability.** Under an almost-everywhere version of the same hypothesis, every countable decidable poset embeds into the degrees of pure *format restrictions* of TI. So the order-theoretic laws of phase diagrams are complete even inside one natural problem.
- **Atlas skeleton.**
  - The degree of 3-TI on a format depends only on its smallest leg.
  - The (class, exponent) diagram of p-group isomorphism has exactly one TI-hard corner per prime, shifted at p = 2.
  - The Cayley-table and succinct models are related by an exponential change of scale.

**Status.** Written proofs, not independently audited. Literature marked **[mem]** is cited from memory and should be checked.

---

## 0. Setting

A *block knob* μ is the dimension of the one layer on which a full GL_μ acts and which carries the hard part. A *profile* is a polynomial-time computable function μ(N) of the input size parameter N. X_μ denotes the family X restricted to inputs whose knob is at most μ(N). Because the knob is computable in polynomial time, this restriction is honest: X_μ ≤ X_ν whenever μ ≤ ν pointwise.

The field is a fixed finite field F_q, of odd characteristic wherever an isometry algorithm is used. TI(k) denotes isomorphism of k×k×k tensors over F_q under GL_k × GL_k × GL_k.

**Hypotheses.** None of them is the classical exponential-time hypothesis.
- **(TI-ETH_δ), for 0 < δ ≤ 1.** TI(k) is not solvable in time 2^{k^δ}.
  - Values δ > 1 would contradict the q^{O(n)} algorithm of the Qiao–Zhang preprint (2026), if that algorithm is correct.
- **(H_sub).** TI-ETH_δ holds for some δ > 0. It implies that TI is not solvable in time 2^{k^{o(1)}}; the proofs use only this weaker consequence.
- **(H_ae).** The almost-everywhere form of H_sub: every algorithm exceeds 2^{k^δ} steps on some size-k input, for all large k.

**Known inputs** ([mem] unless stated):
- **Module isomorphism.** Matrix-tuple equivalence under GL_N × GL_N is in deterministic polynomial time over finite fields (Chistov–Ivanyos–Karpinski 1997; Brooksbank–Luks 2008).
- **Isometry.** Isometry of tuples of alternating or symmetric forms is in randomized polynomial time over F_q, q odd (Ivanyos–Qiao 2019).
- **FGS.** Bounded-arity multi-sorted linear structures reduce to TI (Futorny–Grochow–Sergeichuk).
- **Grochow–Qiao (arXiv 1907.00309).**
  - TI reduces to alternating matrix space isometry with a quadratic dimension blow-up.
  - For odd p, isomorphism of class-2 exponent-p groups given by matrix generators is TI-complete.
  - Via Lazard, class c < p with exponent p reduces to class 2.
- **Remak–Krull–Schmidt.** Finite groups cancel direct factors.

---

## 1. The min-leg theorem for 3-TI formats (proved, 90%)

**Theorem 1.** Order the legs n₁ ≥ n₂ ≥ n₃, put N = n₁, and let Thin_μ be TI on formats whose smallest leg is ≤ μ(N).
- **(a) Compression.** TI on (n₁, n₂, n₃) is polynomial-time equivalent to TI on (r, n₂, n₃), with r ≤ min(n₁, n₂n₃).
- **(b) Upper bound.** Thin_μ is solvable in time q^{μ²}·poly(N). This bound is stated in Grochow–Qiao arXiv 1907.00309 §3.1.
- **(c) Padding.** TI(k) ≤ Thin_μ whenever k ≤ μ(N).
- **(d) Phases.** Thin_μ is in P when μ ≤ c·√(log N / log q), and TI-complete when μ ≥ N^ε. In the coarse picture, the degree of a format depends only on its smallest leg.

**Proof.**
- **(a)** Two tensors lie in the same GL_{n₁}-orbit iff their first flattenings have the same image subspace in F^{n₂×n₃}. This reduces the problem to equivalence of r-dimensional matrix spaces under GL_{n₂} × GL_{n₃}.
- **(b)** Enumerate h ∈ GL_μ(F_q), at most q^{μ²} elements. For each h, decide equivalence of the two matrix tuples under GL × GL by module isomorphism.
- **(c)** Zero-pad k×k×k to N×N×k. The support of each leg (the image of its flattening) is intrinsic, so an isomorphism of the padded tensors restricts on supports. Extending it arbitrarily gives an isomorphism of the originals.
- **(d)** Combine (b) and (c), padding TI(k) to N = k^{1/ε}. ∎

Two natural guesses fail.
- Two thin legs do not create a new phase, by (a).
- Heuristic only: Thin_μ has about q^{N²μ} orbits against q^{μ³}. This does not rule out a polynomial-time equivalence with padded TI(μ).

---

## 2. The universal band theorem (proved under H_sub, 85%; parts (i)–(ii) unconditional)

**Axioms** for a family X with block knob μ:
- **(A)** X_μ is solvable in time q^{aμ²}·poly(N).
- **(B)** TI(k) maps in polynomial time to instances with knob ≤ c·k^r, for a fixed r ≥ 1. Instances can be padded, answer-preservingly, to any larger size while keeping the knob.
- **(C)** X ≤ TI.

**Theorem 2.** Assume (A)–(C).
- **(i)** If μ ≤ c·√(log N / log q), then X_μ ∈ P.
- **(ii)** If μ ≥ N^ε, then X_μ is TI-complete.
- **(iii)** Assuming TI-ETH_δ:
  - if μ = (log N)^s with s > r/δ, then X_μ ∉ P;
  - if log μ / log N → 0, then X_μ is not TI-complete, even under Turing reductions.
- **(iv)** Assuming H_sub: let μ_t = 2^{(log N)^t}. Then t ↦ deg(X_{μ_t}) is a strict order-embedding of the rational points of (0,1) into the polynomial-time degrees strictly between P and TI.
- **(v)** Assuming TI-ETH_δ: for s' > max(2s, 1)·r/δ, the problems X_{(log N)^s} and X_{(log N)^{s'}} have distinct degrees.

**Proof.**
- **(i)** q^{aμ²} = N^{O(1)}.
- **(ii)** Pad TI(k) to size poly(k), large enough that μ ≥ c·k^r.
- **(iii), not in P.** Embedding TI(k) at the least size N_k = 2^{(ck^r)^{1/s}} turns a polynomial algorithm into one running in time 2^{O(k^{r/s})}.
- **(iii), not complete.** A reduction with output size ≤ k^C, followed by (A), solves TI(k) in time q^{O(m²)} = 2^{k^{o(1)}}, where m = max_{M≤k^C} μ(M).
- **(iv), order.** For t < t', inclusion gives X_{μ_t} ≤ X_{μ_{t'}}.
- **(iv), strictness.** Suppose X_{μ_{t'}} ≤ X_{μ_t}.
  - Embed TI(k) at N_k = 2^{(log(ck^r))^{1/t'}}.
  - Reduce to size ≤ N_k^C and solve by (A) in time 2^{O(2^{2C^t (log(ck^r))^{t/t'}})}.
  - Since t/t' < 1, this is 2^{k^{o(1)}}, which contradicts H_sub.
- **(iv), position.** Each X_{μ_t} is neither in P nor TI-complete, by (iii).
- **(v)** A reduction X_{(log N)^{s'}} ≤ X_{(log N)^{s}} solves TI(k) in time 2^{O(k^{2rs/s'})}, and embedding at N_k costs 2^{O(k^{r/s'})}. Both exponents are below δ under the stated condition. (The condition s' > 1·r/δ is needed: for r = δ = 1, s = 0.1, s' = 0.3 both profiles are in P by (i).) ∎

**Comment.** The mechanism is the familiar one: padding a problem that is hard under an exponential-time hypothesis yields intermediate problems. What is new is that the padding is a *natural coordinate* of the diagram. The intermediate problems are exactly the cells of the "open band" that appears in these atlases.

### 2.1 Instances (proved by assembly, 80%)

| family | knob μ | (A) | (B), r | (C) |
|---|---|---|---|---|
| 3-tensors, by format | smallest leg | Thm 1(b) | zero padding, r = 1 | trivial |
| class-2 exponent-p p-groups, p odd, Baer bilinear-map / consistent pc-presentation model, p fixed | log_p \|G′\| | enumerate GL(G′), then alternating isometry | Grochow–Qiao, r = 2; pad G ↦ G × C_p^N (Remak–Krull–Schmidt) | FGS |
| 2-step nilpotent Lie algebras, odd char | dim [g,g] | same | r = 2; pad by an abelian direct summand | FGS |
| quadratic maps F^n → F^μ, odd char | number of forms | enumerate GL_μ, then symmetric isometry | TI-completeness of symmetric pseudo-isometry (Grochow–Qiao Cor 7.4); pad by unused variables | FGS |
| local commutative algebras with J³ = 0, odd char | dim J² | same | the algebra is determined by J/J² × J/J² → J² | FGS |
| parabolic subgroup TI | largest Levi block | assuming a q^{O(b²)} block-triangular transporter algorithm | Levi-section hardness, r = 1 | markers |
| nilpotent Lie algebras | coclass | assuming the q^{O((r+1)²)} coclass algorithm | assuming coclass-n^ε hardness | FGS |

**Randomized rows.** For rows 2–5 axiom (A) is randomized. There the polynomial-time slab is a BPP slab, and Theorem 2(iii) (not complete) and (iv) require H_sub for randomized algorithms. Row 1 is deterministic. For groups in the Cayley-table model, the polynomial-time slab is Ivanyos–Qiao's application (2): order p^k with |G′| = p^{O(√k)}.

**The padding lemma used in rows 2–5.** A bilinear map b with radical R splits as b̄ ⊕ 0_R, with b̄ radical-free. Two such maps are pseudo-isometric iff their radical-free parts are and their radicals have equal dimension.

**Shape shared by all rows:**

```
P (μ ≲ √log N) | unknown (√log N … polylog) | dense chain of intermediate degrees (… N^{o(1)}, under H_sub) | TI-complete (N^ε)
```

**Corollary (time hierarchies vs degree hierarchies).**
- For each fixed α ∈ (0,1], every knob profile n^α is TI-complete under polynomial reductions, by (ii).
- So hierarchies indexed by polynomial widths n^α separate running-time exponents only, not degrees.
- Degree-level hierarchies exist only in the sub-polynomial band.

---

## 3. Realisability inside the tensor world (proved under H_ae, 75%)

**Theorem 3.** Let (Q, ≤) be a countable poset with decidable order. Then there are min-leg profiles μ_x (x ∈ Q) such that x ↦ deg(Thin_{μ_x}) is an order-embedding of Q into the degrees strictly between P and TI-complete.

**Construction.**
- **Blocks.** T₀ = 2 and T_{i+1} = 2^{T_i}; block B_i = [T_i, T_{i+1}).
- **Types.** A computable map τ: ℕ → Q hits every element infinitely often.
- **Sizes.** Fix rationals 0 < t₁ < t₂ < 1, and set big = 2^{(log N)^{t₂}} and small = 2^{(log N)^{t₁}}.
- **Profiles.** On B_i, μ_x = big if τ(i) ≤ x, and small otherwise.
- **Computability.** μ_x is computable in polynomial time. By Cenzer–Remmel we may assume the order on Q is decidable in polynomial time; otherwise delay τ, which changes μ_x on only finitely many inputs.

**Proof.**
- **If x ≤ y.** Then μ_x ≤ μ_y pointwise, so Thin_{μ_x} ≤ Thin_{μ_y} by inclusion.
- **If x ≰ y: setup.** Suppose R reduces Thin_{μ_x} to Thin_{μ_y} with output size ≤ size^C.
  - Take a block i of type x.
  - Take k with N_k = 2^{(log k)^{1/t₂}} ∈ [T_i^{log T_i}, T_i^{2 log T_i}]. Infinitely many such k exist.
  - At N_k we have μ_x(N_k) = k, so TI(k) pads into Thin_{μ_x}.
  - R produces an output of size M < T_{i+1}.
- **If x ≰ y: cost.**
  - If M ∈ B_i, then μ_y(M) = small(M) = 2^{O((log T_i)^{2t₁})} = k^{o(1)}.
  - If M < T_i, then μ_y(M) ≤ 2^{(log T_i)^{t₂}} ≤ 2^{(log k)^{1/2}}.
  - Either way, Theorem 1(b) solves TI(k) in time 2^{k^{o(1)}} for infinitely many k. This contradicts H_ae.
- **Strictly between P and TI-complete.** Membership in P would give quasi-polynomial TI on the same infinite set of k. Completeness is excluded because μ_x = N^{o(1)}. ∎

**Meaning.** The general realisability law for phase diagrams says every order-consistent layout occurs in some family. It holds *within format restrictions of TI alone*, with no diagonalisation, only a hardness hypothesis:
- smooth monotone profiles give chains, including dense chains;
- oscillating tower profiles give arbitrary countable posets.

**Profile order (upper half proved).**
- If μ(N) ≤ ν(N^C), then Thin_μ ≤ Thin_ν.
- Conversely, assuming TI(k) needs q^{Ω(k)} almost everywhere, Thin_μ ≤ Thin_ν forces μ(N) = O(ν(N^C)²) + O(log N).
- So degrees follow growth up to a square and a polynomial reparametrisation.

---

## 4. Theorem A fails naturally on profile axes (proved, unconditional half, 90%)

- **The complete phase has no minimal element.** Along any knob satisfying (A)–(C), the TI-complete phase contains every profile N^ε. Under H_sub it consists exactly of these, among profiles with log μ / log N convergent. This up-set has no minimal element.
- **The profile preorder is not well-quasi-ordered.** The profiles 2^{(log N)^{1/j}} form an infinite descending chain.
- So a finite list of hard corners cannot certify the complete phase; the certificate is one open condition, "the knob is polynomial".
- **Contrast.** The (class, exponent) axes of §6 are well-quasi-ordered and have one corner.

---

## 5. The model axis: an exponential change of scale (proved, 90%)

**Setup.** Let 𝒞 be a class of p-groups recognisable in both models below.
- GpI^{succ} takes input by pc-presentation or matrix generators, of size poly(n) for |G| = p^n.
- GpI^{tab} takes input by Cayley table.

**Theorem 5.** GpI_𝒞^{tab} ∈ P iff GpI_𝒞^{succ} is solvable in time p^{O(n)}·poly.

**Proof.** In one direction, compute a presentation from the table. In the other, multiply out the table in time p^{O(n)}. ∎

**Consequences.**
- **The model is a dial, not a restriction.** Changing models maps the succinct sheet to the table sheet by an exponential rescaling. Every succinct phase inside p^{O(n)} becomes P in the table sheet.
- **Assuming the Qiao–Zhang preprint** (Cayley-table group isomorphism in polynomial time), the whole table sheet is P.
- **Assuming TI-ETH_1**, the class-2 succinct problem needs time p^{Ω(√n)} after the quadratic blow-up. This is consistent with table-P, so the table model cannot see exponential-time hypotheses for TI.
- **The ladder of models.** Cayley table, permutation group, pc/matrix and finitely presented form a stack of sheets of increasing compression. The finitely presented sheet is undecidable (Adian–Rabin [mem]).

---

## 6. The (class, exponent, prime) group atlas (proved by assembly, 85%)

**Monotonicity.** In the succinct model with fixed p, restricting to "class ≤ c and exponent dividing p^e" is a promise restriction (class is computable from a pc-presentation; for exponent this is not established), so the diagram over (c, e) ∈ ℕ² is monotone, and by Dickson's lemma it has finitely many corners.

| cell | phase |
|---|---|
| class 1 | P (abelian invariants via Smith normal form) |
| class 2, exponent p, p odd | TI-complete (Grochow–Qiao + FGS) |
| 2 ≤ c < p, exponent p | TI-complete (Lazard reduction + monotonicity) |
| p = 2, exponent 2 | P (exponent 2 forces commutativity) |
| p = 2, class 2, exponent 4 | TI-hard (Proposition 6), ≤ TI via FGS with a symmetric-square marker (sketch) |
| class ≥ 2 and exponent ≥ p² (odd p); class ≥ p with exponent p (odd p); class ≥ 3 or exponent ≥ 8 (p = 2) | TI-hard by monotonicity; ≤ TI open in this model |

**Proposition 6 (p = 2 corner; probably known).** TI reduces to isomorphism of class-2 exponent-4 2-groups. (The groups built below satisfy Φ(G) = Z(G); the inclusion Φ(G) ≤ Z(G) is automatic for class 2 and exponent 4.) Related work: Ivanyos–Grochow–Qiao–Sun, arXiv 2610.00874.

**Proof.**
- **Start.** Take an alternating map b: V × V → W over F₂ from the reduction of TI to alternating isometry [mem: valid over every field]. Make b radical-free by the padding lemma of §2.1, and make its image span W.
- **The quadratic map.** Choose a quadratic map q_b with polarization b, and put Q_b(x) = (q_b(x), x) ∈ W ⊕ V. The second coordinate is F₂-linear, hence quadratic with zero polarization, so Q_b has polarization (b, 0).
- **Q_b ≅ Q_{b'} implies b ≅ b'.** Suppose Q_{b'}(gx) = H Q_b(x). Polarizing gives H(b(x,y), 0) = (b'(gx,gy), 0). Since the values b(x,y) span W, H preserves W ⊕ 0, and its restriction h₀ is a pseudo-isometry from b to b'.
- **b ≅ b' implies Q_b ≅ Q_{b'}.** Let (g, h₀) be a pseudo-isometry. Then q_{b'}(g·) and h₀q_b have the same polarization. Their difference is additive, hence F₂-linear; call it ℓ. Then H(w, v) = (h₀w + ℓ(v), gv) works.
- **The group.** Let G_Q be the central extension of V by U = W ⊕ V with squaring map Q (classified by H²(V; F₂) = quadratic forms).
  - It has class 2 and exponent 4.
  - Φ(G) = U, because squares and commutators span W ⊕ V.
  - Z(G) = U, because b is radical-free.
  - So U is characteristic, and G_Q ≅ G_{Q'} iff Q ≅ Q'. ∎

**Theorem 6.** Assuming TI ∉ P, the TI-hard cut of the atlas is exactly ↑(class 2, exponent p^{e_min}), with e_min = 1 for odd p and e_min = 2 for p = 2. The shift at p = 2 is forced, since exponent 2 implies commutativity.
- The cut "≤ TI" is also finitely many corners by Dickson's lemma, but its corners are unknown.
- For odd p, the open cells are exactly the non-abelian cells of exponent ≥ p² and the cells of class ≥ p. For p = 2, they are class ≥ 3 or exponent ≥ 8, plus (class 2, exponent 4) if the ≤ TI sketch fails.
- For odd p, these are the two places where the Baer and Lazard Lie-ring correspondences stop. **Law (plausible, odd p):** the "≤ TI" boundary of group isomorphism is the edge of the Lie-ring correspondences.

---

## 7. Cross-family corner law: the bilinear layer (assembly; the law is plausible)

| family | length ℓ | below ℓ₀ | at ℓ₀ | ℓ₀ |
|---|---|---|---|---|
| groups (succinct) | class | P | universal band in rank G′ | 2 |
| Lie algebras | class | P | universal band in dim [g,g] | 2 |
| associative / commutative local algebras | Loewy length | P | universal band in dim J² | 3 |
| polynomial maps | degree | P (linear) | band in the number of forms (one form: P) | 2 |
| single forms | degree | P (d ≤ 2) | cubic forms TI-complete [mem: Agrawal–Saxena; Grochow–Qiao]; μ = n is built in | 3 |
| tensors | arity | P (matrices) | universal band in the smallest leg | 3 |

**Law.** The TI-hard phase begins at the first length where a bilinear map between two independent layers appears. At that length the phase is governed by one integer, the dimension μ of the target layer, measured against log N / log q, always in the band shape of Theorem 2.

This is the tensor-world form of the "linear vs quadratic" order parameter:
- linear gives P;
- quadratic with a small target gives P;
- quadratic with a polynomial target gives TI-complete;
- in between lies a band of intermediate degrees.

---

## 8. Triple points and boundary shapes (proved under H_sub, 80%)

**The atlas plane.** Use coordinates (ℓ, λ) with λ = log log μ / log log N, so that μ = 2^{(log N)^λ}.
- Below ℓ₀ the plane is P.
- At ℓ₀:
  - P lies inside the fibre λ = 0;
  - every rational λ ∈ (0,1) is its own intermediate phase (Theorem 2(iv));
  - polynomial μ is TI-complete.
- In the coarser coordinate t = log μ / log N, all of this sits at the single point (ℓ₀, t = 0).

**Theorem 8.** Assuming H_sub, the point (ℓ₀, 0) of the coarse diagram is where P, TI-complete and a dense chain of intermediate phases meet. Refining the coordinate unfolds it into a band with no internal boundaries.

**Readings.**
- **Triple points.** An empirical law for worst-case diagrams says an open problem sits where three phases would meet. Here that open cell is, conditionally, a *compressed dense chain of phases*. It remains open unconditionally only because its intermediacy is equivalent to a lower bound for TI.
- **Dense degrees.** Complexity degrees are usually discrete labels, with no critical points along restriction axes. Along a natural tensor knob, however, the degree itself behaves like a densely ordered parameter (a dense countable chain, not a continuum).
- **Boundary shape.** The P boundary is the capacity curve log|GL_μ(F_q)| ≈ μ² log q = Θ(log N). It is a hyperbola-type frontier in which the capacity is the log-order of the block group.

**Field-size exchange rate.**
- Unconditionally, the P slab is μ² log q = O(log N).
- Assuming TI(k) needs q^{Ω(k)} uniformly in q, Thin_μ ∉ P once μ log q = ω(log N).
- The top phase is flat in q within a characteristic, because TI over any two finite fields of the same characteristic is polynomial-time equivalent [published separately]. So the field axis is a dial with one sheet per characteristic; inside a sheet, only the P boundary moves.

---

## Dependencies

- **Literature:** module isomorphism, tuple isometry, FGS, Grochow–Qiao (TI-completeness, quadratic blow-up, Lazard reduction), and Remak–Krull–Schmidt.
- **Assumed known algorithms and hardness:** the parabolic and coclass rows of §2.1.
- **Hypotheses:** TI-ETH_δ / H_sub / H_ae (Theorems 2(iii)–(v), 3, 8); the Qiao–Zhang preprint (only in §5's consequences).

## No-gos

- **Unconditional intermediacy in the band is impossible here.** Any unconditional separation inside it separates P from TI.
- **Thin_μ and padded TI(μ) have very different orbit counts** (heuristic only; not a separation of degrees).
- **Format beyond the smallest leg is irrelevant** in the coarse picture (compression).
- **Width hierarchies at polynomial widths are not degree hierarchies** (Corollary to §2.1).
- **Finite-corner certificates do not exist on profile axes** (§4).
- **No q^{O(μ)} algorithm for Thin_μ follows from the known q^{O(ℓ+m+n)} TI algorithm.** That algorithm is exponential in every leg.

## Open questions

1. **Thin-TI exponent.** Is Thin_μ solvable in time q^{O(μ)}·poly(N)? A yes would place the P threshold at exactly μ = Θ(log N / log q) under TI-ETH_1, and would remove the square in the profile order.
2. **The borderline profile.** Is Thin_{C·log N} in P?
3. **Smooth profiles.** Are the degrees of eventually monotone (Hardy-field) profiles linearly ordered, i.e. are there no natural antichains?
4. **Infinite fields.** Over ℚ and ℂ there is no brute-force slab. What is the complexity of Thin_2 (pencils up to GL₂) and of Thin_3 over ℚ?
5. **Beyond Baer and Lazard.** Does class-2 exponent-p² group isomorphism (succinct) reduce to TI over F_p?

## Audit notes

An independent check of this file made the following corrections:
- The band contains a dense countable chain of degrees (indexed by rational t), not a continuum. Only countably many polynomial-time computable profiles exist.
- Theorem 2(v) needed the extra condition s' > r/δ.
- The isometry algorithm used for the group, Lie-algebra, quadratic-map and J³ = 0 rows is randomized. Those rows therefore give a BPP slab, and their band statements need hardness against randomized algorithms.
- Theorem 1(b) is credited to Grochow–Qiao §3.1. The orbit-counting remark is now marked as a heuristic only.
- The parabolic and coclass rows are conditional on algorithms that have not been independently audited.
- §6: the open cells are restated per prime. Monotonicity is now a promise restriction. Theorem 6 assumes TI ∉ P.
- Small-scale computer checks over F₂ agreed with the compression and padding steps of Theorem 1.
