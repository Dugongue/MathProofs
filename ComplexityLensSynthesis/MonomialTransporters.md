# Exact ordinary and oriented tensor transporters of monomial cube-zero algebras

Let \(k=\mathbb F_q\), let \(V=k^e\) have the ordered basis \(x_1,\ldots,x_e\), and let \(R\subseteq\operatorname{Sym}^2 V\) be spanned by a subset of the quadratic monomials. Put
\[
 A_R=k[x_1,\ldots,x_e]/(R, (x_1,\ldots,x_e)^3),\qquad
 s=\dim J_R^2,\qquad N=1+e+s.
\]
Here \(J_R\) is the maximal ideal. Use the basis \(1,x_1,\ldots,x_e\) followed by the lexicographically ordered retained quadratic monomials. A retained \(x_ix_j\) is an edge for \(i\ne j\), and a retained \(x_i^2\) marks vertex \(i\). Write \(P_R\) for the automorphism group of this marked graph. The input includes the marked graph, or equivalently the coordinate monomial presentation.

For every \(i\) let
\[
 a_i=1+\#\{j\ne i:x_ix_j\notin R\}+2[x_i^2\notin R].
\]
For a marked graph permutation \(\sigma\), let \(\varepsilon(\sigma)\) be the product of its signs on the variables and the retained quadratic monomials. Between different marked graphs the signs use the two displayed orders. For automorphisms define
\[
 D_R=\big\langle (k^\times)^{a_i}\ (1\le i\le e),\
           \varepsilon(\sigma)\ (\sigma\in P_R)\big\rangle
        \ \le k^\times .
\]

**Theorem.** Write \(\mathcal T_{\rm GL}\) and \(\mathcal T_{\rm SL}\) for the ordinary and three-mode special-linear transporter sets between the multiplication tensors of \(A_R,A_S\) in their displayed bases. If the two marked graphs are inequivalent, both sets are empty. Otherwise fix any marked graph isomorphism \(\pi:R\longrightarrow S\). The special-linear set is nonempty exactly when \(\varepsilon(\pi)\in D_R\).

To give the exact counts, define \(E_R\) to consist of matrices \(X:V\to V\) whose derived action \(dX(xy)=(Xx)y+x(Xy)\) preserves \(R\). In characteristic two also require \(X\) to preserve the span of the variables whose squares vanish. Allowed matrix units in \(E_R\) determine a preorder, with equivalence classes of sizes \(m_1,\ldots,m_b\) from mutual allowance. Let \(j\) count the allowed entries between distinct classes and put
\[
 C_R= q^{es+j}\prod_{\ell=1}^{b}|\operatorname{GL}_{m_\ell}(k)|
                  \frac{|P_R|}{\prod_{\ell=1}^{b}m_\ell!}.
\]
On the ordinary yes instances the count is
\[
 |\mathcal T_{\rm GL}|=q^{2(N-1)}(q-1)^2 C_R.
\]
When \(\varepsilon(\pi)\in D_R\), the special-linear count is
\[
 |\mathcal T_{\rm SL}|=q^{2(N-1)}\gcd(N,q-1)^2 C_R/|D_R|.
\]
In the other orientation the special-linear count is zero. The formulas apply in characteristic two and include an empty variable set. Both decision problems and both exact counting problems are polynomial-time Turing equivalent to graph isomorphism on their displayed input families.

## Factorizing the graded transporters over the actual field

A graded transporter \(P\) between \(R\) and \(S\) conjugates \(E_R\) onto \(E_S\) by naturality of \(d\). In characteristic two, the auxiliary span is exactly \(\{v:v^2\in R\}\), so it is also transported. Over an algebraic closure the diagonal torus normalizes \(E_R\), whose off-diagonal weight spaces are distinct one-dimensional matrix-unit lines. The equations for \(E_R\) base-change, including those for the auxiliary coordinate span. Hence \(E_R\) is spanned by all diagonal and a subset of off-diagonal matrix units over \(k\), even for \(q=2\).

The defining conditions are closed under commutators. For distinct \(i,j,\ell\), the product of allowed \(E_{ij},E_{j\ell}\) is therefore the allowed \(E_{i\ell}\). Returning to the initial index yields a diagonal entry, which is always allowed. This proves closure under products. Sorting the mutual-allowance classes by a linear extension, the between-class blocks form a nilpotent ideal \(I\) and \(E_R/I\) is the product of its diagonal matrix blocks.

Every unit of \(E_R\) preserves \(R\) under its symmetric-square action. It suffices to check diagonal units and \(1+tE_{ij}\) for allowed off-diagonal matrix units. They generate the units of each full diagonal block by elimination. They also generate \(1+I\). To see this, remove entries in increasing distance from the diagonal in a block-triangular ordering of individual coordinates. Multiplying by an elementary matrix to cancel one entry can affect only greater distances, all within the allowed pattern. On a mixed monomial a transvection gives just the original term and its derived term. On \(x_j^2\in R\) the only extra test is whether \(x_i^2\in R\). For odd characteristic this follows by applying \(dE_{ij}\) first to \(x_j^2\), then to \(x_ix_j\). In characteristic two it follows from the auxiliary span. The tests hold with a formal indeterminate \(t\) as well.

Let \(P\) transport \(R\) to \(S\), and consider \(P E_{ii}P^{-1}\) in \(E_S\). These form a complete orthogonal system of rank-one idempotents. Each has rank one in exactly one diagonal block of \(E_S/I\). Indeed the characteristic polynomial factors over the block filtration, and each diagonal block of an idempotent has only \(0,1\) eigenvalues with total multiplicity of \(1\) equal to one. In each diagonal block a choice of basis simultaneously makes the residue system the coordinate projectors. After this block-diagonal conjugation, write the resulting system as \(f_i\), and write \(d_i\) for the corresponding coordinate projectors. Then \(u=\sum_i f_i d_i\) is \(1\bmod I\), is a unit, and satisfies \(f_i u=u d_i\). Thus a unit of \(E_S\) carries the transported projectors to coordinate projectors. The resulting change of variables is monomial, and its diagonal factor can be absorbed into \(E_S^\times\). In particular the graded automorphism group consists of products of \(E_R^\times\) and \(P_R\).

The mutual-allowance classes contribute an intersection \(E_R^\times\cap P_R\) of order \(\prod_\ell m_\ell!\). An allowed permutation matrix must permute each class internally. For example, a permutation cycle of allowed units uses transitivity around the cycle to put all its vertices in one class. Conversely every within-class permutation is a unit of \(E_R\) and hence preserves \(R\). The size of \(E_R^\times\) is \(q^j\prod_\ell|\operatorname{GL}_{m_\ell}(k)|\), since its map onto the diagonal-block unit group has kernel \(1+I\).

## Lifting to algebras and imposing the three volume constraints

Every algebra isomorphism induces a graded isomorphism. Conversely a graded one extends to the algebra, and the other extensions independently add any linear map \(J_R/J_R^2\to J_S^2\) to the images of variables. All such shears have determinant one. Thus \(C_R\) counts the algebra automorphisms, or the isomorphisms to any isomorphic displayed target.

On the full algebra, scaling \(x_i\) by \(t\) has determinant \(t^{a_i}\). Every allowed elementary transvection has determinant one on the algebra. Its determinant and the determinant of its inverse with parameter \(-t\) are polynomials whose product is 1 in \(k[t]\), and each evaluates to 1 at \(t=0\). Permutations give precisely \(\varepsilon\). The determinant image of the automorphism group is therefore \(D_R\), and the determinant image of the isomorphisms is \(\varepsilon(\pi) D_R\). Each attained value has \(C_R/|D_R|\) witnesses.

Use the equivalent isotopy convention \(F(x)G(y)=H(xy)\). If one instead uses the usual tensor action on the two dual input factors, the changes on those factors are inverse transposes. This preserves the count and the determinant-one condition. Put \(u=F(1)\), \(v=G(1)\). Multiplication by either is bijective by the equations with one input \(1\), so both are units. Unique correction yields an algebra isomorphism \(\phi\) and
\[
 F=L_u\phi,\qquad G=L_v\phi,\qquad H=L_{uv}\phi.
\]
Conversely these formulas produce all isotopies. There are \((q-1)q^{N-1}\) units. Multiplication by a unit of residue \(r\) has determinant \(r^N\) by the radical filtration. If \(a\) and \(b\) are the \(N\)-th powers of the two unit residues and \(d=\det\phi\), the three equations are \(ad=bd=abd=1\). They force and are forced by \(a=b=d=1\). This last identity has a standalone Lean check. There are \(q^{N-1}\gcd(N,q-1)\) units with residue an \(N\)-th root of unity, giving the formulas. [Determinant identity](DeterminantIdentity.lean)

## Complexity and an orientation that changes with the field

The pattern can be read by testing each matrix unit on the monomial basis. A variable permutation with prescribed images can be found using polynomially many graph-isomorphism queries with vertex colors. The same queries find the stabilizer-chain orbits and orbit representatives for \(P_R\). These return its order and generators. In a cyclic group of order \(q-1\), the order of \(D_R\) is computed using the gcd of \(q-1\) and the \(a_i\), with the additional exponent \((q-1)/2\) if \(q\) is odd and a generator has negative sign. Membership for the candidate sign uses these same integers. None of the formulas requires integer factorization or a discrete logarithm. The rational factor involving the factorials is an exact integer by the group calculation.

For hardness, encode the edges of a simple graph as the retained products, omit all squares, and append one isolated unmarked vertex. The new vertex has \(a_i=1\), so \(D_R=k^\times\), and adjoining one isolate preserves and reflects graph isomorphism. The construction gives a many-one lower bound for both decisions. Either exact count decides the corresponding question by checking whether it is zero. The ordinary GI reduction already works without the isolate. The displayed presentation assumption is used for the upper bounds. [Mathon on graph-isomorphism counting](https://doi.org/10.1016/0020-0190(79)90004-8)

For an explicit orientation example, use the asymmetric 12-vertex cubic Frucht graph, with no squares or isolates. Choose two vertices at distance at least 3, which exist since a radius-two ball contains at most 10 vertices. Label them 11 and 12. Compare the resulting presentation with the one obtained by swapping those labels. The unique graph isomorphism has vertex sign \(-1\), and the edge sign is \(+1\). In lexicographic order only the two edges within a given earlier vertex's list could reverse, which would require a common neighbor. The relabeling therefore has \(\varepsilon=-1\). Every \(a_i=4\), so the only possible correction is by a fourth power. Over every odd \(k\), the pair is ordinarily isomorphic, and it is special-linearly isomorphic exactly when \(q\equiv1\pmod 8\). If \(q\not\equiv1\pmod 8\), its special-linear extension-degree spectrum consists exactly of the even positive degrees because every odd residue modulo 8 squares to 1. Here \(N=31\), and both tensors have geometric border rank \(31\) by the staircase smoothability construction and the unit flattening lower bound in the earlier work. [Frucht](https://doi.org/10.4153/CJM-1949-033-6) · [Earlier project proof](https://github.com/Dugongue/MathProofs/blob/main/LensNextFour/BorderRank.md)

The prior cube-zero result established geometric permutation recovery and Polynomial Calculus bounds. The new conclusions here are the rational transporter factorization used for exact counting, the determinant character and volume constraints, and the resulting field-sensitive example. Structure results for automorphisms of finite monomial algebras in characteristic zero supply relevant context. The written theorem uses an elementary finite-field argument, including characteristic two. Only the supporting determinant identity is formalized here. Publication priority for the complete formulas has not been established. [Bruns–Gubeladze](https://doi.org/10.1007/b105283) · [Zero-dimensional monomial automorphism groups](https://arxiv.org/abs/2609.13741)
