# Recovering and orienting a high-rank pencil

**Theorem.** Let \(K=\mathbb F_{3^n}\), \(n\ge3\), and let \(0\ne B\subset K\) be any base-field linear subspace with \(\dim_k B\le n-2\). Consider the evaluation tensor of the pencil
\[
 (a,t)\in K\oplus B \ \longmapsto\ [x\mapsto ax+t x^3]\in\operatorname{Hom}_k(K,K).
\]
There is a deterministic polynomial-time algorithm from arbitrary raw bases to compute the full determinant profile against every target if the source belongs to this family. No ordinary TI oracle, known field basis or supplied map of labels is required. The algorithm recognizes the family. Linearized polynomials of this kind belong to the classical rank-metric framework. [Gabidulin](https://www.mathnet.ru/php/archive.phtml?jrnid=ppi&option_lang=eng&paperid=967&wshow=paper)

Every nonzero slice has kernel dimension at most one, since a nonzero polynomial of degree at most three has at most three roots. Contracting either other mode at a nonzero vector gives rank \(n\) because all field multiplications occur. In particular a fixed rank bound cannot yield a spanning rank locus as \(n\) grows. An ordered endomorphism must act by the same field scalar on both vertices by commuting with every multiplication, including identity. Commuting with any nonzero \(t x^3\) makes that scalar ternary. The left and right idealizers of the entire slice space can also be scalar. For \(B=k\), an idealizer element is \(a x+t x^3\) since the pencil contains identity. Composing with \(x^3\) rules out \(t\ne0\) by independence of \(x,x^3,x^9\) on \(K\). Preserving the coefficient line of \(x^3\) now requires \(a\in k\) on either side.

## Extract the old field from a different evaluation

Write \(U,X,Y\) for the label, input and output of the original tensor. Compute the space of all linear \(w:Y^*\to U\) satisfying
\[
 z(M(w(y))x)=y(M(w(z))x)\qquad\text{for every }y,z\in Y^*,\ x\in X.
\]
The sum of their images in \(U\) is intrinsic and computable by elimination. In model coordinates identify \(K^*\) with \(K\) by the field trace. Write \(w(y)=(a(y),t(y))\), with \(t(y)\in B\). Nondegeneracy of the trace pairing and the adjoint of \(x\mapsto x^3\) yield
\[
 z^3 a(y)^3+z t(y)=y^3 a(z)^3+y t(z).
\]
Indeed before cubing, the second summand on each side is the inverse Frobenius applied to \(z t(y)\) or \(y t(z)\).

The vectors \(v(z)=(z^3,z)\) span \(K^2\) over \(K\). For \(q(y)=(a(y)^3,t(y))\) the identity above is \(v(z)^\mathsf{T}q(y)=v(y)^\mathsf{T}q(z)\). Choose two \(z\)'s giving a basis. The two equations express \(q(y)=C v(y)\) with one \(K\)-matrix \(C\), and the identity on a spanning set makes \(C\) symmetric. Its second component has the form \(t(y)=b y^3+c y\). A nonzero such map has rank at least \(n-1\), whereas its image lies in \(B\). Therefore \(b=c=0\) and symmetry gives \(a(y)^3=p y^3\). Conversely all \(w(y)=(s y,0)\) are solutions. Thus the sum of their images is **exactly** \(D=K\oplus0\). The evaluation recovers a proper subspace even though it fails the isomorphism test of the first theorem.

## Recognition from raw coordinates

Require the slice map to be injective, both vertices to have dimension \(n\), and the extracted \(D\) to have dimension \(n\). Pick any basis slice \(M(d_0)\) in \(D\); on the family every nonzero one is invertible. Test this, and identify the output with the input by that slice. Verify that \(M(d_0)^{-1}M(D)\) is a degree-\(n\) field of matrices. Test closure and commutativity by linear algebra and use finite algebra algorithms to test the field condition. In a common model \(K\) for this field choose any nonzero input vector as a basis of the one-dimensional \(K\)-module. Use \(M(d_0)\) to give the output the corresponding frame. Now \(D\) consists exactly of multiplications. Express every slice in linearized coordinates \(\sum_{e=0}^{n-1} a_e x^{3^e}\) by a linear solve. These form all endomorphisms since uniqueness follows from the polynomial root bound. Check that the only possibly nonzero coefficients are \(e=0,1\), with full zeroth slot and a nonzero first-slot space \(B\) of dimension at most \(n-2\). Because the zeroth slot is already present independently, these checks reconstruct the model exactly. Changing the common field frame preserves the Frobenius exponent. Retain all changes of label and vertex bases.

For clarity, comparing the two computed fields deterministically over the fixed prime field requires no discrete logarithms or enumeration of \(K\). In the source field choose an element generating it: for each prime power \(p^v\) exactly dividing \(n\), pick by linear algebra an element of the degree-\(p^v\) subfield outside its degree-\(p^{v-1}\) subfield, each computed by Frobenius kernels. Their sum generates, since the Frobenius power \(n/p\) moves its \(p\)-term only. Compute the minimal polynomial by linear dependence of powers. It splits with distinct roots in the target field. Select a root by repeatedly splitting factors using gcds with \(\operatorname{Tr}(\beta Z)-c\), \(c\in k\), for a basis of target coefficients \(\beta\); use repeated cubing modulo the polynomial to compute the trace polynomials. Nondegeneracy of trace separates every pair of distinct roots. That root specifies the field isomorphism. Field testing and multiplication tables can also use standard finite-algebra algorithms. [Friedl and Rónyai](https://www.cs.uoregon.edu/Reports/TR-1985-003.pdf)

## All transporters and their signs

Suppose the independently recovered spaces are \(B_A,B_B\) in common field frames. A transporter preserves \(D\), so its matrix maps normalize the multiplication field in corresponding coordinates. In fact \(h\,m_x\,g^{-1}\) is a multiplication for every \(x\). Put \(x=1\) to conclude \(hg^{-1}\) is a multiplication by a unit. Thus \(g\) induces a field automorphism on multiplications and is \(a F^i\) with \(F(x)=x^3\) (evaluate on \(1\)); \(h=b F^i\) shares its exponent. Conversely, the action of these maps on the two label coefficients is
\[
 (v,t)\longmapsto\big((b/a)v^{3^i},(b/a^3)t^{3^i}\big).
\]
For \(i=0,\ldots,n-1\), put \(H_i=\{\lambda\in K:\lambda F^i B_A\subset B_B\}\), found by linear equations. Reject unequal coefficient-space dimensions. Skip zero \(H_i\); every nonzero \(\lambda_0\) in it then gives equality. Set \(a=1,\ b=\lambda_0\). This supplies an actual transporter; take its three determinants **in the original input bases** to get the pair offset for this case.

The nonzero admissible \(\lambda=b/a^3\) are exactly \(\lambda_0 E^\times\), where \(E=\{z:zB_B\subset B_B\}\). Compute \(E\) by linear equations. It is a field because it is a unital finite subalgebra of \(K\); a nonzero element acts bijectively on \(B_B\). Let \(j=[K:E]\) and \(m=\dim_E B_B\). Relative to the representative one may choose \(a\in K^\times\) arbitrarily and \(z\in E^\times\), setting \(b=\lambda_0 z a^3\). The changes on the two target label blocks are multiplication by \(z a^2\) and \(z\). On the vertices the changes are multiplication by \(a\) and \(z a^3\). Multiplication on a vector space over a finite extension has base determinant equal to the field norm raised to its dimension over that extension. It follows that the full set of sign corrections is generated by
\[
 (+1,-1,-1),\qquad \big((-1)^{j+m},+1,(-1)^j\big).
\]
Both are attained because the two finite-field norms onto \(k^\times\) are surjective and the choices are independent. Multiply each representative triple by these corrections and take the union over the at most \(n\) exponents. This is the exact profile, including the possibility that it is empty. All operations have polynomial cost in the dense input length.

For even \(n\ge4\) and \(B=k\), the self profile has \(\det g=\det h\). Indeed \(F^i\) preserves \(k\), take every \(\lambda_0=1\), and \(j=n,\ m=1\). Reflecting exactly one matrix vertex reverses that equation's pair offset and gives an ordinary-yes, signed-no target. This example has growing dimensions, scalar ordered endomorphisms, scalar left and right idealizers and no bounded-rank nonzero slices. The theorem handles all permitted coefficient subspaces, not just this example.
