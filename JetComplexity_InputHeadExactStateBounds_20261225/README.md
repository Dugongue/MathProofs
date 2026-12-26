# Input-head machines: exact state bounds for inner product

**Status:** informal written proofs, not independently audited. All results are **unconditional**. Each is a **transfer** of a known technique to position-aware input-head machines. The main tool is the crossing-set ("frontier") argument behind Kapoutsis's 2NFA → 1NFA conversion (MFCS 2005), which also underlies the Klauck–Podder garden-hose lower bounds (2014). We did not find the statements below in print in this form, but specialists may regard them as known.

This package continues [JetComplexity_InputHeadMachinesAndUnification_20261225](../JetComplexity_InputHeadMachinesAndUnification_20261225/README.md), called "the earlier package" below. That package answered, for one model, an open problem from Paper 1 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), and left a log log n gap. Here the gap is closed, up to an additive constant in bits, for exact computation. It also stays closed for one-sided randomized machines and for a hybrid model with random-access reads.

| # | Result | Kind |
|---|---|---|
| 1 | Any nondeterministic position-aware input-head machine that computes IP_n needs at least (n−1)/2 states, and one computing ¬IP_n needs at least n/2. There is no time bound. | Transfer of Kapoutsis/Klauck–Podder; unconditional |
| 2 | A deterministic position-aware machine computes IP_n with 4n states. So the state complexity of IP_n lies in [(n−1)/2, 4n], that is, log n − 1 ≤ s ≤ log n + 2 bits. This closes the log log n gap of the earlier package's B1–B3 for exact computation. | Unconditional |
| 3 | One-sided-error randomized machines, with coins tossed online at each step and no time bound, satisfy the same bound as row 1. | Corollary of 1 |
| 4 | Hybrid machines: a moving head plus random-access reads x_{a(q)} at addresses that depend only on the state. Computing IP_n needs at least (n−1)/3 states. With s ≤ log n − log log n − 4 bits, the correlation with IP_n is at most 2^{−3n/8} for large n. | Restriction + 1, and restriction + earlier B1; unconditional |
| 5 | The E^NP language L_all of the earlier package (Part C) inherits rows 1, 3 and 4 with n = ⌊N/10⌋. | Corollary, conditional on Paper 1 only for its other blocks |
| 6 | Limits of the method. One cut cannot certify more than about 2|Q| bits (Kapoutsis's bound is exact). Nondeterministic covers do not yield correlation bounds. If addresses may depend on the head position, IP becomes easy. | Remarks |

Notation follows the earlier package: log is base 2, N = 2n, input (x, y) with x on cells 1..n and y on cells n+1..2n, and IP_n(x, y) = Σ x_i y_i mod 2.

**Model.** The machine has a state set Q, cells 0..N+1 with endmarkers, and a head starting on cell 1. Its transition rule δ(q, p, σ) depends on the state q, the head position p and the scanned symbol σ. A nondeterministic machine accepts iff some finite run reaches ACC. A deterministic run that never halts rejects.

---

## 1. Crossing sets suffice

Cut the tape between cells n and n+1. Alice owns cells 0..n, which carry x. Bob owns cells n+1..N+1, which carry y.

- A *right-entry* is the configuration (r, n+1) that a step from cell n to cell n+1 produces. It is named by the state r.
- A *left-entry* is the configuration (l, n) that a step from cell n+1 to cell n produces. It is named by l.
- Let start denote the initial configuration (q_0, 1), which is on Alice's side.

**Alice's local relation.** For an Alice-entry e ∈ {start} ∪ {left-entries}, write e →_x r if some run of M started at e stays in cells 0..n and ends with the step producing the right-entry r. Write e →_x ACC if such a run reaches ACC while staying in Alice's cells. Bob's relation r →_y l, and r →_y ACC, is defined symmetrically. Each relation depends only on its owner's input, since δ is public.

**Certificates.** A certificate is a pair (Rs, Ls) of subsets of Q. Alice *accepts* the certificate on input x if there is an injective map g: {start} ∪ Ls → Rs ∪ {ACC_A} with e →_x g(e) for every e. Bob *accepts* it on y if there is an injective map h: Rs → Ls ∪ {ACC_B} with r →_y h(r) for every r. Here ACC_A and ACC_B are two distinct symbols, and injectivity counts them like any other value.

**Lemma 1.** M accepts (x, y) iff some certificate is accepted by both Alice on x and Bob on y.

*Proof.*

(⇐) Fix accepting g and h. Let D = {start} ⊔ Ls ⊔ Rs, as disjoint copies. Define F on D by g on {start} ⊔ Ls and by h on Rs. Then F is injective with values in (Ls ⊔ Rs) ∪ {ACC_A, ACC_B}, and start is not a value of F.

Follow the orbit start, F(start), F²(start), … while it stays in D. Suppose it never leaves D. Then, by finiteness, there is a first index j such that F^j(start) = F^i(start) for some i < j. If i > 0, injectivity gives F^{j−1}(start) = F^{i−1}(start), which contradicts the minimality of j. So i = 0, and start = F^j(start) is a value of F, which is impossible.

Hence the orbit reaches ACC_A or ACC_B after finitely many steps. Each step of the orbit is witnessed by a local run segment. Consecutive segments meet at the shared entry configuration, so concatenating them gives a finite accepting run of M on (x, y).

(⇒) Take a shortest accepting run. It repeats no configuration, since otherwise the loop could be cut out. Its right-entries are therefore pairwise distinct, and so are its left-entries. Let Rs and Ls be the sets of their states. Define:
- g(start) as the first right-entry, or ACC_A if the run accepts before any crossing;
- g(l) as the next right-entry after left-entry l, or ACC_A;
- h(r) as the next left-entry after r, or ACC_B.

These maps are well defined and injective, because every entry occurs exactly once in the run, and the run accepts exactly once. ∎

So M^{−1}(1) is a union of at most 2^{|Q|} · 2^{|Q|} = 4^{|Q|} combinatorial rectangles A_{Rs,Ls} × B_{Rs,Ls}, each contained in M^{−1}(1). Equivalently, M yields a nondeterministic two-party protocol of cost 2|Q| + O(1) for M's function.

The earlier package's Lemma B.0 sends the ordered crossing sequence, at cost about 2|Q| log|Q|. The saving here is that the unordered sets, together with injectivity, already force the run to terminate. This is the frontier idea of Kapoutsis (a 2NFA with k states has an equivalent 1NFA with at most C(2k, k+1) states).

## 2. Theorem 1 (exact computation)

**Theorem 1.** Let M be a nondeterministic position-aware input-head machine on 2n cells. Both statements hold with no bound on running time, and they hold a fortiori for deterministic machines.
- If M computes IP_n, then |Q| ≥ (n−1)/2.
- If M computes ¬IP_n, then |Q| ≥ n/2.
- More generally, if M accepts only inputs in IP_n^{−1}(1), then M accepts at most 4^{|Q|} · 2^n inputs.

*Proof.* Every rectangle A × B on which IP is constant has |A||B| ≤ 2^n. This is Lindsey's lemma: |Σ_{A×B} (−1)^{x·y}| ≤ √(|A||B| 2^n), and the left side equals |A||B| when the sign is constant.

- **IP.** |IP^{−1}(1)| = 2^{2n−1} − 2^{n−1}. Covering it needs at least 2^{n−1} − 1/2 rectangles, hence at least 2^{n−1} since the count is an integer. By Lemma 1, 4^{|Q|} ≥ 2^{n−1}.
- **¬IP.** |IP^{−1}(0)| = 2^{2n−1} + 2^{n−1}. Covering it needs more than 2^{n−1} rectangles, so 4^{|Q|} > 2^{n−1}, which gives 2|Q| ≥ n.
- **One-sided acceptance.** Every rectangle of the cover is 1-monochromatic for IP, so each holds at most 2^n inputs. ∎

In bits, s = log|Q| ≥ log n − 1 − o(1). The earlier package's B2 needed s ≤ log n − log log n − 3.

## 3. Theorem 2 (matching upper bound)

**Theorem 2.** A deterministic position-aware machine with 4n states computes IP_n.

*Proof.* The states are pairs (t, a), where t ∈ [2n] is a target cell and a ∈ {0, 1} is a running parity. The start state is (1, 0).
- **Travelling.** In state (t, a) at a cell p ≠ t, move one step toward t. The direction is sign(t − p), which δ can evaluate because it sees p.
- **At p = t = i ≤ n**, read x_i.
  - If x_i = 1, the new target is n + i.
  - If x_i = 0 and i < n, the new target is i + 1.
  - If x_i = 0 and i = n, halt, with ACC iff a = 1.
- **At p = t = n + i**, read y_i and set a ← a ⊕ y_i. Arriving here means x_i = 1.
  - If i < n, the new target is i + 1.
  - If i = n, halt, with ACC iff the new a = 1.

When the target changes, the same transition already moves toward the new target. Every visit to cell n + i follows a read of x_i = 1, so a accumulates Σ x_i y_i. The machine halts after O(n²) steps. ∎

So the state complexity of IP_n for position-aware machines, deterministic or nondeterministic, is between (n−1)/2 and 4n.

*On Turing machines.* For a Turing machine with a read-only input head and s′ work bits, |Q| ≈ 2^{s′} · s′ · O(1). Theorem 1 therefore gives s′ + log s′ ≥ log n − O(1), that is, s′ ≥ log n − log log n − O(1). The log log n reappears here, because a work-head position is free memory. Whether log n − log log n + O(1) work bits suffice for IP is the usual question of using the work-head position as a counter, and we leave it open. The Turing-machine construction in the style of Theorem 2 uses log n + O(1) work bits.

## 4. Corollary 3 (one-sided randomized machines)

Let M toss a fair coin at every step, with transitions depending on (q, p, σ, coin) and no time bound. Suppose Pr[M accepts] ≥ 1/2 on IP^{−1}(1) and Pr[M accepts] = 0 on IP^{−1}(0). Then |Q| ≥ (n−1)/2. The same holds with IP replaced by ¬IP, with bound n/2, and for any positive acceptance threshold in place of 1/2.

*Proof.* Read M as a nondeterministic machine in which the coin is a guess. It accepts in the nondeterministic sense iff some finite coin sequence leads to ACC, which happens iff Pr[accept] > 0. So it computes IP exactly, and Theorem 1 applies. ∎

Two-sided error with coins drawn in advance means a distribution over deterministic machines. There, averaging (Yao) and the earlier package's B1 give: if Pr_r[M_r = IP] ≥ 1/2 + δ on every input, with s ≤ log n − log log n − 3, then δ ≤ 2^{−3n/8 + (log n)/2}. Two-sided error with online coins is open; see §7.

## 5. Theorem 4 (hybrid: head plus random access)

**Model.** As before, but δ(q, p, σ, τ) also sees τ = x_{a(q)}, the symbol at an address a(q) ∈ [N] that depends only on the state. Here x denotes the whole input string. Two-head machines are the special case in which the address may also depend on a second head position; see §7.

**Theorem 4.**
- (i) A nondeterministic hybrid machine computing IP_n or ¬IP_n has |Q| ≥ (n−1)/3.
- (ii) A deterministic hybrid machine with s ≤ log n − log log n − 4 bits has corr(M, IP_n) ≤ 2^{−7n/16 + n/(32 log n) + (log n)/2}, which is at most 2^{−3n/8} for large n.

*Proof.* The set of addresses A = {a(q) : q ∈ Q} has |A| ≤ |Q|. Let I ⊆ [n] be the set of indices i with i ∈ A or n + i ∈ A, so |I| ≤ |Q|. For z ∈ {0,1}^{2|I|}, fix x_I and y_I to z and write n′ = n − |I|.

The restricted machine M_z is a plain position-aware input-head machine: every random read now returns a constant determined by q, which δ absorbs. Cells in I keep constant content, which both players know. The restricted function is IP_{n′} on the free pairs, XORed with the constant c(z) = Σ_{i∈I} x_i y_i mod 2, evaluated at z. The cut between cells n and n+1 still separates the free x's from the free y's.

- (i) Take z = 0, so c(z) = 0 and M_z computes IP_{n′} (or ¬IP_{n′}) exactly. Theorem 1 gives 2|Q| ≥ n′ − 1 ≥ n − |Q| − 1.
- (ii) By the restriction lemma of the earlier package (Lemma A.1), corr(M, IP_n) ≤ max_z corr(M_z, IP_{n′} ⊕ c(z)). Here |I| ≤ 2^s ≤ n/(16 log n), and the earlier package's Lemma B.0 gives a deterministic protocol for M_z of cost c ≤ (2^{s+1} + 1)(s + 2) ≤ n/8 + log n. Lindsey's lemma on n′ coordinates gives corr ≤ 2^{(c − n′)/2}. Substituting the bounds on c and n′ gives the claim. ∎

This answers, for state-only addresses, open question 2 of the earlier package.

## 6. Corollary 5 (one language)

Let L_all be the E^NP language from Part C of the earlier package, whose fifth block is IP on n = ⌊N/10⌋ pairs. Every machine of rows 1, 3 or 4 that computes L_all exactly yields, after fixing blocks 1–4, one that computes IP_n or ¬IP_n with the same states. Hence |Q| ≥ (⌊N/10⌋ − 1)/2 in rows 1 and 3, and |Q| ≥ (⌊N/10⌋ − 1)/3 for hybrids. For hybrids, the addresses that land in blocks 1–4 become constants after the fixing.

These bounds are unconditional because they come from the IP block alone. Paper 1 is needed only for L_all's other properties.

## 7. Limits and open questions

1. **One cut is exhausted.** Kapoutsis shows C(2k, k+1) frontier states are necessary, even starting from a two-way DFA. So a single-cut certificate cannot carry much more than 2|Q| bits, and the constant-factor gap between (n−1)/2 and 4n needs either a multi-cut argument or a better algorithm.
2. **Correlation at log n − O(1) bits.** Lemma 1 gives covers by rectangles, not partitions. Covers by K rectangles do not bound discrepancy, so deterministic machines with log n − log log n < s < log n − O(1) bits are not yet known to have small correlation with IP. Making the certificate canonical, so that the rectangles are disjoint, would settle it. Extra closed cycles in (Rs, Ls) are the obstruction.
3. **Two-sided randomized machines with online coins.** Acceptance probabilities are absorption probabilities of a chain with 2|Q| crossing states. A bound would need low-rank or low-precision structure for these rational functions.
4. **Parity machines.** For ⊕ (counting accepting runs mod 2), unbounded runs make the count ill-defined. Restricting to simple runs breaks the injectivity argument.
5. **Position-dependent addresses or two heads.** If a = a(q, p), or with two heads, IP is computable with O(1) states (read x_i and y_i = x_{n+i} together). A hard function needs a different cut structure: for example, IP composed with a pairing that no small family of "head + address" maps can align, or an E^NP language via Paper 1.

## Credits

- Crossing-set (frontier) construction: C. Kapoutsis, *Removing bidirectionality from nondeterministic finite automata*, MFCS 2005.
- Nondeterministic-cover lower bounds for crossing structures: H. Klauck and S. Podder, *New bounds for the garden-hose model*, arXiv:1412.4904, which gives tight Θ(n) for IP in that model.
- Garden-hose model: Buhrman, Fehr, Schaffner and Speelman, arXiv:1109.2563.
- Crossing sequences: Hennie, Rabin and Shepherdson.
- Lindsey's lemma: folklore; Chor–Goldreich 1988.
- The motivating open problem is from Paper 1 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), an AI-generated, unverified manuscript.

Authored by AI; not verified by humans.
