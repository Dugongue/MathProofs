# Linear sum-of-squares degree on binary orthogonal polar graphs

For the binary \(2m\)-dimensional quadratic forms write \(Q_+\) and \(Q_-\) for Arf invariant 0 and 1. The graph \(NO^\epsilon(2m,2)\) has the vectors with \(Q_\epsilon(v)=1\) as vertices and edges between distinct vectors with polar product \(B(u,v)=0\). The affine graph \(VO^+(2m,2)\) has all vectors as vertices and edges between distinct \(u,v\) for which \(Q_+(u+v)=0\). Let \(S=\sum_v x_v\) in the commutative quotient with \(x_v^2=x_v\) and \(x_ux_v=0\) on edges. Certificate degree is twice the largest degree of a polynomial being squared. [Goel, Theorem 1.2 and Conjecture 4.2](https://hexagonmath.org/pdf/2612.00420v1)

## The theorem

For \(NO^+(2m,2)\) when \(m\equiv1,2\pmod4\), and \(NO^-(2m,2)\) when \(m\equiv0,3\pmod4\), every sum-of-squares certificate of \(\gamma-S\) has degree \(\Omega(m)\) throughout
\[
2m-1=\alpha\le\gamma<2m+\mathbf 1_{\{m\ {\rm odd}\}}.
\]
For \(VO^+(2m,2)\) when \(m\equiv1,2\pmod4\), the same lower bound holds throughout
\[
2m=\alpha\le\gamma<2m+1+\mathbf 1_{\{m\ {\rm odd}\}}.
\]
These are asymptotic assertions, uniform in the specified residue classes. The degree is \(\Theta(m)\) throughout the respective intervals. This proves the linear-degree assertion of Goel's Conjecture 4.2 in the residue classes with the smaller classical independence number and gives a nonzero interval above the classical threshold.

The construction represents local assignments of an odd-charge Tseitin system as polar vertices. It preserves the local consistency needed by a low-degree pseudoexpectation, while the total charge changes the Arf invariant, reducing the actual independence number.

## A Boolean functional from small cuts

Fix a constant even \(\Delta\) for which there are simple \(\Delta\)-regular graphs \(H\) on every sufficiently large number \(m\) of vertices with a common positive edge-expansion constant \(h\). Thus \(|\delta U|\ge h|U|\) for \(|U|\le m/2\). The existence follows from the isoperimetric bound for random regular graphs, taking a sufficiently large even degree. Assign charges \(c_u\in\mathbb F_2\) with odd sum. The Boolean signs \(X_e\) on the edges are meant to satisfy \(\prod_{e\ni u}X_e=(-1)^{c_u}\). [Bollobás](https://digitalcommons.memphis.edu/facpubs/5898/) · [Grigoriev](https://logic.pdmi.ras.ru/~grigorev/pub/square_journal.pdf)

Choose an even integer \(D\ge\Delta\) with \(D<h m/4\) and \(D=\Omega(m)\). For \(F\subseteq E(H)\) with \(|F|\le D\), define a functional \(\mathcal L\) on multilinear sign monomials by
\[
\mathcal L\!\left(\prod_{e\in F}X_e\right)=
\begin{cases}
(-1)^{\sum_{u\in U}c_u}&\text{if }F=\delta U,\ |U|<m/2,\\
0&\text{if }F\text{ is not a cut}.
\end{cases}
\]
Expansion excludes a shore of size \(m/2\) for such a small cut, and connectedness gives uniqueness of the smaller shore. The value at 1 is 1. The Gram matrix for monomials of degree at most \(D/2\) is positive semidefinite. Index those monomials by their edge subsets. Split the subsets into classes modulo the binary cut space, making different classes orthogonal. In one class fix a representative \(F_0\) and write \(F\mathbin\triangle F_0=\delta U_F\) with the smaller shore \(U_F\). For two indices \(F,F'\), the shore \(U_F\mathbin\triangle U_{F'}\) has size at most \(2D/h<m/2\), so the matrix entry at \(F,F'\) is the product of the two charge signs of their shores. Each block is a rank-one positive semidefinite matrix. In particular \(\mathcal L\) is nonnegative on squares of degree at most \(D/2\), and \(\mathcal L(\prod_{e\ni u}X_e)=(-1)^{c_u}\).

## Embedding local assignments

Use two labelled copies of every \(u\in V(H)\), with label set \(J\), and the standard basis \(e_g\), \(g\in J\), of \(\mathbb F_2^{2m}\). For \(g\) write \(\underline g\) for its vertex of \(H\). Let \(R\) be the binary incidence matrix whose row \(g\) is the incidence vector of edges at \(\underline g\). Every element of the image of \(R\) has equal entries on the two copies of each original vertex. In particular \(R^\top R=0\) and every \(Ra\) has even weight. Equip this space with
\[
B(v,w)=v^\top(I+\mathbf1\mathbf1^\top)w,\qquad
Q_0(v)=\sum_g v_g+\sum_{g<h}v_gv_h .
\]
This is a nondegenerate alternating \(B\) because \(I+\mathbf1\mathbf1^\top\) is its own inverse in even dimension. The polar form of \(Q_0\) is \(B\).

Let \(b_g=c_{\underline g}\) and \(Q(v)=Q_0(v)+b^\top v\). For a local bit assignment \(a\) supported on the incident edges of \(\underline g\) and with \(\sum_e a_e=c_{\underline g}\), use the vertex
\[
v(g,a)=e_g+Ra.
\]
The duplicated entries of \(Ra\) give \(b^\top Ra=0\). If \(Ra\) has weight \(2j\), its value under \(Q_0\) is \(j\bmod2\). Here \(j\) is the weight of the ordinary incidence vector of the edge subset, hence even by the handshake identity. Thus \(Q(Ra)=0\). Also \(B(e_g,Ra)=(Ra)_g=c_{\underline g}\). Consequently \(Q(v(g,a))=1\).

The vertices are distinct. For two labels from different original vertices, the sum of their basis vectors has an unequal pair of coordinates, so it is outside the image of \(R\). For two different copies of one original vertex, that sum is a pair over just one original vertex, again outside the image because the original incidence vector of an edge subset has even weight. For a fixed label \(g\), the restriction of the original incidence matrix to edges incident to \(\underline g\) is injective, since different edges have different other endpoints in a simple graph.

The polar product of two encoded vertices is
\[
B(v(g,a),v(g',a'))=1+\mathbf1_{\{g=g'\}}
+\sum_{e\ni\underline g}a'_e+\sum_{e\ni\underline{g'}}a_e.
\]
For different labels it is 1 whenever the local assignments agree on their common edge variables. For a fixed label, distinct assignments are mutually exclusive choices on its edges.

## The independence deficit

The vector \(b\) has even weight, so \(B(b,v)=b^\top v\). The form \(Q\) is therefore a translate of \(Q_0\) with the constant adjusted to vanish at zero. Its Gauss sum is \((-1)^{Q_0(b)}\) times that of \(Q_0\), by translating the summation variable by \(b\). The number of charged original vertices is odd, and the duplicated \(b\) gives \(Q_0(b)=1\). The Gauss sum of \(Q_0\) is
\[
\sum_{k=0}^{2m}\binom{2m}{k}(-1)^{k(k+1)/2}
=\Re(1+\mathrm i)^{2m}-\Im(1+\mathrm i)^{2m}
=(-1)^{m(m+1)/2}2^m.
\]
Thus \(Q\) has Arf invariant \(1+m(m+1)/2\bmod2\), the claimed choice of \(+\) or \(-\). A size-\(2m\) independent set in \(NO(Q)\) would have Gram matrix \(I+\mathbf1\mathbf1^\top\) and hence furnish a basis with all quadratic values 1. In that basis the form would equal \(Q_0\) and have its Gauss sum, a contradiction. The exact \(\alpha=2m-1\) in this type is the independence calculation in Goel's theorem. In the affine graph for the same plus type, translating an independent set to contain 0 shows the exact identity \(\alpha(VO^+)=1+\alpha(NO^+)\): any other members have \(Q=1\), and then \(Q(u+v)=B(u,v)\). [Goel, proof of Theorem 1.2](https://hexagonmath.org/pdf/2612.00420v1#page=9)

## The pseudoexpectation on the polar graph

Map the variable at \(v(g,a)\) to the local assignment indicator
\[
I_{g,a}=\prod_{e\ni\underline g}\frac{1+(-1)^{a_e}X_e}{2}.
\]
Map every unused vertex to 0. The images are idempotent in the sign quotient. Each exclusion product maps to zero: at a fixed label distinct assignments disagree, and at distinct labels \(B=0\) implies some shared edge is assigned both signs. Thus this is a quotient-algebra homomorphism. It multiplies degrees by at most \(\Delta\). Composing with \(\mathcal L\) gives a normalized functional nonnegative on squares of degree at most \(\lfloor D/(2\Delta)\rfloor\).

For each label \(g\), summing its local assignment indicators gives the charge satisfaction indicator \(\tfrac12(1+(-1)^{c_{\underline g}}\prod_{e\ni\underline g}X_e)\), of expectation 1. Hence the functional sends \(S\) to \(2m\). If \(m\) is odd, the all-ones vector \(k\) has \(Q(k)=1\) and \(B(k,v(g,a))=1\) for every encoded vertex, since each has odd weight. It is distinct from all encoded vertices, having paired equal coordinates. Set \(x_k=1\) to increase the expectation to \(2m+1\). In the plus-type affine graph all the selected nonzero vectors have \(Q=1\), so the same substitution works and one may also set the variable at 0 to 1. Both additions preserve all exclusion relations.

Evaluating any alleged certificate below the stated degree on this functional is impossible whenever the threshold is strictly below the certified expectation. For the matching asymptotic upper bound, the independent-set quotient is the algebra of functions on independent sets, and \(S\) takes the integer values \(0,\ldots,\alpha\). For each \(j\) let \(L_j(S)\) be its degree-\(\alpha\) Lagrange indicator polynomial. For \(\gamma\ge\alpha\), the identity \(\gamma-S=\sum_{j=0}^{\alpha}(\gamma-j)L_j(S)^2\) holds in the quotient. It gives degree at most \(2\alpha=O(m)\). The constructions therefore match the order of Goel's upper bound in the stated residue classes.
