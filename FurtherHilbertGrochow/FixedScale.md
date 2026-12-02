# Fixed-scale universality for observed nilpotent powers

The rank-two Grochow portfolio theorem combines with the cyclic wrap from Anthropic's invariant-subspace construction. The resulting observation problem admits a fixed neighborhood and exact binary pins. A bounded-source reduction supplies the quantitative control needed to prescribe the scale in advance.

## Bounded binary rank-two witnesses

**Lemma.** There is a polynomial-time reduction from the existential theory of the reals to binary partial matrix completion with a specified \(I_2\) anchor and rank cap 2. Each yes-instance produced has a completion that factors as row and column vectors in \(\mathbb R^2\) with all coordinates of modulus at most \(80\), including the anchor vectors equal to the coordinate vectors.

Use the \(\exists\mathbb R\)-complete problem ETR-INV of Abrahamsen, Adamaszek and Miltzow. Its variables lie in \([1/2,2]\) and its equations have forms \(x=1\), \(x+y=z\), and \(xy=1\). Encode the intervals with constants \(a=1/2\) and \(b=2\) from \(a+a=1\) and \(b=1+1\). For each \(x\) impose \(x=a+s_x^2\) and \(x+t_x^2=b\), with named square wires. This gives an equivalent elementary gate system with constants \(0,1\), sums and products. On a solution choose real square roots for the slacks. Every original and new wire then lies in \([-2,2]\). [ETR-INV, Definition 14 and Theorem 16](https://doi.org/10.1145/3486220)

In the binary rank-two compiler choose \(x^-=4\) and \(x^+=4+x\) for every bounded gate wire, so both labels lie in \([2,6]\). Enforce additions and multiplications using the respective equalities
\[
x^++y^++z^-=x^-+y^-+z^+,\qquad
x^+y^++x^-y^-+z^-=x^+y^-+x^-y^++z^+.
\]
Name each product and start the partial sums on both sides at the same fresh label, assigned \(1\). Every label is at least \(1\) and at most \(1+36+36+6=79\). Constants \(0,1\) use sharing of the sign labels or \(x^-+1=x^+\), respectively. The scaffold for a nonzero scalar \(x\) has coordinates from \(0,\pm1,\pm x,\pm x^{-1}\). Its addition gadget \(x+y=z\) also uses \(x/z,y/z\), which lie in \([1/80,80]\). This bounds all row and column coordinates by \(80\). Soundness follows from the gate equations of the binary rank-two compiler. [ETR-INV](https://doi.org/10.1145/3486220) · [Binary rank-two scaffold](https://github.com/Dugongue/MathProofs/blob/main/RankTwoAndRingUniversality/RankTwoCompletion.md)

## Literal binary pins in a fixed operator-norm neighborhood

**Theorem.** Fix any integer \(d\ge2\) and positive rational \(\delta\). There is a fixed positive integer \(\Lambda\) such that the following problem is \(\exists\mathbb R\)-complete. Given binary entry pins on \(S^k\), decide whether there is \(S\in\mathbb R^{dD\times dD}\) with \(k=d(D-2)\), \(S^{dD}=0\), and
\[
\|S-X\|_{\rm op}<\delta,\qquad X=\Lambda I_D\otimes J_d.
\]
Every pin is a literal \(0\) or \(1\). Hardness holds both when \(S-X\) is supported on last-internal-coordinate to first-internal-coordinate entries and when arbitrary perturbations are allowed. The latter version uses additional anchor pins. Every accepting matrix on a reduction instance is regular nilpotent.

Start with an anchored partial matrix from the lemma, of size \(m\times n\) with \(D_0=m+n\). Place the two column anchors first and the two row anchors last in the slot chain. Insert a consecutive run of \(M\) dummy slots between those pairs. For a rank-two completion \(A=\begin{pmatrix}I_2&V\\U&UV\end{pmatrix}\) use the shears
\[
P_R=\begin{pmatrix}I_2&0\\U&I\end{pmatrix},\qquad
P_C=\begin{pmatrix}I_2&-V\\0&I\end{pmatrix},\qquad P=P_R\oplus P_C\oplus I_M.
\]
Let \(D=D_0+M\). The power \(J_D^{D-2}\) sends the first two slots to the last two in order and vanishes elsewhere. Consequently \(P J_D^{D-2}P^{-1}=Q(A)\), the matrix supported in the row-by-column slot block with entries \(A\). The factor bounds give \(|U_{ij}|,|V_{ij}|\le80\). On the original slots each of \(P,P^{-1}\) has squared Frobenius norm at most \(12801D_0\). Their operator norms after adding identity dummy slots are at most \(\sqrt{12801D_0}\).

Take \(\ell\) minimal with \(2^\ell\ge12801D_0^2\), and set \(M=\ell(D_0-1)+1\). Let \(W\) be a slot shift with weight \(2\) on the \(M-1\) consecutive links internal to the dummy run, and \(2^{-\ell}\) on its \(D_0\) other links. Each length-\(D-2\) path uses all strong links and all but one weak link. The two paths each have product \(2^{M-1}2^{-\ell(D_0-1)}=1\), so \(W^{D-2}=J_D^{D-2}\). The strong links are fixed under the shears. The weak part of \(W\) has operator norm \(2^{-\ell}\). Thus
\[
B=PWP^{-1},\qquad B^{D-2}=Q(A),\qquad
\|B\|_{\rm op}\le2+12801D_0\,2^{-\ell}\le3.
\]
For \(E=E_{0,d-1}\) on internal coordinates, use
\[
S=\Lambda I_D\otimes J_d+\Lambda^{-(d-1)} B\otimes E.
\]
Each full internal cycle applies \(B\) once, since the \(d-1\) internal shifts multiply by \(\Lambda\) and the wrap by \(\Lambda^{-(d-1)}\). Hence \(S^d=B\otimes I_d\), \(S^{dD}=0\), and \(S^k=Q(A)\otimes I_d\). Choose \(\Lambda\) so \(3\Lambda^{-(d-1)}<\delta\), depending only on the fixed \(d,\delta\).

In the sparse-support version, \(S^d=B\otimes I_d\) holds for every admissible \(S\), with \(B\) the scaled wrap matrix, and \(B^D=0\). Put the source observations on its internal-coordinate-0 row-by-column rectangle. The rectangle of \(B^{D-2}\) is a rank-at-most-two completion. The identity anchor forces rank \(2\) at this power and hence regular nilpotence of \(B\) by the Jordan-block rank bound. It likewise forces rank \(2d\) of the corresponding power of \(S\), so \(S\) is regular nilpotent.

For arbitrary \(S\), add an \(I_2\) pin on the two anchors on every other internal coordinate and pin zero between every pair of different internal coordinates on the selected rows and columns. Their combined submatrix is \(A'\oplus I_{2(d-1)}\), with \(A'\) its completion rectangle on coordinate 0. Nilpotence gives \(\operatorname{rank}S^k\le dD-k=2d\). Therefore \(\operatorname{rank}A'\le2\), and the anchors force rank \(2d\), making \(S\) regular nilpotent. The constructed matrix fits all these pins.

The padding uses \(O(D_0\log D_0)\) slots and the observations and powers have polynomial-size encodings. The operator-norm constraint is existential, since \(\delta^2 I-(S-X)^{\mathsf T}(S-X)\) is positive definite exactly when it is \(L^{\mathsf T}L\) for an invertible real matrix \(L\). Thus the problem is in \(\exists\mathbb R\).

**Gram version.** Literal binary pins can instead be placed on the Gram \((S^k)^{\mathsf T}S^k\), preserving the support promise, bipartite observations and free Gram diagonal. Stack the row factors and the column factors from the lemma as a vertex list of columns in a two-row matrix \(W_0\). Their cross Gram equals \(A\). Make \(Q\) whose only block is \(W_0\) from those vertex slots to two additional target slots. On its domain slots the original row anchors give the two coordinate vectors. The same shear with \(U\) empty and bounded \(V\) realizes \(Q\), and the weighted construction gives \(S^k=Q\otimes I_d\). Observe the original bipartite pins on the coordinate-0 vertex Gram. In the opposite direction the Gram of \(B^{D-2}\) has rank at most 2. Its cross rectangle is a source rank-at-most-two completion. The reduction adds no Gram pins outside the source bipartite rectangle and its transpose.

## Prescribed scale in a fixed Frobenius ball

**Theorem.** Fix \(d\ge2\) and positive rational \(\delta\), with unscaled background \(X=I_D\otimes J_d\). Both completion versions remain \(\exists\mathbb R\)-complete in the Frobenius ball of radius \(\delta\) when input pins lie in the two-element set \(\{0,h_D\}\), with the predetermined scale
\[
h_D=\left(\frac{\delta}{8\lceil\sqrt{D}\rceil}\right)^{D-2}.
\]
The scale depends only on the ambient slot dimension and the fixed radius.

Use the weighted construction with every link multiplied by \(c_D=\delta/(8\lceil\sqrt D\rceil)\). The strong part has Frobenius norm at most \(2c_D\sqrt D\). The weak part has Frobenius norm \(c_D2^{-\ell}\sqrt{D_0}\). After conjugation the weak part has Frobenius norm at most \(c_D2^{-\ell}\sqrt{D_0}(12801D_0)\le c_D\). Thus \(\|B\|_{\rm F}<\delta\) and the wrap uses \(\Lambda=1\). The power equals \(h_DQ(A)\otimes I_d\). The converse divides the observed rectangle by \(h_D\) and uses the same rank argument. The scale has polynomial bit length in \(D\). For the sparse Gram variant the prescribed scale is \(h_D^2\).

The \(D^{-1/2}\) order in the \((D-2)\)-th root of this scale is sharp in the support-restricted family. For \(\|B\|_{\rm F}<\delta\), use unitary Schur triangularization of the nilpotent \(B\). Each length-\(D-2\) path in its strictly triangular matrix visits \(D-1\) distinct vertices. There are only \(D\) such paths across all entries. Each product of distinct matrix entries is bounded by \((\delta/\sqrt{D-2})^{D-2}\) by AM–GM. The sum of their moduli bounds the operator norm of \(B^{D-2}\), so any observed nonzero pin is at most \(D(\delta/\sqrt{D-2})^{D-2}\).

## Compact realization spaces with arbitrary simplicial retracts

**Corollary.** Fix \(d\ge 2\), a positive rational radius \(\delta\), and the amplified background \(X=\Lambda I_D\otimes J_d\) from the operator-norm theorem. For every finite nonempty simplicial complex \(K\), given by its vertices and maximal faces, a polynomial-time construction gives literal binary observations of \(S^{d(D-2)}\) for which the witness space
\[
\mathcal S=\{S:S^{dD}=0,\;\|S-X\|_{\rm op}\le\delta,\;\text{all pins hold}\}
\]
is compact and has a semialgebraic retract homeomorphic to \(|K|\). This holds for both the sparse-support and arbitrary-perturbation versions. It also holds in the closed Frobenius ball with its prescribed scale \(h_D\). In particular, all integral homology groups of \(|K|\) occur as split summands in the homology of one such witness space.

Realize \(K\) in its standard simplex using \(x_i\ge0\), \(\sum_i x_i=1\), and the equality
\[
\prod_{\sigma\text{ maximal in }K}\left(\sum_{i\notin\sigma}x_i\right)=0.
\]
Every factor is nonnegative on the simplex. The product vanishes exactly when the support of \(x\) is contained in one maximal face. Encode \(x_i\ge0\) by \(x_i=s_i^2\) and all sums and products by elementary arithmetic gates. The simplex ensures that each partial sum and product in this presentation lies in \([0,1]\). The presentation has length polynomial in the supplied vertex and facet lists, and each \(x\in|K|\) has the continuous semialgebraic extension \(s_i=\sqrt{x_i}\) with all other gate values computed from \(x\).

Apply the bounded binary rank-two compiler to this gate presentation. Every complete observation witness yields its normalized rank-two matrix by restriction of the high power to the source rectangle. In that matrix the entry of the row \(R_{x_i^\pm}\) against the first column anchor equals the signed scalar label \(x_i^\pm\). Their difference therefore defines a polynomial extraction map \(\pi:\mathcal S\to |K|\), with division by a fixed scalar in the Frobenius version. Conversely, the chosen gate extension, offsets \(x^-=4,\ x^+=4+x\), and unit start for each partial sum give a continuous semialgebraic choice of all labels and factor vectors. The divisions in the compiler have denominators bounded away from zero along this choice. Evaluating the factors gives a completion \(A\) continuously and semialgebraically from \(x\). The shears and their inverses are polynomial in the entries of \(A\). The dummy count, shift weights and wrap coefficients are fixed for the whole presentation. The forward operator construction thus gives a continuous semialgebraic section \(\sigma:|K|\to\mathcal S\) whose image lies in the open ball. The extracted coordinates are the original \(x_i\), so \(\pi\circ\sigma\) is the identity.

The larger closed ball gives a closed bounded witness set, since nilpotence, the support restrictions when imposed, and the exact observations are closed equations. The operator-norm ball is semialgebraic by the positive semidefinite inequality \(\delta^2 I-(S-X)^{\mathsf T}(S-X)\succeq0\). Thus the section is an embedding onto a compact subset and \(\sigma\circ\pi\) retracts onto it. Related universality results concern oriented-matroid strata and linkage configuration spaces. [Mnëv](https://www.pdmi.ras.ru/~mnev/MnevUnivStrat.pdf) · [Kapovich–Millson](https://arxiv.org/abs/math/9803150) · [King](https://arxiv.org/abs/math/9811138)

## Sources and status

The wrap uses the finite-cycle mechanism in Lemma 3.2 of [Anthropic's invariant-subspace paper](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf). Earlier triangular nilpotent completion results prescribe the Jordan type of the completed operator. [Jordán, Torregrosa and Urbano](https://emis.de/ft/34219) · [Krupnik and Leibman](https://people.math.osu.edu/leibman.1/papers/Jordan.pdf)

These are written proofs. The hardness statements use the portfolio's binary rank-two reduction and the ETR-INV theorem.
