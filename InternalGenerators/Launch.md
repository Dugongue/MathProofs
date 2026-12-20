# One fixed launch, with no external choices

## Transfer to three-body prediction

Use the specific polynomial-time reduction of Ilan Doron-Arad and Elchanan Mossel, [The Three-Body Problem is Computationally Hard, v1](https://arxiv.org/abs/2612.22767v1), together with the [relative-state inverse](../ThreeBodyFrontiers/Inverse.md) and [recognition method](../ThreeBodyFrontiers/Classification.md). The inverse is a separate informal project argument. The original paper supplies the forward reduction. We give the grammar extension here and also an independent promise argument for the positive complete levels below.

**Claim.** For each fixed finite table and routing menu there is a family of rational, planar, collision-free three-body launches at time one with the classifications in [Graph](Graph.md) for every sublibrary. The observation is the distance of two labeled bodies exceeding one. All binding and combination operations are compiled into initial data. The predictor receives no controls, formula or gate list. Deletion restricts the allowed initial data. No additional forces or interventions are introduced.

Fix a maximum arity $r\ge2$ once, including the pins and equality. Extend smaller tables to $r$ slots by ignoring trailing slots, allowing the corresponding cylinders. Use a common matrix grammar. Each atom has a full disjunction over the $2^r$ tuples $a$ in lexicographic order of the terms
$$
 c_a\wedge \bigwedge_{j=1}^r \ell_{a_j}(x_j),\qquad
 \ell_1(x)=x,\quad\ell_0(x)=\neg x.
$$
The constants $c_a$ are the actual support bits. Use the same wire in every occurrence of slot $j$ within that atom. Allow bound bits and constants as wires. Conjoin a nonempty list of atoms using fixed left association. All connectives have fixed binary association. The representation works for arbitrary allowed tables and costs constant size per occurrence. It needs no syntactic identifier distinguishing two implementations of the same support. If distinct ports are needed, the graph describes them, and existence of an accepted path is tested on the fold word.

Use the same padding as in the earlier recognition method. With $U_0(Z)=\neg(\neg Z\wedge1)$ start at $U_0$ of the matrix and wrap each bit as $Qx\,U_0(Z)$. By [the source's (30)–(38)](https://arxiv.org/pdf/2612.22767#page=20), before the uniform 64-bit substitution, lengths for universal and existential steps are
$$
 30(22s+63)+32,\qquad 32(22s+63)+32.
$$
They have residues two and zero modulo four, respectively. The base length is odd. The relative-state inverse obtains the length and random access to the substituted word from the mass ratios and relative conic measurements, with the specified numbering of circuit wires. Recover the prefix by exact division. After unwrapping the base, the number of atoms is determined by strict length growth since every atom has the same tree independent of its bits. This is why the arity bound is fixed before deleting generators.

At each prescribed leaf, descend by the known word lengths through the gate expansions, selecting the desired assignment copy at a quantifier and accounting for inverse words. The identity and the generator or its inverse read differently under (34). All-zero and single-one assignments distinguish each constant and each bound variable. Verify the DNF layout, consistent slots, allowed tables and prefix path. Recompile and check equality of masses and of the Gram matrix of initial relative positions and velocities. Such equality gives an orthogonal identification of the spans and hence agreement up to common frame changes. Reject all failures. Polynomial caps on valid lengths and the inverse arithmetic are given in the relative-state argument. This yields the validity test for the total language. In particular a different graph path realizing the same prefix is not accidentally removed.

The forward reduction gives false distances below $1/2$ and true distances above $2$ with sufficient constant padding. Multiply initial velocities by the original target time and masses by its square to set time one, leaving positions unchanged. These changes preserve the dimensionless inverse. Thus reading and evaluating the program gives the upper bounds and compiling the hard instances gives the lower bounds.

### What remains true without the launch decoder

On the promise of a generated launch one can independently obtain the upper bounds at all positive complete grades. By [Appendix B, (92)–(108)](https://arxiv.org/pdf/2612.22767#page=36) the mass ratio $m_3/m_1=H^6$ has binary length bounding the formula length, unchanged by the time normalization. Check a proposed polynomial-size preimage by regeneration. At an existential-first level guess it in the first block. At a universal-first level test all proposed preimages in the first block, accepting invalid guesses vacuously. The promise gives at least one valid guess and physical consistency makes all valid answers agree. At unrestricted depth enumerate candidates in polynomial space. This alternate proof gives no general P-time recognition or ground algorithm.

## Interpreting removal physically

With a complete terminal table, apply the two-edge graph in [Graph](Graph.md). A is an existential fold with a return to the entry type. B is the universal fold opening the recursive component. The terminal folds combine alternatives using the source's conjunction and disjunction words on gravitational encounter shears. Removing the return keeps an existential response available, but a new universal subproblem cannot follow it in this grammar. Removing the opening leaves existential iteration. Removing both leaves only ground evaluation. This is a restriction on internal compiled programs recognizable through the launch construction. It is not a claim that a single force coefficient represents A or B on arbitrary Newtonian data.

A different and independent removal keeps **all** routing and deletes one of the two tables forbidding $111$ and $000$. With both present there is a complete terminal basis. With either alone every quantifier depth becomes polynomial by the common-operation proof. Here the entire hierarchy can disappear from the classification even though both types of fold are still permitted. This second intervention changes what the branches can test.

The results concern a designed subfamily and the fixed representation described above. Neither the reduction nor the inverse proves a general classification of arbitrary three-body orbits.
