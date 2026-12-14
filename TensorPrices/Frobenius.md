# Frobenius, multiplicity and a change in the minimum catalyst

The accessible zeta arguments and announcements discuss Stepanov's method. The part we can use directly is its finite-field model. The following argument uses the classical device of constructing an auxiliary section with many zeros and proving that it is not identically zero. See [Bombieri, Counting points on curves over finite fields](https://berndt-schwerdtfeger.de/wp-content/uploads/pdf/bbk430.pdf) and the discussion in [OpenAI, The extended Riemann hypothesis for Dedekind zeta functions, Sections 1.1–1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). We make no use of the number-field claims. This is an application of classical point-counting ideas to the exact tensor tests.

## 1. Turning point counts into tests

Let $V$ be a projective variety over $k=\mathbb F_q$. For an integer $b\ge1$, encode $b$ ordered distinct points as an affine system $X_b$. For each projective point take a matrix of trace one with vanishing two-rowed minors and impose the homogeneous equations of $V$ on every column. Over a field the matrix has rank one and determines its image line. Conversely each line admits a projector of trace one, by choosing a vector and a functional taking value one on it. For each pair of matrices require the concatenation to have rank at least two. If $D_j$ are the two-rowed minors, introduce private variables $u_j$ with $\sum u_jD_j=1$. This is precisely the distinctness test over fields. See also [the integral projector construction](../GeometricConstraintSolvers/Projective.md).

For the compiled conversion associated to $X_b$ and every power $n\ge1$, [the exact catalyst theorem](Catalysts.md) gives

$$
 M_{\mathbb F_{q^s}}\text{ works}\quad\Longleftrightarrow\quad
 b\le N_s,\qquad N_s=|V(\mathbb F_{q^s})|.
$$

Every jump $s$ of a working catalyst's slice filtration must satisfy the same inequality. The minimum in each mode is the first $s$ for which $N_s\ge b$, or no catalyst exists. The minimum alone can lose information if the counts decrease. Testing all extension multiplications at a fixed $s$ recovers $N_s$ as the number of positive $b$ that pass. Thus the family of binary existence tests determines the entire zeta series $\exp(\sum_{s\ge1}N_s t^s/s)$ without counting raw tensor maps. This does not give a complexity bound for computing the series.

## 2. An auxiliary tensor with high multiplicity

Take $V$ to be a smooth projective geometrically integral curve of genus $g$. Work over an algebraic closure. Fix $Q=q^s$, the $Q$-power Frobenius morphism $\phi$ in the given finite-field model, and line bundles $L,M$ of degrees $d,e\ge0$. Write $K$ for the canonical line bundle. Suppose $d<Q$ and for some $m\ge1$,

$$
 h^0(L)h^0(M)>
 \sum_{j=0}^{m-1}h^0(L\otimes M\otimes K^{\otimes j}).        \tag{1}
$$

Then $mN_s\le d+Qe$. In particular a value of $b$ exceeding $(d+Qe)/m$ precludes a jump at $s$.

**Proof.** On the square of the curve use the diagonal $\Delta$ and the exterior product $L\boxtimes M$. Its sections are the tensor product of the section spaces. On the thickened diagonal $m\Delta$ the filtration by powers of the diagonal ideal has graded pieces $L\otimes M\otimes K^{\otimes j}$, since the diagonal is Cartier and its conormal line is the cotangent line. Taking sections gives the sum in (1) as an upper bound on the number of linear conditions. Thus a nonzero tensor vanishes on $m\Delta$. This uses scheme-theoretic multiplicity and requires no division by factorials.

Pull back to the graph of $\phi$ by $x\mapsto(x,\phi(x))$. This pullback is injective on the tensor product of the two section spaces. Indeed fix a geometric point $P$. Choose bases with distinct orders $a_i$ at $P$ and $b_j$ at $\phi(P)$, respectively. Such bases result from the order filtrations with successive quotients of dimension at most one. The product sections on the graph have orders $a_i+Qb_j$ since Frobenius multiplies local orders by $Q$. They are distinct because $0\le a_i\le d<Q$. Distinct orders give linear independence.

The pulled-back tensor is therefore nonzero of degree $d+Qe$. It vanishes to order at least $m$ at every fixed point of $\phi$, which are exactly the points counted by $N_s$. Counting zeros proves the inequality. $\square$

## 3. A sharp example

For genus one the canonical bundle is trivial and positive degree equals the dimension of sections by Riemann–Roch. For $Q=r^2$ with $r\ge4$ choose

$$
 d=r^2-r+1,\qquad e=r,\qquad m=r-1 .
$$

Then $de-m(d+e)=1$, so (1) holds with one dimension to spare. Moreover

$$
 N_s\le\left\lfloor\frac{d+Qe}{m}\right\rfloor
     =\left\lfloor(r+1)^2+\frac2{r-1}\right\rfloor=(r+1)^2.
$$

This recovers the classical Hasse upper bound in these square fields. It is not a new estimate for elliptic curves.

For a numerical example let $k=\mathbb F_{16}$, take $a^4+a+1=0$, and consider the projective cubic with affine equation
$$
 y^2+y=x^3+a^3.
$$
The polynomial for $a$ has no linear factor and is not divisible by the unique irreducible quadratic over $\mathbb F_2$. The cubic is smooth since the affine $y$ derivative is one and the derivative in the homogenizing variable is nonzero at the sole point at infinity. Hence it has genus one. With $r=4$ the argument gives at most 25 points. [Direct enumeration](CurveCheck.py) gives exactly 25 points over $k$ and 225 over its quadratic extension. One may check these counts simply by listing the two multisets of values of $y^2+y$ and $x^3+a^3$ and adding the point at infinity.

Consequently at $b=25$ all positive powers of the compiled conversion already work over $k$. At $b=26$ no uncatalysed power works. Every catalyst has all three mode ranks at least two, and multiplication in $\mathbb F_{256}$ attains them simultaneously. Every ordinary spectral point has minimum catalyst value two by [Prices](Prices.md). Only the last interpretation as a Euclidean cost of $3/2$ on a unit equilateral triangle uses the proposed Euclidean pricing theorem.
