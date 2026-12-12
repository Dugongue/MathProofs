# Multivariate Marked Sphere Strata

## Result and status

Fix an even integer \(d\ge 2\), integers \(n,r,s\ge 1\), and a wedge

\[
 W=S^d_0\vee S^d_1\vee\cdots\vee S^d_n,
 \qquad x_0=1.
\]

For \(\boldsymbol t=(t_1,\ldots,t_s)\in\mathbb Z^s\), attach \(r\) cells of
dimension \(2d\), with the \(j\)-th attaching map

\[
 L\sum_{0\le i\le k\le n}c_{jik}(\boldsymbol t)[\iota_i,\iota_k],
 \qquad L=|\pi_{2d}(S^d)|,
\]

where every \(c_{jik}\) is in \(\mathbb Z[T_1,\ldots,T_s]\). Put

\[
 Q_j(\boldsymbol T,x)=
 \sum_{0\le i\le k\le n}c_{jik}(\boldsymbol T)x_ix_k.
\]

Let \(A\in M_{m,n}(\mathbb Z)\) have rank \(n\), and let \(b,h\in\mathbb Z^m\)
with every \(h_a\ne0\). A degree vector \(x\in\mathbb Z^n\) is marked when

\[
 (Ax+b)_a\quad\text{and}\quad (Ax+b)_a-h_a
\]

are nonzero 3-full integers for every row \(a\); that is, every prime divisor
occurs with exponent at least three. Let \(R_{\boldsymbol t}\) be the marked
retraction degree vectors and let \(\mathcal R_{\boldsymbol t}\) be the relative
homotopy classes of marked retractions.

Assume the effective \(abc\) theorem in OpenAI, *The abc conjecture*, Theorem A.
Then the following is an effective multivariate classification.

1. There is a finite, explicitly computable box \(B\subset\mathbb Z^n\), independent of \(\boldsymbol t\). Let \(M\subset B\) be the effectively computable subset satisfying all the marking conditions. Then
   \[
   R_{\boldsymbol t}=\{x\in M:Q_j(\boldsymbol t,x)=0\text{ for every }j\}.
   \]
2. For \(x\in M\), let
   \[
   I_x=(Q_1(\boldsymbol T,x),\ldots,Q_r(\boldsymbol T,x))
   \subseteq\mathbb Q[T_1,\ldots,T_s],
   \qquad V_x=V(I_x).
   \]
   The finite collection of explicitly computable varieties \(V_x\) is a complete algebraic stratification of the parameter dependence. The persistent vectors are exactly those with \(I_x=(0)\), and outside the finite union of the other \(V_x\) one has \(R_{\boldsymbol t}=\{x\in M:I_x=(0)\}\).
3. If every nonzero \(I_x\) for \(x\in M\) is zero-dimensional, the exceptional integer parameter set is finite and effectively listable. For \(\mathbb N^s\) parameters the multivariate generating function is then rational:
   \[
   \sum_{\boldsymbol t\in\mathbb N^s}|\mathcal R_{\boldsymbol t}|
      z_1^{t_1}\cdots z_s^{t_s}
   =\frac{L^r|R_\infty|}{\prod_{i=1}^s(1-z_i)}
    +\sum_{\boldsymbol t\in E_+}L^r
       (|R_{\boldsymbol t}|-|R_\infty|)\boldsymbol z^{\boldsymbol t},
   \]
   where \(R_\infty=\{x\in M:I_x=(0)\}\) and \(E_+\) is the finite exceptional set in \(\mathbb N^s\).
4. If the parameters are instead restricted to the \(S\)-integral \(K\)-points of a supplied smooth projective curve \(C/K\) with reduced divisor \(D\), \(U=C\setminus D\), and \(\deg(K_C+D)>0\), then the effective truncated Vojta theorem from OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A, gives an effective finite list of parameters. Filtering that list by the polynomial family gives every marked retraction and its exact fibre size.

The proof is informal and conditional only on the stated effective \(abc\) input
for the integral degree bound and, in the curve version, on the stated effective
Vojta input. The obstruction calculation and the algebraic stratification are
unconditional. No formal verification is claimed.

## Uniform integral bound

For a nonzero integer \(u\) such that both \(u\) and \(u-h\) are 3-full, set

\[
 g=\gcd(|u|,|h|),
 \qquad H=\max\{|u|,|u-h|,|h|\}.
\]

After division by \(g\), the three absolute values form a primitive positive
triple, with one member equal to the sum of the other two. Signs cause no
problem: among \(u\), \(u-h\), and \(h\), the largest absolute value is the sum
of the other two after changing the sign of one summand. Since a 3-full integer
\(v\) satisfies

\[
 \operatorname{rad}(|v|)\le |v|^{1/3},
\]

the radical of the primitive triple is at most

\[
 H^{2/3}|h|/g.
\]

Apply Theorem A with \(\varepsilon=1/11\). Its computable threshold is

\[
 T=\operatorname{tow}_6(10^{15}\cdot12).
\]

If \(H/g\le T\), then \(H\le T|h|\). Otherwise the radical alternative gives

\[
 H/g\le (H^{2/3}|h|/g)^{12/11},
 \qquad H^3\le |h|^{12}/g,
\]

and hence \(H\le |h|^4\). Therefore every marked row value satisfies

\[
 |u|\le B(h):=\max\{T|h|,|h|^4\}.
\]

Choose \(n\) independent rows \(I\) of \(A\). Cramer's rule applied to
\(A_Ix=(u_a-b_a)_{a\in I}\) gives, for each coordinate,

\[
 |x_k|\le
 D_k:=\frac{
 \sum_{a\in I}|C_{ak}|(B(h_a)+|b_a|)}{|\det A_I|},
\]

where \(C_{ak}\) is the corresponding cofactor. Let

\[
 B=\prod_{k=1}^n[-\lceil D_k\rceil,\lceil D_k\rceil]\cap\mathbb Z^n.
\]

This box depends only on the marking pencil and its shifts. Trial division is an
effective exact test for all the 3-full conditions on \(B\), and no coefficient
of the attaching family enters the bound.

## Exact algebraic stratification

For a map \(f:W\to S^d_0\) fixing the base sphere, the degree vector
\((1,x_1,\ldots,x_n)\) classifies the restriction to the wedge up to homotopy
relative to \(S^d_0\). Naturality and bilinearity of Whitehead products send the
\(j\)-th attaching map to

\[
 LQ_j(\boldsymbol t,x)[\iota,\iota]
 \in\pi_{2d-1}(S^d),
\]

where \(\iota\) is the identity map of \(S^d\). For even \(d\), the Whitehead
square has infinite order: folding the two factors of \(S^d\times S^d\) to
\(S^d\) gives Hopf invariant \(2\), up to orientation. Thus the map extends over
all \(r\) cells exactly when every \(Q_j(\boldsymbol t,x)\) vanishes.

The integral bound says that a marked extension must have \(x\in M\). For each
fixed \(x\in M\), polynomial evaluation gives

\[
 x\in R_{\boldsymbol t}
 \quad\Longleftrightarrow\quad
 \boldsymbol t\in V(I_x).
\]

If \(I_x=(0)\), all residual polynomials vanish identically and \(x\) is present
for every parameter. If \(I_x\ne(0)\), \(V(I_x)\) is a proper affine variety,
and a Groebner basis computes its equations, dimension, irreducible components,
and exact membership for every integer parameter. Since \(M\) is finite, the
union of these finitely many varieties is the promised complete stratification;
outside it only the persistent vectors remain.

Suppose now that every nonzero \(I_x\) is zero-dimensional. Elimination gives a
nonzero univariate polynomial in each coordinate on every component. The
integer roots of those polynomials are finite and effectively listable; testing
the original generators removes spurious combinations. The union is \(E\).
Summing the constant fibre over \(\mathbb N^s\), then correcting the finitely
many parameters in \(E_+=E\cap\mathbb N^s\), gives the displayed rational
function. If some \(I_x\) has positive dimension, no finiteness assertion is
made: its explicitly displayed variety is part of the answer, and the pointwise
membership test remains decidable.

## Exact relative fibre

Fix a degree vector satisfying all the equations. Filling one \(2d\)-cell is a
choice of nullhomotopy, and two choices differ by
\(\pi_{2d}(S^d)\). The attaching map was precomposed by the common degree
\(L=|\pi_{2d}(S^d)|\). At the constant map this acts on the fundamental group of
the based mapping space by multiplication by \(L\), hence has zero image. The
same statement after transporting the basepoint shows that all \(L\) choices
survive for each cell. The cells are independent, so every degree vector
contributes exactly \(L^r\) relative homotopy classes. Consequently

\[
 |\mathcal R_{\boldsymbol t}|=L^r|R_{\boldsymbol t}|.
\]

## Integral parameter curves and line observations

Let \(C/K\) be a supplied smooth projective geometrically integral curve, let
\(D\) be a reduced divisor with \(\deg(K_C+D)>0\), and put \(U=C\setminus D\).
Suppose a regular map \(\phi:U\to\mathbb A^s\) supplies the parameter
\(\boldsymbol t=\phi(P)\), and retain only \(P\in U(K)\) whose coordinates are
integers and whose reduction avoids \(D\) outside a fixed finite set \(S\).

Apply the cited effective Vojta inequality to \(X=C\), the divisor \(D\), and a
positive-degree ample height. For an \(S\)-integral point the truncated contact
term is zero. Since \(K_C+D\) has positive degree, choose the tolerance smaller
than the ratio of its degree to the ample degree. The inequality bounds the
height of every point outside the computable proper closed exceptional set.
On a curve that exceptional set is finite; its \(K\)-points can be listed
directly, and effective Northcott enumeration lists the remaining bounded-height
points. Thus the allowed parameter set is finite and effective. Evaluating the
finite list in the already computed marked set \(M\) gives every marked retraction,
including duplicates when several curve points have the same parameter.

There is also a finite Lens and Ganz decoration of this classification. Given a
retained parameter, let \(X\) be a finite \(G\)-set of marked line parameters or
geometric roots in a supplied finite Galois extension. Ganz's theorem that every
projective scheme over an infinite field is the scheme of lines on a smooth
hypersurface realizes the finite line parameter scheme geometrically. For an
ordered label list \(S=(g_1,\ldots,g_q)\subset G\), define

\[
 \mathcal T_{X,S}=\sum_{x\in X}
 \bigotimes_{i=1}^q(e_0+1_{g_ix=x}e_1).
\]

The coefficient of the basis tensor with \(e_1\) in positions \(J\) is

\[
 [e_J]\mathcal T_{X,S}=|X^{\langle g_j:j\in J\rangle}|.
\]

Hence the finite decoration is recovered exactly when every subgroup of \(G\) is
generated by a subset of the selected labels, by triangular inversion of the
Burnside table of marks. Under the Dedekind extended Riemann hypothesis in
OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem
1.1 and Corollary A.1, the required labelled Frobenius primes have an effective
bound after removing the finite bad set. This observation concerns only the
finite line/root decoration; it does not infer any period or tensor
transcendence statement.

## Scientific citations

1. OpenAI, *The abc conjecture*, Theorem A, effective \(abc\), December 2026:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).
2. OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A, effective
   truncated Vojta inequality, December 2026:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf).
3. OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*,
   Theorem 1.1 and Corollary A.1, December 2026:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).
4. David Ganz, *Every projective scheme over an infinite field is the scheme of
   lines on a smooth hypersurface*, Theorem 2.1:
   [arXiv](https://arxiv.org/abs/2612.00619).
5. J. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner, *Extendability
   of continuous maps is undecidable*:
   [arXiv](https://arxiv.org/abs/1302.2370).
6. GAP Reference Manual, *Tables of Marks*:
   [reference](https://www.math.rwth-aachen.de/~Greg.Gamble/gap4r3/doc/htm/ref/CHAP068.htm).
