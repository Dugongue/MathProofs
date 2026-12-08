# Module structure of bilinear SIS hashes: multiplication maps, trace maps, and the centroid

Status: **written proof, not independently audited.**

A bounded bilinear system with frame right unknowns computes the hash h_W(u) = (Σ_i B(u_i, w_{qi}))_q mod q (companion package SISHashesFromFixedBilinearMaps). Suppose the centre C of the adjoint ring of B is an order. Does the hash become ring-SIS or module-SIS over C? Only partly. The algebraic structure that the hash actually carries is the **left centroid** of B: the endomorphisms L for which B(Lu, v) = S·B(u, v) for some S. That ring sits inside C and can be much smaller.

| # | Statement | Status |
|---|---|---|
| 1.1 | The kernel lattices of the B-hash are modules over the left centroid LC(B), and (for spanning keys) over nothing larger. Centroid elements are central in the adjoint ring. | PROVED |
| 1.2 | Trace forms Tr(uv) of an order O: C ⊇ O, but LC = Z, and the hash is exactly unstructured Ajtai SIS. | PROVED |
| 2 | Multiplication map of an algebra R: the hash is R-module-SIS with s rows, r columns. | definitional |
| 2.1 | Ring-SIS and module-SIS are as hard as worst-case ideal and module lattice problems (Lyubashevsky–Micciancio, Peikert–Rosen, Langlois–Stehlé). | KNOWN (cited); hardness CONDITIONAL |
| 2.2 | f = g·h reducible ⟹ R-SIS reduces to SIS over Z[x]/(g) (dimension d·s drops to deg(g)·s). For x^d − 1 this reaches the generic floor s. | PROVED (the x^d − 1 case KNOWN) |
| 2.3 | Non-maximal orders of index f₀, q ∤ f₀: equivalent to the maximal order up to the factor f₀ in the norm bound. | PROVED |
| 2.4 | M_k(O)-SIS (s × r) is O-module-SIS with a ks × kr matrix. | PROVED |
| 3 | Ideal-SVP quantum attacks (Cramer–Ducas–Peikert–Regev; Cramer–Ducas–Wesolowski; Pellet-Mary–Hanrot–Stehlé) affect only asymptotic worst-case bases, not the hash for fixed B. | KNOWN, assessed |

**Single strongest statement.** The module structure of a bilinear SIS hash is the left centroid of B, not the centre of its adjoint ring. Trace forms of orders have a large centre but give unstructured SIS. Multiplication maps of orders give module-SIS, and reducible defining polynomials collapse it to a smaller ring.

**Known versus new.** Theorem 2.1, and the x^d − 1 collapse, are KNOWN and cited. The centroid characterisation (1.1), the trace-form example, the general factor-collapse statement, and the order-index and matrix-algebra equivalences were not found in the literature in this form. They are elementary.

**Weakest step.** Theorem 2.1 is quoted with the cited papers' parameter conditions. For a fixed B (fixed degree d) all statements are equivalences up to constant factors, and the asymptotic ring-SIS literature applies only to families of maps B whose size grows.

**Open.** Is the converse in 1.1 true for random keys with fewer than n right vectors per row? Is there an intrinsic formula, in terms of the centroid, for the effective SIS dimension of the B-hash?

**Credits.** V. Lyubashevsky, D. Micciancio; C. Peikert, A. Rosen; D. Micciancio; A. Langlois, D. Stehlé; R. Cramer, L. Ducas, C. Peikert, O. Regev; R. Cramer, L. Ducas, B. Wesolowski; A. Pellet-Mary, G. Hanrot, D. Stehlé; C. Peikert, Z. Pepin; J. B. Wilson (centroids); F. Manin (bilinear systems).
