# Cubic additive triples reduce to a plane curve

Consider the additive three-matrix problem over an algebraically closed field $k$ of **any characteristic**. We classify the nonzero finite-dimensional simple pairs satisfying just
$$
 A^3=B^3=(A+B)^3=0.
 \tag{1}
$$
Here simple means no invariant subspaces other than zero and the full space. No assumption is made on ranks, on any other linear combinations or on the individual Jordan types.

Every such pair is either zero on a line or has dimension three. In the latter case $A,B,-A-B$ each have a single block of size three. Thus the length-four result in [Four is the first full block length admitting arbitrary matrix tuples](FourChains.md) is already sharp for **additive triples** without a whole pencil condition. The same upper limit of three on simple dimensions applies to absolutely simple pairs over any field by extension of scalars.

This note concerns residue matrices, as in the three-puncture setting of [Three unipotent monodromies](UnipotentTriples.md) and the anonymous project *gln* [local fundamental matrix](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/TameSystems/LocalFundamentalMatrix.lean). For the broader three-matrix question see [Kostov's survey on the Deligne–Simpson problem](https://arxiv.org/abs/math/0206298). The proof below is elementary.

## 1. A central scalar

Put
$$
 C=A^2B+ABA+BA^2=-(B^2A+BAB+AB^2).
$$
The first expression commutes with $A$ by cancellation using $A^3=0$. The second commutes with $B$ by the same argument. Thus $C$ is central in the generated algebra. In a simple pair it equals $\lambda I$ because any eigenspace is invariant. The full pencil satisfies
$$
 (xA+yB)^3=\lambda xy(x-y)I.
 \tag{2}
$$
This identity distinguishes the two cases below even in characteristics two and three.

## 2. Zero scalar

Suppose $\lambda=0$. Then $\ker A$ is preserved by $AB$ since $A^2 B$ vanishes there. Choose a nonzero $u\in\ker A$ with $ABu=s u$. Write $w=Bu,v=B^2u$. The second expression for $C$ gives
$$
 Au=0,\qquad Aw=s u,\qquad Av=-s w.
$$
The span of $u,w,v$ is invariant, hence everything. If $s=0$, then $A=0$ and simplicity forces the zero pair on a line. Otherwise $w\ne0$ and $v\ne0$, so $u,w,v$ are independent by the $B$-chain. This gives the normal form
$$
 B=\begin{pmatrix}0&0&0\\1&0&0\\0&1&0\end{pmatrix},\qquad
 A=\begin{pmatrix}0&s&0\\0&0&-s\\0&0&0\end{pmatrix},
 \quad s\in k^\times.
$$
Conversely these pairs satisfy (1) by multiplication and are simple since any nonzero $B$-invariant subspace contains $v$, which generates the space under $A$. The parameter is intrinsic as the eigenvalue of $AB$ on $\ker A$.

## 3. Nonzero scalar

For $\lambda\ne0$ we first give a normal form valid without simplicity whenever $C=\lambda I$. It works over every field.

For $u\in\ker A$, $A^2Bu=\lambda u$, hence $\ker A=\operatorname{im}A^2$. This forces full chains of length three for $A$. The same holds for $B$ by the other expression for $C$. Replacing $A,B$ by $A+B,-B$ leaves the right side of (2) unchanged and thus also gives full chains for $A+B$.

Let $L=B\ker A$. The map $A^2:L\to\ker A$ is an isomorphism with inverse $\lambda^{-1}B$. Therefore the three copies $L,AL,A^2L$ give a direct decomposition, identified by the powers of $A$. In this decomposition $A$ is the lower shift and the last column of $B$ consists of $\lambda I,0,0$. The equation $A^2 B+ABA+BA^2=\lambda I$ gives
$$
 A=\begin{pmatrix}
 0&0&0\\I&0&0\\0&I&0
 \end{pmatrix},\qquad
 B=\begin{pmatrix}
 D&0&\lambda I\\E&-D&0\\G&H&0
 \end{pmatrix}.
 \tag{3}
$$
Now
$$
 B^2 A+BAB+AB^2=
 \begin{pmatrix}
 \lambda(E+H)&0&0\\
 D^2+\lambda G&\lambda(E+H)&0\\
 ED-DE&D^2+\lambda G&\lambda(E+H)
 \end{pmatrix}.
$$
It equals $-\lambda I$ precisely when
$$
 H=-I-E,\qquad G=-D^2/\lambda,\qquad DE=ED.
$$
Substitution gives $B^3$ diagonal with each block equal to $-D^3-\lambda E(E+I)$. Thus the remaining relation is exactly the plane cubic
$$
 D^3+\lambda E(E+I)=0.
 \tag{4}
$$
Conversely any commuting pair satisfying (4) gives (1) and (2).

In fact all intertwiners at fixed $\lambda$ are precisely three copies of intertwiners of these commuting pairs. They must preserve $B\ker A$ and intertwine the powers of $A$, and conversely the displayed formulas suffice. Invariant subspaces also correspond. With block units $e_{ij}$, the algebra contains $e_{11}=\lambda^{-1}BA^2$ and $e_{13}=\lambda^{-1}e_{11}B(I-e_{11})$. Multiplying by powers of $A$ gives all block units, which isolate $D,E$ in the corners.

Over an algebraically closed field a commuting pair has a common eigenline. Thus for simple pairs $L$ is one-dimensional, and each affine point of (4) gives exactly one isomorphism class. This completes the classification. In the zero-scalar normal form the fact that $A+B$ has a full block follows from $(A+B)^2u=s u+v\ne0$.

## 4. Simple modules over an arbitrary field

There is a precise version without algebraic closure. In addition to the zero pair on a line, take either displayed three-dimensional simple normal form over a finite extension $K/k$ and restrict scalars to $k$. Require that the parameters generate $K$ over $k$, meaning $s$ in Section 2 or $\lambda,D,E$ in Section 3 with $D,E$ now scalars. This gives all simple pairs, with parameters considered up to field isomorphism over $k$.

Indeed for a simple pair the central operator $C$ generates a field because every nonzero element of the resulting finite-dimensional commutative algebra is invertible on the module. Work over that field. If $C\ne0$, Section 3 applies with $\lambda=C$. The commuting pair on $L$ must be simple. A simple module for a commutative algebra is the quotient by a maximal ideal, so $L$ is a field generated over $k(\lambda)$ by the two scalars $D,E$. Conversely, a common invariant $k$-subspace is closed under $\lambda$, then under the block matrix units and the two scalars. This proves simplicity under the generating hypothesis.

If $C=0$, choose a nonzero minimal $AB$-invariant $k$-subspace $L\subset\ker A$. Then $L$ identifies with a field $k(s)$ on which $AB$ acts as multiplication by $s$. The same calculation as in Section 2 shows $L+BL+B^2L$ is the whole module. For $s=0$ this gives the zero pair on a line. Otherwise $B^2$ is injective on $L$ because $A^2B^2$ acts there as $-s^2$. Applying $B^2$ and then $B$ to a relation proves the sum direct and gives the stated normal form. Conversely a nonzero common invariant subspace meets $\ker A$ nontrivially, so contains the whole kernel by simplicity under $AB$, and hence all three copies. In either case the parameter fields and their generators are recovered by the constructions just given.

Consequently all simple modules in this problem become three-dimensional or one-dimensional in their simple constituents over algebraic closure, even over an imperfect ground field. No semisimplicity after inseparable scalar extension is required. The argument is informal.
