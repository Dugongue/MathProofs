# Compression, erasures and the cost of preserving information

What must be retained when a procedure has to work for many possible purposes? These notes examine the information needed to recover an answer, its accuracy and the price of proving it impossible.

* [Compression of a protocol](Compression.md) characterizes the smallest one-way dictionary preserving all answer contracts. Its asymptotic growth is the fractional transversal number. If only a fraction of coordinates must be correct, the rate is a binary relative entropy.
* [Boolean answers under noise](Boolean.md) studies the largest fixed question set forced by a bounded adaptive decision when the output is a single bit. Its leading coefficient is governed by an extremal hypergraph problem.
* [Prices for binary contradictions](Prices.md) describes the downward convex hull of all minimal refutation counts. Three graph configurations govern every monotone convex price. A pair of triangles shows why concavity changes the answer.
* [Three compressions](Three.md) proves that three copies suffice to reach the largest simultaneous probe threshold for operator norm error. The proof counts the dimensions of families of Hermitian matrices with repeated eigenvalues.
* [Several frames](Frames.md) determines how large an ambient space can be recovered from differences of Hermitian compressions, up to scalar matrices.
* [Two copies](Two.md) gives a lower bound using coupled chains of matrices. The upper and lower bounds agree in several small dimensions.

The results are written proofs for independent review. The compression of a protocol counts messages. The compression of a Hermitian matrix means restriction of its form to a subspace. The two operations have different definitions and units.
