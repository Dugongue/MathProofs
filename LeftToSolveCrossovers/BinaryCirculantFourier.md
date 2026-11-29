# Symmetric binary circulants with superlinear XOR complexity

This is a conditional written theorem. Its sole complexity premise is OpenAI's uniform batched finite Fourier lower bound over admissible fields, Theorem 1.1 in *The logarithmic exponent of finite Fourier transforms*. The rigidity clause additionally uses its Theorem 1.2. [Pinned OpenAI preprint](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-logarithmic-exponent-of-finite-Fourier-transforms-November-24-2026/paper.pdf)

## Theorem

For each integer ℓ ≥ 2 put s = 3^(ℓ−1), M = 3s, e = 2s, N = 2^s−1, and n = MN. There is a deterministic polynomial-in-n construction of a symmetric, invertible, scalar circulant matrix C_n over 𝔽₂ such that
$$
C_{\mathrm{XOR}}(C_n)\ge c\,eN\sqrt{\log_2 N}-O(eN\log e)
=\Omega(n\sqrt{\log n}).
$$
The model is unrestricted-depth fan-in-two XOR with reuse of wires. The constant c is the uniform constant of the batched Fourier theorem. The size set here is the stated infinite subsequence.

If the robust input has rank fraction β and support constant η, then for every n in the family, changing at most
$$
\frac{\eta n}{3e^2}\,2^{\sqrt{\log_2 N}/8}
$$
entries cannot reduce the matrix rank to at most (2β/3)n, even over an algebraic closure of 𝔽₂. In particular the required number of changes is superlinear in n.

## Cyclic field tower and binary group algebra

For ℓ ≥ 1, the multiplicative order of 2 modulo 3^ℓ is 2·3^(ℓ−1). Indeed, a power 2^a congruent to 1 modulo 3 has even exponent a = 2b, and
$$
v_3(4^b-1)=1+v_3(b).
$$
This follows by induction from factoring a difference of cubes, with the case 3∤b given by the geometric sum 1+4+⋯+4^(b−1). Thus the primitive M-th roots in characteristic two form one Frobenius orbit of length e, and their polynomial
$$
\Phi_M(x)=1+x^s+x^{2s}
$$
is irreducible over 𝔽₂. Let K = 𝔽₂[x]/(Φ_M) and let β₀ be the residue class of x, of order M. Here β₀ is a field element, and β in the rigidity statement is a real rank fraction. Since s is odd, N = 2^s−1 is coprime to M, and the fixed field of the s-th Frobenius power on K has order 2^s. Choose a primitive N-th root ζ in this fixed field.

Set R = 𝔽₂[x]/(x^M−1) and g = x^s−1. Since gΦ_M = x^M−1 and Φ_M reduces to 1 modulo g, the Chinese remainder decomposition is R ≅ K × 𝔽₂[x]/(g). The elements I_K = 1+Φ_M and I_g = Φ_M project to (1,0) and (0,1), respectively.

For t ∈ ℤ/Nℤ set h_t = ζ^(−t²/2), with division by 2 in the exponent carried out modulo the odd integer N. Let h̃_t be its degree-less-than-e coefficient representative in the basis 1,β₀,…,β₀^(e−1). Define a scalar binary group-algebra kernel on the product of cyclic groups by specifying its t-th coefficient in R:
$$
c_t=I_K\widetilde h_t+[t=0]I_g .
$$
Multiplication by the resulting element of 𝔽₂[ℤ/Nℤ × ℤ/Mℤ] is a single scalar binary circulant of order n, since the product of these coprime cyclic groups is cyclic. The circulant convention is that the entry at indexes a,b is the coefficient indexed by a−b, which gives ordinary group convolution.

On the K component the operator is the N-by-N chirp matrix T with
$$
T_{ab}=\zeta^{-(a-b)^2/2}
=\zeta^{-a^2/2}\,\zeta^{ab}\,\zeta^{-b^2/2}.
$$
This is a Fourier matrix multiplied on both sides by invertible diagonals. It is invertible because the roots ζ^a are distinct. On the other component the operator is the identity. This proves invertibility in the binary group algebra.

Under reversal of the internal cyclic coordinate, x becomes x^(-1). The two factors of R remain invariant under this involution. On K it sends β₀ to β₀^(-1) = β₀^(2^s), since 2^s has order two modulo M and the only element of order two modulo an odd prime power is −1. Hence it fixes every h_t in the chosen subfield. On the other component each c_t is [t=0], also fixed. Reversal of the external coordinate leaves h_t fixed because h_(−t) = h_t. Thus c_(−t,−u) = c_(t,u), proving symmetry in the scalar cyclic indexes.

## Circuit restriction and fast Galois splitting

Let A be the binary realification of T using the polynomial basis of K, so A has order eN. From an XOR circuit for C_n one obtains an XOR circuit for A by first injecting every e-bit polynomial coefficient vector into the M-bit coefficient space by zero-padding, then projecting the output modulo Φ_M. For each i from 0 to s−1 the coefficient at x^(2s+i) contributes once to x^i and once to x^(s+i). Thus projection costs at most e XOR gates per R coordinate and inclusion costs zero. Consequently
$$
C_{\mathrm{XOR}}(A)\le C_{\mathrm{XOR}}(C_n)+eN.
$$

Consider the K-linear splitting transform E that takes a length-e coefficient vector to its e evaluations at all embeddings of K in itself over 𝔽₂. It is invertible in this polynomial basis, being the evaluation map at the distinct Frobenius conjugates of β₀. Both E and E^(-1) have K-linear circuit cost O(e log e). The key is to use the actual monomial basis that makes the projection above cheap.

For 1 ≤ j ≤ ℓ put β_j = β₀^(3^(ℓ−j)) and K_j = 𝔽₂(β_j). Its degree over 𝔽₂ is e_j = 2·3^(j−1). For j > 1 one has β_j³ = β_(j−1). A polynomial of degree below e_j in β_j can be regrouped, by exponents modulo three, as
$$
a_0+a_1\beta_j+a_2\beta_j^2,\qquad a_i\in K_{j-1}.
$$
The three coefficient vectors are read from the monomial basis by permutations. Recursively evaluate them at each embedding of K_(j−1) in K. For each fixed base embedding the three lifts to K_j produce three distinct images of β_j. The three outputs are the evaluations of a polynomial of degree at most two at those three images. A 3-by-3 Vandermonde block computes them and its inverse recovers the three lower-level evaluations. Either direction costs at most six two-input linear gates per block. The base degree-two map and inverse are constant-size. Thus both costs obey an upper recurrence B(e_j) ≤ 3 B(e_j/3)+2e_j. This is O(e_j log e_j), with no direct-sum lower-bound assumption.

A binary XOR circuit also computes the scalar extension of A over K when its input wires range over K. Conjugating by the N independent splitting maps E at input and output gives the diagonal direct sum of all e conjugate chirp matrices σ(T). The conjugation follows from σ(Tv) = σ(T)σ(v) on binary input vectors, and hence on all extended input vectors by K-linearity. In each conjugate, the Fourier factor is a permitted order-N group character table because σ(ζ) remains primitive. Removing its two diagonal scalings costs O(N) linear gates per block. The batched Fourier theorem applies directly to this entire e-block Fourier matrix over K. The integer N is odd and hence nonzero in K, and K contains the needed roots. Therefore
$$
c\,eN\sqrt{\log_2 N}
\le C_{\mathrm{XOR}}(C_n)+O(eN\log e).
$$
Since e = 2s, eN = 2n/3, and log₂ N grows linearly in s, the overhead is of smaller order than the displayed lower bound. Also log₂ n = log₂ N+O(log s), which proves the asymptotic formula.

## Rigidity

Suppose C_n = B+Z where rank B is at most (2β/3)n and Z has at most ηn/(3e²)·2^(√log₂ N/8) nonzero entries. Restriction to the eN input and output coordinates keeps the rank bound at βeN. Inclusion selects columns. Projection spreads any original row position to at most two output row positions. Hence the restricted sparse error has at most 2|supp Z| nonzero entries.

Each side of the splitting conjugation acts by e-by-e block matrices, up to permutations. Hence each remaining nonzero spreads into at most e² entries. Removing the diagonal chirp scalings preserves support sizes. This gives a rank-plus-sparse representation of the e-block Fourier matrix at order eN, of rank at most βeN and support at most ηeN·2^(√log₂ N/8). All maps are defined over K and extend to its algebraic closure. The robust batched theorem with a zero-state feedback operator rules out this representation for N ≥ 2. Since e = O(log n), the allowed support is superlinear in n.

## Construction and attribution

Operations in K use the explicit polynomial Φ_M. One deterministic way to select ζ is to trial-factor the ordinary integer N and enumerate the field elements in its degree-e representation until finding an element of order exactly N. Check this by exponentiation to N and to N/q for each prime q dividing N. There are |K| = (N+1)² field elements, and each check uses a polynomial number of operations in e. This gives polynomial time in n for the whole construction. The claimed uniformity is polynomial in the matrix dimension.

This extends the MathProof F₂ Fourier transfer, which gave unstructured binary operators and a block-Toeplitz rigidity estimate. The previous direct dense Galois conversion took O(e²N) gates. The field tower and cyclic binary group-algebra component jointly give a single symmetric scalar circulant with a small enough reduction cost.

The accepted Left to Solve cyclic inverse-Galois proof supplies the cyclic subgroup-index method for obtaining the fixed-field tower, with the normal subgroup as the range of the corresponding power map. Its exact helper is the cyclic normal-subgroup lemma, used here with the finite-field Frobenius group rather than the rational cyclotomic application. For the present tower the order calculation and the explicit β_j identify the fields and monomial bases. The accepted Ryser circulant proof supplies the scalar circulant convention via coefficient differences. Its Hadamard conclusion is separate from this XOR bound. No upstream code is copied. [Cyclic inverse-Galois proof credited to @LordMike](https://github.com/lefttosolve2/open-math-agents/blob/edde2fcd0744023f4fcb8ae386362dafc640b2f6/proofs/InverseGalois.inverse_galois_problem.variants.cyclic.lean) · [Ryser circulant proof with upstream attribution](https://github.com/lefttosolve2/open-math-agents/blob/edde2fcd0744023f4fcb8ae386362dafc640b2f6/proofs/wp-ryser-s-conjecture-on-circulant-hadamard-matrices.lean)

The circuit and rigidity transfers above are written proofs conditional on the stated Fourier results. Priority for the scalar circulant variant is provisional.
