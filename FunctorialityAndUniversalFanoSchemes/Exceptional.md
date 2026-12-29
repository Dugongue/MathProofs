# Exponentially many exceptional parameters at one conductor

Let $U=\mathbb G_m$ over $\mathbb F_2$, $K=\mathbb F_2(t)$ and $\ell\ne2$. Work over $\overline{\mathbb Q}_\ell$ with geometric Frobenius. A half Tate twist below is a constant character taking geometric Frobenius of degree one to $2^{-1/2}$. This unit defines a continuous character of the procyclic constant quotient over a finite coefficient extension. All final adjoint blocks use integral twists.

**Theorem.** For every odd $D\ge15$ there are
$$
                             2^{2(D-7)}
$$
continuous $E_8$ parameters on $U$ with connected reductive Zariski closure and finite centralizer, distinguishable pairwise by adjoint Frobenius traces even after deleting any finite set of places. All come from the same eight projective rank-two systems. Their adjoint good Euler products are polynomials of the same degree
$$
                              A=224D-288.
$$
Their adjoint Artin exponents at $0,\infty$ are respectively $156$ and $248+A$. Even the two local inertia-invariant characteristic polynomials are fixed. The adjoint representations are cohomological summands of plane extension schemes on [one fixed smooth rational cubic](Geometry.md).

**Conditional automorphic consequence.** Assume the arithmetic assertion of [Liu, liuxiv:2612.0205v1, Theorem 40.3](https://jihaoliu.org/abs/2612.0205/). These give at least that many distinct cuspidal systems for split $E_8$ over $K$ with hyperspecial vectors at every place of $U$, and joint excursion eigenvectors with the indicated parameters. The conductor and omitted factors here are those of the **Galois adjoint systems**. We do not assume a comparison of ramified automorphic factors or a common principal level. Distinct systems of local Euler factors need not have distinct products as one-variable polynomials.

## 1. Eight independent rank-two systems

Start with the smooth proper elliptic family on $U$
$$
                      E_1\colon y^2+xy=x^3+t.
$$
Its discriminant is $t$ and $c_4=1$. At zero the nodal tangent cone is $y(y+x)$, giving split multiplicative reduction. For $V=R^1 f_*\overline{\mathbb Q}_\ell(1/2)$ the determinant is one, and at zero inertia gives a nontrivial tame unipotent by Tate uniformization.

We record the local calculations. Use the trace formula, Grothendieck–Ogg–Shafarevich formula and the upper break rules as in [Katz, Gauss sums, Kloosterman sums and monodromy groups](https://web.math.princeton.edu/~nmk/Katz-GKM.pdf#page=14). The affine part of the total space of $E_1$ is the affine plane minus $y^2+xy+x^3=0$. This removed curve has compact Euler characteristic zero. Away from the origin it is the affine line minus $0,1$ via $u=y/x$, $x=u^2+u$. The section at infinity adds $\chi_c(U)=0$. The total Euler characteristic is one. By smooth proper base change and the alternating sum in Leray, $\chi_c(U_{\bar k},V)=-1$. Thus $\operatorname{Swan}_\infty V=1$.

Inertia at infinity has no invariant line. Otherwise the two composition characters are reciprocal, and additivity and rank-one integrality give even Swan. In particular $V$ has a single break $1/2$. Geometric monodromy is $\mathrm{SL}_2$. Indeed the representation is irreducible, and the connected closure contains a nontrivial unipotent subgroup from zero. A proper connected subgroup of $\mathrm{SL}_2$ with that property is solvable and has a unique invariant line, necessarily preserved by the whole geometric group.

Also
$$
                   \operatorname{Swan}_\infty\operatorname{Sym}^2V=1.
                   \tag{1}
$$
For $Q=2^a$ and the absolute trace character $\psi$ on $\mathbb F_Q$, the unnormalized trace at $b\ne0$ is $-\mathrm{Kl}(b)$ with $\mathrm{Kl}(b)=\sum_{x\ne0}\psi(x+b/x)$. Divide by $x^2$ in the elliptic equation and use $\psi(z^2)=\psi(z)$ and Frobenius invariance of the sum to replace $\sqrt b$ by $b$. The point at $x=0$ and the point at infinity supply the two remaining terms. Additive orthogonality gives
$$
                  \sum_{b\ne0}\mathrm{Kl}(b)^2=Q(Q-1)-1.
$$
Indeed the sum over all $b$ retains exactly equal pairs of nonzero $x$, and at zero the square is one. Summing the normalized symmetric square traces $\mathrm{Kl}(b)^2/Q-1$ therefore gives $-1/Q$. Geometric monodromy gives vanishing of $H_c^0,H_c^2$ on this symmetric square. The traces of all powers on $H_c^1$ are $2^{-a}$, hence its reciprocal characteristic polynomial is $1-T/2$ by the trace identity and invertibility of Frobenius. The Euler characteristic formula proves (1).

The symmetric square has no wild-invariant line or vector at infinity. In the equivalent traceless endomorphism representation a fixed vector would yield a nonscalar operator commuting with wild inertia. Its finite image on $V$ is semisimple in characteristic zero. A scalar image would let the procyclic tame quotient act projectively with an invariant line. In the remaining reducible case there are two distinct wild character lines. Inertia permutes them through its tame quotient of pro-odd order, so fixes each. Both cases contradict inertia irreducibility. An irreducible wild action has scalar commutant.

For each odd $d>0$ pull back under $t\mapsto t^d$, writing $V_d$ for the result. Its breaks at infinity are $d/2$ and the Swan conductor of its symmetric square is $d$. The geometric closure stays $\mathrm{SL}_2$ by finite index. Any finite list of different odd $d$ has joint geometric closure the full product. In fact the Lie algebra of the identity component projects onto each $\mathfrak{sl}_2$. Its solvable radical has zero projection everywhere, hence is zero. Each projection comes from one simple summand, and if two projections used the same summand their joint image would normalize the graph of an isomorphism. The two projective systems would be conjugate, since automorphisms of $\mathrm{PGL}_2$ are inner and the graph is self-normalizing in the product of adjoint groups. Their adjoint Swan conductors differ. This proves the assertion.

## 2. The eight factors in the exceptional group

Index eight factors by $I=\mathbb F_2^3$. The commuting root homomorphisms from $\mathrm{SL}_2^8$ to $E_8$ give the adjoint decomposition
$$
 \mathfrak e_8 =
 \bigoplus_{i\in I}\operatorname{Sym}^2 V_i
       \ \oplus\
 \bigoplus_{P}\ \bigotimes_{i\in P}V_i ,
 \tag{2}
$$
where here $V_i$ denotes the natural module of factor $i$, and $P$ runs over the fourteen affine planes in $I$. For the code construction see [Codes, S-structures, and exceptional Lie algebras, Section 5](https://arxiv.org/pdf/1812.08439#page=10). In orthogonal coordinates $\alpha_i$ of norm squared two the roots are $\pm\alpha_i$ and the half-sums with arbitrary signs on each such plane. The latter give $14\cdot16$ roots, and the former plus the Cartan give the eight adjoint triples. There is no invariant vector, so this connected semisimple image has finite centralizer.

First choose any eight distinct odd exponents $d_i$ and use $V_{d_i}$ in (2). For each fixed eight-element set there are exactly $8!/1344=30$ different plane collections under relabeling. Indeed the permutations preserving affine planes are precisely affine transformations, since after fixing zero the fourth member of each plane through zero and two nonzero distinct points gives their sum. The adjoint traces are the polynomials
$$
                  \sum_i(x_i^2-1)+\sum_P\prod_{i\in P}x_i
$$
in the eight traces. These polynomials differ, and trace coordinates on the product of $\mathrm{SL}_2$ groups are independent. Density and Chebotarev distinguish the local systems of good traces.

The good Euler degree in this untwisted family is
$$
                  \sum_i d_i + 8\sum_P\max_{i\in P} d_i .
$$
In each fourfold tensor the largest break is unique, so the tensor has just that break, by restriction to the upper ramification groups above all smaller breaks. Every summand has no geometric invariants and is tame at zero. The trace formula and Euler characteristic thus identify the degree with the total Swan at infinity. In increasing order of the $d_i$, the first $j$ positions contain $0$ planes for $j<4$, either zero or one for $j=4$, and $1,3,7,14$ thereafter. For $j\ge5$ count the planes containing the complementary set and take their complementary planes. Thus there are exactly two degrees among the thirty systems, attained six and twenty-four times by symmetry of the four-subsets.

## 3. An exponential family with fixed breaks

Now fix $d_i=1,3,\ldots,15$ in some order and one plane collection. Choose an affine basis $B=\{0,e_1,e_2,e_3\}$ and enumerate it by $j=0,1,2,3$. At the corresponding four positions twist $V_{d_i}$ by the quadratic Artin–Schreier character of
$$
                      f_j=t^{D-2j}+h_j(t),
$$
where $h_j$ is any binary sum of positive odd powers below $D-6$. Leave the other four factors unchanged. These are still determinant-one systems and have unchanged projectivizations. Their joint geometric closure stays the full product since the common kernel of the signs has finite index. All data are defined over a finite coefficient extension.

Each plane meets $B$. Its sign is the character of the sum of the $f_j$ on that intersection, with highest degree $m_P=\max_{j\in P\cap B}(D-2j)$. An odd pole of order $m$ gives break $m$. Indeed for $s=1/t$ the Artin–Schreier root has valuation $-m$ upstairs in the totally ramified quadratic extension and $s^{(m+1)/2}$ times the root is a uniformizer. The involution moves it by an element of valuation $m+1$. Here $m_P\ge9>15/2$. The twisted fourfold therefore has pure break $m_P$, Swan $16m_P$ and no wild invariants. Symmetric squares are unchanged. Restricting the nonconstant affine linear bit functions to the affine basis gives every four-bit string except the two constant ones. Thus the four possible leading degrees occur $7,4,2,1$ times, in order. The total Swan at infinity is
$$
         64+16(14D-22)=224D-288.
$$
As before this is the degree of the good Euler polynomial. The absence of inertia invariants gives the stated Artin exponent at infinity.

At zero all sign twists split. The tame generator acts through a diagonal one-parameter unipotent after independent nonzero changes of scale. On the two-dimensional normalized factors geometric Frobenius acts with eigenvalues $2^{-1/2}$ on the invariant line and $2^{1/2}$ on the quotient, by split multiplicative reduction. Choose Frobenius eigenbases and rescale to identify the unipotents. Each adjoint triple contributes one invariant, and a fourfold contributes six by the diagonal decomposition $\operatorname{Sym}^4\oplus3\operatorname{Sym}^2\oplus2\mathbf1$. This gives $92$ invariants, exponent $248-92=156$, and local polynomial
$$
              (1-T)^{28}(1-T/2)^{50}(1-T/4)^{14}.
$$

There are $(D-7)/2$ free bits at each of the four positions. Different choices have different sign tuples, since a nonzero difference has a pole of odd order and cannot be $z^2+z$. The plane signs recover the four signs, since the indicated bit strings include every unit vector. Where two plane sign tuples differ, restrict to a coset of the common kernel of all sign characters on which they differ. The untwisted geometric images on that coset are Zariski dense in the full product by finite index, so the two signed trace polynomials differ there. Chebotarev proves the claimed distinction away from every finite set.

## 4. Agreement at small places

Let $B_R$ count the closed points of $U$ of degree at most $R$. Requiring each of the four varying characters to have the same values at all these Frobenius elements leaves a family of size at least
$$
                    2^{\,2(D-7)-4B_R}.
$$
Indeed each prescribed trace of the lower part is one linear equation over $\mathbb F_2$, and one may take all those traces zero. The full dual-group classes then agree at these places. Since $B_R\le\sum_{a\le R}2^a/a=O(2^R/R)$, taking $R=\lfloor\log_2 D+\log_2\log_2 D\rfloor-c$ for a sufficiently large fixed $c$ still leaves exponentially many systems with the same conductor. This gives a lower bound on the cutoff for determination by initial good places in this family.

## 5. Incidence and realization

The twists are realized by
$$
               y^2+xy=x^3+f_j(t)x^2+t^{d_i},
$$
using $y\mapsto y+zx$ with $z^2+z=f_j$. The descent involution is elliptic negation. Use $f=0$ at the remaining positions. In the product of two copies of each of these eight curves with $\mathbb P^1$, the adjoint system is a summand of $H^4(2)$. For fourfold terms project to degree one on the first copy at each position in the plane and degree zero elsewhere. For each symmetric square use degree one on both copies at that position and degree two on the projective line. The negative swap projector $(1-\mathrm{swap})/2$ gives the symmetric square because degree-one classes acquire the cohomological interchange sign. Use the complementary degree-zero projectors on unused factors. The marked origins give the usual degree-one projectors by subtracting the two point projectors from the diagonal. [The fixed host construction](Geometry.md) applies to this product. For the family of Section 3 one can make the paths closed embeddings of $\mathbb P^1$ of the same cycle class for a fixed $D$. Include a projective parameter factor for $t$ and four for the independent signs, and use the projective closures of the indicated families by homogenizing the coefficient maps, or by taking their schematic closures over the product. Over $U$ the families are exactly the displayed ones. The graphs of $t\mapsto(f_0,\ldots,f_3)$ have multidegrees $(1,D,D-2,D-4,D-6)$, hence identical Chow classes in this product of projective lines. Take this fixed projective input as one more component in the disjoint union of the host construction.

Unconditionally each of the eight triples and fourteen fourfolds is geometrically irreducible with finite determinant by product monodromy. Thus [Laurent Lafforgue's theorem](https://doi.org/10.1007/s002220100174) gives cuspidal $\mathrm{GL}_3$ and $\mathrm{GL}_{16}$ realizations of the pieces. For the exceptional conclusion one needs the stated additional realization theorem for $E_8$ in characteristic two. Its finite-centralizer and reductive-closure hypotheses hold by (2) and product density. A transfer claim merely prescribing spherical parameters would not by itself imply this cuspidal excursion conclusion.
