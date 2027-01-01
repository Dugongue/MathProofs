# Exactly when enlargement preserves truth with parameters

Use the [support convention](Support.md) and [intrinsic set codes](Frames.md). For uncountable cardinals $\rho\le\sigma$ and label sets $I\subseteq L$ of sizes at least $\rho,\sigma$ respectively, extend an old vertex by its same rule on the support and the residual norm. Then

$$
G(\rho,I)\prec G(\sigma,L)
\quad\Longleftrightarrow\quad
(H_\rho,\in)\prec(H_\sigma,\in).
$$

Here $\prec$ means that **every** first-order formula has the same truth on each finite tuple from the smaller structure. In particular any increase in ambient dimension at a fixed support cutoff is elementary. An increase in support can be detected even with no change in dimension, for example from a successor cutoff to the successor of a strictly larger definable cardinal with a different first-order property. Concretely, take $\rho=\aleph_1,\sigma=\aleph_2$. Existence of an uncountable ordinal distinguishes them.

## The diagram of a finite tuple

Every joint value of finitely many supported rules on the larger domain occurs on the smaller domain by retaining just the union of their old supports and one additional axis, putting the residual length there. This proves that extension is well defined even when a vertex has different supports. Equality and adjacency are preserved and reflected.

For a finite tuple relabel the union of its supports by an ordinal $\delta<\rho$, retaining the functions on $\ell^2(\delta)\oplus\mathbb R$ even on the additional axis. Call this the tuple record. It belongs to $H_\rho$ even when the original indices are unbounded in $\rho$ or are not ordinals at all. Here are details of its coding.

Record the real coefficients of each symmetric multilinear form on basis tuples. Check each multilinear bound on rational finite vectors, giving unique extension by density. Check the series norm bound on each integer ball using suprema of homogeneous terms on a rational dense unit ball, and check the range, evenness and Lipschitz conditions on the dense set. These are first-order set conditions. All tables, finite tuples, real codes and the retained index ordinal together have hereditary size at most $\max(|\delta|,\aleph_0)$. Even norms of whole polynomials are given by tests on that same dense set. The tests have their actual meaning in $H_\rho$ since all real codes, finite vectors and needed individual bounds are present. The argument never requires the set of all real codes to be an element.

Atomic equality is agreement on the dense set. Adjacency asks for a difference above $1-1/n$ somewhere there for every positive integer $n$. For an existential quantifier choose a new ordinal of coordinates appended after the old ones and a new rule on the combined coordinates plus a residual axis. Reinterpret every old rule using the combined norm of the fresh block and the residual axis as the old residual length. Evaluate the subformula on this enlarged record. Every actual extension admits such a record by enumerating the new support outside the old union. Conversely enough unused labels are available for any allowed record and a residual axis. In particular there is no demand to store an actual enumeration of a cofinal support inside $H_\rho$. Boolean operations complete a uniform syntactic induction.

This gives a translation of formulas with recorded parameters into membership, independent of the cutoff. It proves the reverse implication of the displayed theorem since the same record works upstairs. For the proper class version the identical argument uses arbitrary ordinal blocks and actual sets as records.

## Recovering elementarity from the graph

For any finite tuple of elements of $H_\rho$, choose the rooted codes of [Frames](Frames.md) on small coordinate frames. Use the polynomial frame traces with the squared perpendicular component included. These zero sets do not gain points on extension, since that component includes the squared norm in all new directions. Individual old point poles extend using the radial functions of [Support](Support.md). Directed relation traces on the chosen frame keep their values at the tested affine combinations. Thus the old representatives still collapse to exactly the same sets. All subsets and cross relations used by the interpretation are available in both structures. Apply elementarity of the graph to the translated formula on those representatives. This gives the forward implication.

The argument also gives translations of **sentences** in both directions without any elementarity hypothesis. For the full graph of infinite dimension $\kappa$, the upper translation to $H_{\kappa^+}$ uses the same coefficient coding directly on the largest cardinal $\kappa$ of that domain. The largest cardinal is correctly recognized because every bijection between its ordinals is present. There is no extra residual axis in that case.

## The precise role of support

The two versions have identical sentence strength when the full graph has dimension $\kappa$ and the supported one has bound $\kappa^+$, even if the latter has a much larger ambient dimension. This is an equivalence by translations, without asserting that the two graphs are elementarily equivalent. For example the full graph has a frame to which no point can be added, obtained by scaling an orthonormal basis by $\sqrt8$. Equal distances to all those points would force constant basis coefficients, hence the zero vector, at the wrong distance. Every supported frame extends by a fresh direction in its centered representation.
