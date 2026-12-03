import Mathlib.Algebra.Group.Int.Defs

/-!
# Finite tests for weighted gluing grammars

Let a finite ranked grammar have distinguished start sort s₀. Each rule r has
a positive or zero integer coefficient cᵣ(i) at each of m coordinates i. A
ground tree t has signature vₜ(i) given by the product of these coefficients
over its node occurrences. Say i and j have the same signature if vₜ(i) = vₜ(j)
for every ground tree of start sort.

The whole partition of coordinates is computable deterministically in time
polynomial in the binary input length, including when the products themselves
have exponentially many bits. The input consists of the explicit rules with
their ordered child sorts and coefficient vectors. The procedure also gives,
for each separated pair, a polynomial-size DAG spelling a distinguishing tree.

Fix a pair i,j. Track the pair of indicators of positivity of its values. A
rule computes the coordinatewise AND of its own indicators and those of its
children. For each sort, saturate the attainable masks, of which there are at
most four. One rule's attainable masks can be computed by folding across its
child list, each time combining two sets of at most four masks. Store the
first witness of each retained mask as a DAG node pointing to the selected
child witnesses. Each child is already known when the node is created. If a
start mask has exactly one positive coordinate, its witness distinguishes
the pair. If the mask (1,1) is absent and there is no asymmetric start mask,
the pair agrees on every tree.

For the remaining test, keep only rules with both coefficients positive. A
tree uses these rules exactly when its two products are positive. Delete
unproductive rules and sorts, then delete those inaccessible from the start
through productive rules. Choose a reference tree Tₛ at every retained sort
s in bottom-up productivity order. All its children are then earlier
references. For each retained sort s, choose a one-hole context from s to
the start by traversing the accessibility graph, and fill every off-path
child with a reference tree. Context insertion multiplies the coordinate
ratio by a fixed positive rational. Therefore any variation of the ratio
within sort s remains a variation at the start.

Write R(T) = vₜ(i)/vₜ(j) on positive trees. The complete finite test checks
R(Tₛ₀) = 1 together with
R(Tₛ) = (cᵣ(i)/cᵣ(j)) ∏ₐ R(Tₜₐ) for every retained rule r with output s and
children tₐ. If these hold, induction gives R(T) = R(Tₛ) at every retained sort.
If a rule fails its equality, the reference tree and that rule applied to
reference children have different ratios. Their images in the chosen
start context still differ, so at least one is a distinguishing start tree.
A failed start-reference test already supplies a distinguishing tree.

All ratio equalities can be evaluated without factoring. Start with the
distinct integers greater than one among the positive coefficients. When
distinct bases a,b share gcd d > 1, replace them by d,a/d,b/d, dropping ones
and merging duplicate bases. Update all coefficient exponent vectors by this
substitution. The product of distinct bases drops by a factor at least d,
so at most the original total coefficient bit length many splits occur.
Each original coefficient retains a nonnegative factorization over the
current bases and each exponent is at most its original bit length.
The final bases are pairwise coprime. Signed exponent vectors relative to
them represent ratios injectively, since a prime dividing a base divides
no other base. Ratio multiplication becomes vector addition. Each witness
DAG has polynomial size and depth, so its expanded node count has polynomial
bit length (use the largest explicit rule arity as a branching bound).
Each resulting exponent sum has polynomial bit length too. This proves
the exact bit bound over all O(m²) pairs, without expanding the trees.

For the fixed-boundary homotopy filling application, coordinates are the
pairs (b,g) of a boundary mapping component and an element of its fundamental
group. A coefficient from a fixed filling is the number of fixed relative
extension components. Homotopy pushout along the common boundary multiplies
the signatures coordinatewise. Thus the theorem applies to explicit
grammars whose rules glue fixed fillings and their children along that boundary.
If the start filling family contains the unit and is closed under that gluing,
its rational connection matrix with entries
∑ᵢ vₜ(i) vᵤ(i) wᵢ for positive rational orbit weights wᵢ
has rank the number of computed classes. Indeed the span of the signature
vectors is a unital subalgebra of the coordinate functions. To obtain the
indicator of a class, for every other class choose one distinguishing vector,
translate its other-class value to zero and rescale its selected-class value
to one, and multiply the resulting functions. The form in this indicator
basis is diagonal with positive diagonal entries. The geometry here takes
the coordinate coefficient table as input.

László Lovász, _The rank of connection matrices and the dimension of graph
algebras_, proves a related connection-rank result for graph homomorphisms
(https://arxiv.org/abs/math/0408232). Ines Marusic and James Worrell study the
broader weighted tree automaton model with sums over runs
(https://arxiv.org/abs/1405.0514). The product rule above supports the local
reference-tree test and exact bit bound given here.

To obtain one suite for all coordinates, maintain the partition induced by
the chosen witness trees. Query a pair in a current class that the pair
algorithm declares inequivalent and add its distinguishing DAG. Evaluate it
on all coordinates by support propagation and signed exponent addition.
Each addition splits at least one class and never splits a true equivalence
class. At most m − 1 actual filling DAGs determine the entire partition
when m > 0. For m = 0 the empty suite suffices. If coefficients are instead
in Fₚ, the same support and ratio checks use modular field arithmetic.
When p avoids the orbit-weight denominators, the connection rank is the
number of resulting classes whose total weight is nonzero in Fₚ.

The local ratio criterion is related to potential normalization for
deterministic weighted tree automata in Andreas Maletti and Daniel
Quernheim, https://lmcs.episciences.org/4210.

The primitive signatures themselves are computable in polynomial bit
time for a fixed finite group G and fixed finite boundary graph L,
with target BG and graph inclusions L⊂P as the primitive fillings. Use
the groupoid of G-valued edge labels with G-valued vertex changes of
label as its morphisms. A representative boundary label b has finite
automorphism group. An object of the relative extension groupoid is
an edge labeling extending b, and its morphisms are vertex changes
equal to the identity on L. This model computes the homotopy fibre
because restriction is an isofibration. Any vertex-change on L lifts
by assigning the identity to the new vertices and transporting the
edge labels.

On every component of P meeting L, choose a spanning forest with all
boundary vertices as roots and one root per tree. For example, assign
each nonboundary vertex a parent of smaller graph distance to L.
The allowable vertex changes normalize all forest edges to 1, uniquely.
Labels on the other nonboundary edges freely parametrize relative
extension classes on this component. For a boundary automorphism γ,
extend γ constantly from each forest root. This preserves the normalization
and acts on the label of an oriented free edge u→v by
x ↦ γ(root(v)) x γ(root(u))⁻¹.
The number of jointly fixed labels is the product of the fixed-label
counts on the individual edges, each found by scanning the fixed group.
On a connected closed component of P disjoint from L, a spanning tree
leaves r free labels, where r is its cycle rank. Vertex changes act on
these labels by simultaneous conjugation and the boundary action is
trivial. The orbit count is |G|⁻¹∑ₕ |C_G(h)|ʳ by Burnside's lemma. Multiply
these factors for all components to obtain the desired primitive signature.
The number of boundary coordinates is fixed by G and L and the counts
have O((1+|E(P)|) log(2|G|)) bits. Thus the explicit grammar with primitive
graphs as input gives a polynomial exact algorithm without precomputed
signatures.

Reference-tree normalization has a close antecedent in weight pushing for
deterministic weighted tree automata over semifields (T. Hanneforth, A. Maletti, and
D. Quernheim, https://lmcs.episciences.org/4210).
The Lean theorem below certifies the additive reference-tree criterion for
binary branching, with integer weights and a productive one-hole context
for each sort. Signed exponent coordinates of positive products use this
criterion coordinate by coordinate.
-/

namespace LensWeightedGluing

inductive Derives {S : Type*} (terminal : S → ℤ → Prop)
    (branch : S → S → S → ℤ → Prop) : S → ℤ → Prop
  | leaf {s w} : terminal s w → Derives terminal branch s w
  | node {s l r w x y} : branch s l r w →
      Derives terminal branch l x → Derives terminal branch r y →
      Derives terminal branch s (w + x + y)

inductive Context {S : Type*} (terminal : S → ℤ → Prop)
    (branch : S → S → S → ℤ → Prop) (lower : S) : S → Prop
  | hole : Context terminal branch lower lower
  | left {s l r w y} : branch s l r w → Derives terminal branch r y →
      Context terminal branch lower l → Context terminal branch lower s
  | right {s l r w x} : branch s l r w → Derives terminal branch l x →
      Context terminal branch lower r → Context terminal branch lower s

variable {S : Type*} {terminal : S → ℤ → Prop} {branch : S → S → S → ℤ → Prop}

theorem context_offset {lower upper : S} (context : Context terminal branch lower upper) :
    ∃ offset : ℤ, ∀ x, Derives terminal branch lower x →
      Derives terminal branch upper (x + offset) := by
  induction context with
  | hole =>
      exact ⟨0, fun x hx => by simpa only [add_zero] using hx⟩
  | @left s l r w y rule hy _ ih =>
      obtain ⟨offset, hoffset⟩ := ih
      refine ⟨w + offset + y, fun x hx => ?_⟩
      have hout := Derives.node rule (hoffset x hx) hy
      have heq : w + (x + offset) + y = x + (w + offset + y) := by ac_rfl
      rwa [heq] at hout
  | @right s l r w x rule hx _ ih =>
      obtain ⟨offset, hoffset⟩ := ih
      refine ⟨w + x + offset, fun y hy => ?_⟩
      have hout := Derives.node rule hx (hoffset y hy)
      have heq : w + x + (y + offset) = y + (w + x + offset) := by ac_rfl
      rwa [heq] at hout

theorem finite_rule_test (start : S) (reference : S → ℤ)
    (productive : ∀ s, Derives terminal branch s (reference s))
    (accessible : ∀ s, Context terminal branch s start) :
    (∀ value, Derives terminal branch start value → value = 0) ↔
    reference start = 0 ∧
    (∀ s w, terminal s w → w = reference s) ∧
    (∀ s l r w, branch s l r w → w + reference l + reference r = reference s) := by
  constructor
  · intro root
    have unique : ∀ s x, Derives terminal branch s x → x = reference s := by
      intro s x hx
      obtain ⟨offset, hoffset⟩ := context_offset (accessible s)
      apply add_right_cancel (b := offset)
      exact (root _ (hoffset x hx)).trans (root _ (hoffset _ (productive s))).symm
    exact ⟨root _ (productive start), fun s w h => unique s w (.leaf h),
      fun s l r w h => unique s _ (.node h (productive l) (productive r))⟩
  · rintro ⟨hstart, hterminal, hbranch⟩
    have fixed : ∀ s x, Derives terminal branch s x → x = reference s := by
      intro s x h
      induction h with
      | @leaf s w rule => exact hterminal s w rule
      | @node s l r w x y rule hx hy ihx ihy =>
          rw [ihx, ihy]
          exact hbranch s l r w rule
    exact fun x hx => (fixed start x hx).trans hstart

end LensWeightedGluing
