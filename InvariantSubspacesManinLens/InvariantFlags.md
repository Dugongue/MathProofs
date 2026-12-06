# Invariant flags along cyclic wrapping deformations

The wrapping parameter in Claude and Anthropic's finite ISP step controls more than the endpoint Jordan types. The invariant flag scheme has an exact finite flat closure. For invariant lines, an integer recurrence computes its special-fibre multiplication for all wrapping exponents. The original uniform wrap gives a complete intersection and exact finite jet counts. [Pinned ISP paper, Lemma 3.2](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf).

## 1. The closure and its length

Let \(F\) be any field, \(N\ge2\), and \(0=w_0\le w_1\le\cdots\le w_{N-1}\) be integers. On \(F[s]^N\) put
\[
X(s)e_i=s^{w_{i+1}-w_i}e_{i+1}\quad(i<N-1),\qquad X(s)e_{N-1}=0.
\]
For any fixed flag dimensions, use the scheme defined by the equations \(X(s)U_i\subseteq U_i\) in the corresponding flag variety over \(F[s]\). Let \(C\) be the schematic closure of the scheme's restriction to \(s\ne0\).

Write \(n_1,\ldots,n_h\) for the successive quotient ranks, including the final quotient, so that their sum is \(N\). Then \(C\) is finite free over \(F[s]\) of rank \(N!/\prod_j n_j!\), supported on the section given by the coordinate tail flag. The following filtration computes its algebra over \(s=0\).

Over \(s\ne0\), the diagonal change \(e_i\mapsto s^{w_i}e_i\) conjugates the unit shift to \(X(s)\). For the unit shift, every geometric invariant flag is the coordinate tail flag, since the submodules of \(F[z]/(z^N)\) over a field are its ideals \((z^j)\). All scheme-valued points thus lie in the product of Grassmannian charts complementary to the initial coordinates. In the quotient of dimension \(k\), the images of \(1,z,\ldots,z^{k-1}\) are a basis. The relation expressing \(z^k\) gives a monic polynomial \(f_k(z)\) of degree \(k\). Monic division proves that the quotient is \(R[z]/(f_k)\) over every \(F\)-algebra \(R\), including nonreduced rings. The flag relations are divisibilities of successive monic polynomials, with \(z^N\) the top polynomial. Thus the unscaled invariant flag scheme is represented by the algebra \(A\) of ordered factorizations
\[
z^N=f_1\cdots f_h,\qquad f_j\ \text{monic of degree }n_j.
\]
The factors are the successive monic quotients, in increasing order of quotient dimension. The inverse construction takes the kernels of the maps \(R[z]/(z^N)\to R[z]/(f_1\cdots f_j)\).

Give the coefficient of \(z^{n_j-i}\) in the \(j\)-th factor degree \(i\). The \(N\) coefficient equations have degrees \(1,\ldots,N\) and have the origin as their only geometric solution, since every monic factor of \(z^N\) over a field is a power of \(z\). They are a homogeneous system of parameters in a polynomial ring, hence a regular sequence. The Hilbert series at \(t=1\) gives
\[
\dim_F A=\lim_{t\to1}
\frac{\prod_{i=1}^{N}(1-t^i)}
     {\prod_{j=1}^h\prod_{i=1}^{n_j}(1-t^i)}
=\frac{N!}{\prod_j n_j!}.
\]

Let \(g_{ij}^{(k)}\in A\) be the normalized graph coordinate in row \(i<k\), column \(j\ge k\), for the subspace with quotient rank \(k\). It is the negative coefficient of \(z^i\) in the remainder of \(z^j\) upon division by \(f_1\cdots f_\ell\) for the corresponding \(\ell\). Attach weight \(w_j-w_i\) to this generator. Let \(F_l A\) be the span of products of graph coordinates whose total weight is at least \(l\), including the empty product of weight zero. The graph coordinates generate \(A\) because the fixed flag scheme is closed in the graph chart. Thus \(F_l A=A\) for \(l\le0\). Every graph coordinate lies in the nilpotent maximal ideal at the coordinate flag, so this descending multiplicative filtration eventually becomes zero.

Normalizing each scaled graph column by \(s^{w_j}\) shows that the closure's coordinate algebra is
\[
B=F[s]\big[s^{-(w_j-w_i)}g_{ij}^{(k)}\big]\ \subseteq A[s,s^{-1}].
\]
The defining ideal is the contraction from the localized graph chart, and \(B\) is the resulting image. The coefficients at \(s^{-l}\) in \(B\) form exactly \(F_l A\). A basis of \(A\) adapted to the finite filtration gives one \(F[s]\)-basis element per basis vector, scaled by the largest pole order in which it occurs. In particular \(B\) is finite free and the closed fibre is the associated graded algebra \(\bigoplus_l F_l A/F_{l+1}A\). Since the finite scheme over \(F[s]\) is proper and the flag variety is separated, its locally closed chart embedding is closed in the whole flag variety. It is therefore the schematic closure there as well. This computation retains all infinitesimal data in the closure.

## 2. Exact multiplication for lines

Put \(\Delta(a)=w_{N-1}-w_{N-1-a}\) for \(0\le a<N\). Define
\[
H(0)=0,\qquad H(j)=\max_{1\le a\le j}\big(\Delta(a)+H(j-a)\big)\quad(1\le j<N).
\]
For a normalized line, write \(u\) for the eigenvalue. Solving the unit shift's eigenline recurrences from the tail gives the graph coordinates \(u^a\) and the one relation \(u^N=0\). Hence the closure has an explicit \(F[s]\)-basis
\[
E_j=s^{-H(j)}u^j\qquad(0\le j<N)
\]
with
\[
E_iE_j=
\begin{cases}
s^{H(i+j)-H(i)-H(j)}E_{i+j},& i+j<N,\\
0,&i+j\ge N.
\end{cases}
\]
Every monomial in graph generators yielding \(u^j\) comes from a composition of \(j\). Its pole order is the sum of the corresponding \(\Delta(a)\), so the largest such order is precisely \(H(j)\). Concatenating two maximizing compositions proves that the displayed exponent is nonnegative.

For \(N=3\), take link weights \(s^a,s^b\) with \(a,b>0\). The endpoint Jordan types are independent of \(a,b\). The special closure algebra is \(F[u]/(u^3)\) if \(a\le b\), and \(F[u,v]/(u,v)^2\) if \(a>b\), by comparing \(H(2)=\max(2b,a+b)\) with \(2H(1)\). The tangent dimensions of these flat limits differ.

## 3. The original step and finite jet counts

In the paper's basis \(g_{ij}=x^iy^j[e]_0\), ordered by \(i+dj\), all links inside a block have weight one and all links between blocks have weight \(s\), where \(s\) is the wrapping parameter. This basis is independent of \(s\). Thus for the paper's arc \(N=dD\), \(w_i=\lfloor i/d\rfloor\) and \(\Delta(a)=\lfloor a/d\rfloor\). The floor inequality \(\lfloor i/d\rfloor+\lfloor j/d\rfloor\le\lfloor(i+j)/d\rfloor\) gives \(H=\Delta\). With \(v=u^d/s\), the closure algebra is exactly
\[
F[s,u,v]/(u^d-sv,\ v^D).
\]
The relations hold in \(B\), and both sides have \(F[s]\)-basis \(u^a v^b\) for \(0\le a<d,\ 0\le b<D\). At \(s=0\) this gives the independent truncations \(u^d=v^D=0\) at a single line. The reduced invariant-line variety of \(X(0)\) is the entire projectivized kernel, \(\mathbb P_F^{D-1}\). The finite flat closure records the part inherited from the generic invariant-line scheme.

A further version allows nested wrap levels. Choose radices \(d_1,\ldots,d_\ell\ge2\), let \(M_0=1,\ M_h=d_1\cdots d_h,\ N=M_\ell\), and take \(w_i=\sum_{h=1}^{\ell-1}c_h\lfloor i/M_h\rfloor\) with all \(c_h>0\). Because each \(M_h\) divides \(N\), \(\Delta(a)=\sum_h c_h\lfloor a/M_h\rfloor\), so again \(H=\Delta\). The multiplication at \(s=0\) survives exactly when adding the mixed-radix digits of the two indices involves no carry, with overflow beyond \(N-1\) giving zero. The elements \(E_{M_{h-1}}\) thus identify the closed fibre with \(F[z_1,\ldots,z_\ell]/(z_1^{d_1},\ldots,z_\ell^{d_\ell})\).

Over a finite field \(\mathbb F_q\), for the original two-level wrap with \(D\ge2\), the number of points of this flat closure over \(\mathbb F_q[s]/(s^m)\) with the fixed parameter \(s\) is
\[
1\quad(m=1),\qquad
q^{\,1+m-\left\lceil(1+\lceil m/D\rceil)/d\right\rceil}\quad(m\ge2).
\]
For \(m\ge2\), let \(j=\lceil m/D\rceil\le m-1\). The relation \(v^D=0\) says \(v\in(s^j)\). Multiplication by \(s\) on this ideal has image \((s^{j+1})\) and kernel of size \(q\). Therefore \(u\) must belong to \((s^{\lceil(j+1)/d\rceil})\), and every such \(u\) has exactly \(q\) choices of \(v\). Over the formal power series ring only \(v=u=0\) persists because the ring is reduced.

The classical regular-nilpotent flag algebra in the generic fibre and the classification of invariant subspaces at a fixed operator are earlier mathematics. The calculation here tracks the scheme along the ISP arc and its weighted extensions. The scheme and jet counts have written proofs. The accompanying Lean file proves the two-level coordinate recurrence over an arbitrary commutative ring where the shift parameter is regular. [Classical invariant-subspace varieties](https://doi.org/10.1007/s00209-018-2047-8).