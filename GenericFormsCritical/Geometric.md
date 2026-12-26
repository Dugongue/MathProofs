# Geometric progressions and strong Lefschetz strings

Let $k$ be any field and let $q\in k^\times$ have multiplicative order $o$, possibly infinite. A string for a degree-one operator $z$ on a finite-dimensional graded vector space consists of homogeneous basis vectors $v,zv,\ldots,z^{s-1}v$ with $z^s v=0$. We record its degrees by the interval $[b,b+s-1]$ where $b=\deg v$. A strong Lefschetz operator is one for which every power between graded pieces has maximal rank.

## The extension rule

Let $A$ be a nonzero standard graded Artinian $k$-algebra, $z\in A_1$, $d\ge1$ and
$$
 B=A[x]\Big/\left(\prod_{j=0}^{d-1}(x-q^j z)\right),\qquad \deg x=1.
$$
For every $z$-string of length $s$ suppose $o>s+d-2$. Then the multiset of $x$-strings of $B$ is obtained by replacing each $z$-string by
$$
 [b,b+s-1]\quad\longmapsto\quad
 [b+i,\ b+s+d-2-i],\qquad 0\le i<\min(s,d). \tag{1}
$$
In particular, if all the original intervals have the same center, the new intervals all have that center translated by $(d-1)/2$, and $x$ is strong Lefschetz. No Gorenstein assumption or restriction on the characteristic is needed for (1).

We recall two linear algebra facts. Homogeneous string decompositions exist. To see this, choose a homogeneous vector $v$ of maximal string length $s$, and a functional $\lambda$ supported in its terminal degree with $\lambda(z^{s-1}v)=1$. The degree-preserving map
$$
 w\longmapsto\sum_{i=0}^{s-1}\lambda(z^{s-1-i}w)z^i v
$$
fixes the chosen string and commutes with $z$ because $z^s=0$ on the entire space. Induct on its kernel. The ranks from degree $i$ to degree $j\ge i$ count intervals containing both endpoints. These ranks also determine the multiset by taking successive differences at the two ends. Maximal rank of all powers is equivalent to nesting of the intervals. Indeed two incomparable intervals give degrees each covered by one but not the other. Conversely a nested family has as many intervals through both degrees as the smaller of the two dimensions.

### The binary calculation

For an individual string it suffices to treat
$$
 C=k[z,x]/(z^s,F),\qquad F=\prod_{j=0}^{d-1}(x-q^j z).
$$
The basis $z^u x^v$, $0\le u<s$, $0\le v<d$, follows by monic division. Thus the Hilbert function is symmetric about $M/2$, where $M=s+d-2$, and its value in degree $i$ for $0\le2i\le M$ is $\min(i+1,s,d)$. We prove that for $D=M-i$ the map $x^{D-i}:C_i\to C_D$ is an isomorphism.

For $i<\min(s,d)$ we have $D\ge d-1$. Evaluation at $(z,x)=(1,q^j)$ for $0\le j<d$ identifies the degree-$D$ piece modulo $F$ alone with $k^d$. Indeed $o>M\ge d-1$, so the points are distinct and the univariate vanishing condition is divisibility by $\prod_j(x-q^j)$. The images of the multiples of $z^s$ and of $x^{D-i}k[z,x]_i$ are given by the columns
$$
 ((q^j)^k)_{0\le j<d},\qquad
 k\in\{0,\ldots,d-2-i\}\ \cup\ \{M-2i,\ldots,M-i\}.
$$
The first set is empty when its upper endpoint is negative. There are exactly $d$ exponents. They are disjoint because $M-2i\ge d-1-i$, and all belong to $[0,M]$. The determinant is Vandermonde on the $d$ distinct elements $q^k$. This proves surjectivity modulo $z^s$, hence bijectivity by symmetry.

For $i\ge\min(s,d)$ there are two cases. If $s\le d$ then $D<d$, so only $z^s$ occurs in the two degrees, and multiplication is injective in $k[z,x]/(z^s)$. If $d<s$ then $D<s$, so only $F$ occurs. The same evaluation description in both degrees turns the power of $x$ into an invertible diagonal map because $q\ne0$. This proves all the complementary isomorphisms.

Each string must now be symmetric about $M/2$. For every pair of complementary degrees the isomorphism forces the sets of strings covering them to coincide, so reflection preserves each interval. Taking successive differences of $\min(i+1,s,d)$ on the increasing half gives exactly one string starting at each $i=0,\ldots,\min(s,d)-1$.

Finally $B$ is free over $A$ with basis $1,x,\ldots,x^{d-1}$. The direct sum of the copies of any one $z$-string in this basis is invariant under multiplication by $x$, since the reducing coefficients of $F$ are polynomials in $z$. It is the binary module just computed with all degrees shifted by $b$. This proves (1).

For $d\ge2$ and $o\ge d$ finite, the order bound is sharp for a guarantee over **all** strings of lengths up to a prescribed limit. Indeed the length $s=o-d+2$ gives $M=o$, and the $i=0$ determinant has equal columns at exponents $0$ and $M$. Thus the complementary isomorphism fails at that length.

## Complete intersections and one further equation

Take positive degrees $d_1,\ldots,d_n$ and $M=\sum_i(d_i-1)$. For $o>M$ define
$$
 f_1=x_1^{d_1},\qquad
 f_i=\prod_{j=0}^{d_i-1}(x_i-q^j x_{i-1})\quad (2\le i\le n).
$$
These form a homogeneous regular sequence by successive monic division. The quotient in $R=k[x_1,\ldots,x_n]$ has strong Lefschetz element $x_n$. Indeed the first quotient has a single centered string. Each step preserves common centers by (1), and the largest possible $s+d_i-2$ is at most the sum of the $d_j-1$ through that step. In particular one choice of $q$ works throughout.

For every $a\ge1$, appending $x_n^a$ gives the Hilbert series
$$
 H_{R/(f_1,\ldots,f_n,x_n^a)}(t)
 =\left[\frac{(1-t^a)\prod_{i=1}^n(1-t^{d_i})}{(1-t)^n}\right]_+. \tag{2}
$$
Here the brackets set all coefficients from the first nonpositive coefficient onwards to zero. Indeed monic division gives the untruncated complete intersection series before appending the last equation. In each degree $j$ maximal rank gives the positive part of the difference between that Hilbert function in degrees $j$ and $j-a$. The quotient remains zero after the first vanishing since it is standard graded.

Over a finite field with at least $M+2$ elements, a generator of its cyclic multiplicative group works. Over any infinite field, finitely many equations $q^i=1$, $1\le i\le M$, can be avoided. Thus (2) gives the full Fröberg formula for $n+1$ general forms of arbitrary positive degrees over every infinite field. To justify genericity, the locus where the first $n$ forms are a regular sequence is open and nonempty. Equivalently they have no common projective zero over an algebraic closure, an open condition by properness, and a homogeneous parameter sequence in the polynomial ring is regular. On this locus the complete intersection Hilbert function is fixed. Maximal rank after adjoining the last form is open by appending its multiples to the ordinary ideal matrices and testing minors. Only degrees through $M$ are needed.

One may even prescribe the last nonzero homogeneous form $G$ of degree $a$ before choosing the other $n$ forms generally. Choose coordinates and scale so $G(0,\ldots,0,1)=1$. Replacing the first $n-1$ coordinates by their multiples by a common parameter specializes $G$ to $x_n^a$ at zero. The open maximal rank conditions at the displayed tuple therefore hold at some nonzero parameter as well. A change of coordinates supplies a witness for $G$ itself. Intersecting nonempty opens permits any prescribed finite list tested separately. This assertion uses infinitude of the field.

## Context

Herzog and Popescu prove that arbitrary monic simple extensions of strong Lefschetz Artinian Gorenstein algebras preserve the property in characteristic zero in [The strong Lefschetz property and simple extensions](https://arxiv.org/abs/math/0506537). For complete intersections of split forms see also [The strong Lefschetz property for complete intersections defined by products of linear forms](https://arxiv.org/abs/1806.06154). The generic characteristic-two statement is described as folklore by Adiprasito, Oba, Papadakis and Petrotou in [Parseval–Rayleigh identities for homogeneous complete intersections](https://arxiv.org/abs/2511.05288). The calculation here specifies a particular extension and its full graded string decomposition by a Vandermonde determinant. It does not require the monomial complete intersection to be strong Lefschetz in positive characteristic, and does not assert a first proof of the generic conclusion.