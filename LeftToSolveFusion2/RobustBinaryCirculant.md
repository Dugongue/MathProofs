# Robust Fourier lower bounds for one binary circulant

Use the symmetric invertible scalar binary circulants C of *Symmetric binary circulants with superlinear XOR complexity*. Their dimensions are n = MN, where s = 3^(ℓ−1), M = 3s, e = 2s, N = 2^s−1 and ℓ ≥ 2. Index both sides by ℤ/Nℤ × ℤ/Mℤ and put h = eN = 2n/3. The scalar circulant convention means coefficients of a convolution on this cyclic product, with the split indexing used to state the perturbation profile.

The premise is OpenAI's uniform robust batched finite Fourier bound. For absolute c, β, η > 0, any admissible Fourier batch of h entries, with individual block order N, that lies in the Zariski closure of sums of a regular feedback operator with at most S states, a matrix of rank at most βh and a matrix with at most ηh·2^(√(log₂ N)/8) nonzero entries satisfies S ≥ c h√(log₂ N). States have two weighted incoming wires, readouts are scaled single wires or zero, and regularity means that the simultaneous state equations have a unique solution at every input. [OpenAI Theorem 1.2](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-logarithmic-exponent-of-finite-Fourier-transforms-November-24-2026/paper.pdf) · [Exact feedback definitions](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean)

## Theorem 1. Simultaneous feedback, rank and equivariant errors

All the matrices and closures in this statement may be taken over the algebraic closure of 𝔽₂. Let X be an arbitrary sparse error and let Y commute with the common unit cyclic shift on the inner ℤ/Mℤ coordinate of every outer coordinate. View Y as N-by-N blocks of order M. Commuting with the shift means that each block is circulant. Let b(Y) count the blocks whose convolution kernel remains nonzero after reduction modulo
$$
\Phi_M(x)=1+x^s+x^{2s}.
$$
Fix nonnegative integers q and b with
$$
2e^2 q + e b\le \eta h\,2^{\sqrt{\log_2 N}/8}.
$$
Suppose C belongs to the Zariski closure of sums A+B+X+Y where A has a regular feedback realization with at most S states, rank B ≤ βh, X has at most q nonzeros, and b(Y) ≤ b. Then
$$
S\ge c h\sqrt{\log_2 N}-(4\ell+1)h.
$$

The equivariant budget also follows from the ordinary entry count because b(Y) ≤ |supp Y|/M. Thus the reduction only charges at most e/M of the number of nonzero entries of an equivariant error, while retaining a separate budget for arbitrary errors. In particular, if X = 0 and Y is a scalar circulant supported on w cyclic diagonals of the original n-by-n matrix, one may take b ≤ Nw. The theorem allows w as large as η·2^(√(log₂ N)/8).

## Proof of Theorem 1

Work over K = 𝔽₂[x]/(Φ_M) and extend all maps to its algebraic closure. Set R = 𝔽₂[x]/(x^M−1). On each outer coordinate let I pad a degree-less-than-e coefficient vector with zeros to length M and let P be reduction modulo Φ_M. These maps act linearly on coefficient vectors. The definition of C gives
$$
P C I=T_{\mathrm{bin}},
$$
where T_bin is the degree-e coefficient representation of the K-valued chirp on the outer group. This holds because P is induced by the ring quotient and P I is the identity on that coefficient representation.

Let J be the blockwise basis evaluation at the e Frobenius conjugates of x mod Φ_M, with a permutation grouping conjugates across outer coordinates. In these coordinates J T_bin J^(-1) is the direct sum of the e conjugate chirps. Let D_L and D_R be the invertible diagonal matrices for their chirp scalings. Then the fixed linear map
$$
\Psi(U)=D_L^{-1}J P U I J^{-1}D_R^{-1}
$$
takes C to the e-block Fourier batch. The group order N is odd, the character roots are all in K, and the e conjugates are allowed blocks in the same batched theorem.

Each copy of J and J^(-1) uses at most e(2ℓ−1) two-input linear gates before wiring permutations. Indeed the degree-two map uses at most two gates, and each radix-three level adds at most 2e_j gates to the three recursive transforms of length e_j/3. Projection P uses at most h gates across the N outer coordinates, since each high coefficient is folded into two lower coefficients. The two diagonal scalings can be charged another 2h gates. Inclusion and relabeling add no gates. Hence the total pre- and post-processing around A costs at most (4ℓ+1)h additional states.

To compose these circuits with feedback, first list the feed-forward input states, then the original feedback states, then the feed-forward output states. A scaled or zero readout feeding another gate is substituted into its coefficient. The difference of the identity and the resulting state matrix is block triangular. Its diagonal blocks are the feed-forward unit triangular blocks and the original regular block. It is therefore invertible. All state equations still have at most two weighted sources and the final readouts still have the required form. This proves that Ψ(A) has a regular realization within the enlarged state budget.

Rank cannot increase under the rectangular pre- and post-compositions in Ψ, so Ψ(B) has rank at most βh. For X, inclusion I selects columns and projection P spreads a nonzero to at most two rows. The two basis evaluations can then spread a nonzero to at most e² positions. The diagonal scalings do not change support. Hence Ψ(X) has at most 2e²q nonzeros.

For Y, a block commuting with the multiplication by x on the regular R-module is multiplication by its own value on 1. This follows by applying the commutation identity to each x^j. It remains valid after scalar extension. The compressed block P Y_ab I is consequently multiplication by its reduction in K, viewed over the algebraic closure. In the J basis this is diagonal with the e values of its coefficient polynomial at the conjugate roots of Φ_M. It contributes at most e nonzeros and contributes none when the reduction is zero. Thus Ψ(Y) has at most e b(Y) nonzeros. A nonzero circulant block of order M has at least M nonzero entries because its row support is the same nonempty set size in every row. For scalar circulant Y with w nonzero kernel coordinates, each such coordinate contributes to at most N outer blocks, giving b(Y) ≤ Nw.

Finally Ψ is a linear map and therefore Zariski continuous. The image of the stated closure is contained in the closure of the images. Each image satisfies the robust Fourier bounds on states, rank and combined support, since support of a sum is at most the sum of the supports. The robust theorem yields the claimed inequality.

## Theorem 2. Nonlinear Boolean circuits with Hamming error

Let X,Y be fixed binary errors satisfying the same budget and let d be any fixed binary output vector. Consider a fan-in-two Boolean circuit with arbitrary reuse of wires. Write a for its number of nonaffine gates, and x for the number of affine gates genuinely using both inputs, namely XOR and XNOR. Suppose the circuit output is within Hamming distance t of (C−X−Y)v+d on a fraction at least δ > 0 of uniformly random binary inputs v. Let b₀ = ⌊βh⌋ and suppose a ≤ b₀. Define
$$
\operatorname{Tail}(r,t)=2^{-r}\sum_{j=0}^{\min(t,r)}\binom{r}{j}.
$$
If δ > Tail(b₀−a+1,t), then
$$
x\ge c h\sqrt{\log_2 N}-(4\ell+1)h.
$$
In particular, for exact output on every input, up to b₀ nonaffine gates still leave an Ω(n√(log n)) lower bound on the XOR and XNOR count along the family. For exact output on a fraction δ it is enough that a+⌊log₂(1/δ)⌋ ≤ b₀. The same statements hold for randomized circuits with the stated gate budgets on every fixed random branch and the error bound averaged over the randomness and uniform inputs.

## Proof of Theorem 2

Process the nonaffine gates in topological order. At each step, both input wires of the current nonaffine gate are affine on the current affine slice, because all earlier nonaffine gates have already been replaced there by affine unary functions or constants. If one input is already constant on the slice, use that value. Otherwise split the slice by fixing the value of that input wire. Choose a nonempty branch on which the conditional fraction of inputs meeting the Hamming tolerance is at least its previous value. The two branch fractions average to the previous one. Fixing that input makes the current gate an affine unary function or a constant on the branch, for every Boolean gate on two inputs.

After at most a such restrictions the slice has codimension at most a and conditional success fraction at least δ. Replacing each nonaffine gate globally by the selected unary rule gives an affine circuit agreeing with the original one on this slice. Its linear part L can be computed with at most x ordinary XOR gates. In fact constants disappear when taking linear parts, unary affine gates become wire aliases or zero, and XOR and XNOR both contribute the sum of their two input linear parts.

Write the final slice as v₀+V. On this slice the discrepancy of the two affine functions is uniformly distributed on an affine subspace of output vectors of dimension r = rank((C−X−Y−L)|_V). The projection onto some r output coordinates is a bijection on this affine image, as one can choose r independent coordinate restrictions on its direction space. Projection cannot increase Hamming weight. Therefore conditional success is at most Tail(r,t), the fraction of projected strings of weight at most t. This tail is nonincreasing in r by adjoining independent fair bits. The strict inequality on δ forces r ≤ b₀−a.

The ambient rank of C−X−Y−L is at most r+codim V ≤ b₀. Thus C itself is an exact sum of the XOR operator L, an allowed rank correction, and the two specified matrix errors. A feed-forward XOR circuit is a regular feedback realization with one state per gate. Apply Theorem 1 with S ≤ x. For randomized circuits average over the random choices and fix one choice with success fraction at least the stated average, then apply the same argument.

The gate tradeoff and the full feedback statement are written conditional results. The former uses the affine-slice argument for two-input Boolean gates and a Hamming information-set count. The equivariant sparsity improvement comes from simultaneous diagonalization of the inner cyclic shifts in the same Galois basis used for the Fourier batch. The underlying cyclic tower and scalar-circulant conventions are credited in the original construction. Priority is provisional.
