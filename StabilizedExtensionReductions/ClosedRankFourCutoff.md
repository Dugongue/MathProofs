# A sharp undecidability cutoff for line subbundles

**Theorem.** Every complex rank-four bundle over a finite CW complex of dimension at most seven admits a nowhere-zero section. There is a fixed closed smooth simply connected eight-manifold \(M\) and a computable sequence of rank-four complex bundles \(E_n\to M\) with trivialized determinant such that deciding whether \(E_n\) has a line subbundle is computably enumerable complete. For every \(n\), the pullback of \(E_n\) to \(M\#(S^2)^4\) under the collapse of the new summand does have a line subbundle. The decision input is the bundle on the closed source.

The low-dimensional assertion follows from the connectivity of \(S^7\), the fibre of the unit sphere bundle. In dimension eight, a line class \(a\in H^2(M;\mathbb Z)\) occurs in \(E_n\) exactly when the rank-four complex bundle \(E_n\otimes L_a^*\) has a nonzero section. Its only obstruction is its Euler class \(c_4(E_n\otimes L_a^*)\). On a closed connected oriented eight-manifold the class is detected by its evaluation. The Chern-root identity gives
\[
 c_4(E_n\otimes L_a^*)
 =a^4-c_1(E_n)a^3+c_2(E_n)a^2-c_3(E_n)a+c_4(E_n).
\]
[Hatcher, *Vector Bundles and K-Theory*, Section 3.3](https://pi.math.cornell.edu/~Hatcher/VBKT/VB.pdf) · [Hirzebruch, *Characteristic Classes and Homogeneous Spaces I*](https://hirzebruch.mpim-bonn.mpg.de/id/eprint/162/1/19_Characteristic%20classes%20and%20homogeneous%20spaces%20I.pdf)

## The required quartic polynomial

Choose a fixed c.e.-complete set \(C\subset\mathbb N\). The set of squares \(\{n^2:n\in C\}\) is c.e., so one fixed integral polynomial \(P(s,u)\) has an integer zero in \(u\) exactly at its members. This uses Davis–Putnam–Robinson–Matiyasevich and the four-square conversion from natural to integral unknowns. Compile \(P\) into a fixed arithmetic circuit. Introduce an anchor \(z\) and homogenize its gate constraints to homogeneous integral quadratics \(Q_i\) in \(z,t,w\). The first input of \(P\) is the square of \(t\): add \(z w_s=t^2\) for the wire carrying that input. The other affine and multiplicative gates become homogeneous quadratic equations by inserting the factor \(z\) or \(z^2\). For \(z=\pm1\), dividing variables by \(z\) and equations by \(z^2\) recovers exactly the unhomogenized constraints with first input \((t/z)^2\). [Matiyasevich, *Enumerable sets are Diophantine*](https://doi.org/10.1007/BF01075645)

Set
\[
 H(z,t,w)=z^4+2\sum_i Q_i(z,t,w)^2+2t^4 .
\]
The nonhomogeneous polynomial
\[
 H(z,t,w)-4n^2t^2+2n^4-1
 =z^4-1+2\sum_i Q_i(z,t,w)^2+2(t^2-n^2)^2
\]
has an integer zero exactly if \(n\in C\). If \(z=0\) its value is odd. If \(|z|\ge2\) it is positive. If \(z=\pm1\) all square terms must vanish, so \(t^2=n^2\) and the circuit accepts precisely the indicated square. An arithmetic solution for \(n\in C\) supplies a zero with \(z=1\), \(t=n\).

## Building the manifold and bundles

Use \((z,t,w)\) as integral coordinates of a lattice \(U\), and add one more coordinate \(q\). We will identify \(H^2(M;\mathbb Z)\) with \(U\oplus\mathbb Zq\). Begin with a closed connected sum \(W\) of the following oriented eight-dimensional blocks.

- For each monomial of \(H\), take a list \(u_1,u_2,u_3,u_4\) of its coordinate factors, allowing repetitions. Use signed copies of \(\mathbb{CP}^4\) indexed by the subsets \(I\subseteq\{1,2,3,4\}\), with prescribed coordinate \(q+2\sum_{i\in I}u_i\) on the standard degree-two generator. The orientation sign is \((-1)^{4-|I|}\) times the coefficient sign, and one repeats the list according to the absolute coefficient. Inclusion-exclusion in the fourth powers gives \(2^4\cdot4!\,u_1u_2u_3u_4\), since every term containing the common shift \(q\) cancels. These blocks contribute \(384H\) to the fourth cup evaluation.
- Use one copy of \(S^2\times S^6\) per coordinate of \(U\). Prescribe its degree-two coordinate to be that coordinate. These blocks have zero fourth power and make the proposed lattice embedding visibly primitive in the \(U\) directions.
- Use three copies of \(\mathbb{CP}^2\times S^4\), with coordinates \(q+2t,q-2t,q\) on the respective projective generators. Their fourth powers vanish. The last coordinate, together with the dummy sphere blocks, gives an integral left inverse to the prescribed embedding of \(U\oplus\mathbb Zq\) into \(H^2(W;\mathbb Z)\).

The manifold \(W\) is simply connected. Let \(K\) be the kernel of the dual surjection \(H_2(W;\mathbb Z)\to(U\oplus\mathbb Zq)^*\). The class \(w_2(W)\) is in the reduction of the prescribed sublattice. It is the reduction of the column assigned to the \(q\) coordinate: it is one on each \(\mathbb{CP}^4\) and \(\mathbb{CP}^2\times S^4\) projective generator, and zero on the dummy sphere factors. Indeed \(w_2\) is the reduction of \(5h\) and \(3h\) on the respective projective spaces. Thus \(w_2(W)\) has zero evaluation on \(K\). Choose disjoint embedded oriented two-spheres realizing a basis of \(K\). The Hurewicz isomorphism and general position supply these spheres in dimension eight. Their oriented rank-six normal bundles are trivial: oriented rank-six bundles over \(S^2\) are classified by \(\pi_1(SO(6))=\mathbb Z/2\), detected by \(w_2\), and \(w_2(TS^2)=0\).

Perform the corresponding framed surgeries on the two-spheres and call the outgoing boundary \(M\). The trace attaches index-three handles from \(W\) and index-six handles from \(M\). By the relative homology sequence and primitivity, its \(H^2\) maps onto exactly the prescribed lattice in \(H^2(W)\), and restricts isomorphically to \(H^2(M)\). Both boundaries are simply connected, since the complements of the two-spheres are simply connected by general position and the replacement pieces and their boundary products are simply connected. The boundary fundamental classes have the same image in the oriented trace. Therefore the cup evaluations on the prescribed sublattice are unchanged by surgery. In particular \(\langle a^4,[M]\rangle=384H\). This is a dimension-eight version of the primitive-sublattice cup-form realization by low-dimensional surgery. [Wall, *Classification problems in differential topology V*](https://doi.org/10.1007/BF01389738)

Define a bundle on \(W\) by the pinch to the wedge of its connected summands, along with one extra pinched \(S^8\). On the three \(\mathbb{CP}^2\times S^4\) blocks use rank-two special unitary bundles from the \(S^4\) coordinate, with two trivial summands added. Choose their second Chern numbers \(-192n^2,-192n^2,+384n^2\), respectively. Such bundles exist as pullbacks of the quaternionic Hopf line under maps of the required degrees on \(S^4\), with the sign of its second Chern generator fixed. The bundles have trivial determinant and zero third and fourth Chern classes on these blocks. On the extra \(S^8\) use a rank-four bundle of fourth Chern number \(384(2n^4-1)\). Bott integrality and its generator identify the possible top Chern numbers on \(S^{2r}\) as \((r-1)!\mathbb Z\); here every required number is divisible by six. All lower Chern classes vanish on this sphere. Use a trivial rank-four bundle on every remaining block. The pinch specifies a single rank-four bundle since the classifying maps have the same basepoint. [Hatcher, *Vector Bundles and K-Theory*, Section 2.2](https://pi.math.cornell.edu/~Hatcher/VBKT/VB.pdf) · [Hirzebruch, top Chern divisibility on spheres](https://hirzebruch.mpim-bonn.mpg.de/id/eprint/162/1/19_Characteristic%20classes%20and%20homogeneous%20spaces%20I.pdf)

Each attaching two-sphere for surgery sees a trivial bundle with trivialized determinant, since \(\pi_2(BSU(4))=0\). Thus the bundle extends over the trace with determinant trivialized and restricts to a bundle \(E_n\) on \(M\). The choice can be computed. Fix finite triangulated models for the source and trace. As a finite classifying model take the unit determinant circle bundle over the complex Grassmannian of \(4\)-planes in \(\mathbb C^L\), for a sufficiently large fixed \(L\). It is the quotient of the highly connected Stiefel manifold of orthonormal \(4\)-frames by \(SU(4)\), so it classifies rank-four bundles with determinant trivialization in the dimensions used here. The degree maps and initial pullbacks are computable. One can find the required nullhomotopies in this same model by finite simplicial search with subdivision. This terminates by triviality on the attaching spheres. The extension over handles then gives a computable finite classifying map on the outgoing boundary. This is a computability reduction and needs no bound on the size of the degree maps in terms of the binary length of \(n\).

The Chern pairings of \(E_n\) on \(M\) can now be evaluated on \(W\), by extending cup factors to the trace and using equality of the two fundamental classes. On \(\mathbb{CP}^2\times S^4\) the projective generator squared pairs with the \(S^4\) generator to give one. Hence
\[
 \langle c_2(E_n)a^2,[M]\rangle=
 -192n^2\big((q+2t)^2+(q-2t)^2-2q^2\big)
 =-1536n^2t^2 .
\]
The third Chern term has zero evaluation against \(a\) because it does so on \(W\). The top fourth Chern evaluation is \(384(2n^4-1)\). Combining these with the fourth-power evaluation gives
\[
 \big\langle c_4(E_n\otimes L_a^*),[M]\big\rangle=
 384\big[z^4-1+2\sum_i Q_i(z,t,w)^2+2(t^2-n^2)^2\big].
\]
Vanishing is equivalent to \(n\in C\), as required.

For the c.e. upper bound on arbitrary classifying input on this fixed eight-manifold, enumerate the integral classes \(a\) and compute their top obstruction. In the constructed family the test is also just the explicit quartic equation. After the connected sum, the extra summand has the trivial rank-four bundle and adds \(24t_1t_2t_3t_4\) to the top obstruction. Its \(t_i\) can be chosen independently of \(a\). Every value displayed on \(M\) is a multiple of \(24\), so choose \(t_2=t_3=t_4=1\) and choose \(t_1\) to cancel that value. This produces a line subbundle after the one stabilization for every \(n\).

The proof uses the standard Euler test for one proposed line and an independent arithmetic encoding of the class over which the test ranges. A pure rank-two twistor lifting question in dimension six has two or more degree-four coordinates and is a different source of undecidability. Here the low-dimensional cutoff is forced by the \(S^7\) sphere fibre, and the entire arithmetic obstruction is a single top characteristic number on one fixed closed manifold.
