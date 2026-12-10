# Support-graph dichotomy for diagonal bilinear interfaces

Status: informal, not independently audited. Decidable side proved modulo Diekert–Elder (arXiv 1701.03297, Theorem 14.2). Universal side uses DPRM and J. Robinson's identity only.

**Question.** Unknown integer vectors u_i, v_j ∈ ℤ^r. Several weighted coordinate pairings G_λ(u, v) = Σ_{b ∈ S_λ} c_{λb} u_bv_b are available, and constant vectors may appear. Each equation prescribes one pairing value G_λ(u_i, v_j) = κ. When is this decidable, and when does one fixed instance realise every c.e. set?

**Answer.** It depends only on the supports S_λ, through the *support graph* Γ, which has an edge {b, b′} for every two-element support. Supports of size one never matter.

| Theorem | Statement | Status |
|---|---|---|
| 1 | Port number (PortNumberOfBilinearInterfaces): π = 3 iff some support has ≥ 3 elements or Γ contains a 3-edge path or a triangle; π = 2 iff Γ is a star forest with a star of ≥ 2 edges; π = 1 iff Γ is a nonempty matching | proved |
| 2 | π = 3 ⇒ one fixed universal instance over ℤ, with any nonzero integer weights; over every integral domain R, POLY(R) reduces to the interface | proved (DPRM, Robinson) |
| 3 | Γ a matching and, on each edge, all forms sign-proportional ⇒ decidable | proved mod Diekert–Elder |
| 4(a) | star forests with a star of ≥ 2 edges (smallest: u_1v_1+u_2v_2 and u_2v_2+u_3v_3) | **open**; every gate has a trapped port; evidence points to decidable |
| 4(b) | matchings with non-sign-proportional weights on one edge (u_1v_1+u_2v_2 and u_1v_1+2u_2v_2) | **open**; same twisted shape as the open non-unimodular Gram cell |
| 5 | coupled dimension, flattening ranks and slice rank do not separate the settled cells from cell 4(a); the port number does | proved (comparison) |

**Why it matters outside logic.** Think of several integer-valued bilinear statistics, each a sum of products of matched coordinates, observed partially on pairs of unknown integer vectors. Whether the observations can encode arbitrary Diophantine problems is a graph property of which coordinates the statistics share. A path of three edges or a triangle is enough. A matching is not. The two-edge path is the one genuinely open shape.

**Relation to round-one results.** Theorem 2 contains the rank-three part of RankLawForIntegralBilinearForms (one support of size 3) and extends it to families of rank-two forms. Theorem 3 contains RankLaw 1.1 for diagonal binary forms, adds sign twists and coordinate pins, and shows that H_3 × H_3-type block sums (disjoint edges) stay decidable. Cell 4(b) is the diagonal case of the open one-family Gram cell of RankLaw §3.

**Caution.** One is tempted to think that two rank-two blocks sharing a coordinate, or coupled by a rank-one functional, are universal "because the joint rank is 3". The natural construction reads out the output of the product but not its second input. Theorem 1 shows that in these cases the second input is trapped (π = 2), so the claim is unproved.

**Credits.** Diekert and Elder (equations with rational constraints in virtually free groups); J. Robinson (addition from multiplication and successor, 1949); Shitov (rank-three completion); Lipshitz (existential theory of addition and divisibility, cited by name as evidence only).
