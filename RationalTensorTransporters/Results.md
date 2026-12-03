# Decidability of tensor isomorphism over number fields

**Credit.** The deep input is Sarkisyan's 1980 algorithm for orbit equality of arithmetic groups ([Sarkisyan, Mat. Sb. 1980](https://www.mathnet.ru/php/getFT.phtml?jrnid=sm&paperid=2659&what=fullt)). The theorem below is an application of that result to tensor isomorphism.

**Theorem.** Given two finite tensors over an effectively presented number field \(k\), there is a terminating algorithm that decides whether they are equivalent under independent invertible changes of basis in their modes. On affirmative inputs the algorithm produces the changes of basis. The same argument applies with determinant-one changes of basis, and more generally to explicit algebraic actions of linear algebraic \(k\)-groups on affine \(k\)-varieties.

This gives an affirmative answer to Grochow and Qiao's rational decidability question. The algorithmic input is Sarkisyan's 1980 unconditional Theorem 1 on equality of Galois cohomology classes. Sarkisyan explicitly stated the rational linear orbit consequence in his earlier paper, where it was conditional, and then removed the hypothesis. An earlier note in this repository used the conditional theorem together with the Kneser–Harder–Chernousov theorem and a geometric component computation. The argument below uses the full stabilizer directly. [Grochow and Qiao, Part I](https://doi.org/10.1137/21M1441110) · [Sarkisyan's orbit statement, p. 579](https://www.mathnet.ru/php/getFT.phtml?jrnid=sm&paperid=2659&what=fullt#page=1) · [Unconditional Theorem 1, p. 708](https://www.mathnet.ru/php/getFT.phtml?jrnid=al&option_lang=eng&paperid=1710&what=fullt#page=3) · [Earlier repository note](../TensorFormQuestions/RationalDecidability.md)

## Algorithm and proof

Let \(G\) act on \(V\), with input points \(v,w\in V(k)\). For tensors use \(G=\prod_i \mathrm{GL}_{n_i}\), embedded block diagonally in one general linear group, with the tensor product representation. Define
\[
H=\{h\in G:h\cdot v=v\},\qquad
X=\{g\in G:g\cdot v=w\}.
\]
These have explicit equations. In computations on \(\mathrm{GL}_n\), add an auxiliary coordinate \(u\) with \(u\det(g)=1\). An equation using \(u\) can be converted to an ordinary matrix-entry equation on \(\mathrm{GL}_n\) by substituting \(1/\det(g)\) and clearing powers of \(\det(g)\). This gives \(H\) in Sarkisyan's matrix-equation input format.

1. Compute a Gröbner basis for the equations of \(X\). The ideal contains \(1\) exactly when \(X(\bar k)\) is empty. In that case return NO. Otherwise enumerate tuples of algebraic numbers and test the equations until finding \(x\in X(\bar k)\). Compute a finite Galois extension \(L/k\) containing the coordinates of \(x\). A primitive element, explicit embeddings, rational coordinates and the finite list of field automorphisms give exact input data.
2. For every \(\sigma\in\operatorname{Gal}(L/k)\), put \(c_\sigma=x^{-1}\sigma(x)\). Since \(v,w\) are \(k\)-rational, \(X(\bar k)=xH(\bar k)\) and \(c_\sigma\in H(L)\). Direct multiplication gives \(c_{\sigma\tau}=c_\sigma\,\sigma(c_\tau)\). This finite table, inflated to the absolute Galois group, gives the cocycle required by Sarkisyan. The earlier paper specifies the effective data in Definitions 1, 2, 5, 7 and 11. [Sarkisyan's input definitions, pp. 581–587](https://www.mathnet.ru/php/getFT.phtml?jrnid=sm&paperid=2659&what=fullt#page=3)
3. Apply Sarkisyan's unconditional equality algorithm to \(c\) and the identity cocycle for the linear algebraic group \(H\). It allows disconnected \(H\). The cocycle is trivial precisely if there is \(b\in H(\bar k)\) with \(c_\sigma=b^{-1}\sigma(b)\) for every absolute Galois automorphism. Such a \(b\) makes \(xb^{-1}\in X(\bar k)\) fixed, hence in \(X(k)\). Conversely, if \(y\in X(k)\), then \(b=y^{-1}x\in H(\bar k)\) satisfies this equation. The argument also shows that a trivializer \(b\) must lie in \(H(L)\), since \(c\) is the identity on \(\operatorname{Gal}(\bar k/L)\). Return the decision. In the YES case one may enumerate \(k\)-valued matrix tuples until the exact transporter equations hold.

The algorithm applies to every input pair, including tensors with disconnected stabilizers. It proves decidability and search computability. The proof uses exact arithmetic with encoded number field elements and gives no running-time bound of practical scale.

## Direct tests on disconnected transporters

The [quaternion example](QuaternionExample.md) gives two concise tensors of format \(40\times40\times40\) with stabilizer component group \(C_2\) over \(\bar{\mathbb Q}\). They are equivalent over every completion of \(\mathbb Q\), although they belong to different \(\mathbb Q\)-orbits. A different permutation of the two geometric blocks can be needed at different places. A global algorithm has to test one global component at a time or keep the whole stabilizer cocycle.

The [finite arithmetic test](FiniteDescent.md) implements the cohomological decision step in principle by a real feasibility test and integer linear algebra after reduction to a connected reductive group. It also gives a simpler lattice test when the connected group is a torus.

Verification status. The decidability proof uses published theorems and an independently reviewed mathematical reduction. The arithmetic decision procedure is specified in mathematics. The coset fixed-point equivalence was kernel-checked in Lean with `propext` as its sole axiom dependency. The example checker verifies the four quaternion ramification sets and the multiplication data used in the example. [Lean source](OrbitDescent.lean) · [Example checker](check_example.py)
