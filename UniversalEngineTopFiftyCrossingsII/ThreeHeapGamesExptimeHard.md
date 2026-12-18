# Three-heap invariant games are EXPTIME-hard

## Headline

The named target, closing the heap threshold {2, 3, 4} for Larsson–Wästlund's third question, is **not** closed here. What is proved instead: deciding the outcome of a position of a three-heap invariant game is **EXPTIME-hard** (Theorem 1, by a reduction from countdown games). Also, every invariant game in any dimension that has a strictly positive conserved weight has a computable outcome function (Theorem 2). In two heaps this isolates the only class that can still be undecidable: games with a move (p₁, −p₂) and a move (−q₁, q₂) satisfying p₁q₂ > p₂q₁. Honest placement: around #45–50 of the top 50, not top 20. It is a genuine new lower bound strictly below the undecidable four-heap game, but it is a hardness bound, not the sharp threshold.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Induced-subgame lemma: if every option of a position set H that lies outside H is an N-position, outcomes on H are those of the subgame induced on H | PROVED |
| 1 | Given M ⊂ Z³ and a ∈ N³ (binary), deciding whether a is an N-position is EXPTIME-hard. It remains so when restricted to instances with no drawn positions among the honest ones | PROVED (input: EXPTIME-completeness of countdown games, Jurdziński–Laroussinie–Sproston) |
| 2 | If some w ∈ Z^d_{>0} has ⟨w, m⟩ ≤ 0 for all m ∈ M, the outcome function is computable. Otherwise some nonnegative integer combination of moves is ≥ 0 and nonzero. Which case holds is decidable by linear programming | PROVED |
| 2.1 | Games with at most one "adding" heap (at most one coordinate is ever positive in a move) have a computable outcome, in any dimension | PROVED |
| 2.2 | For d = 2, the outcome is computable unless M contains p = (p₁, −p₂) and q = (−q₁, q₂) with all p_i, q_i > 0 and p₁q₂ > p₂q₁ | PROVED |
| 3 | Is the outcome function of every 3-heap (respectively 2-heap) invariant game computable? | OPEN |

Throughout, the definitions of invariant games, the stage sets P_n and N_n, and the outcome classes P, N, D are those of the repository note FourHeapInvariantGameWithUndecidableOutcome (§1.1). In particular, a move m ∈ M is legal at a ∈ N^d if a + m ∈ N^d, play is normal, and D is the set of draws. The game graph is finitely branching, so P and N are the least-fixed-point classes reached at stage ω.

---

## 0. The induced-subgame lemma

For a set H ⊆ N^d, let G[H] be the game whose positions are H and where b is an option of a ∈ H iff b ∈ H and b is an option of a in G. Write P_G, N_G, P_{G[H]}, N_{G[H]} for the outcome classes.

**Lemma 0.** Suppose every option, in G, of every a ∈ H that lies outside H belongs to N_G. Then P_G ∩ H = P_{G[H]} and N_G ∩ H = N_{G[H]}. Consequently D_G ∩ H = D_{G[H]}.

*Proof.* (⊇) Induct on the stage in G[H]. If a ∈ P_{G[H]} at stage n, every H-option of a is in N_{G[H]} at a stage < n, hence in N_G by induction. Every non-H option is in N_G by hypothesis. There are finitely many options, so a ∈ P_G. If a ∈ N_{G[H]}, some H-option is in P_{G[H]} at a lower stage, hence in P_G, so a ∈ N_G.
(⊆) Induct on the stage in G. If a ∈ H ∩ P_G, all options of a are in N_G at lower stages. Those in H are in N_{G[H]} by induction, so a ∈ P_{G[H]}. If a ∈ H ∩ N_G, some option b is in P_G at a lower stage. Since P_G ∩ N_G = ∅, b is not one of the non-H options, which lie in N_G. So b ∈ H, by induction b ∈ P_{G[H]}, and a ∈ N_{G[H]}. ∎

The forced-run lemma (Lemma 1.1 of the repository note) is the special case where G[H] is a path.

---

## 1. Three heaps: EXPTIME-hardness

### 1.1 Countdown games

A **countdown game** (Jurdziński, Laroussinie, Sproston, "Model checking probabilistic timed automata with one or two clocks", LMCS 4(3:12), 2008) is a finite set 𝒮 of states with a transition relation 𝒯 ⊆ 𝒮 × N_{>0} × 𝒮, where durations are written in binary. A configuration is (s, c) ∈ 𝒮 × N. In configuration (s, c) with c > 0:
- Player 1 chooses a duration d with 0 < d ≤ c such that some (s, d, s′) ∈ 𝒯 exists;
- Player 2 then chooses such a transition (s, d, s′), and the play moves to (s′, c − d).

Player 1 wins if a configuration with counter 0 is reached. Player 2 wins if Player 1 has no available duration in some (s, c) with c > 0. Every play is finite, because c drops by at least 1 per round.

**Fact (op. cit.).** Deciding whether Player 1 wins from (s₀, c₀), with 𝒯 and c₀ given in binary, is EXPTIME-complete.

### 1.2 The three-heap game G_𝒞

Fix a countdown game 𝒞 = (𝒮, 𝒯).

**Symbols.** Σ consists of:
- the states s ∈ 𝒮;
- one *intermediate* symbol ι_{s,d} for each pair (s, d) such that some transition (s, d, ·) exists;
- one *zero-claim* symbol z_s for each s ∈ 𝒮.

Enumerate Σ = {σ₁, …, σ_N}. Put v_{σ_j} = 4^j, V = {v_σ}, and k = 4^{N+1}.

**Heaps.** There are three: (S, S′, C). The honest position for symbol σ and counter c is h(σ, c) = (v_σ, k − v_σ, c). The *dead* positions are (0, 0, c).

**Transitions.** Each is a pair of distinct symbols with a counter effect:
- (A) s → ι_{s,d} with counter effect −d (Player 1 picks d);
- (B) ι_{s,d} → s′ with effect 0, for each (s, d, s′) ∈ 𝒯 (Player 2 picks s′);
- (Z) s → z_s with effect 0 (a claim that the counter is 0).

**Move set M_𝒞 ⊂ Z³.**
- (T) For each transition σ → τ with effect δ: (v_τ − v_σ, v_σ − v_τ, δ).
- (Ch) For each s: (−v_{z_s}, −(k − v_{z_s}), −1).
- (X) For each u in the cheat set J = {v_ρ + v_τ − v_σ : σ → τ a transition, ρ ∈ Σ \ {σ}} ∩ [0, k]: (−u, −(k − u), 0).

|M_𝒞| = O(|Σ|·|𝒯|), and every entry has O(|Σ| + log max d) bits. So M_𝒞 and the start position h(s₀, c₀) are computable from 𝒞 in polynomial time. Using only the cheat values J, rather than all non-codes in [0, k], keeps the move set polynomial. The repository construction lists all of [0, k] \ V, which is exponentially many moves.

### 1.3 Lemmas

**Lemma 1.1 (invariants).** T-moves preserve S + S′. From a position with S + S′ = k (a *live* position), a Ch- or X-move is legal only if it leads to a dead position. At a live position with S = x, the X-move with parameter u is legal iff x = u, and the Ch-move for s is legal iff x = v_{z_s} and C ≥ 1. Dead positions are terminal.

*Proof.* This is Lemma 1.2 of the repository note, verbatim. Every T-move has a negative entry in S or S′, since v_τ ≠ v_σ. Every Ch- or X-move has a negative entry in S or S′, since u and k − u are not both 0. ∎

**Lemma 1.2 (base-4 Sidon property).** Let σ → τ be a transition and ρ ≠ σ. Then j = v_ρ + v_τ − v_σ ∉ V ∪ {0}.

*Proof.* Suppose v_ρ + v_τ = v_σ + v_π. Both sides are sums of two powers of 4, and the base-4 digits (each at most 2) determine the multiset of exponents, so {ρ, τ} = {σ, π}. Since ρ ≠ σ, this forces τ = σ, which is impossible. Next, v_ρ + v_τ = v_σ is impossible, because the left side has base-4 digit sum 2 and the right side has digit sum 1. ∎

**Lemma 1.3 (junk is N).** Let a be the result of a legal T-move for σ → τ applied at h(ρ, c) with ρ ≠ σ. Then a ∈ N_G.

*Proof.* The move preserves S + S′ = k, so a = (j, k − j, c′) with j = v_ρ + v_τ − v_σ ∈ [0, k], hence j ∈ J. The X-move with parameter j is legal at a and leads to the dead, terminal position (0, 0, c′), which is in P_0. ∎

**Lemma 1.4 (options of honest positions).** Let H = {h(σ, c)} ∪ {dead positions}. For a = h(σ, c), the options of a are:
1. the T-moves of transitions out of σ that are legal for the counter. They lead to h(τ, c + δ) ∈ H;
2. T-moves of transitions out of symbols other than σ. These are in N_G by Lemma 1.3;
3. if σ = z_s and c ≥ 1, the Ch-move to the dead position (0, 0, c − 1) ∈ H;
4. nothing else. X-moves are illegal because v_σ ∉ J (Lemma 1.2 and Lemma 1.1), and Ch-moves for symbols other than σ are illegal (Lemma 1.1).

Dead positions have no options. Hence every option of an element of H that lies outside H is in N_G. ∎

### 1.4 The theorem

**Theorem 1.** Player 1 wins the countdown game 𝒞 from (s₀, c₀) iff h(s₀, c₀) ∈ N in G_𝒞. If Player 1 loses, then h(s₀, c₀) ∈ P. Hence deciding, for a three-heap invariant game given by M ⊂ Z³ and a position a ∈ N³ in binary, whether a ∈ N (equivalently, whether a ∈ P) is EXPTIME-hard.

*Proof.* By Lemmas 0 and 1.4 it suffices to compute outcomes in G[H]. Its arcs are as follows:
- h(s, c) → h(ι_{s,d}, c − d) for each available d ≤ c;
- h(s, c) → h(z_s, c);
- h(ι_{s,d}, c′) → h(s′, c′) for each (s, d, s′) ∈ 𝒯;
- h(z_s, c) → (0, 0, c − 1) when c ≥ 1.

Dead positions and h(z_s, 0) have no arcs. Every path in G[H] has length at most 2c + 2 from a position with counter c, so G[H] has no draws, and its outcomes are given by finite backward induction.

Put W(s, c) = "Player 1 wins 𝒞 from (s, c)". We show by induction on c that h(s, c) ∈ N_{G[H]} iff W(s, c).
- The position h(z_s, c) is in P iff c = 0: for c = 0 it is terminal, and for c ≥ 1 its only option is a dead position, which is in P.
- So the claim option h(s, c) → h(z_s, c) is winning iff c = 0. When c = 0, no duration d ≥ 1 is available, so h(s, 0) ∈ N, matching W(s, 0).
- For c ≥ 1, the position h(ι_{s,d}, c − d) is in P iff all its options h(s′, c − d) are in N. By induction (c − d < c) this holds iff W(s′, c − d) for every (s, d, s′) ∈ 𝒯, that is, iff choosing d wins for Player 1. So h(s, c) ∈ N iff some available d is winning, iff W(s, c).
- If no d is available and c ≥ 1, the only option is the losing claim, so h(s, c) ∈ P, matching Player 2's win.

The construction is polynomial (§1.2), so the Fact transfers EXPTIME-hardness. ∎

**Remarks.**
1. *Binary encoding is essential.* With durations and c₀ in unary, countdown games are solvable in polynomial time. With unary move entries, our codes 4^j would not be available either.
2. *Where this sits.* For d = 1 the outcome is decidable (repository note, Prop. 1′). For d = 3 it is now EXPTIME-hard. For d = 4 there is a fixed game with undecidable outcome (repository note, Theorem 1). With one counter and binary updates, the same gadgets (honest increments +w on C, decrements −w legal iff C ≥ w, zero tests via a claim plus Ch, and alternation by parity of the move count) embed reachability games on *succinct one-counter automata*. If those are EXPSPACE-hard in the exact form needed (a result attributed to Hunter, "Reachability in succinct one-counter games", RP 2015, which was not checked here), the bound improves to EXPSPACE-hardness. This upgrade is CONDITIONAL on that statement and is not claimed.
3. *What would be needed for undecidability with three heaps.* The cheat-and-punish method needs dead positions from which no transition move is legal, or else a well-founded "repair" back to dead positions. Two complementary bounded heaps (S, S′) give the first. With only one heap left for counters, the live part is a one-counter game with finite control, which is decidable (Serre, FoSSaCS 2006). Every attempt here to store the second counter inside S or S′ failed for the same reason. Dead positions then admit transition moves. Any reply restoring S = 0 is, as a vector, a reverse transition up to a side shift. Applied at an honest position, that reply produces a "shadow" honest position, and every shadow-killing move also kills the corresponding honest position, because the dead positions' residues form a group containing the shift. This is a heuristic obstruction for that family of constructions, not a theorem.

---

## 2. A decidability criterion in every dimension

**Theorem 2.** Let M ⊂ Z^d \ {0} be finite.
(a) Suppose some w ∈ Z^d with all w_i ≥ 1 satisfies ⟨w, m⟩ ≤ 0 for every m ∈ M. Then the outcome function is computable. The outcome of a depends only on the finite set L_a = {b ∈ N^d : ⟨w, b⟩ ≤ ⟨w, a⟩}, and retrograde analysis on L_a computes it.
(b) Otherwise there is λ ∈ N^M \ {0} with Σ_m λ_m m ≥ 0 coordinatewise and Σ_m λ_m m ≠ 0.
(c) Which of (a), (b) holds is decidable, by linear programming over Q.

*Proof.* (a) L_a is finite because all w_i ≥ 1. It is closed under options, since ⟨w, b + m⟩ ≤ ⟨w, b⟩. The outcome classes of a game depend only on the subgraph of positions reachable from a, because stages are defined by options alone. So the outcome of a equals its outcome in the finite game on L_a. That game is computed by iterating the stage operator until it stabilises, which takes at most |L_a| rounds; the positions left unlabelled are draws.
(b) Let A be the matrix whose rows are the moves. The system Aw ≤ 0, w ≥ 1 (coordinatewise) has a rational solution iff (a) holds, after scaling by a common denominator. By Farkas' lemma for {x : Bx ≤ b} with B = [A; −I] and b = (0, −1), infeasibility gives y = (λ, μ) ≥ 0 with λᵀA = μᵀ and −Σμ < 0. So Aᵀλ = μ ≥ 0 and μ ≠ 0. Since λ is rational, scale it to an integer vector.
(c) Feasibility of a rational linear system is decidable. ∎

**Corollary 2.1 (one adding heap).** Suppose there is an index i such that every m ∈ M has m_j ≤ 0 for all j ≠ i. Then the outcome function is computable.

*Proof.* If some m ≥ 0, every position is a draw (repository note, Prop. 1′(a)). Otherwise every move with m_i > 0 has some m_j ≤ −1 with j ≠ i. Set w_i = 1 and w_j = 1 + max_m m_i for j ≠ i. A move with m_i > 0 has ⟨w, m⟩ ≤ m_i − (1 + max m_i) < 0. A move with m_i ≤ 0 has all coordinates ≤ 0, so ⟨w, m⟩ ≤ 0. Theorem 2(a) applies. ∎

**Corollary 2.2 (two heaps).** Let d = 2, and suppose no move is ≥ 0. Then the outcome function is computable unless M contains p = (p₁, −p₂) and q = (−q₁, q₂) with p₁, p₂, q₁, q₂ > 0 and p₁q₂ > p₂q₁. In that exceptional case, q₂·p + p₂·q = (p₁q₂ − p₂q₁, 0) is a nonzero nonnegative combination.

*Proof.* Let 𝒫 be the moves with m₁ > 0 > m₂ and 𝒬 the moves with m₁ < 0 < m₂. All other moves are ≤ 0, since no move is ≥ 0. For t > 0 put w_t = (t, 1). Then ⟨w_t, p⟩ = tp₁ − p₂ ≤ 0 iff t ≤ p₂/p₁, and ⟨w_t, q⟩ = −tq₁ + q₂ ≤ 0 iff t ≥ q₂/q₁. A suitable t exists iff max_𝒬 q₂/q₁ ≤ min_𝒫 p₂/p₁, that is, iff p₁q₂ ≤ p₂q₁ for all pairs (vacuously if 𝒫 or 𝒬 is empty). Scale w_t to an integer vector and apply Theorem 2(a). ∎

So a two-heap game with undecidable outcome, if one exists, must contain a "pumping pair" that gains matches in heap 1 when played in the proportion q₂ : p₂. The four-heap undecidable game has such pumping cycles, as it must by Theorem 2.

**Remark.** Theorem 2(a) is elementary. The content of §2 is the alternative (b) and the exact two-heap criterion, which say precisely which games the threshold question is about. The enumeration below shows that games in the residual class need not be wild: for instance M = {(2,−1), (−1,1), (−1,−1)} has a pumping pair and a striped P-set.

---

## What is new relative to the sources

- Lemma 0: standard in spirit; stated here as the general form of the repository's forced-run lemma, which is what makes alternating simulations work.
- Theorem 1: the first complexity lower bound for d = 3. The repository note gives undecidability only for d = 4, and the d = 3 case was listed as open with no lower bound. The new inputs are the alternation-by-parity simulation of countdown games and the polynomial-size punishment set J, which replaces the exponential family [0, k] \ V.
- Theorem 2 and Corollaries 2.1–2.2: new as stated for invariant games with additions; elementary (Farkas). Corollary 2.2 pins down the only two-heap class where Larsson–Wästlund's third question can still fail.

## Enumeration-only data

- countdown3.cpp (beside this report; g++ -O2 -std=c++17, under 1 s). It builds G_𝒞 for random countdown games with 2–3 states, 1–3 transitions per state, durations 1–3 and c₀ ≤ 10. It computes outcomes by sound retrograde analysis on honest positions plus two layers of options, with anything outside treated as unknown, and compares with the countdown winner computed directly. Over 600 random instances (seeds 7 and 99), all 600 start positions were certified, all agreed with Theorem 1, and both winners occurred (449 Player 1 wins, 151 Player 2 wins).
- box2.cpp (sound P/N certification on [0, 400]², unknown outside the box):
  - M = {(2,−1), (−1,1), (−1,−1)} has a pumping pair, so Corollary 2.2 does not apply. The certified P-positions are exactly the rows with y even, in the visible window.
  - M = {(2,−1), (−1,2), (−2,−3)} has a pumping pair. It gives a checkerboard (P iff x + y is even) wherever certified, with 1205 of 160,801 positions uncertified, all near the box boundary.
  Neither shows a draw region far from the axes.

## Open questions

1. (Larsson–Wästlund's third question, d = 3.) Is there a finite M ⊂ Z³ with uncomputable outcome function? Theorem 1 shows that the uniform problem is EXPTIME-hard.
2. (d = 2.) Is the outcome function computable for every M ⊂ Z² containing a pumping pair as in Corollary 2.2? A positive answer would give the sharp statement "d = 2 decidable" and leave only d = 3.
3. Is the uniform outcome problem for d = 3 (binary input) EXPSPACE-hard (see Remark 2 in §1)? Is it decidable at all?
4. Is the uniform outcome problem for d = 2 (binary input) NP-hard? Nothing beyond polynomial-time decidability of the conserved-weight class is known here.

## Credits

- Larsson and Wästlund ("From heaps of matches to the limits of computability", arXiv 1202.0664) for invariant games and the three questions.
- Jurdziński, Laroussinie and Sproston for countdown games and their EXPTIME-completeness.
- Serre for one-counter games.
- Hunter for succinct one-counter games (cited only conditionally).
- The repository note FourHeapInvariantGameWithUndecidableOutcome for the cheat-and-punish construction (Lemmas 1.1–1.5 and Prop. 1′), reused here with base-4 codes and a polynomial punishment set.
