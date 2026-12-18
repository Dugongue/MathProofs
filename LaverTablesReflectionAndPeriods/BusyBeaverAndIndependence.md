# Laver tables, busy beaver values and independence

Sources crossed:

- Roger Hu (AI-generated preprint, unreviewed), *Classical Laver tables and the Wholeness Axiom*, https://github.com/Rogerhu12/math-preprints (directory `laver-tables/`). Cited below as [Hu]. Note: the announcement says the repository contains Lean files; it contains none (only TeX and PDF).
- Elliot Glazer, *busy-beaver* repository, https://github.com/elliotglazer/busy-beaver (independence-count table, wiki revision 12674 numbering). Cited as [Gl]. Glazer's rows are used only as black boxes of the form "EFA + Con(T) proves that no T-proof assigns a numeral value to BB(n) for any n ≥ k_T".
- Classical: Laver (I3 ⇒ p_n → ∞), Dougherty (lower bound for the first n with p_n ≥ 32), Dehornoy (LD-systems), Gödel II, Kreisel–Lévy reflection, Kanamori (*The Higher Infinite*).

## 0. Conventions

- A_n is the classical Laver table on {1,…,2^n}; p_n is the period of its first row; σ(k) is the Σ⁰₁ sentence ∃n (p_n ≥ 2^k) (with the table included in the witness, as in [Hu, §Conventions]); LT := ∀k σ(k); q(k) := least n with p_n ≥ 2^k. Since p_n ≤ 2^n, q(k) ≥ k. Since p_{n+1} ∈ {p_n, 2p_n}, the set {k : σ(k)} is an initial segment of ℕ.
- W⁻ = ZF + WA₀, W⁺ = ZFC + WA₀, T_H = ZFC + {H(n) : n ≥ 1} (H(n) = "there is an n-huge cardinal", in Hu's measure form), U₁ = ZFC + ∀n∈ω H(n). "S" ranges over {W⁻, W⁺, T_H}.
- Γ is the set of true Π⁰₁ sentences; Th_Π1 = Γ.
- BB(m) is the maximum number of steps (halting transition counted) taken by an m-state, 2-symbol Turing machine that halts from blank tape. In PA: "BB(m) ≥ N" is the Σ⁰₁ formula ∃M∈Mach_m ∃t ≥ N HaltAt(M,t); "BB(m) ≤ N" is the Π⁰₁ formula ∀M∈Mach_m ∀t (HaltAt(M,t) → t ≤ N); "BB(m) = N" is their conjunction, which is both Σ⁰₂ and Π⁰₂. BB(1) = 1. PA proves ∀m ∃!N BB(m) = N (induction on finite sets of machines, using full induction for the Σ⁰₃ formula "for every subset X of Mach_m there is N bounding the halting times of the halting members of X").
- "T fixes no BB(n)" means: for no numeral N does T prove BB(n̄) = N̄.
- RFN_Σ1(T) is uniform Σ⁰₁ reflection ∀σ∈Σ⁰₁ (Prov_T(σ) → Tr_Σ1(σ)), with parameters.
- Hu's Theorem A (used): PA ⊢ LT ↔ RFN_Σ1(S) ↔ RFN_Π2(S) ↔ Con(S+Γ), and S, S' on the list have PA-provably the same arithmetic theorems. Hu's Theorem B (used): in PA + LT, if S (optionally + ¬LT, + Γ) proves a program g total, then for all large k there is a halting computation of g on k with code c, g(k) < c < q(k) − 1. Hu's Prop. "upper:zf" and "huge:bounds" (used once): ZF ⊢ ∀k (E(k+1) → σ(k)) by a single proof, and ZFC ⊢ ∀m,κ (H(m+2,κ) → E(m,κ)); hence ZFC + H(k+3) ⊢ σ(k).

---

## Result 1. Busy-beaver soundness dichotomy, and LT as "S proves no false lower bound on BB"

**Statement.** Let T be any recursively axiomatised theory interpreting EA (arithmetic translation verified in PA). Then PA proves:

(a) Con(T) ↔ ∀m,N [Prov_T(⌜BB(m̄) ≤ N̄⌝) → BB(m) ≤ N]  (T proves no false upper bound);

(b) RFN_Σ1(T) ↔ ∀m,N [Prov_T(⌜BB(m̄) ≥ N̄⌝) → BB(m) ≥ N]  (T proves no false lower bound);

(c) RFN_Σ1(T) ↔ ∀m ¬Prov_T(⌜BB(m̄) ≥ \overline{BB(m)+1}⌝)  (T never proves that BB(m) exceeds its true value; a single Π⁰₂ sentence).

Consequently, assuming Hu's Theorem A, for S ∈ {W⁻, W⁺, T_H}:

  PA ⊢ LT ↔ "S proves no false lower bound on any busy-beaver value" ↔ "for every m, S does not prove BB(m) > BB(m)",

while "S proves no false upper bound on any busy-beaver value" is PA-equivalent to Con(S), which by [Hu, §Consequences] does not imply LT over PA (if PA + Con(S) is consistent). So for a large-cardinal theory S, the lower-bound side of its busy-beaver knowledge carries exactly the Laver-table statement, and the upper-bound side carries strictly less.

**Proof.** Work in PA.

(a) ⇒: suppose T ⊢ BB(m) ≤ N while BB(m) > N. Then some M ∈ Mach_m halts at a time t > N. "HaltAt(M,t)" is a true Δ⁰₀ sentence, so by formalised Δ⁰₀-completeness T proves it, and T proves t > N; hence T ⊢ BB(m) ≥ t > N, contradicting T ⊢ BB(m) ≤ N. So T is inconsistent. ⇐: if T is inconsistent it proves BB(1) ≤ 0, which is false since BB(1) = 1.

(b) ⇒: "BB(m) ≥ N" is a Σ⁰₁ formula with free variables m, N; apply uniform reflection.

(b) ⇐ and (c) ⇐: suppose RFN_Σ1(T) fails: there is a Σ⁰₁ sentence σ = ∃x θ(x) (θ Δ⁰₀) with Prov_T(σ) and ¬σ. Let M_σ be the blank-tape machine that searches x = 0, 1, 2, … and halts on the first x with θ(x); the map σ ↦ M_σ is primitive recursive, and PA proves, uniformly in σ, Prov_PA(σ ↔ ∃t HaltAt(M_σ, t)). Let m be the number of states of M_σ and let N := BB(m) (exists by §0). Since σ is false, M_σ does not halt, so the Δ⁰₀ sentence "∀t ≤ N ¬HaltAt(M_σ,t)" is true and T proves it. From Prov_T(σ) we get T ⊢ ∃t HaltAt(M_σ,t), hence T ⊢ ∃t > N HaltAt(M_σ,t), hence T ⊢ BB(m) ≥ N + 1. This is a false lower bound, and it is exactly the forbidden sentence in (c). So the right-hand sides of (b) and (c) fail.

(c) ⇒ follows from (b) ⇒, since BB(m) ≥ BB(m)+1 is false.

The consequence for S: combine (b), (c) with Theorem A (LT ↔ RFN_Σ1(S)) and (a) with Hu's observation that PA + Con(S) ⊬ LT when PA + Con(S) is consistent. ∎

**Status.** (a)–(c) proved (unconditional, any T). The LT reading: proved assuming Hu's Theorem A.

**Credit.** Hu (Theorem A, the non-implication from Con(S)); busy-beaver formalisation conventions from Glazer's busy-beaver repository; classical Kreisel–Lévy reflection and Gödel II.

---

## Result 2. The whole busy-beaver function does not decide LT; LT is not a busy-beaver statement

**Statement.** Assume Hu's Theorem A (only the direction LT → Con(S + Γ) is used).

(a) PA + {BB(m) = N_m : m ≥ 1, N_m the true value} does not prove LT. Indeed this theory is deductively equivalent to PA + Γ, and PA + Γ ⊬ LT.

(b) If ZFC is Σ⁰₁-sound, then ZFC + Γ (equivalently ZFC plus all true busy-beaver values) does not prove LT. The same holds for ZF, T_H, W⁻, W⁺ in place of ZFC, each under its own Σ⁰₁-soundness. By contrast ZFC + I3 ⊢ LT (Laver) and U₁ ⊢ LT [Hu].

(c) If LT is true, then LT is not PA-equivalent to any Boolean combination of Σ⁰₁ sentences. In particular it is not PA-equivalent to any Boolean combination of statements "BB(m) = N", "BB(m) ≤ N", "BB(m) ≥ N", nor to the halting or non-halting of any single machine, nor to "T fixes no BB(n)" for any T and n.

(d) If LT is true and T is arithmetically sound (T ∈ {PA, ZFC, T_H, …}), LT is independent of T + Γ.

**Proof.** First, PA + all true BB values ≡ PA + Γ. Each true "BB(m) = N" is the conjunction of a true Σ⁰₁ sentence (PA-provable) and a true Π⁰₁ sentence, so it follows from PA + Γ. Conversely let π = ∀x η(x) be true Π⁰₁ and M the machine searching for a counterexample to η, with m states; let N = BB(m). M never halts, so the Δ⁰₀ sentence δ = "M has not halted by step N" is true and PA ⊢ δ. PA ⊢ (BB(m) ≤ N ∧ δ) → "M never halts" → π. So π follows from PA + {BB(m) = N}.

(a), (b). Let T ∈ {PA, ZF, ZFC, T_H, W⁻, W⁺} and suppose T + Γ ⊢ LT. By compactness and closure of Γ under conjunction, T + π ⊢ LT for one true Π⁰₁ sentence π. Choose S on Hu's list with T ⊆ S (T_H for ZFC and PA; W⁻ for ZF; S = T itself otherwise). PA proves LT → Con(S + Γ) (Theorem A), and PA ⊢ π → Tr_Π1(⌜π⌝) (Tarski biconditional for the fixed π), and Con(S+Γ) ∧ Tr_Π1(⌜π⌝) → Con(S + π). Hence T + π ⊢ Con(S + π), and since T ⊆ S (PA-verifiably), T + π ⊢ Con(T + π). By Gödel's second theorem T + π is inconsistent, so T ⊢ ¬π, a false Σ⁰₁ sentence. For T = PA this is impossible (PA is sound); otherwise it contradicts the Σ⁰₁-soundness hypothesis.

(c). Suppose PA ⊢ LT ↔ β, β a Boolean combination of Σ⁰₁ sentences σ₁,…,σ_r. Each true σ_i is PA-provable; each false σ_i has ¬σ_i ∈ Γ. So PA + Γ decides every σ_i correctly and therefore proves β (β is true since LT is). Hence PA + Γ ⊢ LT, contradicting (a). The listed busy-beaver statements are Boolean combinations of Σ⁰₁ sentences; "M halts" is Σ⁰₁; "T fixes no BB(n)" is Π⁰₁.

(d). Unprovability is (b). Non-refutability: ℕ is a model of the arithmetic part of T + Γ + LT. ∎

**Status.** Proved, assuming Hu's Theorem A (direction LT → Con(S+Γ)); (b) for set theories additionally assumes Σ⁰₁-soundness, as stated. (Note: without Hu, the classical fact is only that RFN_Σ1(T) has this property; Hu's theorem transfers it to a statement about finite tables.)

**Credit.** Hu (Theorem A; the paper's equation (neg) and its corollary "LT → Con(S + ¬LT + Γ)" already contain the special case T = S); Laver; Gödel II; busy-beaver encoding as in Glazer's repository.

---

## Result 3. LT against Glazer's independence table: it implies every row up to huge cardinals and no rank-into-rank row

**Statement.** Use the rows of Glazer's busy-beaver table as black boxes: for each listed theory T with count k_T, EFA + Con(T) ⊢ "T fixes no BB(n) for any n ≥ k_T".

(a) If T_H ⊢ Con(T), then PA + LT ⊢ "T fixes no BB(n) for any n ≥ k_T" (assuming Hu's Theorem A). This applies to PA (141), EFA (187), PRA/IΣ₁/RCA₀/WKL₀ (235), Z (219), Z₂ (245), KP (350), ZF/ZFC/NBG (159), the "n-Mahlo for each n" scheme (181), ZFC + Mahlo (352), + weakly compact (354), + subtle (315), + 0# (339), + Woodin (450), + huge (411). Rows of the form NF/BZ/Mac (132), NF + AxCount (170) are included provided T_H proves Con(NF) (it does if the Holmes–Wilshaw consistency proof is carried out in ZFC plus finitely many inaccessibles, which T_H supplies).

(b) Let U be any consistent r.e. theory whose arithmetic part proves LT. Then PA + LT ⊬ Con(U), and therefore PA + LT ⊬ "U fixes no BB(k_U)". This applies to U = ZFC + I3 (276) and ZFC + I0 (469) whenever they are consistent (Laver: ZFC + I3 ⊢ LT; I0 ⇒ I3). It applies to the Reinhardt (287, 336) and Berkeley (451, 516) rows provided ZF + a Reinhardt cardinal proves LT (Laver's argument run in ZF on the restriction j↾V_λ : V_λ → V_λ, λ the supremum of the critical sequence; we have not checked that the argument avoids choice, so for these rows (b) is conditional).

(c) If Con(ZFC + I3) is true, then PA + Con(ZFC + I3) ⊬ LT (assuming Theorem A). Hence, if ZFC + I3 is consistent, LT and Con(ZFC + I3) are PA-incomparable; equivalently (via Glazer's I3 row, which gives EFA ⊢ Con(ZFC+I3) ↔ "ZFC+I3 fixes no BB(276)") LT and "ZFC + I3 fixes no BB(276)" are PA-incomparable.

(d) PA + LT ⊢ RFN_Σ1(ZFC + H(m)) for each fixed m. With Result 1, LT implies that ZFC + "there is an m-huge cardinal" proves no false lower bound on any BB value, for every m; in particular the theory of Glazer's 411-state row is busy-beaver-sound under LT.

**Proof.** (a) LT gives RFN_Σ1(T_H) (Theorem A), hence Π⁰₁ reflection for T_H; Con(T) is a Π⁰₁ theorem of T_H, so PA + LT ⊢ Con(T); now apply the row. For the listed rows, T_H ⊢ Con(T): T_H ⊢ H(2); an (m+1)-huge κ with targets κ₀ < … < κ_{m+1} is m-huge with targets κ₀ < … < κ_m (project the ultrafilter), and κ_{m+1} = j^{m+1}(κ) is inaccessible and above the rank of the m-hugeness witness, so V_{κ_{m+1}} ⊨ ZFC + H(m). With m = 1, T_H ⊢ Con(ZFC + ∃ huge). The other large-cardinal rows are below a huge cardinal in the standard consistency hierarchy (ZFC + ∃ huge proves the consistency of ZFC with a Woodin, subtle, weakly compact, Mahlo, n-Mahlo for all n, or 0#; Kanamori), and the non-set-theoretic rows are interpreted in ZFC.

(b) If PA + LT ⊢ Con(U), then U (which proves LT and interprets PA) proves Con(U), so U is inconsistent by Gödel II. "U fixes no BB(k_U)" implies Con(U) (an inconsistent theory fixes every value), so it is not provable either.

(c) Con(ZFC + I3) is Π⁰₁; if true, Result 2(a) (PA + Γ ⊬ LT) gives PA + Con(ZFC+I3) ⊬ LT. Together with (b) this is incomparability.

(d) RFN_Σ1(ZFC + H(m)) is a Π⁰₂ sentence and T_H proves it (V_{κ_{m+1}} ⊨ ZFC + H(m), so every Σ⁰₁ theorem of ZFC + H(m) holds in V_{κ_{m+1}} and is upward absolute). Under LT, Theorem A gives RFN_Π2(T_H); instantiate at this sentence. Then apply Result 1(b). ∎

**Status.** (a), (d) proved assuming Hu's Theorem A and Glazer's row theorems (and standard large-cardinal facts for the specific rows). (b) proved for I3 and I0; conditional for Reinhardt and Berkeley as stated. (c) proved assuming Theorem A and the truth of Con(ZFC + I3).

**Credit.** Hu (Theorem A); Glazer, busy-beaver repository (row counts 132–516); Laver; Kanamori.

**Reading.** Measured by the independence table, LT sits strictly between the huge-cardinal rows and the rank-into-rank rows. It implies every row up to a huge cardinal but none from I3 upward. It is incomparable with the I3 row: neither "ZFC + I3 fixes no BB(276)" nor LT implies the other over PA.

---

## Result 4. Proof-length speed-up for the Laver instances σ(k)

**Statement.** Assume LT, Hu's Theorem B, and Hu's Propositions "upper:zf" and "huge:bounds". Let T be PA, ZFC, or ZFC + H(m) for a fixed m. Let ℓ_T(k) be the length of the shortest T-proof of σ(k̄) (finite, because σ(k) is a true Σ⁰₁ sentence). Then:

(i) for every function g that T_H proves total, ℓ_T(k) > g(k) for all sufficiently large k;

(ii) ZFC + H(k+3) proves σ(k̄) with a proof of length O(k) (unary numerals); U₁ and ZFC + I3 prove σ(k̄) with proofs of length O(k), using a fixed finite set of axioms.

So the natural Σ⁰₁ statements "the Laver period reaches 2^k" have short proofs from huge-cardinal axioms. Their ZFC proofs (and their proofs in ZFC + any fixed level of hugeness) are longer than every T_H-provably total function, for instance longer than F_{ε₀}(k), than the function that bounds witnesses of short ZFC proofs, and so on.

**Proof.** (ii) Fix the single ZF proof of ∀k (E(k+1) → σ(k)) and the single ZFC proof of ∀m,κ (H(m+2,κ) → E(m,κ)) from [Hu, Prop. upper:zf, Prop. huge:bounds]. Instantiate both at the numerals k̄ and \overline{k+1} and add the axiom H(\overline{k+3}). Only the numerals grow, so the length is O(k). U₁ proves H(k+3) from its single axiom by instantiation, and ZFC + I3 proves it as well (an I3 critical point is n-huge for every n), or one can use Laver's direct argument.

(i) Define B_T(ℓ) := max({0} ∪ {q(k) : some T-proof of length ≤ ℓ has conclusion σ(k̄)}). There are finitely many proofs of length ≤ ℓ, so the max is over a finite set. B_T is nondecreasing in ℓ.

*B_T is T_H-provably total.* The program computing B_T(ℓ) lists the T-proofs of length ≤ ℓ. For each conclusion σ(k̄) it searches n = 1, 2, … for p_n ≥ 2^k and returns the maximum of the q(k) found. T_H proves RFN_Σ1(T): for T = PA or ZFC, since T_H proves there is an inaccessible κ and V_κ ⊨ T; for T = ZFC + H(m), by the argument in Result 3(d). So T_H proves that each such σ(k̄) is true, hence that each search halts, hence that the program is total.

*Comparison.* Let g be T_H-provably total. Then g' := B_T ∘ g is T_H-provably total (compose the programs). By Theorem B applied to g', for all large k, B_T(g(k)) = g'(k) < q(k) − 1 < q(k). On the other hand, a T-proof of σ(k̄) of length ℓ_T(k) exists, so by the definition of B_T, q(k) ≤ B_T(ℓ_T(k)). Hence B_T(g(k)) < B_T(ℓ_T(k)), and since B_T is nondecreasing, ℓ_T(k) > g(k). ∎

**Status.** Conditional: on LT (a theorem of ZFC + I3, so it suffices that ZFC + I3 be Π⁰₂-sound) and on Hu's Theorem B; (ii) on Hu's Propositions upper:zf and huge:bounds, or on Laver for the ZFC + I3 version.

**Credit.** Hu (Theorems A/B, Propositions upper:zf and huge:bounds); Laver; the method is the standard witness-bound argument for speed-up (Gödel, Parikh), here applied to a natural combinatorial family.

**Remark.** Theorem B is asymptotically far stronger than Dougherty's lower bound (Dougherty: q(5) > A(9, A(8, A(8, 254))), i.e. Ackermann-level growth; Theorem B: q eventually dominates every T_H-provably total function). The two do not conflict. Theorem B is the unreviewed part of [Hu] carrying the most weight here.

---

## Result 5. Laver machines: totality independence, a small "cryptid", and BB lower bounds

**Statement.** There is a fixed Turing machine L with some absolute number c of states (we do not compute c) which, started on unary input k, computes A_1, A_2, … and their periods and halts exactly when it first finds n with p_n ≥ 2^k. It takes at least q(k) steps.

(a) PA ⊢ LT ↔ "L halts on every input". The Π⁰₂ sentence "L is total" is not provable in W⁻, W⁺ or T_H if T_H is consistent (Hu, Gödel II). If ZFC + I3 is consistent, it is not refutable in any of them either. So the totality of a single fixed small machine is independent of all three theories and provable in ZFC + I3.

(b) For every k there is a blank-tape machine L_k with ⌊log₂ k⌋ + c' states (c' absolute) that halts iff σ(k), and then only after at least q(k) steps. Hence BB(⌊log₂ k⌋ + c') ≥ q(k) whenever σ(k) holds, and under LT this holds for all k.

(c) (A "cryptid".) The fixed machine L₅ halts iff some Laver table has period ≥ 32. Its halting is provable in ZFC + I3 (Laver) and in ZFC + "there is an 8-huge cardinal" (Hu, k = 5). It is not known to follow from ZFC. If it halts, it runs at least q(5) > A(9, A(8, A(8, 254))) steps (Dougherty). Because PA proves every true Σ⁰₁ sentence, "ZFC proves L₅ halts" is equivalent to "L₅ halts", given Σ⁰₁-soundness of ZFC. The open question is therefore one of truth, not of strength.

(d) Under LT and Theorem B, for every T_H-provably total g, q(k) > g(k) eventually. Together with (b), every T_H-provably total function lies eventually below q, and q lies below k ↦ BB(⌊log₂ k⌋ + c'). Since q is ZFC + I3-provably total, this gives a natural computable function strictly between the T_H-provably total and the ZFC + I3-provably total functions.

**Proof.** Construction of L. For each n, fill A_n row by row from a = 2^n down to 1, using 2^n ⋆ b = b, a ⋆ 1 = a + 1, a ⋆ (b+1) = (a ⋆ b) ⋆ (a + 1). This recursion is well founded because a ⋆ b > a for a < 2^n (Laver; Dehornoy, *Braids and Self-Distributivity*, Ch. X). Then read the first return of row 1 to the value 2^n, which gives p_n [Hu, Introduction]. Compare it with 2^k (a unary counter of length 2^k). Each level costs at least one step, so halting time ≥ q(k).

(a) The equivalence holds by construction and is verified in PA. Unprovability: S ⊢ LT would give S ⊢ Con(S) via Theorem A [Hu, §Consequences]. Non-refutability: ZFC + I3 ⊢ T_H (an I3 critical point is n-huge for every n; Kanamori) and ZFC + I3 ⊢ LT. So T_H ⊢ ¬LT would make ZFC + I3 inconsistent. W⁻ and W⁺ have the same arithmetic theorems as T_H (Theorem A).

(b) Write k in binary with ⌊log₂ k⌋ + 1 states, one state per bit. Convert binary to unary with a fixed machine, then run L.

(c) Instantiate Result 4(ii) at k = 5: H(8) ⇒ E(6) ⇒ σ(5). Dougherty's bound gives the running time.

(d) Theorem B with g; (b); and Laver. ∎

**Status.** (a) proved, assuming Theorem A for the W^± parts and Con(ZFC + I3) for non-refutability. (b) proved, unconditional per k. (c) proved as a conditional statement (Hu's propositions for the 8-huge version). (d) conditional on LT and Theorem B. The constants c, c' are not computed (see open questions).

**Credit.** Hu; Laver; Dougherty; Dehornoy; BB conventions after Glazer's busy-beaver repository.

**Negative remark (why Laver gives no competitive BB records).** Even granting σ(5), the bound BB(c'') ≥ A(9, A(8, A(8, 254))) is useless as a record. Any plausible c'' for a machine that stores Laver tables runs to dozens of states, and BB(6) already exceeds 2↑↑↑5. Laver tables bear on BB through independence, not through numerical lower bounds.

---

## Result 6. Adding ¬LT changes nothing busy-beaver-wise

**Statement.** Assume Hu's equation (neg): PA ⊢ ∀b ∈ Sent_Π2 (Prov_{S+¬LT}(b) ↔ Prov_S(b)). Then PA proves:

(a) S + ¬LT and S prove exactly the same statements BB(m) = N, BB(m) ≤ N, BB(m) ≥ N, "M halts" and "M does not halt". So they have the same busy-beaver independence threshold.

(b) Con(S + ¬LT) ↔ Con(S), and the contradiction-search machines of S and S + ¬LT are PA-provably co-halting.

(c) LT → RFN_Σ1(S + ¬LT). So if LT is true, S + ¬LT is a consistent, Σ⁰₁-sound theory with false Σ⁰₂ theorems, and it proves no false busy-beaver lower or upper bound (Result 1). Its busy-beaver theory is not merely consistent but correct, even though it refutes a true statement about finite algebras.

**Proof.** (a) Each listed sentence is Π⁰₂ (Σ⁰₁ and Π⁰₁ sentences are trivially Π⁰₂, and BB(m) = N is a conjunction of Σ⁰₁ and Π⁰₁ sentences, which is Π⁰₂). Apply (neg). (b) Apply (neg) to 0 = 1. (c) For a Σ⁰₁ σ with Prov_{S+¬LT}(σ): by (neg), Prov_S(σ), and LT gives RFN_Σ1(S), so σ is true. ∎

**Status.** Proved assuming Hu's (neg) and Theorem A. (Hu states the reflection part; the busy-beaver reading is new.)

**Credit.** Hu (equation (neg), adapted from Löb's argument); Glazer (BB framing).

---

## Result 7. Explicit Π⁰₁ consequences of LT independent of ZFC, and their limits

**Statement.** Assume Hu's Theorem A.

(a) PA + LT ⊢ Con(T_H + π) for every true Π⁰₁ π (as a scheme over true π). In particular PA + LT proves the explicit Π⁰₁ sentences Con(T_H), Con(T_H + Con(T_H)), Con_n(T_H) for each n, and Con_ω(T_H) := ∀n Con_n(T_H).

(b) If T_H is consistent, Con(T_H) is unprovable in ZFC, and indeed in T_H. If moreover ZFC is Σ⁰₁-sound, it is not refutable in ZFC. So Con(T_H) is an explicit Π⁰₁ consequence of LT that is independent of ZFC. Equivalently, the contradiction-search machine for T_H (one machine, a fixed finite number of states) never halts under LT, and ZFC cannot decide this.

(c) Via the Matiyasevich–Robinson–Jones nine-unknown universal Diophantine representation, there is an explicit polynomial P_{T_H} ∈ ℤ[x₁,…,x₉] such that LT ⇒ P_{T_H} has no root in ℕ⁹. ZFC cannot prove this, and if ZFC is Σ⁰₁-sound it cannot refute it either. (Unknown counts over ℤ, ℚ and number fields: see DiophantineFormsAndReflection.md.)

(d) No set of Π⁰₁ consequences of LT, however large, implies LT over PA (Result 2(a)). Every arithmetic consequence of PA + LT is a theorem of ZFC + I3. So, among arithmetic statements, the Π⁰₁ shadow of LT lies strictly inside the theorems of ZFC + I3 and does not exhaust LT.

**Proof.** (a) Theorem A gives LT → Con(S + Γ). For fixed true π, PA ⊢ π → Tr_Π1(π), so PA + LT ⊢ Con(T_H + π) for every true π. For Con_n: induction on n inside PA + LT. If Con_n(T_H) holds, it is a true Π⁰₁ sentence, so Con(T_H + Con_n(T_H)) = Con_{n+1}(T_H). The induction formula is Π⁰₁ and PA has full induction, so PA + LT ⊢ ∀n Con_n(T_H).
(b) ZFC ⊆ T_H, and T_H ⊬ Con(T_H) by Gödel II. If ZFC ⊢ ¬Con(T_H), a Σ⁰₁ sentence, then by Σ⁰₁-soundness T_H would be inconsistent; but under the hypotheses Con(T_H) is true.
(c) Represent the r.e. set of codes of T_H-proofs of 0 = 1 by a nine-unknown Diophantine equation (Matiyasevich; Jones 1982, explicit). The same argument as (b) applies.
(d) Result 2(a), together with ZFC + I3 ⊢ LT. ∎

**Status.** Proved assuming Theorem A (and Σ⁰₁-soundness / consistency hypotheses as stated).

**Credit.** Hu; Gödel II; Matiyasevich–Robinson–Jones.

---

## Result 8. Source check of the parts of [Hu] used here

**Statement.** In the parts of [Hu] used above (Theorem A, the comparison proof and the "Consequences and limits" subsection, equation (neg), Theorem B with its program corollary, and Propositions upper:zf and huge:bounds as stated), we found no error in the steps we could check. We also found no inconsistency with the classical results (Laver; Dougherty; Kreisel–Lévy; Gödel II). Specifically:

1. RFN_Σ1 ↔ RFN_Π2 ↔ Con(S + Γ) is the classical Kreisel–Lévy equivalence. Hu's proof (negate the false instance; discharge finitely many Γ-premises) is correct.
2. "PA + Con(S) ⊬ LT if consistent" is correct: PA + LT ⊢ Con(S + Con(S)) ⊢ Con(PA + Con(S)).
3. Theorem B (domination) is consistent with S ⊬ LT: applied to g = q it would give q(k) < q(k) − 1, so S cannot prove q total, as required. It is consistent with U₁ ⊢ LT, which Hu himself notes as the boundary case. It does not contradict Dougherty's bound and greatly strengthens it asymptotically.
4. Equation (neg) with ¬LT added: S + Γ + ¬LT is consistent under LT, by Result 2 (S + π ⊢ LT would give S + π ⊢ Con(S + π)). This is consistent with Hu's claim LT → Con(S + ¬LT + Γ).
5. The hardest claims, namely the PA-verified equality of the arithmetic theorems of ZF + WA₀ and ZFC + {H(n)} (choiceless side), and the direction LT → RFN_Σ1(S) through finite "trials", were not re-derived here. Every result above that uses them is labelled.
6. The announcement says the repository contains Lean files. It contains none.

**Status.** Audit with no error found (partial: items 5 not re-derived).

---

## Ranking

1. **Result 4**: proof-length speed-up for σ(k). Every ZFC proof (and every proof in ZFC + a fixed level of hugeness) is longer than any T_H-provably total function, while huge-cardinal proofs have length O(k). Conditional on LT and Theorem B.
2. **Result 1**: busy-beaver soundness dichotomy (unconditional for every T). LT ⇔ "ZF + WA₀ proves no false lower bound on BB"; upper bounds carry only Con. Proved, given Theorem A.
3. **Result 2**: the complete BB function does not decide LT; LT is not equivalent to any Boolean combination of Σ⁰₁ or BB statements. Proved, given Theorem A.
4. **Result 3**: LT against Glazer's table: it implies all rows up to huge (411), implies no rank-into-rank row, and is PA-incomparable with the I3 row (276). Proved, given Theorem A and Glazer's rows; conditional for the Reinhardt and Berkeley rows.
5. **Result 5**: Laver machine. Its totality is independent of W^± and T_H; L₅ is a cryptid provable from an 8-huge cardinal with running time beyond Dougherty's bound; BB(⌊log₂ k⌋ + c') ≥ q(k). Proved or conditional as stated; constants not computed.
6. **Result 6**: S + ¬LT has the same, and under LT sound, busy-beaver knowledge as S. Given (neg).
7. **Result 7**: explicit Π⁰₁ consequences (Con_ω(T_H), a nine-unknown Diophantine non-solvability), independent of ZFC, which never imply LT.
8. **Result 8**: source audit. No error found in the parts used; the announced Lean files are absent.

## Open questions

- State count of a blank-tape machine that searches for a T_H-proof (or W⁻-proof) of 0 = 1. This is a schematic theory like Glazer's "n-Mahlo for each n" row (181). Under LT it gives a busy-beaver independence threshold for all three of Hu's theories at once. A count below 276 would place LT's guaranteed BB independence below the I3 row.
- Explicit constants c, c' for the Laver machine (Result 5). A register-machine version would suit Theorem B's own formalism.
- Uniform version of Theorem B: does q eventually dominate the diagonal F(k) = max{g_e(k) : e, d ≤ k, d a T_H-proof that program e is total}? [Hu]'s threshold depends on the proof, so Theorem B does not give this. A positive answer would make Result 4 effective.
- Does ZF + a Reinhardt cardinal prove LT (Laver's argument without choice)? A yes would make Result 3(b) unconditional for the Reinhardt and Berkeley rows.
- Characterise the Π⁰₁ consequences of PA + LT. Is it PA + {Con(T_H + π) : π true Π⁰₁ (in PA + LT)} in some uniform sense? Compare Beklemishev's analysis of the Π⁰₁ consequences of reflection.
- Is ℓ_ZFC(5) (Result 4) feasibly small? It is finite iff σ(5) is true, and no ZFC-independent route to σ(5) is known.

