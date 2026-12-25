# Input-head machines and a single hard language for all of Paper 1

**Status:** informal written proofs, not independently audited. Part A is **conditional** on the theorems of Paper 1 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) ("Superpolynomial Lower Bounds in E^NP for Boolean Formulas and Near-Linear-Width Branching Programs"). That manuscript is AI-generated and its authors describe it as checked only by AI agents. Part B is **unconditional** and uses only classical tools (crossing sequences, Lindsey's lemma). Its specific statements are probably folklore, but they resolve, for one model, two items on Paper 1's list of open problems.

## How this relates to Paper 1

Paper 1's closing section lists among its open problems:
1. unifying its four headline theorems onto a single E^NP language;
2. extending its random-access result (Corollary 6.11) to Turing machines with a read-only input head, "whose head position alone requires log N bits and therefore width at least N";
3. lowering its bounds to P or NP.

| # | Result | Kind |
|---|---|---|
| A | One language L_uni ∈ E^NP satisfies every headline bound of Paper 1 at once: formulas, depth, mixed levels, wide gates of arbitrary size, low treewidth, and non-oblivious and oblivious branching programs. Constants drop by a factor 1 − o(1) and correlation stays 2^{-N^{1-o(1)}}. | Elementary corollary of Paper 1 (answers item 1) |
| B1 | Take a deterministic read-only input-head machine with s ≤ log n − log log n − 3 bits of memory and **no time bound**. Its transitions may depend arbitrarily on the head position. Its correlation with inner product IP_n on 2n bits is at most 2^{-3n/8 + (log n)/2}. | Unconditional, IP ∈ P (answers items 2 and 3 for this model) |
| B2 | Under the same memory bound, no nondeterministic input-head machine computes IP_n or its complement. A machine that never accepts outside IP^{-1}(1) accepts at most a 2^{-3n/4+log n+2} fraction of IP^{-1}(1). | Unconditional |
| B3 | IP_n is computed by a deterministic position-aware input-head machine with ⌈log n⌉ + 3 memory bits. B1 is therefore tight up to the additive log log n. | Unconditional |
| C | One language L_all ∈ E^NP satisfies every bound in A and every bound in B1–B2. | A + B |

So, for input-head machines, Paper 1's obstacle (width ≥ N) is not the real one. Locality of the head reduces such a machine to a two-party protocol whose cost is governed by 2^s, not by N·2^s. The time bound, which Paper 1 needs to be N^{cεF(N)}, is irrelevant here. Up to log log n, the bound reaches the full logarithmic-space threshold.

Notation: log is base 2, F(N) = (log log N)/(log log log N), corr(f, g) = |E_x (-1)^{f(x)+g(x)}| over uniform x.

---

## Part A: unifying the four languages

**Lemma A.1 (XOR over disjoint blocks).** Let [N] = I_1 ⊔ … ⊔ I_k and F(x) = f_1(x_{I_1}) ⊕ … ⊕ f_k(x_{I_k}). For any φ: {0,1}^N → {0,1} and any j,

corr(F, φ) ≤ max over z ∈ {0,1}^{[N]∖I_j} of corr(f_j, φ_z),

where φ_z is φ with the coordinates outside I_j fixed to z.

*Proof.* Write x = (u, z) with u = x_{I_j}. Then E_x (-1)^{F+φ} = E_z [ (-1)^{⊕_{i≠j} f_i(z)} · E_u (-1)^{f_j(u)+φ(u,z)} ]. Its absolute value is at most E_z |E_u (-1)^{f_j(u)+φ_z(u)}|, which is at most the maximum over z. ∎

**Restriction closure.** Every model Paper 1 bounds is closed under fixing input variables to constants, with all of its size parameters unchanged:
- formulas: a fixed leaf becomes a constant leaf, so the leaf count is unchanged;
- circuits of bounded depth, and wide-gate circuits of fan-in m and depth h: the constant is absorbed into the gate's truth table;
- the mixed-level circuits with intervening F_2-polynomials and a top decision tree: substitution does not raise any degree;
- binary circuits with gate treewidth k: Paper 1's gate graph omits raw input wires, so it is unchanged;
- layered non-oblivious and oblivious branching programs of width W and length L: a node reading a fixed variable keeps its query, and both of its out-edges go to the edge selected by the constant. Width, length and obliviousness are preserved.

Moreover, φ_z is a function of the |I_j| variables of block j, given by a device in the same model with the same parameters.

**Theorem A.** Let N_j = |I_j| for a partition of [N] into four consecutive intervals of sizes ⌊N/4⌋ or ⌈N/4⌉. Define

L_uni(x) = L_scl(x_{I_1}) ⊕ L_mix(x_{I_2}) ⊕ L_wid(x_{I_3}) ⊕ L_tm(x_{I_4}),

with each language evaluated at length N_j. Then L_uni ∈ E^NP. Suppose a Paper 1 theorem bounds the correlation of L_• at every large length n by η(n) against devices with parameter bound P(n). Then L_uni has correlation at most η(N_j) ≤ η(⌊N/4⌋) against devices on N inputs with parameter bound P(⌊N/4⌋).

*Proof.* Membership: each L_• ∈ E^NP is evaluated on a block of length ≤ N, in time 2^{O(N)} with an NP oracle. The bound: take φ in the model with parameter bound P(⌊N/4⌋). By restriction closure each φ_z is a device on N_j ≥ ⌊N/4⌋ inputs, still within P(⌊N/4⌋) ≤ P(N_j), using that each P is nondecreasing. Apply Paper 1's theorem at length N_j and then Lemma A.1. ∎

**Quantitative loss.** Paper 1's bounds have the forms N^{cF(N)}, c·log N·F(N), N^{1-ε} and 2^{-N^{1-o(1)}}. Replacing N by N/4 changes each by a factor 1 − o(1) in the exponent, since F(N/4)/F(N) → 1 and log(N/4)/log N → 1. For example, L_uni has correlation 2^{-N^{1-o(1)}} against:
- formulas with N^{(1/12 − o(1))F(N)} leaves;
- deterministic layered programs of width N^{1-ε} and length N^{(c−o(1))εF(N)};
- wide-gate circuits of arbitrary size and depth c′F(N);
- treewidth-α log N circuits;
- and every other model, simultaneously.

The one parameter that is not monotone in the simple way is the treewidth threshold α log N. There α log ⌊N/4⌋ ≥ α′ log N for any α′ < α and large N, so every fixed α < 1 is still covered. ∎

*Remark.* This is the standard direct-sum trick. It does not make the lower-bound mechanisms interact, so L_uni is not hard for a hybrid device, for example a formula whose leaves are branching programs. That stronger kind of unification stays open.

---

## Part B: read-only input-head machines

**Model.** An s-bit input-head machine on {0,1}^N has the following parts:
- a memory state set Q with |Q| ≤ 2^s and a start state q_0;
- a tape of cells 0, 1, …, N+1, where cells 1..N hold the input and cells 0 and N+1 hold endmarkers;
- a head that starts on cell 1;
- a transition rule δ(q, p, σ) that depends on the state q, the head position p and the scanned symbol σ.

In the deterministic case, δ(q, p, σ) is either ACC, or REJ, or a pair (q′, d) with d ∈ {−1, 0, +1}. Moving off cells 0..N+1 counts as REJ. The output is 1 iff the run reaches ACC, so a run that never halts outputs 0. In the nondeterministic case δ(q, p, σ) is a set, and the output is 1 iff some finite run reaches ACC.

δ may depend arbitrarily on p and N: the model is nonuniform and *position-aware*. A Turing machine with a read-only input head and s′ work-tape bits fits the model with s = s′ + log s′ + O(1), since memory holds the work-tape contents, the work-head position and the control state. Note that this model is a layered branching program of width (N+2)·2^s, which is above Paper 1's width ceiling N^{1-ε}. Paper 1 therefore does not apply directly.

**Inner product.** N = 2n, input (x, y) with x on cells 1..n and y on cells n+1..2n, and IP_n(x,y) = Σ_i x_i y_i mod 2. IP is in P, indeed in uniform AC⁰[⊕].

### Lemma B.0 (crossing protocol)

A deterministic s-bit input-head machine M computes a function f(x, y) that has a deterministic two-party protocol (Alice holds x, Bob holds y) of cost

c ≤ (2^{s+1} + 1)(s + 2).

*Proof.* Alice owns cells 0..n and Bob owns cells n+1..2n+1. Each knows δ, which is public, and the content of his or her own cells.

A *rightward crossing* is a step that moves the head from cell n to cell n+1. It is determined by the resulting configuration (q, n+1), so by the state q. A *leftward crossing* likewise moves the head to (q, n).

Alice simulates M from the start while the head stays in her cells. One of three things happens:
- M crosses rightward in state q. She sends q.
- M halts on her side. She sends ACC or REJ.
- M runs forever on her side. This is detectable, because her side has finitely many configurations (q, p) with p ≤ n and M is deterministic, so a non-halting local run repeats one. She sends REJ.

Bob then continues from (q, n+1) in the same way and sends a leftward state, ACC or REJ, and so on.

In a run that halts, M is deterministic, so no configuration repeats. The rightward states are therefore distinct, as are the leftward states, which bounds the number of crossings by 2|Q|. If a crossing state repeats in the public transcript, the global run is in a loop, and both players output REJ, which agrees with M's output of 0. Every message is an element of Q ∪ {ACC, REJ} and takes at most s + 2 bits. There are at most 2|Q| + 1 messages. ∎

### Theorem B1 (deterministic: exponentially small correlation)

If s ≤ log n − log log n − 3, then corr(IP_n, M) ≤ 2^{-3n/8 + (log n)/2} for every deterministic s-bit input-head machine M, with no restriction on running time.

*Proof.*
1. Choose s as stated. Then 2^{s+1} ≤ n/(4 log n) and s + 2 ≤ log n, so Lemma B.0 gives c ≤ n/4 + log n.
2. A c-bit deterministic protocol partitions {0,1}^n × {0,1}^n into K ≤ 2^c rectangles R = A_R × B_R, and f is constant on each.
3. *Lindsey's lemma:* |Σ_{a∈A, b∈B} (-1)^{a·b}| ≤ √(|A||B|·2^n). Proof: by Cauchy–Schwarz this is at most √|A| · ‖Σ_{b∈B} (-1)^{a·b}‖ over a ∈ {0,1}^n, and the squared norm is 2^n|B| by orthogonality of characters.
4. Hence 2^{2n}·corr(IP, f) ≤ Σ_R |Σ_{R} (-1)^{IP}| ≤ 2^{n/2} Σ_R √(|A_R||B_R|). By Cauchy–Schwarz again, Σ_R √(|A_R||B_R|) ≤ √(K·2^{2n}).
5. So corr ≤ √K · 2^{-n/2} ≤ 2^{(c-n)/2} ≤ 2^{-3n/8 + (log n)/2}. ∎

*Corollary.* For s ≤ (1 − ε) log N, corr ≤ 2^{-N/4 + o(N)}. Such machines agree with IP on at most a 1/2 + 2^{-Ω(N)} fraction of inputs. Every halting run has length at most |Q|(N+2), so the missing time bound costs nothing. Paper 1 needed length N^{cεF(N)} and an E^NP language for its random-access analogue.

### Theorem B2 (nondeterministic)

Let s ≤ log n − log log n − 3.
- (i) No nondeterministic s-bit input-head machine computes IP_n. None computes ¬IP_n.
- (ii) Suppose such a machine never accepts an input outside IP^{-1}(1). Then it accepts at most 2^{c+n} ≤ 2^{5n/4 + log n} inputs. That is a fraction at most 2^{-3n/4 + log n + 2} of IP^{-1}(1).

*Proof.*
1. **No repeats on a shortest run.** If M accepts (x, y), fix a shortest accepting run. It repeats no configuration (q, p), since otherwise the loop between the repeats could be cut out.
2. **Short crossing sequence.** Its rightward crossing states are therefore distinct, and so are its leftward ones. Its crossing sequence σ = (q_1, q_2, …, q_r), alternating in direction, has r ≤ 2|Q|.
3. **Rectangles.** For each σ, let A_σ be the set of x such that Alice's side supports σ. That means: from the start there is a run on Alice's cells ending in a rightward crossing into q_1; from (q_2, n) there is such a run ending in q_3; and so on, with the final segment reaching ACC on whichever side it lies. Define B_σ for Bob likewise. Then M accepts (x, y) iff (x, y) lies in A_σ × B_σ for some σ. Gluing segments gives a valid run, and conversely a shortest run supplies its own σ.
4. **Counting.** The number of σ is at most 2·Σ_{r ≤ 2^{s+1}} 2^{sr} ≤ 2^c with c = (2^{s+1}+1)(s+2) ≤ n/4 + log n. So M^{-1}(1) is a union of at most 2^c rectangles, and each is contained in M^{-1}(1).
5. **Monochromatic rectangles are small.** Lindsey's lemma bounds |A||B| ≤ 2^n for every rectangle A × B on which IP is constant: a constant sign gives |A||B| = |Σ(-1)^{IP}| ≤ √(|A||B|2^n).
6. **Conclusion.** |IP^{-1}(1)| = 2^{2n-1} − 2^{n-1} and |IP^{-1}(0)| = 2^{2n-1} + 2^{n-1}. Covering either set exactly needs at least 2^{n-2} monochromatic rectangles, but 2^c < 2^{n-2}. This proves (i). For (ii), all accepted rectangles are 1-monochromatic, so at most 2^c · 2^n inputs are accepted. ∎

### Proposition B3 (upper bound)

IP_n is computed by a deterministic position-aware input-head machine with ⌈log n⌉ + 3 memory bits, in time O(n²).

*Proof.* The memory holds an index i ∈ [n], a parity bit a, and a phase. Because δ knows the head position, the machine can tell when the head stands on cell i or on cell n + i by comparing the position with the stored i.

For i = 1, …, n:
- At cell i, read x_i. If x_i = 0, move to cell i + 1 and continue with i + 1.
- Otherwise walk right to cell n + i, read y_i, and flip a if y_i = 1.
- Walk back to cell i + 1 and continue with i + 1.

After cell n, accept iff a = 1. ∎

*Gap.* B1/B2 hold up to s = log n − log log n − 3, and B3 succeeds at s = log n + 3. Lemma B.0 loses the log log n because each crossing message costs s bits and there are up to 2^{s+1} crossings.

---

## Part C: one language for everything

Take the partition of [N] into five consecutive near-equal intervals and set

L_all(x) = L_scl(x_{I_1}) ⊕ L_mix(x_{I_2}) ⊕ L_wid(x_{I_3}) ⊕ L_tm(x_{I_4}) ⊕ IP(x_{I_5}).

Here IP is split into its x half and y half as two consecutive halves of block 5. Then L_all ∈ E^NP, and it satisfies:
- every bound of Theorem A, with N/5 in place of N/4;
- Theorems B1 and B2, with n = ⌊N/10⌋.

For B1, Lemma A.1 applies as written. Fixing the cells outside block 5 to z gives a position-aware machine on the whole tape whose transition at a fixed cell ignores its scanned symbol. Lemma B.0 still applies with the cut placed between the halves of block 5, because each constant cell is known to whichever player owns it.

For B2 (exact computation), use the same restriction. If M computed L_all, then fixing blocks 1–4 to z gives a machine computing IP ⊕ const, which is IP or ¬IP. Both are excluded.

---

## Open questions

1. **The log log n gap.** Is IP_n, or any explicit function, computable by a deterministic position-aware input-head machine with log n − ω(1) bits? Equivalently: can the crossing protocol be compressed below 2^s · s bits?
2. **Hybrid machines.** Allow s ≤ (1−ε) log N memory bits, one moving input head, *and* random-access reads x_{a(q)}. Neither Paper 1 (width N·2^s) nor Part B (random reads cross the cut freely) covers this model.
3. **Two heads.** Two position-aware heads compute IP with O(1) memory by moving in lockstep, so IP is useless against them. Find an explicit function, or an E^NP one via Paper 1, that is hard for two-head machines with (1−ε) log N bits.
4. **Parity and randomized input-head machines.** The crossing argument needs the transitions to be independent of time. Randomized online coins and ⊕-counting of runs of unbounded length both break it.
5. **Genuine unification (Part A remark).** Find a single language that is hard for compositions of Paper 1's models, not just for their union.

## Credits

Part A rests on the four E^NP languages and theorems of Paper 1 in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), AI-generated and unverified. Part B uses crossing sequences (Hennie, Rabin, Shepherdson, 1950s–60s), the reduction from space-bounded two-way machines to two-party communication (classical; see Hromkovič's and Kushilevitz–Nisan's books), and Lindsey's lemma (folklore; Chor–Goldreich 1988 for discrepancy).

Authored by AI; not verified by humans.
