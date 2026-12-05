# Embedding determinant-character tests into balanced stalled pencils

Fix a finite field \(k=\mathbb F_q\) with \(q>2\) and write \(m=q-1\). All reductions take dense explicit input. Work with a bimap \(T:U\times V\to W\). The three mode matrices of a bimap transporter have determinant tuple \((d_1,d_2,d_3)\). For a covariant three-tensor, invert the first two determinants in this convention. The condition that all three equal one is unchanged.

**Theorem.** For each \(w=(w_1,w_2,w_3)\in(\mathbb Z/m)^3\), there is a deterministic polynomial-time map sending arbitrary tensor pairs to equal-side, concise multiplication-tensor pairs of side \(N\equiv1\pmod m\) such that the following properties hold.

1. Ordinary TI agrees with ordinary TI on the input pair.
2. The output has an SL transporter if and only if the input has a transporter with \(\prod_i d_i^{w_i}=1\).
3. In every orientation of either output, the square slice determinant is identically zero or has a nonlinear absolute factor. For every divisor \(e>1\) of \(m\), cancellation of transpose-dual strict types and reduction of multiplicities modulo \(e\) leaves a block of matrix-mode dimension growing polynomially in the output side length. In particular the leftover is larger than logarithmic. These assertions are invariant under arbitrary independent input basis changes.

As a consequence there is a deterministic constant-query conjunctive reduction from unrestricted \(\mathrm{TI}_{\mathrm{SL}}(k)\) to \(\mathrm{TI}_{\mathrm{SL}}(k)\) on this region. A deterministic same-field many-one reduction to ordinary TI for **the whole region** would imply the unrestricted reverse reduction. The known ordinary conjunction construction packs its constant number of outputs. This is a positive equivalence of the reduction tasks, with the restriction reducing to the unrestricted task by identity. The result concerns the old linear-factor and logarithmic transpose-remainder sufficient conditions. It does not exclude methods that analyze these balanced pencils in other ways. [Classical-groups Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) · [Ordinary conjunction compiler](https://github.com/Dugongue/MathProofs/tree/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/TensorDeterminantConjunction)

## 1. Encoding one character in a triangular algebra

Use the earlier weighted triangular-corner encoding, with a chain of extra vertices to calibrate the common parameter. The triangular tensor-to-algebra construction and the weighted determinant method predate the present theorem. [Grochow–Qiao, tensor-to-algebra constructions](https://doi.org/10.1137/21M1441110) · [Earlier weighted corner method](https://github.com/Dugongue/MathProofs/tree/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/TensorDeterminantProfileMethods)

For a positive format choose three integers \(k_i\ge2\) congruent to \(w_i\) modulo \(m\), with \(k_3\le\min(k_1,k_2)\). This needs only lengths bounded in terms of \(m\). Put \(U\otimes k[t]/t^{k_1}\), \(V\otimes k[t]/t^{k_2}\), and \(W\otimes k[t]/t^{k_3}\) in the upper triangular corners \(01,12,02\), respectively, and use \(T\) coefficientwise for their \(01\)-by-\(12\) multiplication, reduced modulo \(t^{k_3}\). The diagonal vertices are local algebras \(k[t]/t^{M_j}\) with lengths larger than all incident lengths. They act on both sides of every corner by the displayed parameter.

There are also \(r\) extra vertices after vertex 2. Link them successively in a directed chain starting at vertex 2, using a one-dimensional free \(k[t]/t^{2m}\)-module in each link. All other off-diagonal corners, and all other products between two off-diagonal corners, are zero. This defines an associative unital algebra \(A_T\), since the one possibly nonzero off-diagonal product is bilinear over the common parameter rings, and any triple product of off-diagonal corners vanishes with either bracketing.

Choose the first three \(M_j\) divisible by \(2m\) and the extra \(M_j\) congruent to 2 modulo \(2m\), all large enough. Set
\[
 r\equiv -\sum_{i=1}^3 (\dim V_i)\binom{k_i}{2}\pmod m,
 \qquad 0\le r<m,\qquad (V_1,V_2,V_3)=(U,V,W).
\]
The semisimple quotient is a product of residue copies of \(k\). To verify this, the ideal of all diagonal multiples of \(t\) and all off-diagonal corners is nilpotent by triangularity and the truncation bounds, and the quotient is semisimple. In an algebra isomorphism the images of the displayed vertex idempotents can be aligned to the target idempotents matching them modulo that radical. For idempotent systems \(f_j\) and \(e'_j\) with the same reductions, the unit \(\sum_j e'_j f_j\) lies in \(1+\operatorname{rad}(A_{T'})\) and conjugates one system to the other. Such an inner map has determinant one: multiplication on either side by a radical element is nilpotent, so left and right multiplication by a unit in \(1+\operatorname{rad}\) each have determinant one. The directed nonzero corner graph has total reachability order. Its successive links are all present independently of whether any product is zero. Thus its vertex permutation is the identity.

After alignment, the first-order coefficient \(\lambda_j\) of the diagonal parameter change must agree at the ends of every nonzero corner. Indeed \(t_i x=x t_j\) in that corner, and reducing its transformed identity in the first nonzero parameter layer forces the first coefficients to agree. This uses that all corner lengths are at least two and that the corner map modulo \(t\) is surjective. The graph is connected, so there is a common nonzero \(\lambda\). The three original corner maps modulo \(t\) are invertible and transport \(T\) to \(T'\). Conversely any such bimap transporter extends by acting on the corners over \(k[t]\) and fixing the diagonal and the auxiliary chain.

On a corner of length \(k_i\), the \(t^h/t^{h+1}\) map is \(\lambda^h g_i\), so its determinant is \((\det g_i)^{k_i}\lambda^{(\dim V_i)\binom{k_i}{2}}\) after multiplying the layers. A diagonal of length \(M_j\) contributes \(\lambda^{\binom{M_j}{2}}\). An auxiliary link contributes one, since its length is \(2m\) and both its scalar and triangular exponents are divisible by \(m\). The original diagonal contributions are one and the extra diagonals contribute \(\lambda^r\). The specified choice of \(r\) cancels the remaining parameter power. Thus the set of algebra-isomorphism determinants is exactly the set of requested input character values, with no restriction on the shapes or slice ranks of \(T,T'\).

## 2. Forcing the balanced stalls without changing the character

Let \(N_0=\dim_k A_T\). Take \(s=1+m(N_0+1)\), let \(0\le b<m\) satisfy \(b\equiv-N_0\pmod m\), and put
\[
 B_T=A_T\times\prod_{j=0}^b M_{s+jm}(k),
\]
in an ordered basis with the matrix-factor bases last. Every added factor has dimension 1 modulo \(m\), so the common side dimension is \(N\equiv1\pmod m\). The multiplication tensor is concise because multiplication has a unit. Each matrix factor is characteristic as the noncommutative simple direct factor of its size: every simple quotient of \(A_T\) is \(k\), and the matrix sizes are distinct. Thus any algebra isomorphism of two such products respects them. Every automorphism of a matrix factor is inner and has determinant one on its vector space, by cancellation of the determinants of left and right multiplication. This gives the same algebra-isomorphism determinant set as in Section 1. In the remainder of the construction we use the first matrix factor \(M_s(k)\). [Skolem–Noether in the Stacks Project](https://stacks.math.columbia.edu/tag/074P)

For unital associative multiplication tensors, ordinary isotopy is equivalent to algebra isomorphism. More precisely all normalized isotopies are \((L_u\phi,R_v\phi,L_uR_v\phi)\), where \(\phi\) is an algebra isomorphism and \(u,v\) are units. Evaluating the isotopy on each unit makes the first and second maps uniquely recoverable from the third and \(u,v\), and substitution gives the multiplicative map. The algebra determinant is therefore the first two determinants divided by the third. All-mode SL requires \(\det\phi=1\), and an algebra isomorphism of determinant one gives an all-mode SL isotopy by taking \(u=v=1\). This proves statements 1 and 2 of the theorem. Equal zero-dimensional input formats have zero tensors and can be sent to a fixed positive pair produced by the same construction. If input format mismatch is permitted in the encoding, send it to the image of a fixed ordinary NO pair of positive format.

For the rank divisor, in a label orientation belonging to either input of the product, the matrix factor contributes the slice determinant \((\det X)^s\) for a generic \(s\)-by-\(s\) matrix \(X\), because left or right multiplication acts on \(s\) copies of the natural space. In the output-label orientation use the trace pairing on \(M_s(k)\) to write its label functional as \(Q\mapsto\operatorname{tr}(XQ)\). The slice of the trilinear form is \((Y,Z)\mapsto\operatorname{tr}(XYZ)\), whose determinant is \((\det X)^s\) times a nonzero constant. The determinant of a generic square matrix is absolutely irreducible. One way to see irreducibility is that matrices of rank at most \(s-1\) form the image of pairs of rectangular matrices under multiplication, and the determinant has multiplicity one at \(\operatorname{diag}(1,\ldots,1,0)\). Its degree \(s\) is at least two. In the product tensor the slice matrices are block diagonal. Their determinant is zero if the other factor contributes zero, and otherwise retains this nonlinear factor. The argument gives the same alternatives in every orientation.

For the transpose remainder, in each orientation this matrix factor contains \(s\) copies of one strict two-vertex module of dimensions \((s,s)\). The matrix-factor label slice at the identity is the identity map after using the trace pairing in the output-label case. The other slices from its label summand on an individual copy form the full matrix representation of \(M_s(k)\), as a representation or its opposite according to the orientation. The module is indecomposable, because endomorphisms commuting with all those matrices are scalar. Its transpose-dual is not strictly isomorphic to it. The identity slice would force any such intertwiner to conjugate the representation to its termwise transpose. The first obeys the original multiplication rule, while transposition reverses that rule, which would force all matrices to commute. The strict summands from \(A_T\) and the other matrix factors cannot be dual matches, because their slices on this entire label summand are zero and the chosen block's are not. When reducing multiplicities modulo any \(e>1\) dividing \(m\), the number \(s\) leaves residue one. Hence the remainder has dimension at least \(s\) in each matrix role. For fixed \(m\), \(N=\Theta(s^2)\) and the dense output length is polynomial in \(s\). Thus this lower bound is above every constant multiple of its logarithm along the growing family. This verifies the strict-remainder assertion even when the separate strict-triviality hypothesis holds.

## 3. Recovering the unrestricted comparison from the character tests

For an ordinary YES pair the determinant set is one coset of the determinant image of the source stabilizer in \((k^\times)^3\). If it does not contain the identity, a character of the finite quotient by that stabilizer separates the coset from the identity. Hence the pair is SL-equivalent exactly when for every character some ordinary transporter has that character equal to one. The identity character also tests ordinary existence. Enumerate the \(m^3\) characters at the fixed field, apply the same embedding to each, and conjoin the answers. The number is constant for each fixed \(k\). This construction makes the two simultaneous stalls compatible with the full difficulty of the original question and identifies why a universal coverage theorem for the old routes would have to go beyond their original hypotheses.

## Lean proof of the transpose-intertwiner lemma

```lean
import Mathlib.Data.Matrix.Basis

namespace BalancedEmbedding

/-- An intertwiner between the full matrix action and its termwise
transpose is zero as soon as the index type has two elements. -/
theorem transpose_intertwiner_zero {R I : Type*} [Semiring R]
    [Fintype I] [DecidableEq I] [Nontrivial I] (P : Matrix I I R)
    (h : ∀ A : Matrix I I R, P * A = A.transpose * P) : P = 0 := by
  ext i j
  obtain ⟨k, hki⟩ := exists_ne i
  have entry := congrArg (fun M : Matrix I I R => M i k) (h (Matrix.single j k 1))
  simpa [Matrix.single_mul_apply_of_ne, hki.symm] using entry

end BalancedEmbedding
```
