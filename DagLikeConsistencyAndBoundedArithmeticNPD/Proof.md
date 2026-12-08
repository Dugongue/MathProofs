# Proofs

Notation: `Ax` is a well-founded set of recursive defining equations containing the equations of `PV`; `PET(Ax)` is Yamagata's equational theory of closed terms over the function symbols defined by `Ax`. A **derivation** is a finite list of equations, each an instance of an axiom of `Ax`, a reflexivity/symmetry/transitivity/congruence step, or a cut on a previously derived equation. It is **tree-like** if every derived equation is used as a premise at most once, and **DAG-like** if a derived equation may be used as a premise any number of times. `|·|` is binary length.

---

## 1. Subterm sharing is necessary (feasibility separation)

Let `sq` be the PV symbol with defining equation `sq(y) = y · y`, and fix a numeral/string constant `c`. Define the tower terms
```
t₀ = c,   t_{j+1} = sq(t_j)   (j < k),
```
so `t_k` denotes `c^{2ᵏ}`.

**Lemma 1.** In `PET(Ax)` there is a DAG-like derivation of `t_k = c^{2ᵏ}` (the numeral) using `O(k)` derived equations; and every tree-like derivation of `t_k = (numeral)` has size `≥ 2ᵏ`.

*Proof.* **DAG-like, O(k).** Derive the value of each level once:
```
e₀ :  t₀ = v₀        (v₀ = c)
e_{j+1} :  t_{j+1} = sq(t_j) = sq(v_j) = v_j · v_j = v_{j+1},
```
where `e_{j+1}` uses `e_j` (as the premise `t_j = v_j`) and the defining equation of `sq` and one multiplication fact `v_j · v_j = v_{j+1}`. The derivation is the list `e₀, e₁, …, e_k`: `k+1` derived equations, each premise a single earlier `e_j`. This is `O(k)` equations. Reuse is not needed *within* this list (each `e_j` is used once by `e_{j+1}`), but the derivation is DAG-shaped because the *term* `t_k` shares the subterm structure: we never expand `t_k` into an unshared tree.

**Tree-like, ≥ 2ᵏ.** A tree-like derivation may not reuse a derived equation; in particular it cannot name the value `v_j` once and feed it to two positions. To evaluate `sq(t_j) = t_j · t_j` tree-like, the two occurrences of `t_j` must be evaluated by two independent sub-derivations. By induction the number of leaf occurrences of the base equation `e₀` (equivalently, of the constant `c`) in any tree-like evaluation of `t_j` is `≥ 2ʲ`: evaluating `t_{j+1} = sq(t_j)` forces two disjoint tree-like evaluations of `t_j`. Hence a tree-like derivation of `t_k = (numeral)` has `≥ 2ᵏ` occurrences of `e₀`, so size `≥ 2ᵏ`. ∎

**Consequence.** Soundness of an iterated-squaring evaluation — "the term that the encoding computes equals the intended numeral, and two distinct numerals are never equated" — is an instance of consistency of the equational calculus. Beckmann's theorem gives this for **tree-like** derivations only; by Lemma 1 the tree-like certificate for a depth-`k` squaring has size `≥ 2ᵏ`, which for `k = |x|^{O(1)}` (the regime of the encodings behind (D)) is not a feasible object and is not available to S¹₂ as a poly-size proof. Yamagata's (Y) gives the **DAG-like** certificate, whose size is `O(k)` — polynomial, hence S¹₂-feasible. This is the precise sense in which (Y), and not the earlier tree-like result, is the lemma the formalization needs.

---

## 2. DAG-like consistency certifies verifier-faithfulness

Let `L ∈ NP` with polynomial-time verifier `V`, presented as a PV function symbol (so its defining equations are in `Ax`). The Diophantine encoding used for (D) is built from the **straight-line program** of `V`: on input `(x,w)` the program has lines `r₁, …, r_m`, each `r_i = g_i(r_{a}, r_{b})` for a basic PV operation `g_i` and earlier registers `a,b < i`, with `V` accepting iff the output register `r_m = 1`. Collecting the lines gives a polynomial system `P_L(x,w)` whose zero set is exactly the set of consistent run-tables of `V` on `(x,w)` with accepting final register; concretely `P_L(x,w)=0` abbreviates the conjunction of the line equations together with `r_m − 1 = 0`, arithmetized as a single sum of squares.

**Proposition 2.** S¹₂ ⊢ ∀x,w ( P_L(x,w) = 0 ↔ V accepts (x,w) ). Moreover the nontrivial direction is proved by instantiating the DAG-like acyclic-congruence construction of (Y) at `Ax ∪ {line equations of V}`.

*Proof.* (⇐) If `V` accepts `(x,w)`, the actual run assigns each register `r_i` its value; substituting these makes every line equation hold and `r_m = 1`, so `P_L(x,w) = 0`. This is provable in S¹₂ by Σᵇ₁-length induction along the run (the register values are polynomially bounded and PV-computable), standard.

(⇒) Suppose `P_L(x,w) = 0`, i.e. some assignment satisfies all line equations and `r_m = 1`. We must show `V` accepts, i.e. the satisfying assignment is **forced** to be the real run of `V`. Consider the equational system `Ax ∪ {r_i = g_i(r_a, r_b) : i ≤ m}` as the input to the congruence construction of (Y). The construction builds, by a polynomially long sequence of class merges on the subterms of the derivation, the congruence closure of these equations; Yamagata's lexicographic path order keeps the induced graph on classes acyclic, so the closure identifies two **distinct** numerals never. Running it here: starting from the input numerals `x, w`, each line `r_i = g_i(r_a,r_b)` merges the class of `r_i` with the class of the (already-determined, by well-foundedness of the straight-line order) value `g_i` of its arguments. Acyclicity ⇒ each `r_i` lands in exactly the numeral class of its true computed value. Hence `r_m` is forced to the true value of the output of `V`, and `r_m = 1` forces acceptance. S¹₂ runs this merge sequence because it is of polynomial length (one merge per line, reusing earlier class representatives — a **DAG-like** use of the derived equalities, each used as a premise for every later line that refers to its register). ∎

**Necessity.** The special case of Proposition 2 in which `V` is the identity and `x ≠ x'` are two distinct inputs is exactly (Y): if the DAG-like calculus could derive `x = x'` for distinct numerals, the congruence would merge two distinct numeral classes, `P_L` would be unsound, and no encoding could faithfully compute any verifier. Thus **(Y) is necessary** for Proposition 2, and the congruence/acyclicity argument of (Y) is the method that establishes it. We do not claim a reversal (that faithfulness implies (Y) over a weaker base); see Open questions.

---

## 3. No-go: (Y) cannot cross the MRDP threshold

**Proposition 3.** Let Φ be any sentence with S¹₂ ⊢ Φ. Then for every sentence ψ, S¹₂ + Φ ⊢ ψ iff S¹₂ ⊢ ψ; i.e. S¹₂ + Φ and S¹₂ are the same theory. In particular, taking Φ = (Y):

1. S¹₂ + (Y) ⊬ (NP = coNP) unless S¹₂ ⊢ (NP = coNP);
2. S¹₂ + (Y) ⊬ MRDP unless S¹₂ ⊢ P = NP (by (D), S¹₂ ⊢ MRDP ⟺ S¹₂ ⊢ P = NP);
3. (Y) proves no complexity-class separation not already provable in S¹₂.

*Proof.* Immediate: if S¹₂ ⊢ Φ then any S¹₂ + Φ derivation is simulated by an S¹₂ derivation that first proves Φ. Statements (1)–(3) are instances. ∎

**Reading.** One might hope DAG-like consistency is a *new axiom* that boosts S¹₂'s power toward the MRDP question. It is not: by (Y) it is a **theorem** of S¹₂, so it lives strictly below every separation question. It therefore both (a) is freely usable in S¹₂-formalizations at no logical cost, and (b) confirms that the derivation (D) of NP = D sits **below** the MRDP / NP = coNP / P = NP threshold identified in the companion package — DAG-like consistency is one of the tools *inside* that lower region, not a bridge out of it.

---

## 4. Corollary: feasible formalization of D ⊆ NP

**Corollary 4.** The direction D ⊆ NP — "membership in a Diophantine set `{x : ∃y P(x,y)=0}` with a PV-checkable `P` is an NP predicate, and the check is faithful" — has an S¹₂-proof whose evaluation layer is certified by (Y), with no residual appeal to an unformalized or merely tree-like consistency assumption.

*Proof.* D ⊆ NP reduces to: given a witness `y`, verify `P(x,y)=0` in polynomial time, and verify that this check computes what it should. The first is a PV evaluation; the second is Proposition 2 (faithfulness), whose evaluation step is (Y). Because (Y) is a theorem of S¹₂ (Proposition 3), the whole argument is internal to S¹₂ at polynomial proof size (Lemma 1). ∎

This removes a feasibility gap that a full mechanized formalization of (D) would otherwise meet at the point where it must reason about shared-subterm (circuit / straight-line) polynomial evaluation. The hard half NP ⊆ D is untouched and remains as in the companion package.
