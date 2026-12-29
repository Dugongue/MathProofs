# Local unitary cancellation for overlapping auxiliary factors

Suppose $C\ne0$ is cancellable for local unitary equivalence on $d$ labelled parties. Thus in all finite matching formats
$$
 X\boxtimes C\sim_u Y\boxtimes C\quad\Longrightarrow\quad X\sim_u Y.
$$
Products group corresponding legs. **Adding inactive parties to $C$ preserves cancellability even if the compared tensors use those parties arbitrarily.** Consequently in any order every product of nonzero factors supported on subsets of at most three parties is cancellable. The subsets may overlap without restriction, with separate registers at each incidence. Unitaries may mix all registers at a single party.

## 1. Simultaneous cancellation

Let $(A_i)_{i=1}^m$ and $(B_i)_{i=1}^m$ be lists in the same $d$-fold tensor space. Suppose one tuple of local unitaries takes every $A_i\boxtimes C$ to $B_i\boxtimes C$. Then one tuple takes every $A_i$ to $B_i$.

For any list $(T_i)$ of arbitrary common $d$-party format set $L(A,T)=\sum_i A_i\boxtimes T_i$. Reordering registers and extending the given unitaries by identities gives $L(A,T)\boxtimes C\sim_u L(B,T)\boxtimes C$. Cancel $C$. If a tensor is zero, the other is also zero. Thus all permutation contractions of $L(A,T)$ and $L(B,T)$ agree.


For a tuple $\pi$ of $d$ permutations on $s$ letters write $P_\pi$ for the resulting copy permutation operator. With $I,J$ ordered lists of $s$ indices, let
$$
 K_\pi(A)_{I,J}=\langle A_{j_1}\otimes\cdots\otimes A_{j_s}, P_\pi(A_{i_1}\otimes\cdots\otimes A_{i_s})\rangle,
$$
using inner products linear in the second argument. The permutation contraction of $L(A,T)$ expands as $\sum_{I,J} K_\pi(A)_{I,J}K_\pi(T)_{I,J}$. Use $T=\overline A$ and $T=\overline B$ in fixed orthonormal bases. Since the permutation matrices are real, subtracting the resulting two equalities gives
$$ \sum_{I,J}|K_\pi(A)_{I,J}-K_\pi(B)_{I,J}|^2=0. $$
These labelled contractions separate simultaneous unitary orbits. Indeed invariant polynomials in entries and conjugates separate compact orbits by polynomial approximation and averaging. Scalar unitaries allow just equal degrees in entries and conjugates. Polarize in the lists and insert specified labels into each occurrence. The resulting invariant multilinear forms pair copies with conjugate copies by separate party permutations, by Schur–Weyl duality. This proves simultaneous cancellation.

## 2. Inactive parties

Let the new parties have auxiliary dimension one. An equivalence between $A\boxtimes C$ and $B\boxtimes C$ acts on the new parties only by ordinary local unitaries on the spaces of $A,B$. Absorb their inverses into $B$. In a fixed product basis on those parties take all slices of $A$ and the adjusted $B$. The active unitaries carry the first list times $C$ to the second list times $C$, with the same unitary tuple for every slice. Section 1 cancels $C$. Reassemble and restore the absorbed maps to conclude $A\sim_u B$.

Apply this argument to the [three-party cancellation theorem](../TensorCancellationAndWidth/Tripartite.md), padding with one-dimensional factors for a smaller active set. For a product of such auxiliaries, cancel one factor at a time with all remaining registers grouped into the compared states. This proves the assertion for arbitrary overlaps.
