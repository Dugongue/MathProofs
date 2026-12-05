# Universal arithmetic incidence by a single embedded rational curve

**Theorem.** Fix \(r\ge3\). Using the existential definition of \(\mathbb Z\) in \(\mathbb Q\) of Bhargava and Burungale, there is one fixed smooth projective geometrically integral canonically polarized \(\mathbb Q\)-variety \(Y\), with \(r\) computably marked sequences of rational points, realizing every computably enumerable \(r\)-ary relation. For program \(e\) and inputs \(n_1,\ldots,n_r\), the \(r\) marked points belong to the image of a single \(\mathbb Q\)-morphism \(\mathbb P^1\to Y\) exactly when the program enumerates the tuple. Whenever it does, a smooth embedded rational curve of one fixed degree contains the points in a fixed projective embedding of \(Y\). Every marked tuple lies on a curve of that degree over every completion of \(\mathbb Q\). The geometric realization applies to any given existential polynomial relation on affine points of \(r\) fixed elliptic curves without the arithmetic universality input. [Bhargava and Burungale](https://arxiv.org/abs/2611.16130v2)

The condition is incidence on one curve. It records arbitrary relations, including ones with no closure property under chains.

## 1. A projective construction from affine witnesses

Use one elliptic curve \(E\) with a rational point \(P\) of infinite order, for example \((3,5)\) on \(y^2=x^3-2\). For each \(i\) take a fixed affine projective-coordinate chart on a copy \(E_i\) that contains every \([n+1]P\). Given an affine existential graph of witnesses \(W\), include in its affine coordinates \(w=(w_1,\ldots,w_m)\) the coordinates of all \(r\) projected points \(f_i(w)\) on these charts. Use homogeneous coordinates \(f_i(w)=(1,f_{i,1}(w),f_{i,2}(w))\). Thus each \(f_i\) is a morphism to \(E_i\). Include the elliptic equations in the defining equations of \(W\).

Choose distinct rational points \(t_i\) of \(\mathbb P^1\) with linear forms \(\ell_i(u,v)\) vanishing there. Put
\[
D=r(r-1),\qquad
h_i=\prod_{j\ne i}\ell_j^{\,r},\qquad
h=\left(\prod_j\ell_j\right)^{r-1},\qquad
k=\prod_j\ell_j .
\]
All the \(h_i\) and \(h\) have degree \(D\), and \(\prod_i h_i=h^r\). Consider the projective map from \(W\times\mathbb P^1\) with separate coordinate blocks
\[
 A_i=h_i f_i(w),\qquad H=h(1,w_1,\ldots,w_m),\qquad
 K=\bigl(k u^{D-r}, k u^{D-r-1}v,\ldots,k v^{D-r}\bigr).
\]
These coordinates have no common zero: away from the \(t_i\) the first coordinate of \(H\) is nonzero, and at \(t_i\) the first coordinate of \(A_i\) is nonzero. The \(t_i\)-value is exactly the indicated vertex \(f_i(w)\) in the \(i\)-th coordinate block. The affine witness data appear only in the middle block.

For each \(w\), the resulting morphism of the parameter line is a closed immersion. Away from the \(t_i\), the \(K\)-coordinates give the degree-\((D-r)\) Veronese coordinates of the parameter and determine its geometric point and tangent direction. At each \(t_i\) all the other \(A\)-blocks vanish, with a distinct nonzero block for each \(i\). Some \(K\)-coordinate vanishes to first order there because \(k\) has a simple zero and some monomial is nonzero. Its ratio to the nonvanishing anchor of \(A_i\) detects the tangent. No other parameter has that vertex value since \(K\) is nonzero off the \(t_i\). The morphism is proper, geometrically injective, and unramified, which gives the closed immersion. Its degree is \(D\), since the displayed basepoint-free coordinate system pulls back the hyperplane bundle to \(\mathcal O_{\mathbb P^1}(D)\).

Let \(Z\) be the projective closure of the image, together with all \(r\) complete vertex copies of \(E_i\). The vertex copies are placed in the \(A_i\) blocks with every other block zero. This is an effective projective scheme by elimination and union of closed subschemes. On \(Z\) the block anchors satisfy
\[
H_0^r=\prod_i A_{i,0}.
\]
The elliptic equations for \(A_i/A_{i,0}\) hold on the chart \(A_{i,0}\ne0\), also on the vertex copies where this chart is nonempty. On the chart where all \(A_{i,0}\) are nonzero, \(w\) is decoded as \(H_\ell/H_0\). The equations of \(W\) and the readout equations \(A_i/A_{i,0}=f_i(w)\) hold everywhere on this chart: they held on the initial image and are polynomial identities after clearing the displayed, already invertible denominators. None of the vertex copies meets this chart.

Suppose a morphism \(\mathbb P^1_K\to Z_K\), over an infinite field \(K\) of characteristic zero, has all \(r\) given affine vertices in its geometric image. Each \(A_{i,0}\) is nonzero somewhere on this morphism, so on a common nonempty open of the parameter line every anchor and \(H_0\) is nonzero. This open contains a \(K\)-point and the decoded vector is in \(W(K)\). On each \(A_{i,0}\ne0\) part the vertex projection to \(E_i\) extends from the parameter line by properness, hence is constant since \(E_i\) has positive genus. Its value is the prescribed vertex, computed at any geometric preimage of that vertex. Thus the decoded witness has exactly the requested projections. Conversely any witness has the embedded degree-\(D\) curve already constructed. This proof controls single-curve incidence without imposing assumptions on curves in the closure outside the common chart.

## 2. Preserve incidence in a smooth projective envelope

For any projective \(Z\subset\mathbb P^m\), choose a smooth projective geometrically integral curve \(C/\mathbb Q\) of positive genus with one rational point \(p\), by Poonen's construction. On \(V=\mathbb P^m\times C^N\) all rational points are in \(F=\mathbb P^m\times\{p^N\}\). Every rational morphism from \(\mathbb P^1_{\mathbb Q}\) also has all its curve-factor projections constant at \(p\), by properness and the genus obstruction. We construct a smooth complete intersection whose scheme-theoretic intersection with \(F\) is the specified \(Z\).

Choose a list of \(c\ge1\) homogeneous generators of the ideal sheaf of \(Z\), all of the same sufficiently large degree \(b>m+1\), and take \(N\ge c+m+2\). For the spatial and curve-factor line bundle \(L=\mathcal O(b)\boxtimes A^a\) with \(A\) very ample and \(a\) large, prescribe those \(c\) restrictions on \(F\). Sections of \(A^a\) give arbitrary transverse first jets at \(p^N\); their spatial coefficients can give any evaluation at a given point. Since nonsurjective \(c\times N\) matrices have codimension \(N-c+1>\dim Z\), choose transverse derivatives of full rank everywhere on \(Z\) by the algebraic incidence bound. Vary the tuple by sections vanishing to order two along \(F\). Away from \(F\), the square of a section of \(A\) vanishing at \(p^N\) and nonzero at the base point gives a factor which preserves this condition. The large remaining powers separate all first jets. For a geometric ambient point of dimension space \(d=\dim V\), simultaneous zero values and rank failure impose codimension \(c+(d-c+1)=d+1\) in the tuple space. Its incidence has proper image closure. A rational tuple outside it gives a smooth complete intersection \(Y\), with \(Y\cap F=Z\) as schemes. All choices can be found by elimination and rational enumeration. Kodaira vanishing for negative powers below degree \(d\) and the Koszul resolution give geometric connectedness since \(c<d\); smoothness gives geometric integrality. Adjunction gives ample canonical bundle, since the curve product starts with nef canonical class and \(cb>m+1\). [Poonen, singleton curves over global fields](https://arxiv.org/abs/0902.3965)

Every \(\mathbb Q\)-morphism \(\mathbb P^1\to Y\) factors through \(Z\), and every curve already embedded in \(Z\) is still embedded in \(Y\). The embedding via \(L\) multiplies the degrees of curves in \(F\) by \(b\). Thus the exact test above persists, with one fixed degree \(bD\). Local incidence needs only sufficiency and so also persists via the same closed embedding.

## 3. A universal graph with local witnesses everywhere

Take a universal c.e. \(r\)-ary predicate with a program index, placing the pair \((e,n_i)\) into the computable integer labeling of each copy of \(E\) via distinct positive multiples of \(P\). The resulting c.e. set of tuples of affine rational coordinates has an existential polynomial definition over \(\mathbb Q\) by the cited result and DPRM. Explicitly, encode each rational coordinate by integer numerator and nonzero denominator, apply DPRM to the enumeration of the integer code tuples, use the existential integer definition on the codes, and impose the clearing-denominator equations. The finite auxiliary variables form the affine witness scheme used above.

Adjoin to \(W\) the disjoint union of the schemes for the three alternatives \(s^2=13,17,221\), each times the entire product of the chosen affine elliptic charts. This is still an affine witness scheme, which can be embedded with all projection coordinates as part of its affine tuple. It supplies no rational witness. At odd primes away from \(13,17\), the unit squareclasses imply one of the three numbers is a square. The number \(17\) is a square at \(13\) and at \(2\), the number \(13\) is a square at \(17\), and all three numbers are positive. This supplies an affine witness for every marked tuple over every completion.

Use the fixed projective construction and fixed smooth envelope for this one predicate. The same map \(\mathbb P^1\) verifies every positive tuple over its field of realization. Rational algebraic maps in a fixed projective embedding and rational parameters specifying the marked vertices can be enumerated and tested by polynomial identities, so the global incidence predicate is c.e. The bounded-degree witnesses already give the full c.e. universality. The proof is written.
