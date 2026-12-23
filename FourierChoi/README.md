# Fourier circuits, entanglement and tomography

These four analytical notes use the positive dyadic Fourier convention of Antonio Anna Mele, Jens Eisert and Lennart Bittel, [Optimal Approximate Quantum Fourier Transform, version 2](https://hexagonmath.org/2612.05861v2). That work gives simultaneous asymptotic size and depth bounds and an order bound on expected $T$ count. The questions here concern constants, tails, physical cuts and measurement statistics. Error means unhalved diamond distance. The proofs are informal. No claim of priority is made.

| Question | Result |
| --- | --- |
| [How much can an adaptive circuit save on individual runs?](Magic.md) | Exponentially small branch fidelity as the deficit below $2n-2$ charged gates grows, with a direct sum over jointly processed blocks. A separate precision argument gives an expected lower bound $2n+\log_{10} n-O(1)$ at error $2^{-n}$. |
| [Which cuts have small entanglement?](Cuts.md) | For every fixed positive Rényi order, the entropy is comparable to the count of separated mirror pairs plus the number of side changes. The proof also gives sufficient Schmidt ranks for approximation and lower bounds on crossing gates. |
| [What do the three gate types cost together?](Gates.md) | Separate bounds on Hadamards, phase gates and CNOTs give at least $4n-3$ gates for $n\ge4$ and error below $1-\cos(\pi/8)$, with an additional Hadamard charge at high precision. |
| [What remains measurable with an imperfect Fourier device?](Frames.md) | A sharp frame bound, exact minimax risk among unbiased estimators for a specified protocol, and a second moment at most $4\Vert A\Vert_{\rm HS}^2/(1-\varepsilon)^2$ for observable estimation. The last protocol has nonuniform linear-size, logarithmic-depth auxiliary circuits and assumes exact calibration. |

The first two notes both use the normalized Fourier Choi state. One examines its Pauli symmetries and the other its singular values. The gate-count note combines the two. The measurement note uses a separate dephasing argument and develops the recursive coding idea from the linked paper for diagonal masks.
