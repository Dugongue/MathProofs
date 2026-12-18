# A four-heap invariant game whose outcome is undecidable

## Headline

**Theorem 1.** There is one fixed four-heap invariant game, given by a finite set of integer move vectors in Z^4, for which no algorithm computes the outcome. On the starting positions a(n) = (v, k-v, n, 0), the outcome is P exactly when a fixed universal two-counter machine halts on n, and a draw otherwise. So the set of drawn positions is Π⁰₁-complete and the set of P-positions is Σ⁰₁-complete. For one heap the outcome is trivially decidable.

This answers in the negative the third question that Larsson and Wästlund ask at the end of "From heaps of matches to the limits of computability" (arXiv 1202.0664, Electron. J. Combin. 20 (2013)): when moves may add matches, is the outcome (P, N or draw) of a specific position decidable? It also places the heap threshold for that question between 2 and 4.

Honest ranking: about #25–#35, not top 20. It closes a named, explicitly posed question cleanly, and the four-heap bound is sharper than anything in the literature for this class. The method, though, is a careful adaptation of the standard counter-machine and cheat-punishment technique from games on vector addition systems with states. The new ingredient is removing the control states with a Sidon code read off by an exact two-heap test. The secondary Theorem 2 (#40–#50) is an amenable companion of our free-group forward-rule theorem: for every amenable group and acyclic move set, the directed Cayley game graph has no measurable Sprague–Grundy function. It is easy, but it gives a two-sided picture.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | A fixed 4-heap invariant game (finite M ⊂ Z^4) whose drawn positions form a Π⁰₁-complete set and whose P-positions form a Σ⁰₁-complete set. It answers Larsson–Wästlund's third question negatively | PROVED |
| 1′ | For d = 1 every invariant game has a decidable outcome function. If some move is coordinatewise ≥ 0 (any d), every position is a draw | PROVED |
| 2 | Let Γ be a countable amenable group and S ⊂ Γ finite with e ∉ S⁺. Every measurable solution of Z_g = F((Z_{sg})_{s∈S}) on a Bernoulli shift is a.s. constant. So no measurable Sprague–Grundy function or kernel exists on the game "move g → sg". With the repository's free-group theorem this covers free groups too. For symmetric S, Borel Grundy functions exist | PROVED |
| 3 | Larsson–Wästlund question for d = 2, 3 heaps; the general-group version of Theorem 2; measurable kernels on the draw set of percolation games | OPEN |

---

## 1. Invariant games with additions: the outcome of a position is undecidable with four heaps

### 1.1 Definitions

An **invariant game** (Duchêne–Rigo; Larsson–Wästlund) is given by d ≥ 1 and a finite set M ⊂ Z^d \ {0}. Positions are a ∈ N^d. A move goes from a to a+m with m ∈ M, and it is legal when a+m ∈ N^d. Two players alternate, and under normal play a player with no legal move loses. Moves may increase heaps, so play may be infinite.

**Outcomes.** These are defined by stages for n ≥ 0:
- a ∈ P_n if every option of a lies in ∪_{m<n} N_m (so P_0 = terminal positions);
- a ∈ N_n if some option of a lies in ∪_{m<n} P_m.

Put P = ∪P_n, N = ∪N_n, D = N^d \ (P ∪ N) (draws). The game is finitely branching (at most |M| options), so the least fixed point of the usual retrograde operator is reached at stage ω, and these are the standard outcome classes. From a position in P the second player can force a win, from N the first player can, and from D each player can avoid losing (Smith 1966; Fraenkel; see Siegel, *Combinatorial Game Theory*, AMS 2013, Ch. IV on loopy impartial games). P ∩ N = ∅ by induction on stages. Each P_n and N_n is a decidable set, by induction on n, since options are finitely many and computable. Hence:

**(1.0)** P and N are Σ⁰₁ and D is Π⁰₁, for every invariant game.

**Lemma 1.1 (forced runs).** Let x_0, x_1, … be positions with each x_{t+1} an option of x_t, and suppose every other option of x_t lies in N.
(a) If the run is finite, ending at x_T ∈ P, then x_t ∈ P when T−t is even and x_t ∈ N when T−t is odd.
(b) If the run is infinite, every x_t lies in D.

*Proof.* (a) Backward induction. Since x_{t+1} ∈ P, x_t has an option in P, so x_t ∈ N. If x_{t+1} ∈ N, all options of x_t are in N, and there are finitely many, so x_t ∈ P_n for n larger than their stages.
(b) Suppose some x_t ∈ P ∪ N, and take the pair (t, stage) with the least stage n. If x_t ∈ P_n, then x_{t+1} ∈ N_m with m < n. So x_{t+1} has an option in some P_{m'} with m' < m. Its options are x_{t+2} and positions in N, and P ∩ N = ∅, so x_{t+2} ∈ P_{m'} with m' < n. This contradicts minimality. If x_t ∈ N_n, then x_t has an option in P_{<n}. Its other options are in N, so x_{t+1} ∈ P_{<n}, again contradicting minimality. ∎

### 1.2 Two-counter machines

A deterministic two-counter (Minsky) machine has a finite state set Q, a start state q_0 and a halting state h. Each q ≠ h carries one of two instructions:
- INC(c, q′): add 1 to counter c ∈ {1,2} and go to q′;
- JZDEC(c, q⁺, q⁰): if counter c is positive, subtract 1 and go to q⁺; otherwise go to q⁰.

**Fact (Minsky, *Computation: Finite and Infinite Machines*, 1967, Thm 14.1-1, applied to a universal Turing machine).** There is a machine U such that H_U = {n : U halts from (q_0, n, 0)} is Σ⁰₁-complete. Minsky simulates any Turing machine T on input x by a two-counter machine started at (2^{⌜x⌝}, 0). With T universal, the halting set K reduces to H_U via x ↦ 2^{⌜x⌝}, and H_U is r.e.

### 1.3 The game G_U

**Codes.** Let Σ be the set consisting of Q, an extra symbol i_q for each INC state q, and two extra symbols p_q, z_q for each JZDEC state q. Enumerate Σ = {σ_1, …, σ_N}, put v_{σ_j} = 2^j, and set V = {v_σ} and k = 2^{N+1}.

**Heaps.** There are four: (S, S′, C_1, C_2). An honest position is (v_σ, k−v_σ, c_1, c_2), meaning the machine is "at symbol σ with counters c_1, c_2".

**Transitions.** Each machine step becomes two game moves, with e_c the unit vector of heap C_c:
- INC(c, q′) at q: q → i_q with counter effect +e_c, then i_q → q′ with no counter effect.
- JZDEC(c, q⁺, q⁰) at q: q → p_q with −e_c, then p_q → q⁺ (the positive branch); and q → z_q, then z_q → q⁰, with no counter effect (the zero branch).

Every transition joins a state to an extra symbol, so σ ≠ τ always.

**Move set M.**
- (T) For each transition σ → τ with counter effect δ: m = (v_τ − v_σ, v_σ − v_τ) ⊕ δ.
- (C) A *challenge* for each JZDEC state q on counter c: m = (−v_{z_q}, −(k − v_{z_q})) ⊕ (−e_c).
- (X) A *punishment* for each u ∈ {0, 1, …, k} \ V: m = (−u, −(k−u), 0, 0).

All vectors are nonzero, and M is finite and computable from U.

**Lemma 1.2 (invariants).**
(i) T-moves preserve S+S′. C- and X-moves are legal from a position with S+S′ = k only if they lead to S = S′ = 0. Call positions with S+S′ = k *live* and positions (0,0,c_1,c_2) *dead*.
(ii) Dead positions are terminal.
(iii) At a live position with S = s, the C- or X-move with parameter u is legal iff s = u, and for C also C_c ≥ 1.

*Proof.* (i) is immediate. (ii) A T-move changes S and S′ by ±(v_τ − v_σ) ≠ 0, so one of them would become negative from 0. A C- or X-move subtracts u and k−u, and one of these is ≥ 1 because k ≥ 1. (iii) The move is legal iff s ≥ u and k − s ≥ k − u, that is iff s = u. ∎

**Lemma 1.3 (Sidon property).** Let σ → τ be a transition and let x be live with S = v_ρ, ρ ≠ σ. If its T-move is legal at x, the resulting S-value v_ρ + v_τ − v_σ is not in V.

*Proof.* Suppose v_ρ + v_τ = v_σ + v_π. The values are powers of two, and the binary expansion of a sum of two powers of two determines the unordered pair, so {ρ, τ} = {σ, π}. Since ρ ≠ σ, we get τ = σ, which contradicts σ ≠ τ. ∎

**Lemma 1.4.** Every live position whose S-value is not in V is in N, via its X-move to a terminal dead position (Lemmas 1.2(ii),(iii)). Every live position at z_q with C_c ≥ 1 is in N, via its C-move.

**Lemma 1.5 (honest options).** Let x be honest at symbol σ. Its legal options are:
(a) the T-moves of transitions out of σ that are legal for the counters;
(b) T-moves of transitions out of other symbols, which all lead to N by Lemmas 1.3 and 1.4;
(c) the C-move, only if σ = z_q and C_c ≥ 1;
(d) no X-move (Lemma 1.2(iii), since v_σ ∈ V).

Going through the cases:
- σ = i_q or p_q: (a) is exactly one honest move.
- σ = z_q with C_c = 0: (a) is exactly the move to q⁰, and (c) is absent.
- σ = q, a JZDEC state, with C_c = 0: q → p_q is illegal, so the honest move q → z_q is the only one in (a).
- σ = q, a JZDEC state, with C_c ≥ 1: (a) consists of the honest q → p_q and the dishonest q → z_q. The latter leads to z_q with C_c ≥ 1, which is in N by Lemma 1.4.
- σ = h: (a) is empty, so every option is in N and x ∈ P (or x is terminal, so x ∈ P_0).

So along the honest run x_0 = a(n), x_1, …, which simulates U from (q_0, n, 0) at two moves per machine step, each x_t has the options {x_{t+1}} ∪ (positions in N). ∎

**Theorem 1.** Let a(n) = (v_{q_0}, k − v_{q_0}, n, 0) in the fixed four-heap game G_U. Then a(n) ∈ P iff n ∈ H_U, and a(n) ∈ D iff n ∉ H_U. Consequently:
- the drawn positions of G_U form a Π⁰₁-complete set;
- the P-positions form a Σ⁰₁-complete set;
- there is no algorithm computing the outcome of positions of G_U.

In particular, the answer to Larsson–Wästlund's question "If there are no restrictions on moves, so that the total number of matches may increase, is the outcome (P, N or draw) of a specific position decidable?" is **no**, already for a single fixed game with four heaps.

*Proof.* Suppose U halts after T_M steps. Then the honest run reaches the h-position x_{2T_M}, which is in P. Since 2T_M is even, Lemma 1.1(a) gives a(n) ∈ P. If U does not halt, the honest run is infinite and Lemma 1.1(b) gives a(n) ∈ D. Completeness follows from the Fact together with the upper bounds (1.0). ∎

**Proposition 1′ (the one-heap case and positive moves).**
(a) In any dimension, if some m ∈ M has all coordinates ≥ 0, then every position is a draw.
(b) For d = 1 the outcome function is decidable.

*Proof.* (a) That move is always legal, so there are no terminal positions. Then P_0 = ∅, and by induction every P_n and N_n is empty.
(b) If M contains a positive integer, (a) applies. Otherwise every move strictly decreases the heap, the game is terminating, and the outcome is computed by finite recursion. It is also ultimately periodic by the pigeonhole argument for finite subtraction sets (Golomb 1966). ∎

So the least number of heaps for which the outcome of a position can be undecidable lies in {2, 3, 4}.

**Remarks.**
- Why S′ is needed. With S alone, a punishment −u e_S is legal at every S ≥ u, including honest codes, and that breaks Lemma 1.5. The complementary heap turns "≥" into "=" (Lemma 1.2(iii)). Three heaps would need two counters with the state stored in a single heap, or a genuinely different simulation. With two heaps (S, S′) and one counter, the game is a one-counter game with finite control, and such games are decidable (Serre, "Parity games played on transition graphs of one-counter processes", FoSSaCS 2006). So the honest gap is d ∈ {2, 3}.
- Larsson–Wästlund's Theorem (undecidability of P-equivalence) is about terminating games and needs an unbounded number of heaps. Their first question, about how many heaps are needed, and their second, about whether additions are needed, concern that terminating setting and are not addressed here. For non-terminating games additions are necessary, by Prop. 1′ and the fact that games whose moves are all ≤ 0 terminate.

---

## 2. Measurable Sprague–Grundy functions on Cayley game graphs (amenable companion of the free-group theorem)

### 2.1 Set-up

Let Γ be a countable group and (Ω, μ) a standard probability space. Use the action (g·ω)(h) = ω(hg) on (Ω^Γ, μ^Γ), which is a left action. For a measurable Z: Ω^Γ → A with A finite, write Z_g(ω) = Z(g·ω). Let S ⊂ Γ be finite and F: A^S → A any map. A **forward rule** is the a.s. identity Z(ω) = F((Z(s·ω))_{s∈S}). Since Z(s·(g·ω)) = Z_{sg}(ω), intersecting countably many conull sets turns it into

  Z_g = F((Z_{sg})_{s∈S}) for all g ∈ Γ, almost surely. (2.1)

In game language, take the directed graph g → sg (s ∈ S) on each orbit, the impartial game "move the token along an arc". A *Sprague–Grundy function* is a Z with Z_g = mex{Z_{sg} : s ∈ S}. It automatically takes values in {0, …, |S|}, so A is finite. A *kernel* is the case F = NOR. Neither mex nor NOR has a constant fixed point: mex{a} ≠ a and NOR(a, …, a) ≠ a.

The repository note FrontierTheoremsThirdRound (FreeGroupForwardRules) proves: **for Γ = F_d and S the free basis, every measurable solution of (2.1) is a.s. constant.** We use that statement as given.

**Theorem 2.** Let Γ be countable amenable, S ⊂ Γ finite with e ∉ S⁺ (the semigroup generated by S), A finite, F arbitrary. Every measurable Z satisfying (2.1) on (Ω^Γ, μ^Γ) is a.s. constant, equal to some a with F(a, …, a) = a.

**Corollary 2.1.** For Γ amenable with e ∉ S⁺, or Γ = F_d with S a free basis, the Bernoulli game graph g → sg admits no measurable Sprague–Grundy function and no measurable kernel, even modulo null sets.

**Proposition 2.2 (contrast).** If S = S^{-1}, a Borel (hence measurable) Sprague–Grundy function exists on the Schreier graph of any free Borel action.

*Proof of 2.2.* The graph is a bounded-degree Borel graph. By Kechris–Solecki–Todorcevic (Adv. Math. 141 (1999), Prop. 4.2), every locally finite Borel graph has a Borel maximal independent set. Let K_0 be one for the whole graph, K_1 one for the graph induced on the complement of K_0, and so on up to K_{|S|}. A vertex in K_j has no neighbour in K_j, since K_j is independent. It has a neighbour in each K_i with i < j, by maximality of K_i in its stage. The stages exhaust all vertices after |S|+1 steps, because a vertex outside K_0 ∪ … ∪ K_{j−1} has neighbours in each of those j sets and degree at most |S|. Setting Z = j on K_j gives Z = mex of the neighbours. ∎

*Proof of Theorem 2.*
**Step 1 (determination by the boundary).** Since e ∉ S⁺, the digraph g → sg has no directed cycles, because s_k⋯s_1 g = g forces s_k⋯s_1 = e. For finite E ⊂ Γ, every directed path starting in E therefore leaves E within |E| steps, at a point of ∂E := SE \ E. Induction on the longest path inside E, using (2.1), shows that (Z_g)_{g∈E} is a deterministic function of (Z_g)_{g∈∂E}. Hence H((Z_g)_{g∈E}) ≤ |SE \ E| · log|A|.
**Step 2 (zero entropy).** The map π(ω) = (Z_g(ω))_g into A^Γ is equivariant: π(g·ω)(h) = π(ω)(hg). So ν = π_*μ^Γ is a factor of the Bernoulli action. The time-zero partition {x(e) = a} generates, and its join over g ∈ E is the partition by x|_E. Countable amenable groups have Følner sequences that are Følner on both sides. Along such a sequence (E_n), |SE_n \ E_n| = o(|E_n|), so by Ornstein–Weiss the Kolmogorov–Sinai entropy h(ν) = lim H(x|_{E_n})/|E_n| = 0.
**Step 3 (complete positive entropy).** Bernoulli actions of countable amenable groups have completely positive entropy: every factor with zero entropy is trivial. This is Rudolph–Weiss, Ann. of Math. 151 (2000), and holds for arbitrary standard base; see Kerr–Li, *Ergodic Theory: Independence and Dichotomies*, 2016, Ch. 12, and Kerr, "Bernoulli actions of sofic groups have completely positive entropy" (Israel J. Math. 2014). So ν is a point mass, Z is a.s. constant a, and (2.1) gives F(a, …, a) = a. ∎

**Elementary instance.** Take Γ = Z², S = {e_1, e_2} and the kernel rule. If Z(v + e_1 + e_2) = 1, then both Z(v + e_1) and Z(v + e_2) are 0, so Z(v) = 1. Thus Z(v) ≥ Z(v + e_1 + e_2) pointwise. The two have equal laws, so they are equal a.s., and Z is invariant under the mixing translation by (1,1). Hence Z is constant, which is impossible for NOR. This is the zero-noise case of the Holroyd–Marcovici–Martin percolation game on Z² (arXiv 1503.05614), where every position is a draw and the outcome cannot be completed measurably to a kernel.

---

## What is new relative to the sources

- **Thm 1.** The closest known results:
  - Larsson–Wästlund (1202.0664) prove undecidability of P-equivalence for *terminating* invariant games with *unbounded* d. They leave the outcome of a single position with additions open (their third question). We answer it for a fixed game with d = 4.
  - Feng–Fang–Luo (arXiv 2606.25276) prove undecidability of draw states for *LIA-definable* impartial games. Their move relations are arbitrary Presburger formulas that can test states and zero directly. An invariant game has only finitely many fixed translations, and its only test is nonnegativity.
  - Two-player games on vector addition systems *with control states* and player-owned states are known to be undecidable (Brázdil–Jančar–Kučera, ICALP 2010; Abdulla–Bouajjani–d'Orso, 2003). We remove both the control states, via the Sidon code with exact two-heap test, and the asymmetry between the players.
- **Prop 1′.** Elementary; listed only to locate the threshold.
- **Thm 2.** The closest known result is our free-group theorem (repository note FrontierTheoremsThirdRound), which is the hard non-amenable case. The amenable case is a short consequence of complete positive entropy (Rudolph–Weiss) and is probably folklore in CA language: the space-time diagrams of deterministic one-sided cellular automata are never non-trivial factors of IID. It is stated here in Sprague–Grundy form for the first time as far as we know.
- **Prop 2.2.** Direct from Kechris–Solecki–Todorcevic.

## Enumeration-only data

The program fourheap.cpp (beside this report; g++ -O2 -std=c++17, under 1 s) builds G_U for two toy machines and runs retrograde analysis on the box C_1, C_2 ≤ 6. Moves that leave the box are treated as unknown, so the certified P and N sets are sound subsets.
- Machine A moves c_1 into c_2 and halts after 2n+1 machine steps, which is 4n+2 game moves. It has 6 codes, k = 128 and |M| = 130. Every start (q_0, n, 0) with n ≤ 4 is certified P, as Theorem 1 predicts.
- Machine B cycles forever, INC then DEC. No start with n ≤ 4 is certified P or N. Its honest cycles stay inside the box, so this is an exact draw verdict for these starts.
- In both games every live non-code position in the box is certified N, which is Lemma 1.4.

## Open questions

1. (Larsson–Wästlund's third question for 2 and 3 heaps.) Is the outcome function of every 2-heap, respectively 3-heap, invariant game (additions allowed) computable?
2. (Larsson–Wästlund's first and second questions.) Is P-equivalence of *terminating* invariant games undecidable for some fixed d, or for d = 2? Is it undecidable for pure take-away games (M ⊂ −N^d)?
3. (Forward rules on all groups.) For every countable group Γ and finite S with e ∉ S⁺, is every measurable solution of (2.1) on a Bernoulli shift constant? This is known for amenable groups (Thm 2) and for free groups with S a basis (repository note). Open, for example, for F_2 × Z with S = {(a,0), (b,1)}, and for S a non-free positive set in F_d.
4. (Draw sets of percolation games.) On the d-ary tree, or on oriented Z^d with d ≥ 3 where Holroyd–Marcovici–Martin conjecture draws, suppose the draw probability is positive. Does the draw region admit a factor-of-IID kernel (a measurable completion of the outcome function)? Theorem 2 and the free-group theorem settle only the zero-noise case.

## Credits

- Minsky (two-counter machines).
- Larsson and Wästlund (invariant games, their questions).
- Duchêne and Rigo (invariant games).
- Golomb (subtraction games).
- Smith, Fraenkel and Siegel (outcomes of loopy impartial games).
- Serre (one-counter games).
- Feng, Fang and Luo (LIA-definable games).
- Brázdil, Jančar and Kučera, and Abdulla, Bouajjani and d'Orso (games on vector addition systems).
- Ornstein and Weiss (amenable entropy).
- Rudolph and Weiss, Kerr, and Kerr and Li (completely positive entropy of Bernoulli actions).
- Kechris, Solecki and Todorcevic (Borel maximal independent sets).
- Holroyd, Marcovici and Martin (percolation games).
- The repository note FrontierTheoremsThirdRound (free-group forward-rule theorem; it answers Wang's Question 5.2, arXiv 2509.01948).
