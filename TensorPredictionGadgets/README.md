# Predictions and rare slices in ordinary tensor comparison

These five research drafts address three independent changes of basis over fixed finite fields. The source is uniform and the target can be adversarial. **The unrestricted subexponential algorithm remains open.** Two concrete scalar prediction tasks would suffice. The reductions below depend on earlier research estimates and have not been independently certified.

## Predict one missing entry

Start with [One missing entry](MissingEntry.md). The input is a pencil of square matrices. A hidden affine combination has a rank defect close to $\sqrt n$. One specified entry of the constant matrix is missing. The sampler constructs this distribution directly by a Schur complement.

Predicting that entry with advantage $q^{-o(n)}$ over guessing is equivalent, up to polynomial losses, to recovering the planted label or distinguishing an ordinary planted pencil from uniform. The equivalence is specific to these tasks. Exhaustive search predicts correctly with probability at least $1-q^{-4}$ and is too expensive.

[Concentration and recovery of rare slices](IncidenceGadget.md) supplies the connection to tensor isomorphism. Its unconditional result controls the number of high-nullity slices by centered moments. The proposed comparison algorithm needs a fast detector. With one, it obtains randomized listing on almost every source and exact mean-time bounds with advice. An exact decision oracle on arbitrary pencils gives a separate deterministic route without advice.

## Predict binary matching parity

[Alternating lists](AlternatingLists.md) recovers multilinear forms using random rectangular restrictions with a common smaller restriction. It gives a way to check whether local answers could come from the same form.

[Parity transfer](ParityTransfer.md) extends the decoder to orders of size $\sqrt n$ and uses whole frames to recover second derivatives. For sufficiently large $n$ the required prediction success on a uniform binary cube is only
$$
                     \tfrac12+\tfrac12 n^{-1/250}.
$$
Given such a predictor of cost $T$, the proposed exact comparison algorithm with dimension-dependent advice has mean and root mean square time $(1+T)2^{O(\sqrt n\log n)}$. There is also a uniform randomized version outside a source exception of probability $2^{-n+O(\sqrt n)}$. Neither a fast predictor nor an efficient way to produce the advice is known here.

## Limits of sketches

[How much of a cube must a linear sketch retain?](SpectralTest.md) studies the earlier two-matrix observation with $3n$ measurements of a third matrix. Constant advantage requires retaining all but $O_q(1)$ observation dimensions and all but $O_q(n^2)$ cube dimensions in the specified two-stage model. The paper treats adaptive linear and coordinate queries separately. These restrictions permit algorithms that use the whole input.
