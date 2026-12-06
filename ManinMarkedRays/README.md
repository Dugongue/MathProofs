# Intrinsic Manin rays over the exact range of base fields

A smooth projective variety of general type can carry an intrinsically ordered rational-curve ray observer over \(k\), stable under every field extension, **exactly when \(k\) is not algebraic over a finite field**. The observer's choice vertices are actual rational points in a specified ordinary \(R\)-equivalence component. Its rays parametrize pairs \((K,z)\) with \(K\) a nonempty compact subset of Cantor space and \(z\in K\). A single rational model works in characteristic zero. In each positive characteristic a single model over \(\mathbb F_p(t)\) works after choosing the image of \(t\). [Theorem and both directions of proof](FieldCriterion.md)

The [standalone Hexagon manuscript](HexagonDraft.md) contains both directions, the marked-fibre proof, and the examples with distinct evaluations.

## The geometric result for Hexagon

Fix the singleton-witness construction over an admissible field. Mark any finite list of apex points with at least two distinct values. If \(T\) is their spanning subtree and \(m_v\) counts labels evaluated at \(v\), the minimum polarization degree is \(2|E(T)|\). In every characteristic the entire evaluation fibre at that degree is the smooth projective scheme
\[
   \prod_{v\,\mid\,q_v\ge3}\overline M_{0,q_v},
   \qquad q_v=\deg_T(v)+m_v.
\]
On a fixed pair of adjacent apices the minimum stays **two**. Sending \(r-1\) labels to the first and one to the other gives \(\overline M_{0,r}\) for every \(r\ge3\), with the standard forgetful maps as labels are dropped on the first side. Four **distinct** evaluations at a trivalent apex and its three neighbors already give \(\mathbb P^1\) in degree six. More generally, distinct evaluations realize \((\mathbb P^1)^r\) for every \(r\ge1\). In the fixed adjacent-pair example the three-label minimum fibre is a point and the four-label fibre is a projective line. In the variant with smooth witness factors \(S_e\), multiply by \(\prod_{e\in E(T)}S_e\). The proof accounts for deformations of nodes next to contracted components and for stabilizer group schemes in positive characteristic. [Marked evaluation theorem](MarkedGeometry.md) · [Construction and intrinsic adjacency tests](GeometryAdvance.md)

## What the same ray observations imply for map extension

The geometric observer supplies the cylinder data of \(K\) to one fixed locally finite simplicial pair with target \(S^2\). The rank and deletion conclusions below concern that topological pair. They do not require computing over a presentation of an arbitrary ground field.

- At each fixed \(\omega+n\), \(n\ge0\), the full cylinder-hit table of \(D^{\omega+n}K\) has exact strong Weihrauch degree \(J_{\omega+2n+1}\). An enumeration of its open complement has degree \(J_{\omega+2n}\). There are computable inputs with a unique intact degree tuple of the corresponding trimmed-audit degree, even though every single four-simplex deletion admits a uniformly computable filling. [Limit-stage proof](LimitRank.md)
- On the original pair, for **any nonempty set** of deleted top simplices, the least unrestricted degree height is \(\max(R_k,L_k)\), where \(k\) is the earliest damaged stage. \(R_k\) and \(L_k\) are the optimal heights of the surviving rank and splitting tests. Later cuts still affect which signed degree tuples occur. Two consecutive designated cuts can make a prescribed tail degree \(-N\) cost exactly \(\max(R_k,L_k,N(2N-1)+1)\) for the stated orientation and wrapper. An independently specified binary restart schedule uses the modified pair in §3. [Multiple-deletion proof](MultipleCuts.md) · [One-input construction](DeletionAdvance.md)
- In a row with \(h>0\) deleted simplices the \(h\) oriented boundary classes in \(\pi_3(S^2)=\mathbb Z\) sum to \(2Q_j(d)\), with \(Q_j\) its degree equation. Every such charge vector occurs. Thus \(h-1\) free integers survive even after passage to \(P_3S^2\). An individual hole can be filled in a specified relative class exactly when its charge is zero. [Proof and full relative class space](PunctureClasses.md) · [Intact filling classes](RelativeClasses.md)

## Correction to the finite-stage audit

For \(n\ge1\), the full hit table of \(D^nK\) has degree \(J_{2n}\). The previously stated \(J_{2n}\) bound on the **whole** unique audit applies when the unused final existential tests \(E_t(s,m)\) are omitted. The format that actually records them has degree **\(J_{2n+1}\)**. Its entries can decide whether the final derivative contains a second point in a nominated cylinder, a further existential test. At stage \(\omega+n\) the analogous costs are \(J_{\omega+2n+1}\) and \(J_{\omega+2n+2}\). Both audit formats are available on the same pair by changing the boundary input. [Correction and sharp lower bounds, §4](LimitRank.md) · [Finite-stage constructions](FiniteRanks.md) · [Certificate definition](RankAudit.md)

The geometric statements, the extraction degrees, and the deletion and homotopy formulas have written proofs. Two supporting calculations have separate Lean kernel and axiom checks. They are the infinite-ray obstruction for a symmetry with finitely many fixed points and the polynomial identity for the displayed elliptic section. [Checked statements and proofs](LeanProofs.md)
