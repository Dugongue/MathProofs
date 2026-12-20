# A recognizable hierarchy of fixed-time three-body launches

## Decision problem

Use the Newtonian planar three-body problem with gravitational constant one, labeled positive rational masses, rational positions and velocities, and time **one**. The question on a valid launch is whether the distance between bodies 1 and 2 exceeds one. Invalid encodings and launches outside the stated family are rejected. This gives total languages, with a polynomial-time validity test. The restrictions are defined on initial data, closed under common translations, boosts and orthogonal frame changes preserving rationality. They describe a designed family of orbits. They are not a classification of all gravitational initial conditions.

**Theorem.** There exists a single polynomial-time recognizable family with two polynomial-time readable permissions A and B. Allowing a subset of these permissions accepts launches requiring at most that subset. The corresponding distance languages have the following classifications under polynomial-time many-one reductions.

| Allowed | Decoded prefix | Complexity |
|---|---|---|
| Neither | Empty | P |
| A | Existentials only, or empty | NP-complete |
| B | Universals followed optionally by existentials, or empty | $\Pi_2^P$-complete |
| Both | Unrestricted | PSPACE-complete |

More generally, fixing the starting quantifier and exactly $j\ge1$ nonempty alternating blocks yields $\Sigma_j^P$-completeness or $\Pi_j^P$-completeness respectively. The classes need not be distinct. No formula, gate list, precision advice or inverse certificate is part of the input.

## Construction

Use [Doron-Arad and Mossel, Lemmas 1.2 and 1.3 and Appendices A, B and E](https://arxiv.org/pdf/2612.22767), with the deterministic choices in [the inverse proof](Inverse.md). Fix their sufficiently large constant padding so that false instances have final distance below $1/2$ and true ones above $2$. Their proof supplies collision freedom over the prediction interval. Convert target time $T$ to one by multiplying velocities by $T$ and masses by $T^2$, leaving positions fixed. This is direct substitution in Newton's equation. The inverse measurements are unchanged.

Take prenex Boolean formulas binding distinct variables in canonical order. With last block existential use a nonempty conjunction of three-literal clauses. With last block universal use a nonempty disjunction of three-literal terms. Empty prefix uses the first layout with constants. Fix left association and repeat entries when padding to width three. Represent every literal by the same tree $X\vee\neg Y$, using $(X,1)$ for a positive variable, $(0,Y)$ for a negative one and $(c,1)$ for a constant $c$. Require canonical choices so leaf data suffice. The usual complete problems retain these layouts. In detail, encode a polynomial-time Boolean verifier by a circuit with existential gate witnesses for its accepting computation, using width-three clauses. Merge these variables into a last existential block. For a last universal block encode rejection and negate the clauses and witnesses. For unbounded alternation one may append a final existential gate block to a prenex quantified formula. These transformations preserve truth and polynomial size.

Set $U(Z)=\neg(\neg Z\wedge1)$. Start with $U$ of the matrix. Working inside out replace a prefix step on the current expression $Z$ by $Qx\,U(Z)$. This adds constant size per step and leaves the intended value unchanged. Compile by the cited maps. Use the full launch family of these outputs modulo common frame changes described above.

## Reading the permissions from a launch

Let $s=m/64$ be the unsubstituted word length recovered in [the inverse proof](Inverse.md). In fact just the length suffices for the prefix. By [equations (30)–(38)](https://arxiv.org/pdf/2612.22767#page=20), negation increases length by one, conjunction has length $22s_1+8s_2+32$ and disjunction has length $23s_1+9s_2+32$. Thus $U$ has length $22s+63$, always odd. A universal step maps the previous length $s$ to $30(22s+63)+32$, and an existential step to $32(22s+63)+32$.

Read residues modulo four. Residue two gives universal, zero gives existential, and odd means the base. Invert each affine rule exactly, checking divisibility and strict decrease. Stop at the odd base and undo its wrapper. Thus the number of iterations is logarithmic in the word length. The matrix length determines the number of clauses or terms since adding a fixed-size clause or term strictly increases length. Test counts up to the formula length bound $n$ from the inverse proof.

Require A if the prefix starts existentially or has an existential-to-universal transition. Require B if any universal occurs. This defines two functions of dimensionless measurements of mass and relative motion. Their joint permission table is exactly the one above. A does not count every existential response. Responses after a universal block are free unless another universal block follows.

## Recognizing the whole launch

The recovered tree shape determines the length of every subword, independently of the assignment. To read a particular leaf under a chosen assignment descend from the root through the gate words in (30)–(32). At a quantifier choose the copy for the assigned value. At a binary connective choose the desired operand. Every operand occurs at least once by the explicit words $C(X,Y)$ and $XYC(X,Y)^{-1}$. At negation use its operand. Compute offsets by summing the lengths of preceding pieces and reverse order and invert signs whenever traversing an inverse. This uses polynomially many operations on polynomial-bit offsets.

At the leaf read its 64 substituted bits by the inverse algorithm. The identity and the two orientations of the symbol zero have distinct substitution patterns by (34). The identity means false and either orientation of zero means true. Evaluate each leaf on the all-zero assignment and the single-one assignments. A constant or a single variable is uniquely determined by these tests. Only the unnegated leaves are read, since negations are in the known tree. Reconstruct the formula and check the grammar.

Finally regenerate its rational launch. Check equality of the masses and of the Gram matrix of the four relative vectors $X_1,X_2,V_1,V_2$ based at body 3. Equality of the Gram matrices induces a linear isometry on the spans by sending matching vectors to each other (zero linear combinations have zero squared norm on both sides). Extend it orthogonally. The omitted position and velocity are precisely common translation and boost. Thus acceptance certifies the physical prediction by symmetry, even on adversarial inputs. Conversely the decoding proof accepts every generated launch in every allowed frame.

All loops can be capped by polynomial bounds on valid inputs. In particular $n<b\le O(N)$ for raw input bit length $N$, gate counts and factor counts are at most $O(N)$, and numerical inverse operations use fixed polynomial precision. Reject failed checks or exceeded bounds. The asymptotic padding constant may be enlarged once for these estimates. This is an existence proof with no practical cutoff claimed.

Membership now follows by evaluating the recovered formula in the designated class. Hardness follows by the forward construction on the corresponding complete problems. For the empty prefix evaluate directly. This proves the theorem.

## A shorter transfer argument for promise families

For an arbitrary polynomial-time compiler with consistent physical answers, polynomially bounded preimages and a polynomial-time check of a proposed preimage, a weaker promise conclusion often needs no inverse. Promise that an input has a preimage in a chosen formula class. For an existential-first class guess a preimage in its first block and require correctness. For a universal-first class quantify over candidate preimages universally in its first block and impose truth only for valid ones. All valid preimages give the same answer, and at least one exists. Polynomial space can enumerate candidates. Here the mass ratio provides the length bound even without a grammar. This shortcut alone supplies neither a P test for validity nor the empty-prefix P bound. The explicit inverse supplies both.
