# FunctionalConstantDepthRung

A ladder of *functional* lower-bound statements for the Hamiltonian-cycle polynomial HC_m (or the permanent) on the Boolean cube. A functional circuit only has to agree with the polynomial on {0,1}ⁿ. For each rung we give its exact Boolean meaning and its status, and we identify the lowest rung that is open: constant-depth arithmetic circuits over F_p with p odd, or over Q. At that rung the formal lower bound is already known (Limaye–Srinivasan–Tavenas; Forbes), and the functional version is exactly an AC⁰[MOD_p, MOD_{p−1}] lower bound (AC⁰[6] for p = 3), or a TC⁰ lower bound over Q.

**Status: written proof, not independently audited.** No new lower bound is claimed. All the rungs marked OPEN remain open.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Constant-depth functional circuits over F_p equal AC⁰[MOD_p, MOD_{p−1}] up to polynomial size and constant depth factor (AC⁰[2] for p = 2, AC⁰[6] for p = 3) | PROVED (key identity: Agrawal–Allender–Datta; folklore in substance) |
| 2.1 | Constant-depth functional circuits over Q contain TC⁰ (via Lagrange interpolation); with polynomial-bit constants they are contained in TC⁰ | PROVED (standard ingredients) |
| 3.1 | ⊕DHC needs depth-d AC⁰[2] size 2^{m^{Ω(1/d)}}, so the constant-depth rung over F_2 is settled | KNOWN by composition (Razborov–Smolensky + VNP-completeness of HC); proof written |
| 3 | Ladder table: multilinear / ROABP / depth 3 / constant depth / depth log n/log log n / formulas and polynomial degree / degree n^{1+ε} / general | each rung marked KNOWN / OPEN with its Boolean meaning |
| 4.1 | Lowest open rung: constant depth over F_p (p odd) or Q. R2_p ⇔ #DHC mod p ∉ AC⁰[MOD_p, MOD_{p−1}]; R2_3 ⇒ EXP ⊄ AC⁰[6]; R2_Q ⇒ EXP ⊄ TC⁰ | reductions PROVED; rungs OPEN |
| 4.1(c) | At constant depth the formal counterpart is known, so all that remains is the formal-to-functional passage | PROVED from cited results |
| 4.1(e) | The Boolean-to-arithmetic simulation at this rung is polynomial, so any superpolynomial rate suffices; the quasi-polynomial Hexagon rate is not the obstacle here | PROVED |
| 4.2 | Over F_3 the rung lies in the AC⁰[2,3] territory of known weak-PRF candidates, so a natural proof there would break them | CONJECTURAL / reported |

## Known versus new

Known and cited: the F_3 MOD_2 identity and "finite fields at constant depth give ACC⁰" (Agrawal–Allender–Datta); interpolation of symmetric functions (as in Forbes–Kumar–Saptharishi Lemma 3.2); Razborov–Smolensky; Valiant's VNP-completeness of HC; LST 2021 and Forbes 2024 formal constant-depth bounds; Raz's multilinear bounds; FKS functional depth-3/depth-4 bounds; Grigoriev–Razborov; Williams, Murray–Williams and Chen–Lyu–Williams ACC⁰ bounds; TC⁰ iterated arithmetic (Hesse–Allender–Barrington). Not found in the literature as stated: the ladder table for HC/perm and the identification of the lowest open rung as the formal-versus-functional gap at constant depth in odd characteristic or characteristic 0.

## Weakest step

Theorem 1.1, direction arithmetic ⇒ Boolean: products of nonzero residues are handled through discrete logarithms mod p − 1 and MOD_{p−1} counting with constant padding. The LST/Forbes exponents are used only as "superpolynomial", and their transfer to HC uses projections, which preserve depth.

## Open questions

1. R2_3: does #DHC mod 3 (or perm mod 3) need superpolynomial constant-depth arithmetic circuits over F_3 on the cube? Equivalently, is it outside AC⁰[6]?
2. R2_Q: the same over Q, equivalently #DHC ∉ TC⁰.
3. The exact lowest open depth: depth 3 is known (FKS, Grigoriev–Razborov), and so is homogeneous depth 4 with bounded individual degree. Which fixed depth is the first open one over F_3?

## Credits

Agrawal, Allender, Datta; Forbes, Kumar, Saptharishi; Razborov; Smolensky; Valiant; Bürgisser; Limaye, Srinivasan, Tavenas; Forbes; Raz; Yehudayoff; Grigoriev; Williams; Murray; Chen; Lyu; Hesse; Barrington; Valiant, Skyum, Berkowitz, Rackoff; Spira; Boneh, Ishai, Passelègue, Sahai, Wu; Razborov, Rudich.
