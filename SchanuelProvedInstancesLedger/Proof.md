# Schanuel proved-instances ledger — derivations

**Status: PARTIAL (ledger of known cases with derivations). Schanuel's Conjecture remains open.** Nothing in this file is a new transcendence theorem. Each entry derives "SC holds at the tuple z" (or a stated fraction of it) from a published theorem, with the translation written out, and the e+π test is applied to every entry. The one structural contribution is the concatenation criterion (Proposition 2) and the resulting non-closure examples, which explain why the known instances cannot be combined into new ones.

Notation as in GenericSchanuelPropertyAndCountableFibres (sha d66abe2): td(z) = trdeg_Q Q(z, e^z), δ(z) = n − td(z); SC at z means δ(z) ≤ 0 when z_1..z_n are Q-linearly independent. Logarithms are fixed branches.

## 1. Two invariances

**Proposition 1 (rational change of coordinates).** If M ∈ GL_n(Q), then z is Q-linearly independent iff Mz is, and td(Mz) = td(z). Hence the set of tuples at which SC holds is GL_n(Q)-stable.

*Proof.* Linear independence is clear. Scale M to an integer matrix (scaling by a nonzero integer N changes neither statement: e^{Nz_i} = (e^{z_i})^N and e^{z_i} is algebraic over Q(e^{Nz_i})). For integral M with D = det M, e^{(Mz)_i} = ∏_j (e^{z_j})^{M_ij} and (e^{z_j})^D = ∏_i (e^{(Mz)_i})^{adj(M)_{ji}}; so Q(z, e^z) and Q(Mz, e^{Mz}) are algebraic over each other. ∎

**Proposition 2 (concatenation criterion).** For z ∈ C^n, z'' ∈ C^m, with F = Q(z, e^z), F'' = Q(z'', e^{z''}):

  td(z, z'') = td(z) + td(z'') − κ,  where κ := td(z) + td(z'') − trdeg_Q(F F'') ≥ 0,

and κ = 0 iff F and F'' are algebraically independent (free) over Q. Consequently, if SC holds at z and at z'' with surpluses s = −δ(z), s'' = −δ(z''), then SC holds at the concatenation iff κ ≤ s + s''.

*Proof.* F F'' = Q(z, z'', e^z, e^{z''}), so td(z, z'') = trdeg(F F''); the formula is the definition of κ, and κ ≥ 0 by subadditivity of transcendence degree for composita, with equality iff a transcendence basis of F together with one of F'' remains algebraically independent, i.e. F and F'' are free. Then δ(z, z'') = n + m − td(z) − td(z'') + κ = δ(z) + δ(z'') + κ. ∎

## 2. The ledger of proved instances

### I1. n = 1: every z ≠ 0 (Hermite–Lindemann)
*Derivation.* If z ≠ 0 and td(z) = 0, then z and e^z are both algebraic with z ≠ 0, contradicting Hermite–Lindemann (z algebraic nonzero ⇒ e^z transcendental). So td(z) ≥ 1 = n. **SC holds for n = 1, completely.**

### I2. Algebraic tuples (Lindemann–Weierstrass)
For α ∈ Q̄^n with Q-linearly independent coordinates: Lindemann–Weierstrass (Baker's form: e^{α_1}..e^{α_n} algebraically independent when the algebraic α_i are Q-linearly independent) gives td(α) = n exactly (the α_i contribute nothing). **SC holds, with equality.**

### I3. (iπ, π√D) for every integer D ≥ 1 (Nesterenko 1996)
*Derivation.* iπ and π√D are Q-linearly independent (one is purely imaginary and nonzero, the other real and nonzero). Q(iπ, π√D, e^{iπ}, e^{π√D}) = Q(i, √D, π, e^{π√D}) is algebraic over Q(π, e^{π√D}), which has transcendence degree 2 by Nesterenko. So td = 2 = n. **SC holds, with equality.** By Proposition 1, also at every Q-linear image, e.g. (aiπ + bπ√D, ciπ + dπ√D) with ad − bc ≠ 0. For D = 1 and D = 3 Nesterenko also gives Γ(1/4), resp. Γ(1/3), algebraically independent of π, e^{π√D}; these values are not of the form z or e^z for a natural extra coordinate, so they give no n = 3 instance.

### I4. Gelfond–Diaz: half of SC at (log a, b log a, ..., b^{d−1} log a)
Let a ∈ Q̄ \ {0, 1}, b ∈ Q̄ of degree d ≥ 2, and z = (log a, b log a, ..., b^{d−1} log a). The coordinates are Q-linearly independent (1, b, ..., b^{d−1} are, and log a ≠ 0). Q(z, e^z) ⊇ Q(a^b, ..., a^{b^{d−1}}), which has transcendence degree ≥ ⌊(d + 1)/2⌋ (Diaz 1989, improving Gelfond). SC predicts td(z) ≥ d. **Proved: δ(z) ≤ d − ⌊(d+1)/2⌋ = ⌊d/2⌋.** For d = 2 this is Gelfond–Schneider (td ≥ 1, SC needs 2): e.g. whether log 2 and 2^{√2} are algebraically independent is open.

### I5. Density-one integers: (log n, γ_1 log n, ..., γ_{r−1} log n) (arXiv 2612.00773, recent preprint)
Let 1, γ_1, ..., γ_{r−1} be algebraic and Q-linearly independent. For integers n ≥ 2 the tuple z(n) = (log n, γ_1 log n, ..., γ_{r−1} log n) is Q-linearly independent and Q(z(n), e^{z(n)}) is algebraic over Q(log n, n^{γ_1}, ..., n^{γ_{r−1}}). SC at z(n) is therefore *exactly* the algebraic independence of these r numbers, which the preprint proves for all n outside a set of density zero (for r = 2 the exceptions up to X number O(X log log X / log X), uniformly in γ_1). **SC holds at z(n) for density-one n; no particular n is settled** (as the preprint states). Status: cited, not re-verified here.

### I6. Very general tuples (GenericSchanuelPropertyAndCountableFibres, d66abe2)
Off a countable union of analytic hypersurfaces, td(z) = 2n. Theorem D there: no named tuple is reached.

### I7. Algebraic prefix plus very general tail
For α ∈ Q̄^k Q-linearly independent and w ∈ C^m outside N_m(K), K = Q(α, e^α): td(α, w) = k + 2m (Lindemann–Weierstrass for td(α) = k, then Theorem C of d66abe2 iterated). SC holds with surplus m.

### Family view: "a number field times one transcendental"
Tuples z = w·(b_1, ..., b_n), b ∈ Q̄^n Q-linearly independent, w ≠ 0. SC predicts td ≥ n. Known:

| w | b | td known | SC (needs n) |
|---|---|---|---|
| 1 (or any nonzero algebraic) | any | n (I2) | holds |
| iπ | (1, −i√D), n = 2 | 2 (I3) | holds |
| iπ | (1, √2), n = 2 | ≥ 1 (π transcendental; e^{iπ√2} = (−1)^{√2} transcendental by Gelfond–Schneider) | open: needs π, (−1)^{√2} algebraically independent |
| log a | (1, b, ..., b^{d−1}) | ≥ ⌊(d+1)/2⌋ (I4) | open for d ≥ 2 |
| log n, n integer | (1, γ_1, ..., γ_{r−1}) | r for density-one n (I5) | holds for density-one n |
| very general | any | n + 1 (Theorem B of d66abe2, sharp) | holds |

## 3. Non-closure: why the instances do not combine

**Example 1 (e and π).** (1) satisfies SC (I1, td = 1) and (iπ) satisfies SC (I1, td = 1). Their concatenation (1, iπ) is Q-linearly independent and td(1, iπ) = trdeg_Q Q(e, π). By Proposition 2, SC at (1, iπ) ⇔ κ = 0 ⇔ Q(e) and Q(π) are free ⇔ e and π are algebraically independent: **open**. So SC instances are not closed under concatenation even when one block is a single algebraic number.

**Example 2.** (iπ, π√D) satisfies SC with equality (I3) and (1) satisfies SC with equality (I1), but (1, iπ, π√D) satisfies SC iff e is algebraically independent of π, e^{π√D} — open.

**Example 3.** (log 2) and (log 3) satisfy SC (I1); (log 2, log 3) satisfies SC iff log 2 and log 3 are algebraically independent — open (Baker gives only linear independence of 1, log 2, log 3 over Q̄).

**General principle (Proposition 2).** Concatenating instances with equality (surplus 0) yields an instance iff the two fields are free over Q. Freeness of two fields generated by "named" exponential data is precisely the kind of statement no current method proves outside Nesterenko-type modular situations, Lindemann–Weierstrass and Baker; so the ledger cannot be grown by combination. Concatenating with a very general block always works (I7) because freeness is then automatic.

## 4. The transcendence test, entry by entry

| Number | SC instance that would settle it | Status |
|---|---|---|
| e + π, eπ | (1, iπ): gives e, π algebraically independent ⇒ both transcendental | open; known only that at least one of e + π, eπ is transcendental (they are the coefficients of (X − e)(X − π)) |
| e^e | (1, e): td(Q(e, e^e)) ≥ 2 | open |
| π^e | SC at a tuple containing iπ, 1, log π, e log π | open |
| log 2 · log 3 | (log 2, log 3) | open |
| e^π | Gelfond–Schneider: transcendental; Nesterenko: algebraically independent of π (I3, D = 1) | proved |
| π, e^π, Γ(1/4) | Nesterenko | proved (not an SC instance beyond I3) |

No entry of the ledger implies any "open" row: every instance I1–I7 is a translation of the cited theorem, and the open rows are exactly the concatenations that Proposition 2 shows to be equivalent to freeness statements not covered by those theorems.

## 5. Function-field side (what is proved there and why it does not transfer)

- **Differential/functional case**: Ax 1971 proves the full functional analogue (used in Theorem B of d66abe2); uniform and Ax–Schanuel generalisations (Shimura varieties, variations of Hodge structure: arXiv 1711.02189, 1712.05088, 2101.10938) are all functional.
- **Carlitz case**: by the Anderson–Brownawell–Papanikolas criterion and Papanikolas' t-motivic Galois theory, all algebraic relations among Carlitz logarithms of algebraic points are linear (Papanikolas 2008), the function-field analogue of the full "logarithms" part of SC. A recent preprint (arXiv 2612.00927) states the algebraic independence of e_C(1) and the Carlitz period π̃ for every q, including q = 2 left open by Denis — the function-field analogue of "e and π are algebraically independent". Cited, not re-verified.
- **Why no transfer**: these proofs replace transcendence questions by Frobenius difference equations (ABP criterion) and compute a motivic Galois group whose dimension equals the transcendence degree. The characteristic-zero analogue of that last step is Grothendieck's period conjecture, itself open and implying the relevant cases of SC; there is no characteristic-zero Frobenius twist on C to play the role of the difference operator. So a function-field instance gives a prediction and a template, not a proof, for the corresponding complex instance.

## 6. Verdict

Schanuel's Conjecture is proved for n = 1, for algebraic tuples, for the Nesterenko pairs (iπ, π√D) and their GL_2(Q)-images, for density-one integer families (log n, γ log n, ...) (recent preprint), and for very general tuples; at Gelfond–Diaz tuples about half of it is proved. Every other case, in particular every concatenation of two named instances, reduces by Proposition 2 to a freeness statement that is open (e and π; log 2 and log 3). No new instance is claimed.
