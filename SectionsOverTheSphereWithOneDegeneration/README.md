# SectionsOverTheSphereWithOneDegeneration

**Status: written proof, not independently audited.** It specialises Theorem B of the folder ContinuousSectionsOverCurves and inherits that folder's cited singularity theory.

Question: given a complex algebraic family f : V → P¹ (over Q̄), does it have a continuous section? Over non-compact bases and for abelian fibre groups this was shown to be decidable earlier. Over compact bases with non-abelian fibre groups it was open.

## Results

| Result | Statement | Status |
|---|---|---|
| **Theorem 1** | If f has at most one atypical value b, then f has a continuous section iff t_κ ∈ H_κ for some Milnor datum (p, κ) at b. Here H_κ ⊆ π₁(generic fibre component) is the image of π₁ of a monodromy-fixed Milnor-fibre component κ, and t_κ is the class of a section loop of its Milnor tube. | Proved (informal) |
| **Corollary 2** | This case is decidable whenever the generic fibre components have LERF fundamental groups. **In particular it is decidable for every family of relative dimension 1** (free and surface groups). | Proved (informal) |
| Corollary 3 | With one degeneration over P¹, every instance is a finite disjunction of generalised word problems in π₁ of the fibre. An undecidability proof here would have to realise undecidable membership problems (e.g. Mihailova subgroups of F₂ × F₂) as Milnor-fibre images. | Proved (reformulation) |
| Two degenerations | The problem reduces to a twisted conjugacy problem between cosets of finitely generated subgroups. | Open (decidable without subgroups for free groups, by Bogopolski–Martino–Maslakova–Ventura) |
| General compact base, non-abelian fibre | | Open |

## Idea

With a single atypical value b, the complement P¹ ∖ {b} = C is simply connected. The total space over it is a product C × F, and the splitting condition of Theorem B collapses to "1 lies in the local set Λ_b". Λ_b is a union of conjugates of cosets t_κ·H_κ coming from Milnor tubes, and 1 ∈ g·t_κH_κ·g^{-1} iff t_κ ∈ H_κ. The decision procedure is McKinsey's algorithm: search for a proof of membership and, in parallel, for a finite quotient separating the element from the subgroup. For LERF groups one of the two searches succeeds.

## What it rests on

* ContinuousSectionsOverCurves: Theorem B, Lemmas 3.2–3.3, (F1)–(F3), and the cited (T1)–(T4′) (Lê, Verdier, Briançon–Maisonobe–Merle); effective semialgebraic triangulation (Collins; Basu–Pollack–Roy).
* M. Hall (free groups are LERF), P. Scott (surface groups are LERF, 1978), Mal'cev (polycyclic groups); McKinsey's algorithm; K. A. Mihailova (1958).

## Open questions

1. P¹ with two degenerate fibres and free or surface fibre groups: decide twisted conjugacy between cosets of finitely generated subgroups.
2. Can algebraic degenerations realise prescribed finitely generated subgroups of π₁ of the fibre as Milnor-fibre images? Realising Mihailova subgroups of π₁((C ∖ {0,1})²) would give undecidability already over P¹ with one degenerate fibre.
3. Compact bases of genus ≥ 1 with non-abelian fibre groups (twisted quadratic equations with rational constraints).

## Credits

Milnor fibration theory is due to Milnor, Lê and Verdier. LERF and the membership algorithm are due to M. Hall, Scott, Mal'cev and McKinsey. The undecidable membership problem in F₂ × F₂ is due to Mihailova. Twisted conjugacy in free groups is due to Bogopolski, Martino, Maslakova and Ventura.

Files: [Proof.md](Proof.md).
