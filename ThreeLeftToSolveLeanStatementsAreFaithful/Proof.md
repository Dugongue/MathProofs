# Fidelity audit of the three Left to Solve Lean statements (2026-12-11)

Method: the merged statement files and merged proof files were read in full where they define or use the notions below. Nothing was compiled. Every claim about Lean is a claim about the source text.

---

## 1. Rosenfeld's generalization of Vizing's theorem

### 1.1 Source

Open Problem Garden, "A generalization of Vizing's Theorem?" (author: Rosenfeld). Conjecture: let H be a simple d-uniform hypergraph, and assume every set of d − 1 points is contained in at most r edges. Then there is an (r + d − 1)-edge-colouring such that any two edges sharing d − 1 vertices have distinct colours. The page adds that the case d = 2 is Vizing's theorem.

### 1.2 Lean statement

```
theorem main : ∀ (V : Type) [Fintype V] [DecidableEq V] (d r : ℕ) (E : Finset (Finset V)),
    2 ≤ d → (∀ e ∈ E, e.card = d) →
    (∀ T : Finset V, T.card = d - 1 → (E.filter fun e => T ⊆ e).card ≤ r) →
    ∃ c : Finset V → Fin (r + d - 1), ∀ e ∈ E, ∀ e' ∈ E, e ≠ e' → (e ∩ e').card = d - 1 →
      c e ≠ c e'
```

The proof file ends with `theorem OMA.disproof : ¬ (type_of% @OMA.S_opg_a_generalization_of_vizings_theorem.main)`. `type_of% @main` is the proposition `main` states, so the checked fact is exactly ¬main.

### 1.3 Clause-by-clause comparison

**Simple d-uniform hypergraph.** E is a `Finset` of `Finset V`, so an edge cannot occur twice: this is "simple". Every e ∈ E has `e.card = d`: d-uniform.

**Codegree.** For every T with |T| = d − 1, the number of e ∈ E with T ⊆ e is at most r. This is "every set of d − 1 points is contained in at most r edges".

**Palette.** `Fin (r + d - 1)` has r + d − 1 elements, since d ≥ 2 makes the natural-number subtraction exact. The colouring is a function on all finsets of V; only its restriction to E enters the conclusion. Any colouring of E extends to all finsets (send non-edges to colour 0, which exists because r + d − 1 ≥ 1). So the Lean existential is equivalent to the existence of an edge colouring.

**"Share d − 1 vertices".** For distinct d-sets e ≠ e', |e ∩ e'| ≤ d − 1. So "share at least d − 1 vertices" and "|e ∩ e'| = d − 1" agree for distinct edges, and the Lean clause `e ≠ e' → (e ∩ e').card = d - 1 → c e ≠ c e'` is the OPG condition.

**Finiteness.** Lean takes V finite. OPG does not say. A finite counterexample is a counterexample in any reading, so ¬main refutes the conjecture as stated on OPG.

**Range of d.** Lean assumes d ≥ 2. The excluded case d = 1 is true, so the restriction loses nothing.

*Lemma 1.1 (d = 1).* Let E be a set of singletons with codegree of the empty set at most r, that is |E| ≤ r. Distinct singletons share 0 = d − 1 vertices, so all edges must get distinct colours, and r + d − 1 = r ≥ |E| colours suffice. ∎

**d = 2.** The statement is Vizing's theorem for simple graphs: codegree of a vertex is its degree, conflicts are edges sharing a vertex, the palette has r + 1 colours. Hence any counterexample has d ≥ 3, consistent with the refutation below.

*Verdict: faithful.*

### 1.4 Parameters of the refutation, read from the proof

The proof works on words W = [n]^{D+1}. A word x gives the edge {(i, x_i) : i ≤ D} on the vertex set [D+1] × [n], so d = D + 1. Two distinct edges meet in d − 1 points iff the words differ in exactly one coordinate (`edges_inter`). A (d − 1)-set lies in an edge only if it is a facet of it, and the edges through a facet are the words of A on one line (`extend_codegree`); so the codegree is the maximum line load of A. In `grid_exists`:

- D + 1 = 2^128, n = 2^192, v = 2^189, w = 2^{192·D − 10}, so n^D = 1024·w;
- the line loads of A are below r = 6v = 3·2^190 = (3/4)·n;
- every independent set S ⊆ A (no two words at Hamming distance 1) has |S| ≤ m = 608·w;
- |A| ≥ 512·n·w (from |U| ≤ 2|A| with |U| = 1024·n·w).

Hence the conflict graph of A needs at least |A|/m ≥ 512n/608 = (16/19)·n colours, while r + d − 1 = (3/4)·n + 2^128 − 1. Since (16/19)/(3/4) = 64/57, the refutation exceeds the conjectured palette by a factor of about 1.12. The set A is obtained by a counting argument (`select_half`: fewer than half of all subsets of U are bad), with containers for independent sets supplied by `certificates`. No explicit A is given.

These numbers occur inside the proof of `grid_exists`. The statement of `grid_exists` is existential in D, n, r, m and A. So they are Lean-checked but are not the content of any checked statement (finding F1).

---

## 2. Superpermutations below Egan's bound

### 2.1 Source

Wikipedia, "Superpermutation": a superpermutation on n symbols contains every permutation of the n symbols as a contiguous substring. Egan's construction has length n! + (n−1)! + (n−2)! + (n−3)! + n − 3. The page reports the n = 7 improvements and says it is open whether similar shorter superpermutations exist for n > 7.

### 2.2 Lean statement

```
def IsSuperpermutation {n : ℕ} (s : List (Fin n)) : Prop :=
  ∀ σ : Equiv.Perm (Fin n), List.ofFn σ <:+: s
def eganBound (n : ℕ) : ℕ :=
  n ! + (n - 1)! + (n - 2)! + (n - 3)! + n - 3
theorem main : ∀ n : ℕ, 7 < n → ∃ s : List (Fin n), IsSuperpermutation s ∧ s.length < eganBound n
```

### 2.3 Comparison

- The alphabet is Fin n. A permutation σ is written as the word σ(0) σ(1) … σ(n−1), which is `List.ofFn σ`. As σ ranges over all of `Equiv.Perm (Fin n)`, these are exactly the n! words with each symbol once.
- `<:+:` is `List.IsInfix`: s = u ++ w ++ v. That is "contiguous substring".
- `eganBound n` parses as ((n! + (n−1)! + (n−2)! + (n−3)! + n) − 3). For n > 7 every subtraction is exact. It equals Egan's formula.
- "for every n > 7 there is one strictly shorter" is the universal reading of the open question. The other reading ("for some n > 7") is weaker and is implied.

*Verdict: faithful.*

### 2.4 The length of the Lean word (consistency check)

The proof assembles closed trails and connector cycles with `assembleFromTrails`, whose output length is exactly (sum of trail body lengths) + (2h − 1)·(number of cycles), with h = m − 1 and n = m + 2. The `GoodState` invariants give: total slices (m−1)!; 5·(short slices) = 2·(m−1)!; 40·(number of cycles) = (m−2)!. The body-length identity in `GoodState.toSuperperm` is (m−1)!·m((m+3)(m+1)+1) + 2·(short slices), and (m−1)!·m((m+3)(m+1)+1) = (m+2)! + (m+1)! + m!. Hence, for n ≥ 9,

  |s| = n! + (n−1)! + (n−2)! + (4/5)(n−3)! + (2n−7)(n−4)!/40,

and Egan(n) − |s| = (6n − 17)(n−4)!/40 + n − 3. For n = 8 the two base trails have body 23088 each and there is one connector cycle of length 5, so |s| = 46176 + 9 = 46185 < 46205. This agrees with the companion package SuperpermutationSubEganExactLength.

---

## 3. Bondy's conjecture

### 3.1 Source

arXiv 2606.03696 (Ma, Ning, Zhao), abstract and Conjecture 1: Bondy conjectured in 1980 that if G is a k-connected graph on n vertices with minimum degree at least (n + k(k−1))/(k+1), then for every longest cycle C of G, every path in G − V(C) has at most k − 1 vertices. The paper proves it for n ≥ 5k² + 7k.

### 3.2 Lean statement (formal-conjectures)

```
theorem bondy_conjecture :
    ∀ (k : ℕ), 1 ≤ k → ∀ (V : Type) [Fintype V] [DecidableEq V]
      (G : SimpleGraph V) [DecidableRel G.Adj], IsKConnected G k →
      ((Fintype.card V : ℝ) + k * (k - 1)) / (k + 1) ≤ G.minDegree →
      ∀ (a : V) (C : G.Walk a a), C.IsCycle → C.length = G.circumference →
      ∀ (u v : offWalk C) (P : (G.induce (offWalk C)).Walk u v), P.IsPath →
        P.support.length + 1 ≤ k
```
with `offWalk C = {v | v ∉ C.support}`.

### 3.3 The auxiliary notions, as used in the merged proof

- `IsKConnected G k` is a pair: `conn.1 : k < Fintype.card V` and `conn.2 : ∀ S : Finset V, S.card < k → (G.induce Sᶜ).Connected` (both projections are used this way in `degree_floor` and `conn_mono`). This is the standard definition: more than k vertices, and deleting fewer than k vertices leaves a connected graph.
- `G.circumference` unfolds to `sSup G.cycleLengths` in ℕ (`limit_of_longest`, `le_circumference`). For a finite graph the set is bounded, so the supremum is the length of a longest cycle; for an acyclic graph it is 0 and the hypothesis `C.IsCycle` is never met. "C.length = G.circumference" is "C is a longest cycle".
- `G.induce (offWalk C)` is G − V(C). A path P in it has `P.support.length` vertices.

### 3.4 Comparison

- **Degree bound.** The right side is computed in ℝ, so k(k − 1) is exact (for k ≥ 1 it equals the natural-number product). Since δ is an integer, the real inequality is the same as (k+1)·δ ≥ n + k(k−1), which is Bondy's hypothesis.
- **Conclusion.** "at most k − 1 vertices" is written `P.support.length + 1 ≤ k`, which avoids truncated subtraction and agrees for k ≥ 1.
- **k = 1.** The conclusion says G − V(C) has no vertex: a longest cycle is Hamiltonian. With n ≥ 3 this is Dirac's theorem. With n ≤ 2 a connected simple graph has no cycle and the statement is vacuous, as Bondy's is.
- **k = 2.** The conclusion says paths in G − V(C) have one vertex, so G − V(C) is edgeless: Nash-Williams' theorem.

*Verdict: faithful.*

### 3.5 What the proof uses (finding F4)

The proof file imports `FormalConjectures.Arxiv.«2606.03696».BondyLongestCycles`, in which `variants.one`, `two`, `three`, `four` and `large_explicit` are `sorry`. A search of the merged proof finds the identifier `variants` only in the declarations `OMA.BondySmall.one/two/three`, which re-prove those three cases with full proofs, and in no `exact`/`apply` call. The final declaration is `OMA.solution := OMA.BondyK.catalogue_of_cut_path_bills OMA.BondyK.cut_path_bills`. So the source contains no route to a sorried lemma, and the Ma–Ning–Zhao large-n theorem is not used. An axiom printout would confirm this; none was run.

---

## 4. Summary of the audit

All three statements are faithful. The Rosenfeld and Bondy statements, both marked "statement being verified" on the site, contain no mistranslation. The one caution for citation is F1: the quantitative content of the Rosenfeld refutation (d = 2^128, r = 3·2^190, χ ≥ (16/19)·2^192) sits in a proof term, not in a checked statement.
