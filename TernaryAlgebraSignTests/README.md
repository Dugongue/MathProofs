# Constructive tests for odd automorphisms and relative orientation over F3

The inputs are raw ordered multiplication tables of even-dimensional commutative local algebras with scalar residue and cube-zero radical. The odd test asks for an automorphism of determinant \(-1\). The relative test asks for determinant \(+1\) on an ordinarily isomorphic pair whose automorphisms are all even.

| Proof | What it solves |
| --- | --- |
| [Symmetric-square relations](RelationSigns.md) | For even generator dimension, the entire sign is the sign on the multiplication relation space, calibrated at the two endpoints. Logarithmic relation width suffices for one ordinary TI query. A relation line gives a direct rank and discriminant algorithm. |
| [Hermitian quotients](HermitianQuotients.md) | A unitary adjoint center transfers the sign to a small quotient of a canonical ambient Hermitian space. The compiler has one ordinary TI output and applies to raw input. Explicit examples include both odd-self positives and sign-rigid pairs with either relative sign and large radical layers. |
| [Cycle charts and small centroid outputs](OddAutomorphisms.md) | One ordinary TI query solves both signs on checked cycle charts. Some positive inputs need odd automorphisms of order linear in the algebra dimension. A separate raw test uses exact strict-adjoint sign calculations and independently small centroid outputs. |
| [Free centroid modules](CentroidOrientation.md) | Direct odd-self and witness-free relative tests are available with principal centroid factors of arbitrary length, and with the stated even-length free-module condition. The same analysis carries both unrestricted tests exactly into a rank-two free centroid format where a centroid isomorphism carries the full sign. |

The broad results have written proofs. [QuotientSign.lean](QuotientSign.lean) independently passed a kernel and transitive axiom audit for the endpoint calibration. The general odd and relative tests remain open. The sufficiency theorem for combining them is in the earlier sign-rigid crossing proof, and the unrestricted tensor problem is [Grochow and collaborators, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). Publication priority for the combined results is unverified.
