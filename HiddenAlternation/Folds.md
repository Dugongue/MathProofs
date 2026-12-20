# Classifying every two-branch aggregation library

## Model

An instance consists of a polynomial-size Boolean circuit $C$ with $n$ input bits and a list of $n$ binary truth tables from a fixed library. At depth $i$ apply its table to the value of the suffix at bit zero and bit one, in that order. The terminal value on a string is $C$ on that string. The instance is closed. Its full tree is implicit. The empty list is allowed. The circuit may ignore bits, use constants and multiplex on any input. A gate at the leaf cannot call the result of a fold. This last distinction is decisive.

Call a binary table **unary** here if at most one argument is essential, including constants. Call it affine if it has degree at most one in algebraic normal form over the two-element field. A negating unary table means a complemented projection. Libraries are reusable in arbitrary order.

**Theorem.** The following tests exhaust the sixteen binary operations and every library of them. Completeness is under polynomial-time many-one reductions.

| Surviving tables | Complexity |
|---|---|
| Only unary | P |
| All affine, some genuinely binary | $\oplus\mathrm P$-complete |
| Only monotone unary tables, constants and OR, with OR present | NP-complete |
| Only monotone unary tables, constants and AND, with AND present | coNP-complete |
| All other libraries | PSPACE-complete |

Here $\oplus\mathrm P$ asks for odd parity of the accepting polynomial-length witnesses of a polynomial-time predicate. These are completeness and upper-bound statements without class separation assumptions.

## Proof

Depth-first evaluation uses polynomial space. Unary tables select one path with a possible accumulated complement or stop at a constant. For OR with monotone unary tables a single path certifies truth, respecting projections and stopping at a constant if encountered. The all-OR list computes circuit satisfiability. Complement for AND.

For affine tables write $f(u,v)=a u+b v+c$ modulo two. Expand the root into the sum of all terminal values weighted by the product of the selected coefficients on their paths, plus one term per internal node equal to its constant times the product above it. A witness encodes a length and a path with canonical zero padding, so each node occurs exactly once. Checking a contribution is polynomial. Conversely the genuinely binary affine table is XOR or its complement. XOR gives parity directly. For the complemented table the internal constants contribute one modulo two for every positive depth because the number of internal nodes is odd. Flip the leaf value at exactly the all-zero address to cancel it. This proves parity completeness.

Every nonaffine table has one exceptional entry or three ones. More precisely it is AND of two independently signed inputs, possibly complemented. A nonmonotone such table has a decreasing edge and hence gives NOT on a suitable section. A genuinely binary affine table also gives NOT by fixing one input. Thus any remaining library either has AND and OR directly or supplies a nonaffine table and a way to negate. The remaining issue is whether a fixed list of levels can implement these operations when a whole level must use the same table.

### Synchronizing signs without an extra oracle

Suppose both nondecreasing and decreasing nonconstant sections are available in a **single** table. One level can then pass or complement a child independently at every node by filling the other child with a constant. A nonaffine table with both kinds of section can implement AND and OR using a sign level above and below it. The nonaffine table determines a signed conjunction and the sign levels undo or dualize its signs. Use a constant-depth macro for every quantified variable.

If XOR or equivalence supplies the sign level, both section types are available there as well. If only a complemented projection supplies negation together with AND or OR, use a whole level of that projection before and after the gate to obtain its dual. The remaining nonaffine nonmonotone tables with no positive section are NAND and NOR. For NAND the repeated two-level tree can compute AND by duplicating the inner NAND, and OR by feeding it two inner negations. NOR is dual. For example with $N$ denoting NAND,
$$
 N(N(x,y),N(x,y))=x\wedge y,\qquad
 N(N(x,x),N(y,y))=x\vee y .
$$

For precision about constant children in the constructions above, every table used in a macro is surjective. A constant child can therefore be supplied by an entire remaining subtree of any prescribed depth. For each required output and table fix a pair of inputs giving that output. On a path within a constant subtree update the required bit by the corresponding entry of this pair. No exponential truth table is written.

A polynomial-size leaf circuit reads the path bits one macro at a time. At each macro its constant-size lookup returns the next simulated assignment bit or starts constant mode. At the end it runs the original matrix on the simulated assignment or returns the constant-mode bit. Thus every quantified Boolean formula compiles with polynomial overhead and correct truth by induction. This proves the last row.

## Minimal generators and exact repairs

The singleton PSPACE compilers are precisely the nonmonotone nonaffine tables. After removing these, the minimal pairs are AND with OR, or either of them with a complemented projection, XOR or equivalence. Indeed the proof constructs each compiler and every surviving library avoiding them falls under an earlier upper bound. This is a statement about the displayed compiler classification, not a separation of complexity classes.

For independent nonnegative deletion prices, to reach one of the four upper-bound families minimize the cost of deleting everything outside the corresponding allowed menu. To leave the last row at minimum cost take the least of these four prices. With shared implementations use the hitting sets of the singleton and pair supports. If the target is specifically the unary regime, a remaining parity computation is not an acceptable repair.

The terminal representation matters. Replacing the circuit by an explicit list of all leaves makes the entire tree evaluable in time linear in that list. Providing only a restricted leaf family can also invalidate the gadget wiring. Thus the same local truth tables alone cannot classify an arbitrary problem.
