# Planar edge lengths of bent Cayley graphs after erasures and flips

Fix constants $c>0$ and $0\le \rho<1/2$. For each $m$, let $f$ be any Boolean bent function on $G=\mathbb F_2^{2m}$, and consider the simple Cayley graph with connection set $\{z\in G:z\ne0,\ f(z)=1\}$. Keep any set of $N\ge c\,|G|$ vertices and then change at most $\rho N$ adjacencies incident with each retained vertex. For every fixed $\varepsilon>0$, every injective placement of the resulting graph in $\mathbb R^2$ has at least $N^{1-\varepsilon}$ distinct incident edge lengths at all but $o(N)$ vertices. The error is uniform in $f$, the survivor set, the flips and the placement, as $m\to\infty$. The same holds for the zero-set Cayley graph, using the bent function $f+1$.

In particular, if $\operatorname{dn}_2(H)$ is the minimum number of lengths of edges of $H$ over injective planar placements, then these graphs have $\operatorname{dn}_2(H)=N^{1+o(1)}$, in the sense that $\log\operatorname{dn}_2(H)/\log N\to1$. For the upper bound place the vertices on a regular $N$-gon. A chord length depends only on cyclic separation, giving at most $\lfloor N/2\rfloor$ lengths. No unrelated vertex lies on an edge segment. Placements may have crossing edges. [Distance-number convention](https://doi.org/10.37236/831) At $\rho=1/2$, the conclusion can fail. For $f(x,y)=x\cdot y$ on $\mathbb F_2^m\oplus\mathbb F_2^m$, the full graph has degree $(|G|-\sqrt{|G|})/2$, so one may delete every edge within the budget. Thus $1/2$ is the sharp universal asymptotic fraction for this geometric conclusion.

## The placement argument

For an $N$-point planar set $P$, $s>0$, and $x\ne y$ in $P$, call $(x,y)$ rich if at least $N^s$ points of $P\setminus\{x\}$ are at distance $\lVert x-y\rVert$ from $x$. Let $\eta_s(N)$ be the supremum of the fraction of rich ordered distinct pairs over all such $P$. OpenAI's weak pinned planar-distance theorem gives $\eta_s(N)\to0$ for every $s>0$. We use its ordered-pair statement, which is stronger than the resulting assertion about the number of distances determined by almost every pin. [Pinned proof](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/OAI/Geometry/PinnedDistances/Main.lean) · [Comparator statement](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PinnedDistances.lean)

Suppose all but $o(N)$ vertices of an $N$-vertex graph have degree at least $\delta N$, for a fixed $\delta>0$. In any placement, at most $2\eta_s(N)(N-1)/\delta$ pins have at least $\delta N/2$ rich partners. Every other pin of degree at least $\delta N$ has at least $\delta N/2$ incident neighbors in ambient length fibers of size less than $N^s$. Its number of distinct incident lengths is at least $(\delta/2)N^{1-s}$. Taking $s=\varepsilon/2$ proves the stated bound for sufficiently large $N$. This argument also applies to any other family with the same minimum-degree conclusion away from $o(N)$ pins.

## Walsh spectrum and survivor degrees

Write $M=2^{2m}$ and $W_f(a)=\sum_{z\in G}(-1)^{f(z)+a\cdot z}$. Bentness means $|W_f(a)|=\sqrt M$ at every $a$. The characters $z\mapsto (-1)^{a\cdot z}$ form an orthogonal eigenbasis for the Cayley adjacency matrix $A$. The principal eigenvalue is $k=(M-W_f(0))/2-\mathbf 1_{f(0)=1}$. At $a\ne0$ the eigenvalue is $-W_f(a)/2-\mathbf 1_{f(0)=1}$. These formulas follow by taking the character sum of $(1-(-1)^{f(z)})/2$ and subtracting its value at zero. In particular, $k/M\to1/2$ and all nonprincipal eigenvalues have absolute value at most $\Lambda=\sqrt M/2+1$. [Boolean Cayley spectra](https://doi.org/10.1109/12.755000)

Let $S$ be the retained set. Writing its indicator as $(N/M)\mathbf 1+w$ with $w\perp\mathbf 1$ gives
$$
 \sum_{v\in G}\bigl(|N_A(v)\cap S|-(k/M)N\bigr)^2
 =\lVert A w\rVert^2\le\Lambda^2 N.
$$
Here $N_A(v)$ is the original neighborhood. For each fixed $\gamma>0$, at most $\Lambda^2/(\gamma^2N)=O_{c,\gamma}(1)$ vertices of $S$ have deviation greater than $\gamma N$. Put $b=1/2-\rho>0$ and take $\gamma=b/4$. For all sufficiently large $M$, $k/M\ge 1/2-b/4$. Away from those exceptional vertices, deleting at most $\rho N$ incident edges leaves degree at least $bN/2$. Added edges only improve this lower bound. The placement argument with $\delta=b/2$ finishes the proof.

This applies to every Boolean component $a\circ F$, $a\ne0$, of a vectorial bent function $F$ from the Ding–Munemasa–Tonchev construction in MathProof's rank 24. It also applies to the explicit $f(x,y)=x\cdot y+h(y)$ family used in MathProof's bent-support work. In that family, summing over $x$ forces $y$ to equal the first character coordinate and gives a single term of magnitude $2^m$. The Walsh identity is the one proved in the local BentWalshTheory source as CompleteBentSupportDesignAutomorphismGroups.walsh_bentFamily and bentFamily_walsh_square. [Rank 24 proof source](https://github.com/Dugongue/MathProofs/blob/c567291d6350135b5868309f0d02d0060c9da2df/DMT17.lean) · [Ding–Munemasa–Tonchev construction](https://arxiv.org/abs/1808.08487)

## Full-rank matrix Cayley graphs

For $a\times b$ matrices over $\mathbb F_q$ with $a\le b$, let $N=q^{ab}$. If edges include every full-row-rank difference, the graph has minimum degree at least
$$
 N\prod_{i=0}^{a-1}(1-q^{i-b})
 \ \ge\ N\prod_{j=1}^\infty(1-2^{-j}).
$$
The product counts independent rows and the infinite product is positive. Thus every rank-set graph containing full rank also has the almost-every-pin planar lower bound and distance-number exponent one, uniformly as $N$ grows. This applies even with arbitrary further edge additions, or after deletion of up to a fixed fraction of $N$ incident edges smaller than the displayed universal density.

## A separate bound for sparser rank relations

A second formalized theorem supplies absolute $C>0$ and $1\le\beta<4/3$ such that any $N$ planar points determine at most $CN^\beta$ unordered unit-distance pairs. Each positive edge length independently has this bound, by rescaling the point set and using injectivity of the rescaling. Every $N$-vertex graph $H$ therefore satisfies
$$
  \operatorname{dn}_2(H)\ge\frac{|E(H)|}{CN^\beta}.
$$
This uses the upper-bound theorem, which is a separate result from the counterexample to the earlier conjectured unit-distance asymptotic. [Unit-distance upper-bound proof](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/OAI/Geometry/UnitDistances/Main.lean) · [Comparator statement](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PlanarUnitDistances.lean)

In the rectangular rank-$j$ graph, choose the image and kernel of the difference matrix, then an isomorphism from its domain modulo the kernel to its image. The valency is
$$
 v_j={a\brack j}_q{b\brack j}_q\,|\operatorname{GL}_j(q)|
    =\prod_{i=0}^{j-1}\frac{(q^a-q^i)(q^b-q^i)}{q^j-q^i}.
$$
It is bounded above and below by absolute positive multiples of $q^{j(a+b-j)}$ uniformly in $q,a,b,j$, by the same infinite product. The graph has $Nv_j/2$ edges, so the displayed distance bound gives $\Omega(N^{1-\beta}q^{j(a+b-j)})$. For $a=2$ and $j=1$, the exact valency is $(q+1)(q^b-1)$, giving $\Omega(q\,N^{1/6+\xi})$ with an absolute $\xi=4/3-\beta>0$. This bound uses edge count and remains valid for arbitrary selections of edges at the corresponding density.

## Proof scope and provenance

The pinned source proves a uniform bound on ambient rich pairs. The finite transfer records why the same bound controls selected edge fibers after arbitrary erasures and flips once the degree condition is established. The finite fiber and scaling transfers have separate Lean statements. The Walsh and spectral application above is a written proof. The two upstream Lean results have separate Comparator configurations at the pinned revision. They permit propext, Quot.sound, and Classical.choice. The upstream source is Apache-2.0. [Scope note](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/docs/167.md) · [Pinned comparator](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PinnedDistances.json) · [Unit comparator](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PlanarUnitDistances.json) · [License](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/LICENSE)

## Lean component

The declarations below passed an independent Lean 4.33.0 kernel and transitive axiom check. The check covers the finite counting and planar scaling lemmas.

- MathProof.GitHubCrossover.Geometry.exceptionalPins_bound
- MathProof.GitHubCrossover.Geometry.pinDegree_le_card_labels_mul_add
- MathProof.GitHubCrossover.Geometry.edge_count_le_card_lengths_mul_power

```lean
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Sym

/-! Finite transfer lemmas for edge lengths and pinned distance fibers. -/

namespace MathProof.GitHubCrossover.Geometry

open scoped BigOperators

noncomputable section

variable {α β : Type*}

/-- Partition a finite set into the fibers of a label. -/
theorem card_eq_sum_label_fibers [DecidableEq β] (S : Finset α) (label : α → β) :
    S.card = ∑ r ∈ S.image label, (S.filter (fun x => label x = r)).card := by
  classical
  have h : S.filter (fun x => label x ∈ S.image label) = S :=
    Finset.filter_eq_self.mpr fun x hx => Finset.mem_image_of_mem label hx
  rw [Finset.sum_card_fiberwise_eq_card_filter, h]

/-- The label count times the largest fiber bounds the cardinality. -/
theorem card_le_card_labels_mul [DecidableEq β] (S : Finset α) (label : α → β)
    (M : ℕ) (h : ∀ r ∈ S.image label, (S.filter (fun x => label x = r)).card ≤ M) :
    S.card ≤ (S.image label).card * M := by
  calc
    S.card = ∑ r ∈ S.image label, (S.filter (fun x => label x = r)).card :=
      card_eq_sum_label_fibers S label
    _ ≤ ∑ _r ∈ S.image label, M := Finset.sum_le_sum h
    _ = (S.image label).card * M := by simp

/-- A label class measured in the ambient point set, excluding the pin. -/
def pinFiber [DecidableEq α] [DecidableEq β] (P : Finset α) (label : α → α → β)
    (x y : α) : Finset α :=
  (P.erase x).filter (fun z => label x z = label x y)

/-- Ordered distinct ambient pairs in a designated relation. -/
def relationPairs [DecidableEq α] (P : Finset α) (rich : α → α → Prop)
    [DecidableRel rich] : Finset (α × α) :=
  (P ×ˢ P).filter (fun p => p.1 ≠ p.2 ∧ rich p.1 p.2)

/-- Partners of a fixed pin in the same relation. -/
def relationPartners [DecidableEq α] (P : Finset α) (rich : α → α → Prop)
    [DecidableRel rich] (x : α) : Finset α :=
  (P.erase x).filter (rich x)

theorem card_relationPairs_eq_sum [DecidableEq α] (P : Finset α)
    (rich : α → α → Prop) [DecidableRel rich] :
    (relationPairs P rich).card = ∑ x ∈ P, (relationPartners P rich x).card := by
  classical
  have hfilter : (relationPairs P rich).filter (fun p => p.1 ∈ P) =
      relationPairs P rich := by
    apply Finset.filter_eq_self.mpr
    intro p hp
    exact (Finset.mem_product.mp (Finset.mem_filter.mp hp).1).1
  calc
    (relationPairs P rich).card =
        ∑ x ∈ P, ((relationPairs P rich).filter (fun p => p.1 = x)).card := by
      rw [Finset.sum_card_fiberwise_eq_card_filter, hfilter]
    _ = ∑ x ∈ P, (relationPartners P rich x).card := by
      apply Finset.sum_congr rfl
      intro x hx
      have h :
          (relationPairs P rich).filter (fun p => p.1 = x) =
            (relationPartners P rich x).image (Prod.mk x) := by
        ext p
        rcases p with ⟨u, v⟩
        constructor
        · intro hp
          have hp0 : (u, v) ∈ relationPairs P rich := (Finset.mem_filter.mp hp).1
          have hux : u = x := (Finset.mem_filter.mp hp).2
          have hh : (u, v) ∈ P ×ˢ P ∧ u ≠ v ∧ rich u v := Finset.mem_filter.mp hp0
          have hv : v ∈ P := (Finset.mem_product.mp hh.1).2
          subst u
          exact Finset.mem_image.mpr ⟨v, Finset.mem_filter.mpr
            ⟨Finset.mem_erase.mpr ⟨Ne.symm hh.2.1, hv⟩, hh.2.2⟩, rfl⟩
        · intro hp
          obtain ⟨y, hy, hp⟩ := Finset.mem_image.mp hp
          cases hp
          obtain ⟨hy, hr⟩ := Finset.mem_filter.mp hy
          obtain ⟨hne, hy⟩ := Finset.mem_erase.mp hy
          exact Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
            ⟨Finset.mem_product.mpr ⟨hx, hy⟩, hne.symm, hr⟩, rfl⟩
      rw [h, Finset.card_image_of_injective]
      intro a b hab
      exact congrArg Prod.snd hab

/-- Pins discarded when they have at least the designated number of rich partners. -/
def exceptionalPins [DecidableEq α] (P : Finset α) (rich : α → α → Prop)
    [DecidableRel rich] (T : ℕ) : Finset α :=
  P.filter (fun x => T ≤ (relationPartners P rich x).card)

/-- The discarded pins are controlled by the number of ordered rich pairs. -/
theorem exceptionalPins_bound [DecidableEq α] (P : Finset α) (rich : α → α → Prop)
    [DecidableRel rich] (T : ℕ) :
    T * (exceptionalPins P rich T).card ≤ (relationPairs P rich).card := by
  rw [card_relationPairs_eq_sum]
  calc
    T * (exceptionalPins P rich T).card = ∑ _x ∈ exceptionalPins P rich T, T := by
      simp [Nat.mul_comm]
    _ ≤ ∑ x ∈ exceptionalPins P rich T, (relationPartners P rich x).card := by
      apply Finset.sum_le_sum
      intro x hx
      exact (Finset.mem_filter.mp hx).2
    _ ≤ ∑ x ∈ P, (relationPartners P rich x).card := by
      apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      intro x _ _
      exact Nat.zero_le _

/-- At a retained pin the number of selected neighbours is at most the
number of their labels times the ambient small-fiber bound, plus the rich cutoff. -/
theorem pinDegree_le_card_labels_mul_add [DecidableEq α] [DecidableEq β]
    (P : Finset α) (rich : α → α → Prop) [DecidableRel rich]
    (label : α → α → β) (N : Finset α) (M T : ℕ) {x : α}
    (hx : x ∈ P) (hN : N ⊆ P.erase x) (hgood : x ∉ exceptionalPins P rich T)
    (hsmall : ∀ y ∈ P.erase x, ¬ rich x y → (pinFiber P label x y).card ≤ M) :
    N.card ≤ (N.image (label x)).card * M + T := by
  let good := N \ relationPartners P rich x
  have hcut : (relationPartners P rich x).card ≤ T := by
    have hlt : (relationPartners P rich x).card < T := by
      apply lt_of_not_ge
      intro hc
      exact hgood (Finset.mem_filter.mpr ⟨hx, hc⟩)
    exact hlt.le
  have hlabels : good.card ≤ (good.image (label x)).card * M := by
    apply card_le_card_labels_mul
    intro r hr
    obtain ⟨y, hy, hylabel⟩ := Finset.mem_image.mp hr
    have hyN : y ∈ N := (Finset.mem_sdiff.mp hy).1
    have hynot : ¬ rich x y := by
      intro hyrich
      exact (Finset.mem_sdiff.mp hy).2 (Finset.mem_filter.mpr ⟨hN hyN, hyrich⟩)
    apply le_trans (Finset.card_le_card ?_) (hsmall y (hN hyN) hynot)
    intro z hz
    have hzN : z ∈ N := (Finset.mem_sdiff.mp (Finset.mem_filter.mp hz).1).1
    exact Finset.mem_filter.mpr ⟨hN hzN, (Finset.mem_filter.mp hz).2.trans hylabel.symm⟩
  have himage : (good.image (label x)).card ≤ (N.image (label x)).card :=
    Finset.card_le_card (Finset.image_subset_image Finset.sdiff_subset)
  calc
    N.card ≤ good.card + (relationPartners P rich x).card :=
      Finset.card_le_card_sdiff_add_card
    _ ≤ (good.image (label x)).card * M + T := Nat.add_le_add hlabels hcut
    _ ≤ (N.image (label x)).card * M + T :=
      Nat.add_le_add_right (Nat.mul_le_mul_right M himage) T


abbrev Plane := EuclideanSpace ℝ (Fin 2)

def pairDistance : Sym2 Plane → ℝ :=
  Sym2.lift ⟨fun x y => dist x y, fun x y => dist_comm x y⟩

@[simp] theorem pairDistance_mk (x y : Plane) :
    pairDistance s(x, y) = dist x y := rfl

def unitPairs (P : Finset Plane) : Finset (Sym2 Plane) :=
  P.sym2.filter (fun e => pairDistance e = 1)

def maxUnitPairs (n : ℕ) : ℕ :=
  sSup {m : ℕ | ∃ Q : Finset Plane, Q.card = n ∧ (unitPairs Q).card = m}

theorem unitPairs_le_maxUnitPairs (P : Finset Plane) :
    (unitPairs P).card ≤ maxUnitPairs P.card := by
  apply le_csSup
  · use (P.card + 1).choose 2
    rintro _ ⟨Q, hQ, rfl⟩
    calc
      (unitPairs Q).card ≤ Q.sym2.card := Finset.card_le_card (Finset.filter_subset _ _)
      _ = (P.card + 1).choose 2 := by rw [Finset.card_sym2, hQ]
  · exact ⟨P, rfl, rfl⟩

/-- Scaling sends every fixed positive-length edge to a distinct unit pair
on a point set of the same cardinality. -/
theorem positive_length_edges_bound (P : Finset Plane) (E : Finset (Sym2 Plane))
    (hE : E ⊆ P.sym2) (r : ℝ) (hr : 0 < r)
    (hLength : ∀ e ∈ E, pairDistance e = r) (B : ℝ)
    (hUnit : ∀ Q : Finset Plane, Q.card = P.card → ((unitPairs Q).card : ℝ) ≤ B) :
    (E.card : ℝ) ≤ B := by
  classical
  let f : Plane → Plane := fun x => r⁻¹ • x
  have hf : Function.Injective f := MulAction.injective₀ (inv_ne_zero hr.ne')
  have hscaled : E.image (Sym2.map f) ⊆ unitPairs (P.image f) := by
    intro e he
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp he
    revert hz
    refine Sym2.inductionOn z ?_
    intro x y hz
    have hxy := Finset.mk_mem_sym2_iff.mp (hE hz)
    change s(f x, f y) ∈ unitPairs (P.image f)
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mk_mem_sym2_iff.mpr
      ⟨Finset.mem_image_of_mem f hxy.1, Finset.mem_image_of_mem f hxy.2⟩, ?_⟩
    have hdist : dist x y = r := hLength _ hz
    change dist (r⁻¹ • x) (r⁻¹ • y) = 1
    rw [dist_smul₀, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr), hdist]
    exact inv_mul_cancel₀ hr.ne'
  have hcards := Finset.card_le_card hscaled
  rw [Finset.card_image_of_injective _ (Sym2.map.injective hf)] at hcards
  exact (Nat.cast_le.mpr hcards).trans (hUnit _ (Finset.card_image_of_injective _ hf))

/-- A uniform unit-pair bound applies separately to each selected edge length. -/
theorem edge_count_le_card_lengths_mul (P : Finset Plane) (E : Finset (Sym2 Plane))
    (hE : E ⊆ P.sym2) (hpos : ∀ e ∈ E, 0 < pairDistance e) (B : ℝ)
    (hUnit : ∀ Q : Finset Plane, Q.card = P.card → ((unitPairs Q).card : ℝ) ≤ B) :
    (E.card : ℝ) ≤ ((E.image pairDistance).card : ℝ) * B := by
  classical
  have hsum : (E.card : ℝ) =
      ∑ r ∈ E.image pairDistance, ((E.filter (fun e => pairDistance e = r)).card : ℝ) := by
    rw [card_eq_sum_label_fibers E pairDistance, Nat.cast_sum]
  calc
    (E.card : ℝ) =
        ∑ r ∈ E.image pairDistance, ((E.filter (fun e => pairDistance e = r)).card : ℝ) := hsum
    _ ≤ ∑ _r ∈ E.image pairDistance, B := by
      apply Finset.sum_le_sum
      intro r hr
      obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp hr
      exact positive_length_edges_bound P _ ((Finset.filter_subset _ _).trans hE)
        _ (hpos e he) (fun z hz => (Finset.mem_filter.mp hz).2) B hUnit
    _ = ((E.image pairDistance).card : ℝ) * B := by simp [nsmul_eq_mul]

/-- The extremal planar unit-distance bound transfers to every positive-length
edge set, with the exponent and constant unchanged in each length class. -/
theorem edge_count_le_card_lengths_mul_power (P : Finset Plane) (E : Finset (Sym2 Plane))
    (hE : E ⊆ P.sym2) (hpos : ∀ e ∈ E, 0 < pairDistance e) (C b : ℝ)
    (h : ∀ n : ℕ, (maxUnitPairs n : ℝ) ≤ C * (n : ℝ) ^ b) :
    (E.card : ℝ) ≤ ((E.image pairDistance).card : ℝ) * (C * (P.card : ℝ) ^ b) := by
  apply edge_count_le_card_lengths_mul P E hE hpos
  intro Q hQ
  rw [← hQ]
  exact (Nat.cast_le.mpr (unitPairs_le_maxUnitPairs Q)).trans (h Q.card)

end

end MathProof.GitHubCrossover.Geometry
```
