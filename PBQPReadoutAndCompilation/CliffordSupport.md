# Minimum support of a unitary between Clifford circuits

The Choi reconstruction theorem in this report yields a classical description of a hidden low-magic unitary. Its Pauli data also determines the minimum number of qubits on which a residual unitary must act when arbitrary Clifford circuits are allowed on the input and output sides.

## Theorem

For an $n$-qubit unitary $U$, let $W_U\subseteq\mathbb F_2^{2n}$ be the space of Pauli labels whose Pauli operators are sent to Pauli operators up to sign by conjugation with $U$. Let $\omega$ be the binary symplectic commutator. The minimum $k$ for which the channel of $U$ can be represented as
$$
U=C_{\rm out}(I_{n-k}\otimes V)C_{\rm in}
$$
up to global phase, with $C_{\rm in}$ and $C_{\rm out}$ Clifford, is
$$
k=n-\tfrac12\operatorname{rank}\bigl(\omega|_{W_U}\bigr).
$$
From a signed stabilizer basis for the Choi state of $U$, the optimum and both Clifford circuits can be computed by deterministic polynomial-time linear algebra. If the input also specifies the exact compressed Choi state, the Choi matrix of $V$ can be obtained in time polynomial in the input representation and $2^k$. An exact Clifford+T realization with $t$ T or inverse-T gates ensures $k\le t$.

Consequently, ordinary $P=BQP$ on the uniform families of the hidden-channel theorem gives exact deterministic recovery of a Clifford circuit on each side and an exact description supported on the minimum number of residual qubits. The same conclusion holds for its allowed noisy Choi preparations. A description of the residual unitary is understood up to phase.

## Proof

The Pauli operators whose images are Pauli form a subspace in the quotient by phases, since products remain Pauli operators on both sides. The image-label map is one-to-one and preserves $\omega$ because conjugation preserves multiplication and commutation. For the normalized Choi ket, $(P^T\otimes Q)$ stabilizes it exactly when $Q=UPU^\dagger$, with signs included. This follows from $(P^T\otimes I)|\Omega\rangle=(I\otimes P)|\Omega\rangle$ and the injectivity of vectorization. Thus projection onto the first label in the signed Choi stabilizer basis gives $W_U$, and the paired labels give the signed image of each generator.

Run symplectic elimination on $W_U$ to extract $r$ hyperbolic pairs, where $2r$ is the rank of its form. At each step choose any pair whose pairing is one. Subtract its two components from every remaining vector, restricting to its symplectic orthogonal complement. Repeat until the restriction vanishes. The extracted pairs are mutually orthogonal as pairs and have the commutation relations of the $X_j,Z_j$ generators of $r$ qubits. Their images under $U$ satisfy the same equations. Extend the pairs on both sides to full symplectic bases and synthesize Clifford circuits sending the standard pairs to the input and output pairs respectively. Multiply one Clifford by a Pauli to correct the generator signs. The conjugated unitary now commutes with both $X_j$ and $Z_j$ on every one of the first $r$ qubits. These Pauli operators span the full operator algebra on those qubits under multiplication and addition. The commutant is the identity there tensored with a smaller matrix algebra, so the conjugated unitary is $I_r\otimes V$. This attains $k=n-r$. Conversely, a representation with $k$ active qubits carries at least $n-k$ hyperbolic pairs of Pauli labels through the unitary. Hence its $k$ cannot be smaller. [Selinger, Clifford normal forms](https://arxiv.org/abs/1310.6813)

To obtain the core matrix, apply the input-transposed and output Clifford basis changes to the reconstructed Choi description and discard the $r$ Bell pairs. Compute its residual Pauli expectations by transporting them back through those Cliffords. For each expectation, transform the Pauli to the frame in the compressed input description and evaluate it on the fixed stabilizer factors and the stored logical density matrix. There are $4^{2k}$ expectations on the $2k$ qubits of the residual Choi state, so this takes polynomial time in $2^k$ and in the input description. The resulting matrix determines the core channel uniquely.

The identity has $\dim W_I=2n$. Multiplication by a Clifford preserves the dimension of $W$, and multiplication by a T or inverse-T gate loses at most one dimension: retain the labels whose current Pauli images commute with the gate's $Z$ axis. Thus $d=\dim W_U\ge 2n-t$. The radical of $\omega|_{W_U}$ is contained in $W_U^\perp$, which has dimension $2n-d$. This gives $2r\ge 2d-2n$ and $n-r\le 2n-d\le t$.

## Application to several channel uses

For a fixed adaptive Clifford computation using several reconstructed low-magic channel calls, exact transcript-prefix evaluation is polynomial time whenever the sum of the minimum residual support sizes over calls is $O(\log N)$. Insert the reconstructed Clifford circuits directly and apply the Choi-state method only to the residual channels: take the tensor product of their compressed Choi states, fix each Bell outcome to zero, and multiply by the reciprocal of the product of the Bell-branch probabilities. The tensor product has $O(\log N)$ total residual qubits, so its Pauli expansion is polynomial-size. The multiplicative correction uses polynomially many bits. For calls chosen adaptively, the classical choices are included in the full prefix record. Before a specified prefix ends, all required call descriptions are therefore determined. This method works with entangled stabilizer inputs and Clifford processing between calls.

Unitary stabilizer nullity bounds the T count, and prior work learns Choi representations of typical doped unitaries. The formula here uses the restricted symplectic rank to optimize support under two-sided Clifford changes. The literature search did not establish its priority. [Jiang–Wang, unitary stabilizer nullity](https://arxiv.org/abs/2103.09999) · [Efficient learning of Clifford disentanglers, §5](https://arxiv.org/html/2609.27565v1)
