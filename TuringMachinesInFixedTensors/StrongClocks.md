# Strong clocks and the positivity primitive

## Summary

1. Every nondeterministic Turing machine is simulated, with linear length, by a finite directed automaton with free-group registers: PROVED (L-A). The proof simulates each tape by two stacks with Kambites padding, so Book–Greibach is not needed. Kambites' padding proposition is re-proved here, and the padded register words have length exactly 3·(number of stack operations).
2. A certificate register over the edge alphabet forces a directed walk, with no completeness or bi-determinism of the automaton (L-L, PROVED). Non-positive certificates are not harmless: a 3-edge automaton with L(A) = ∅ accepts b. What is needed is exactly positivity of the certificate.
3. The locked architecture (L-M, PROVED) turns any symmetric positive-cone generator of cost f into a strong clock for every NTM: o ~ m_x ⟺ x ∈ L(M), with T_M + |x| ≲ d ≲ (T_M+|x|) + f(C(T_M+|x|)). The naive return architecture is DEAD (toy counterexample).
4. Reduction theorem (L-R, PROVED): a strong linear or quasi-linear clock exists ⟺ quasi-linear positive-cone generation exists. So the strong-clock exponent equals the positivity exponent, and the single named primitive is POSITIVITY of a guessed register word.
5. Best strong exponent: 1+ε, PROVED MODULO the Chornomaz–Wagner acceptor of L⁺ (L-C), with CW used only for positivity. Without CW there is no strong polynomial bound, and the non-strong exponent stays 3 (M-B). The symmetric gadget with distance c(t+n) ≤ d ≤ C(t+n)·polylog is OPEN.

---

## 0. Setting and the realisation lemma

**Symmetric register machine.** It has a finite state set Q and registers u_1,…,u_m, where u_j ∈ F(X_j) and X_j is a finite alphabet. Each move μ has a source state p, a target state q, and a guard. The guard is a conjunction of:
- point guards u_j = A_j, with A_j fixed;
- joint guards u_i = u_j, with X_i = X_j.

A move acts in one of two ways:
- (multiplicative) u_j ↦ α_j u_j β_j, with α_j, β_j fixed;
- (copy) u_i := u_j, guarded by u_i = 1, together with its inverse u_i := 1, guarded by u_i = u_j.

The move set is closed under inverses. *Convention:* a register named in a guard of a multiplicative move is not multiplied by it, so the inverse move carries the same guard. Copy moves come with their explicit inverses. Γ(𝓜) is the undirected configuration graph and d its distance.

**Lemma L-0 (realisation).** For every such machine 𝓜 there is a concise bilinear map B_𝓜 over Z and an injection W ↦ m_W of configurations into pure rook vertices such that, for configurations W, W′, d_{B_𝓜}(m_W, m_{W′}) ∈ {d(W,W′), d(W,W′)+1}. The parity depends on the sides L/R, as in M-A(3). Every point of the rook component of m_W is a configuration vertex, or is attached to one, as in M-A(4).

*Proof.* Use the direct-sum coding of M-A (MachinesInBilinearMaps §2–3): x_W = e_q ⊕ ⊕_j ρ_j(u_j), where ρ_j : F(X_j) → SL_2(Z) is faithful with −I ∉ ρ_j(F). The coefficient x_p of e_p serves as homogeneous 1. Domains and maps are as follows.
- Point guard u_j = A: S = {x : state coordinates other than p vanish, block_j = x_p ρ_j(A)}.
- Joint guard: block_i = block_j.
- Multiplicative move: block_j ↦ ρ(α_j) block_j ρ(β_j), and e_p ↦ e_q.
- Copy move: domain {state p only, block_i = x_p I}, with map block_i ↦ block_j and e_p ↦ e_q.

All domains are linear subspaces. Every map is linear and injective on its domain; for the copy move this holds because block_i is determined by x_p there. This gives (G1). (G2) holds by adding id. For (G3): the image of the copy domain is {state q only, block_i = block_j}, which is the domain of the inverse copy, and the composite is the identity. For multiplicative moves (G3) is immediate, by the convention above.

MachinesInBilinearMaps Lemma 2(i)–(iv) holds for these moves:
- x_W ∈ S_μ ⟺ μ applies to W, since configuration vectors have x_p = 1 and exactly one state coordinate.
- μ x_W = x_{μW}.
- W ↦ [x_W] is injective, by faithfulness and −I ∉ ρ(F).

With these facts, the proof of M-A items 3–4 applies verbatim, through MachinesInBilinearMaps Lemma 1(c),(d) and the saturation remark. ∎

Status: PROVED, given MachinesInBilinearMaps Lemma 1 and the proof of M-A(3),(4). The only new move types are copy and joint guards, and Lemma 2 is re-checked for them above.

Notation: E^+ is the set of nonempty positive words, and |·| is the reduced length.

---

## 1. Result L-A: linear-length simulation by a directed automaton (PROVED)

**Theorem L-A.** Let M be a k-tape NTM with input alphabet Σ and T_M(x) its least accepting time. There is a finite directed automaton A with:
- edge set E and states q_0, f;
- an input register in F(Σ);
- 2k stack registers in F(Y_j), Y_j = Γ_j ∪ {#_j};

such that each edge e carries a label read(e) ∈ Σ ∪ {ε} and a register label λ_r(e), which is either trivial or one letter (±1) in one register. A *good walk* for x is a directed walk q_0 → f whose read-labels concatenate to x and whose register labels multiply to 1 in every F(Y_j). Then:

(a) x ∈ L(M) ⟺ a good walk for x exists;

(b) T_A(x), the least length of a good walk, satisfies max(T_M(x), |x|) ≤ T_A(x) ≤ C_M (T_M(x) + |x|).

### 1.1 Padding (Kambites, re-proved)

Fix an alphabet X, a word w over X^{±1}, and a new letter #. Recall the definitions from Kambites (arXiv:math/0601061 source l.707–721, 757–763):
- **Permissible padding:** replace each positive letter x by x#, replace each negative letter x⁻¹ by #^{−m}x⁻¹# with m ≥ 0 free, and append #^{−k} with k ≥ 0.
- **Valid history:** w is valid if the stack run (x pushes x; x⁻¹ pops and requires top = x) starts and ends empty and never fails.
- **Minimum:** an element y is a minimum of w if some prefix of w represents y and no prefix representing y is followed by a negative letter.

**Lemma P1.** For w = 1 in F(X), the following are equivalent: (i) w is valid; (ii) every prefix of w represents 1 or a positive element; (iii) 1 is the only minimum of w.

*Proof.*
- (i)⇒(ii): by induction, each prefix reduces to the current stack word, which is positive or empty.
- (ii)⇒(i): let a pop x⁻¹ act on a prefix with reduced form R. Since R x⁻¹ is again 1 or positive, R ends in x, so the pop is legal. The run ends empty because w = 1.
- (ii)⇒(iii): 1 is a minimum, because a prefix representing 1 followed by a negative letter would give a non-positive prefix. For y ≠ 1 represented by a prefix, take the longest such prefix. Since F(X) has a tree Cayley graph and the path returns to 1, the next letter steps toward 1. Because y is positive, that letter is negative, so y is not a minimum.
- (iii)⇒(ii): suppose some prefix represents e ∉ {1} ∪ positive. Then e is not a minimum, so some prefix representing e is followed by a negative letter x_1⁻¹. The element e x_1⁻¹ is again non-positive and ≠ 1: if it were 1 or positive, e = (·)x_1 would be positive. Iterating gives e(x_k⋯x_1)⁻¹ for k = 1, 2, …, all distinct because a nonempty positive word is ≠ 1. Then w has infinitely many prefixes, a contradiction. ∎ (Kambites l.766–798.)

**Lemma P2 (Kambites l.733–751).** If w = uxv = 1 in a free group and x is a letter, then either u has a suffix x⁻¹e with e = 1, or v has a prefix ex⁻¹ with e = 1. *Proof:* free reduction eventually cancels this x against some x⁻¹, and the letters between them form a factor e = 1. ∎

**Proposition P3.** w is valid ⟺ some permissible padding w′ of w satisfies w′ = 1 in F(X ∪ {#}). If so, |w′| = 3|w|.

*Proof.*

(⇒) Choose the padding along the run. Invariant: the register equals #^{a_0} s_1 #^{a_1} ⋯ s_h #^{a_h}, where s_1⋯s_h is the stack, a_0 ≥ 0 and a_i ≥ 1 for i ≥ 1.
- The initial register is 1.
- A push of x appends x#.
- A pop of s_h uses m = a_h, which cancels #^{a_h}, then s_h, and then appends #, so a_{h−1} increases by 1.
- At the end the stack is empty, the register is #^{a_0}, and k = a_0.

Length: one # per letter, and the number of #⁻¹ equals the number of # because w′ = 1. So |w′| = |w| + |w| + |w|.

(⇐) Let w′ = 1. Deleting #^{±1} is a homomorphism, so w = 1 in F(X). Suppose w is invalid. Then there is a minimum y ≠ 1. (A minimum exists: if every prefix value were followed somewhere by a negative letter, the descent in the proof of P1, (iii)⇒(ii), started at 1, would give infinitely many prefix values. If 1 were the only minimum, w would be valid by P1.) Let u be the shortest prefix representing y, and write w = uv. Then w′ = u′ # v′, where u′ is the padding of u without its final #, and u′ ends in the last letter of u, which lies in X^{±1}.

We show u′ has no suffix #⁻¹e with e = 1:
- e = ∅ is impossible, since u′ ends in an X-letter.
- If e ≠ ∅, deleting # from e gives a nonempty suffix e_X of u with e_X = 1, and then a shorter prefix of w represents y, contradicting the choice of u.

By P2 applied at this #, v′ = e′#⁻¹q′ with e′ = 1. Every #⁻¹ in a permissible padding lies either in a block before a negative letter or in the final block. So q (q′ without #) is empty or begins with a negative letter. Now w = u e q with e = 1:
- if q = ∅, then y = w = 1, a contradiction;
- otherwise the prefix ue represents y and is followed by a negative letter, which contradicts minimality.

∎ (Kambites l.830–874.)

### 1.2 Proof of Theorem L-A

Each tape i is held in two stacks. L_i holds the cells left of the head, with a bottom marker ⊢ and the cell next to the head on top. R_i holds the head cell and everything to its right. Stack operations are realised as macros on register j with padding letter #_j:
- push x: two edges, x then #_j;
- pop x: a #_j⁻¹-loop at an intermediate state, then x⁻¹, then #_j;
- final erasure of register j: a #_j⁻¹-loop.

Every edge carries at most one register letter. The phases of A are:
- (1) push ⊢ on every L_i;
- (2) push a guessed number of blanks on every R_i;
- (3) read x letter by letter (read(e) = a), pushing a onto L_1;
- (4) move letters from L_1 to R_1 (pop a, push a) until a guessed pop of ⊢ followed by a push of ⊢;
- (5) simulate M: guessed pops of the head symbols from the R_i, then push the written symbol on L_i (move right) or on R_i (stay). A left move pops γ ≠ ⊢ from L_i and then pushes the written symbol and γ onto R_i;
- (6) on acceptance, guessed pops empty all stacks, followed by the final #-erasure.

*Soundness.* Let a good walk for x be given. Each register's label is a permissible padding of its depadded word, by the macro shapes, and it equals 1. By P3 the depadded words are valid histories, so every guessed pop matched the true top. Phase (4) ended exactly at ⊢, so the head starts at the left end. Phase (5) is then a legal accepting computation of M on the word read, which is x because read-labels are positive letters.

*Completeness and bounds.* Let M accept x in time T. Choose T+1 blanks in phase (2); M visits at most T+1 cells. Then:
- phases (1)–(4) take O(k + kT + n) operations;
- phase (5) takes O(k) operations per step;
- phase (6) takes O(n + kT) operations.

So there are O(k(T+n)) stack operations, and by P3 the padded walk has length at most 3·O(k(T+n)) plus the reading steps. For the lower bound, a good walk reads n letters and contains as many simulated M-steps as the computation it encodes, which is at least T_M(x). ∎

Status: **PROVED**, with no external dependency. Kambites' propositions are re-proved above. The theorem gives L(M) = h(D ∩ R) in rational-transduction form, where h erases the padded registers, with linear length.

---

## 2. Result L-L: edge-letter certificates (PROVED)

**Lemma L-L.** Let A be a finite directed graph with edge set E, and let λ : E → G be labels in any group G, extended to a homomorphism Λ : F(E) → G. Consider a symmetric machine on (state, c ∈ F(E), g ∈ G) whose moves, for each e, are
(src e, c, g) → (tgt e, e⁻¹c, g λ(e)),
guarded by the state only, together with their inverses. If (q, c_0, g_0) ~ (q′, 1, g′) with c_0 = e_1⋯e_m ∈ E^+, then e_1⋯e_m is a directed walk q → q′ in A, and g′ = g_0 λ(e_1)⋯λ(e_m).

*Proof.* A path of the machine traverses edges ε_1, …, ε_s ∈ E^{±1}, forward or backward, and forms a walk in the underlying undirected graph from q to q′. Then c_final = (ε_1⋯ε_s)⁻¹c_0 and g_final = g_0Λ(ε_1⋯ε_s). From c_final = 1 we get ε_1⋯ε_s = c_0 in F(E). Cancelling an adjacent pair εε⁻¹ in a walk word removes a backtrack, so the result is still a walk with the same endpoints. Hence the free reduction of ε_1⋯ε_s, which is c_0 by uniqueness of reduced forms, is a walk q → q′. Since it is positive, every edge is traversed forward. ∎

*Remark.* With edge letters, no completeness or bi-determinism of A is needed. If instead the letters are input symbols acting by total bijections δ_a, and J(C, c) = δ_c(C) is a move invariant. The graph is then the orbit times a Cayley tree, d = |c|, and the argument is trivial.

Status: **PROVED**.

**Example C07 (non-positive certificates are not harmless).** Take edges e_1 : q_0→q_1 (read a), e_2 : q_2→q_1 (read a), and e_3 : q_2→f (read b). There is no directed path q_0 → f, so L(A) = ∅. The input moves are I ↦ read(e)⁻¹I forward and I ↦ read(e)·I backward. With c_0 = e_1e_2⁻¹e_3 and I = b, the walk e_1, e_2 backward, e_3 gives:

I: b → a⁻¹b → b → 1,  c: c_0 → e_2⁻¹e_3 → e_3 → 1.

So (q_0, c_0, b) ~ (f, 1, 1). This is the minimal instance of Theorem H-D1 of BlindRegisters, which is the general statement.

---

## 3. Result L-M: the locked architecture (PROVED)

**Definition (positive-cone generator, (P1)).** For a finite alphabet E, a positive-cone generator of cost f is a symmetric register machine 𝒢 with:
- a register c ∈ F(E) and work registers ω;
- a configuration o_𝒢 = (g_0, c = 1, ω_0);
- a state k_out and a value ω_*;

such that for all c ∈ F(E): (g_0, 1, ω_0) ~ (k_out, c, ω_*) ⟺ c ∈ E^+, and the distance is then ≤ f(|c|).

**Theorem L-M.** Let M be an NTM, A, E as in L-A, and 𝒢 a positive-cone generator over E of cost f. There is a symmetric register machine 𝓜, and hence by L-0 a concise bilinear map B, with configuration o and marks m_x (x ∈ F(Σ)) satisfying the following.

(a) o ~ m_x ⟺ x ∈ L(M). In particular non-positive x never connects.

(b) For x ∈ L(M):
T_A(x) ≤ d(m_x, o) ≤ f(T_A(x)) + 2T_A(x) + 2,
and therefore
½(T_M(x)+|x|) ≤ d ≤ f(C_M(T_M+|x|)) + 2C_M(T_M+|x|) + 2.
In B, the same bounds hold up to +1.

*Construction.* The registers are c, ω (from 𝒢), C_2 ∈ F(E), I ∈ F(Σ), and the stack registers r of A. The states are those of 𝒢 (phase K), those of A (phase R), and z (phase E). The moves are:
- (K) the moves of 𝒢 on (c, ω);
- (S) the switch k_out → q_0, guarded by ω = ω_*, C_2 = 1, r = 1, acting by the copy C_2 := c. Its inverse q_0 → k_out is guarded by ω = ω_*, r = 1, C_2 = c and acts by C_2 := 1;
- (R) for each e ∈ E: src e → tgt e, acting by c ↦ e⁻¹c, I ↦ read(e)⁻¹I, r ↦ r λ_r(e). It is guarded by the state only, together with its inverse;
- (F) f → z, guarded by c = 1, r = 1, I = 1, with no action, together with its inverse;
- (E) in state z, for each e: C_2 ↦ C_2 e⁻¹, unguarded, together with its inverse.

Set o = (z; c = 1, ω_*, C_2 = 1, I = 1, r = 1) and m_x = (g_0; c = 1, ω_0, C_2 = 1, I = x, r = 1).

*Proof of (a) "⇐" and of the upper bound in (b).* Let c_0 ∈ E^+ be the edge word of a shortest good walk, so |c_0| = T_A(x). The path is:
- K: reach (k_out, c_0, ω_*) in ≤ f(T_A) steps;
- S: one step, setting C_2 = c_0;
- R: follow c_0 in T_A steps. This gives c = 1, I = x·(read word)⁻¹ = 1 and r = 1, the last because the walk is good;
- F: one step;
- E: erase C_2 in T_A steps.

*Invariant for "⇒".* Call a configuration in phase K or R *admissible* if one of the following holds:
- (K) C_2 = 1, I = x, r = 1, and (state, c, ω) lies in the 𝒢-component of o_𝒢;
- (R) ω = ω_*, C_2 ∈ E^+, and W := C_2c⁻¹ is the reduced word of a walk from q_0 to the current state, with I = Λ_in(W)⁻¹x and r = Λ_r(W).

Here Λ_in : F(E) → F(Σ) is generated by read, and Λ_r by λ_r.

The mark m_x is admissible. Every K-, S- and R-move between configurations of phase K ∪ R preserves admissibility:
- K-moves: immediate.
- S forward: by (P1), c ∈ E^+. Then C_2 = c and W = 1, so I = x and r = 1.
- S inverse: it requires C_2 = c, so W = 1, which gives I = x and r = 1. Also c = C_2 ∈ E^+, so (k_out, c, ω_*) lies in the 𝒢-component of o_𝒢 by (P1).
- R-move along e^{±1}: W ↦ W e^{±1}, still a reduced walk word, and I and r transform as the homomorphisms require.

Now take any path from m_x to o. It must contain an F-move. Every configuration before the first F-move is in phase K ∪ R, so it is admissible. At the first F-move the state is f and c = r = I = 1. Hence W = C_2 ∈ E^+ is a positive reduced walk word q_0 → f, that is, a directed walk, with Λ_r(W) = 1 and Λ_in(W) = x. Since read-labels are positive, x ∈ Σ^* and the walk is a good walk for x. By L-A(a), x ∈ L(M).

*Lower bound in (b).* Look at the last S-forward move before the first F-move. No S-move lies between them, so the segment in between consists of R-moves only. Over that segment c goes from C_2 to 1, one letter per move, and |C_2| ≥ T_A(x) by the above. Finally, T_A ≥ max(T_M, |x|) by L-A(b). ∎

*Why this escapes Theorem H-D1 of BlindRegisters.* The input register is pinned once, by the guard I = 1 on F, in the middle of the path. The register C_2 locks the return to phase K.

Status: **PROVED**, given L-0 for the passage to B.

**Example C08 (the naive return fails).** Drop C_2, so that S is guarded by ω = ω_*, r = 1 only. Take A with:
- e_1 : q_0→q (read a, push y);
- e_2 : q_0→q (read b, push y);
- e_3 : q_0→q′ (read b, push y);
- e_4 : q′→f (read z, pop y).

The state q has no out-edges, so az ∉ L(A) and bz ∈ L(A). From m_{az}, the path runs:
- K: generate c = e_1, then S;
- R: e_1 forward gives c = 1, I = z, r = y;
- R: e_2 backward gives c = e_2, I = bz, r = 1;
- S inverse at q_0: allowed without the lock;
- K: regenerate c = e_3e_4, then S;
- R: e_3, e_4 give I = 1, r = 1 at f;
- F, then E.

So az is accepted. The closed walk e_1e_2⁻¹ at q_0 corrupts I while r returns to 1. The lock C_2 = c forces W = 1 at every return.

---

## 4. Result L-R: reduction to one primitive (PROVED)

**Definition (strong clock, (P4)).** A strong clock of cost f for M is a symmetric register machine with o and marks m_x (x ∈ F(Σ)) such that o ~ m_x ⟺ x ∈ L(M), and c′(T_M(x)+|x|) ≤ d(o, m_x) ≤ C(T_M+|x|) + f(C(T_M+|x|)). The marks hold x in one register and are otherwise independent of x.

**Theorem L-R.** Let f be a growth function with f(Cn) = O(f(n)). Then:
(1) a positive-cone generator of cost f for every finite alphabet exists ⟺ a strong clock of cost O(n) + O(f) exists for every NTM;
(2) in particular, a strong quasi-linear clock exists ⟺ quasi-linear positive-cone generation exists.

*Proof.* "⇒" is Theorem L-M.

"⇐": fix Σ, and let M_Σ read its input and accept, so that L(M_Σ) = Σ^* and T = |x|. Take its strong clock and form 𝒢 from it:
- c is the register I;
- o_𝒢 is o;
- (k_out, ω_*) is the state and the remaining register values of m_x, which do not depend on x.

Then o ~ (k_out, c, ω_*) ⟺ c ∈ Σ^*, with distance ≤ C|c| + f(C|c|). The empty word is a single configuration and can be removed or kept, as (P1) requires. Here the base configuration of the generator is o, which need not have c = 1; Theorem L-M uses only that the component of the base configuration meets (k_out, ·, ω_*) exactly in E^+. ∎

Status: **PROVED**. *Relation to Proposition H-E of BlindRegisters.* That proposition shows that positivity is equivalent to knowing the reduced length. L-R shows that the strong clock is equivalent to positivity. Together they name one primitive: deciding positivity or length of a GUESSED word symmetrically, at quasi-linear cost.

---

## 5. Result L-C: strong clock with exponent 1+ε (PROVED MODULO CW)

**Theorem L-C.** For every NTM M and every ε > 0 there is a concise bilinear map B_{M,ε} over Z, with o and linear-size marks m_x, such that:
- o ~ m_x ⟺ x ∈ L(M);
- for x ∈ L(M): c(T_M(x)+|x|) ≤ d_B(o, m_x) ≤ C_ε(T_M(x)+|x|)^{1+ε}.

*Proof.* CW Cor. cor-acceptor-eps (arXiv:2304.07603 source l.4378–4387) gives an acceptor of L^+_E with TMSP ≼ (n^{1+ε}, n). CW Def. def-acceptor (l.3201–3208), with IO^{s,f} = {(w,1) : w ∈ L}, and CW Prop. prop-machine-acc (l.3214) turn it into a recognizing S-machine 𝒮 with input sector over E, L_𝒮 = L^+_E and TM_𝒮 ∼ TM_acc.

An S-machine is a symmetric register machine with point guards, as in M-A. Read 𝒮 backwards from its accept configuration: it is a positive-cone generator of cost O(n^{1+ε}). Apply Theorem L-M and Lemma L-0. The lower bound is elementary, from L-M(b), and does not use CW. ∎

Status: **PROVED MODULO** CW cor-acceptor-eps, prop-machine-acc and the CW machinery behind them (th-MG, l.618; not re-checked here), and CW is an unrefereed preprint. Compared with ClocksAndReadLimits T5, CW is used only for positivity, not for the whole simulation, and the lower bound no longer needs the SBR Lemma 3.1 reading.

*Without CW.* The non-strong exponent remains 3 (M-B, PROVED MODULO SBR). A strong clock without CW at any polynomial exponent is **OPEN**. By L-R it needs a positivity generator, and none was built from elementary counters. H-C2 shows that a unary register costs Θ(h) per exact test, so a naive counter gives no subquadratic positivity check.

---

## 6. Candidates examined

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| C01 | the directed simulation needs the Book–Greibach theorem | NOT NEEDED | K4 | L-A direct |
| C02 | naive free-group stacks | DEAD | K1 | a b⁻¹ b a⁻¹ = 1; a⁻¹a = 1 |
| C03 | fixed padding x#, #⁻¹x⁻¹ | DEAD | K1 | a##⁻¹b⁻¹b##⁻¹a⁻¹ = 1 |
| C05 | completeness or bi-determinism of the automaton is needed | NOT NEEDED | K4 | L-L |
| C06 | positivity of the certificate can be dropped | DEAD | K4 | it is the whole difficulty (L-R) |
| C07 | non-positive certificates are harmless | DEAD | K1 | 3-edge example, L(A) = ∅ accepts b |
| C08 | naive K↔R return | DEAD | K1 | 4-edge example accepts az ∉ L(A) |
| C13 | quasi-linear positivity by isolated last-letter tests | OBSTACLE | K2 | (w, wx) circuits force a last-letter test; Ω(|w|) per isolated test would follow from random-walk escape (not proved); symmetric generators break sparsity (2^{h/2} positive palindromes on m_12 = m_21) |
| C14 | balanced recursion n log n | DEAD as stated | K2 | fixed machine = fixed recursion depth |
| C15 | stack with separators, self-similar | DEAD as stated | K2 | separator honesty is again positivity of a guessed word |
| C16 | Mikhailova / area route | NOT PURSUED | — | area ≥ time × space in known constructions |

## 7. Open questions (ranked)

1. **Quasi-linear positive-cone generator** in a symmetric register machine with O(1) linear guards. By L-R this is the same as a strong clock with d ≤ (t+n)·polylog. Equivalently, an amortised S-graph counter with polylog cost per operation (H-E).
2. Is there a **strong polynomial clock without CW**? By L-R, this is any polynomial positivity generator built from elementary counters.
3. Does an isolated exact last-letter test of a guessed word cost Ω(|w|), as ClocksAndReadLimits T2 does under sparsity? This needs random-walk escape from subvarieties, which is not proved. Palindromes violate naive sparsity.
4. **Fixed universal map:** L-M with a linear-overhead universal NTM. Its constants and the universal NTM's overhead were not checked.


## Sources and what was not checked

Read: Kambites (arXiv:math/0601061), whose padding proposition, positivity proposition and decomposition lemma are re-proved above; Chornomaz–Wagner (arXiv:2304.07603, an unrefereed preprint), for the definitions and statements of the acceptor results only.

Not checked: the original of Book–Greibach (not obtained, and not used here); Theorem th-MG of Chornomaz–Wagner and the counter calculus behind it; random-walk escape from subvarieties (not proved); the behaviour of the Sapir–Birget–Rips machines on non-positive input sectors, so no strong-clock statement is made from them; the constants of a linear-overhead universal machine for one fixed map. Simulation of Turing machines by automata over free groups in rational-transduction form is known (Kambites; Corson); the linear length bound is what is added in Theorem L-A.
