# Composition theorems and the decidability table for theories, structures, logics and groups

**Status: informal, not independently audited.** No literature source was opened for this package. Every literature claim is marked *recalled, not opened*. Everything else is proved in `Proof.md`, or labelled open or conjecture.

## Setting
A problem is a set of sentences, or of words, under a Gödel numbering: the first-order (FO) or monadic second-order (MSO) theory of a structure or class, the theorems of a modal logic, or a decision problem of a finitely presented group. An operation C takes a pair of inputs to a result. Write D for decidable and U for undecidable. The six **cells** are UU→D, UU→U, DU→D, DU→U, DD→D, DD→U. For an operation C, the **table** T(C) is the set of cells that occur. A cell is *forced* if the other outcome in its row never occurs, *forbidden* if it never occurs, and *free* if both outcomes in its row occur.

Two properties of an operation:
- **Composition (FV).** There is a computable map that sends each sentence φ to finitely many sentences ψ_i about the left input, χ_j about the right input, and a Boolean function β, such that φ holds in M C N iff β(truth values of the ψ_i in M and the χ_j in N). Feferman–Vaught reduction sequences are the standard example.
- **Recovery (Rec).** For every pair (M, N), Th(M) ≤_m Th(M C N) and Th(N) ≤_m Th(M C N). The reductions may depend on the pair.

## Main theorems

**Theorem 1 (two-bit law).** (a) FV implies Th(M C N) ≤_tt Th(M) ⊕ Th(N), uniformly. So DD→D is forced, and the same holds for theories of classes. (b) Rec forces the two U-rows: DU→D and UU→D are forbidden. (c) FV and Rec together give the **rigid table** {UU→U, DU→U, DD→D}, with deg Th(M C N) = deg(Th M ⊕ Th N). The four combinations of the two bits give four table shapes. In each shape, every cell that the bits do not force is realised by a natural operation (instance table below).

**Theorem 2 (cross-relation dichotomy).** Let X and Y be infinite sets and R ⊆ X × Y. Define the operation C_R on structures M with universe X and N with universe Y (disjoint signatures) by C_R(M,N) = (M ⊔ N, P_X, P_Y, R), the marked disjoint sum plus R.
(a) Suppose R has finitely many distinct rows (equivalently, R is a finite union of rectangles A_i × B_i). If the A_i and B_i are ∅-definable in M and N, then Th(C_R(M,N)) ≤ Th(M) ⊕ Th(N). So DD→D is forced, and since Rec always holds the table is rigid.
(b) Suppose R has infinitely many distinct rows. Then there are M and N with decidable theories such that C_R(M,N) interprets (ℕ,+,×). So DD→U is realised, with degree at least 0^(ω).
The key lemma is a Ramsey statement: infinitely many distinct rows give an infinite induced matching, co-matching or half-graph (in one of its two orientations).

**Corollary 2.1 (joint expansion).** Take two structures on the same infinite universe and let J be the structure with both signatures. J is C_Δ for the diagonal Δ, so Rec holds and DD→U is realised. Examples: (ℕ,S) and (ℕ,×) give arithmetic. The interface is exactly one bijection between the two factors, which is a cross relation with infinitely many rows.

**Theorem 3 (no arithmetical bound for interface operations).** There are two structures with decidable theories on the same universe ℕ ⊔ P(ℕ) whose joint expansion has the theory of full second-order arithmetic: two-sorted S1S (decidable by Büchi, *recalled, not opened*) and (ℕ,×) plus a pure sort. FV operations stay at most the join. The proposal "closure operations reach at most the jump" is therefore not a bound for operations on structures: such operations need not be functionals on theories. Lemma: if C is FV, then Th(M C N) depends only on (Th M, Th N). Joint expansion fails this.

**Theorem 4 (the boundary depends on the logic).** For FO, the Cartesian product of structures is a generalised product, so DD→D is forced (Feferman–Vaught, *recalled, not opened*). This holds for classes too. It implies that the FO theory of the class of finite grids is decidable, because the FO theory of finite paths is. For MSO, the disjoint sum still has a composition theorem (*recalled, not opened*: Shelah, Courcelle), but the Cartesian product realises DD→U, both for (ℕ,S)□(ℕ,S) and for the class of finite paths × finite paths (grids). The undecidability of MSO on grids is proved here by a direct Turing-machine encoding. Reason: MSO set variables on the product range over arbitrary cross relations, which is the situation of Theorem 2(b).

**Theorem 5 (intersection of theories).** (a) Complete theories: the table is rigid. A separating sentence σ gives φ ↦ (σ→φ). (b) Arbitrary theories: if some sentence separates T1 from T2, both are recoverable. So UU→D needs T1 ∪ T2 consistent. It is realised by *Stone complementarity*: T1 = Cn{r ∨ p_n : n ∈ K}, T2 = Cn{¬r ∨ p_n : n ∈ K}, and T1 ∩ T2 is pure logic. (c) Disjoint vocabularies never erase. If T2 contains an L2-sentence ψ such that ¬ψ has an infinite model, and T1 has only infinite models, then φ ↦ φ ∨ ψ reduces T1 to T1 ∩ T2. This differs from sets, where (A⊕∅) ∩ (∅⊕B) = ∅: disjunction puts the information back together.

**Theorem 6 (union of theories, disjoint signatures).** (a) DD→U occurs even for complete inputs. Th(ℤ,+,0) ∪ Th(ℤ,·) is undecidable, because ℤ is a model and one applies Tarski–Mostowski–Robinson. Both inputs are decidable: Presburger, and FV for weak powers (*recalled, not opened*). (b) Rec holds when T1 has only infinite models and T2 has an infinite model. (c) Inconsistency collapse gives UU→D and DU→D. So all six cells occur, and on stably infinite inputs the table is {UU→U, DU→U, DD free}. For quantifier-free fragments of stably infinite theories the table is rigid (Nelson–Oppen, *recalled, not opened*).

**Theorem 7 (modal logics).** For Kripke-complete L1 and L2, both the fusion L1⊗L2 and the product L1×L2 are conservative over each factor (proved: product frames are fusion frames). So Rec holds for both. The fusion is also FV (decidability transfers: Kracht–Wolter and Fine–Schurz, *recalled, not opened*), so its table is rigid. The product is Rec only: K×K and S5×S5 are decidable (Gabbay–Shehtman, *recalled, not opened*), while (K×K)×K = K³ is undecidable (Hirsch–Hodkinson–Kurucz, *recalled, not opened*). That is DD→U.

**Theorem 8 (groups: embedding and retract law; exact double formula).**
(a) If G embeds computably in C(G,H), then the word problem (WP) and the subgroup membership problem for G reduce to those of C(G,H).
(b) If G is a computable retract of C(G,H), then the conjugacy problem (CP) and the Diophantine problem (DP) also reduce.
(c) For a double D = G *_A G with A finitely generated: WP(D) ≡_T WP(G) ⊕ MP_G(A), where MP_G(A) is membership in A. With G = F₂×F₂ and A a Mihailova subgroup this gives DD→U for amalgamation.
(d) Quotient constructions erase: there are pushouts over a free group of two groups with undecidable WP that are trivial (UU→D).

**Theorem 9 (erasure, in this setting).** Every UU→D instance found falls into one of four mechanisms:
- collapse: an inconsistent union, empty relations in a product, or an absorbing pure logic;
- complementarity: Stone complementarity for ∩ of theories, or cycles of lengths in K versus the complement of K under unmarked ⊔;
- saturation: field closures, or a compositum reaching a real closed or algebraically closed field;
- quotient: group pushouts or abelianisation.
In each case Rec fails, and this is necessary. Whether a mechanism-free erasure exists is open.

## Instance table (operation × cells)
Legend: F-D / F-U = row forced D / forced U; free = both outcomes occur; ? = open.

| Operation (problem) | bits | UU row | DU row | DD row |
|---|---|---|---|---|
| marked disjoint sum, ordered sum with markers (FO Th) | FV+Rec | F-U | F-U | F-D |
| unmarked disjoint union of graphs (FO Th) | FV | free (cycles K / complement of K) | free | F-D |
| direct product of relational structures (FO Th) | FV | free (complementary empty relations) | free | F-D |
| direct product of groups (FO Th) | FV | ? | ? | F-D |
| product of connected rings, e.g. two fields (FO Th) | FV+Rec | F-U | F-U | F-D |
| C_R with finitely many rows (FO Th) | FV+Rec | F-U | F-U | F-D |
| C_R with infinitely many rows / joint expansion (FO Th) | Rec | F-U | F-U | free (arithmetic; (ℝ,+,·) together with < is decidable) |
| Cartesian product, MSO (single structure or class) | Rec, no FV | F-U | F-U | free (paths, grids) |
| intersection of complete theories | FV+Rec | F-U | F-U | F-D |
| intersection of arbitrary theories | FV | free (Stone) | free (pure logic) | F-D |
| union, disjoint signatures (FO) | neither | free (inconsistency) | free | free (Presburger ∪ Th(ℤ,·)) |
| union, stably infinite (FO) | Rec | F-U | F-U | free |
| union, quantifier-free, stably infinite | FV+Rec | F-U | F-U | F-D (Nelson–Oppen, recalled) |
| fusion of modal logics | FV+Rec | F-U | F-U | F-D (recalled) |
| product of modal logics | Rec | F-U | F-U | free (K×K vs K³, recalled) |
| group ×, * (WP, CP) | FV+Rec | F-U | F-U | F-D |
| group × (subgroup membership) | Rec | F-U | F-U | free (F₂×F₂, Mihailova, recalled) |
| amalgam / HNN (WP) | Rec | F-U | F-U | free (double of F₂×F₂) |
| pushout over a free group (WP) | neither | free (trivial pushout) | free | free (amalgams) |
| semidirect product with ℤ/2 (CP) | neither | ? | free (Collins–Miller, recalled) | free (recalled) |
| algebraic / real / p-adic closure (unary, FO Th) | saturation | — | U→D forced | D→D |
| field compositum in ℚ̄ (FO Th) | absorbing top ℚ̄ | UU→U (number fields, recalled); UU→D ? | free (ℚ(i)·R_alg = ℚ̄) | DD→D; DD→U ? |
| field intersection in ℚ̄ (FO Th) | — | UU→U; UU→D ? | DU→U (ℚ(√2) ∩ R_alg); DU→D ? | DD→D; DD→U ? (R ∩ R′) |

## New instances and predictions
- The cross-relation dichotomy (Theorem 2). It is an exact criterion, for one natural family of operations, separating Feferman–Vaught operations from interface operations.
- Joint expansion reaching second-order arithmetic: an interface operation on decidable inputs that goes past every arithmetical level.
- The FO theory of finite grids is decidable, obtained from the class version of the composition law. The MSO theory of the same class is not.
- Erasure by Stone complementarity in the intersection of theories, and the fact that disjoint vocabularies never erase there.
- WP(G *_A G) ≡_T WP(G) ⊕ MP_G(A).
- For the full FO theory, the product of connected rings is rigid. For existential problems it is an intersection.

## Open
- UU→D and DD→U for compositum and intersection of algebraic fields. Conjecture: the intersection of two distinct real closures realises DD→U.
- The U-rows for direct products of groups under FO theory.
- A general converse to Theorem 1(a) outside the C_R family.
- Erasure without collapse, complementarity, saturation or quotient.

## Credits
Feferman–Vaught; Mostowski (weak powers); Shelah and Courcelle (MSO composition); Büchi; Presburger; Tarski–Mostowski–Robinson; Nelson–Oppen; Kracht–Wolter; Fine–Schurz; Gabbay–Shehtman; Hirsch–Hodkinson–Kurucz; Mihailova; Novikov–Boone; Collins–Miller; J. Robinson; Ax–Kochen–Ershov. All are *recalled, not opened*. Much of the abstract layer is folklore. The new weight is in the dichotomy, the four-shape classification and the instances.
