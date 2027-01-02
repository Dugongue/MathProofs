# One ordinary certificate for all determinant prescriptions

Let $X,Y$ be dense three-tensors over $k=\mathbf F_q$, with matching ordered positive dimensions $n_1,n_2,n_3$. Use $Y(g_1x,g_2y,g_3z)=X(x,y,z)$. The field is explicit with binary characteristic and a dense defining polynomial. Write $C=k^\times$, $N=q-1$. The determinant profile is
$$
 \mathcal P(X,Y)=\{(\det g_1,\det g_2,\det g_3):g\text{ is an ordinary comparison}\}.
$$

**Theorem.** On each of the following **ordinary** paired domains, a unique polynomial-time verifiable transcript gives the total ordinary count and an explicit polynomial list of monomial equations over $C$ defining the entire determinant profile, or the empty answer.

* The tagged line test of [Isolation](Isolation.md) and the earlier [paired all-mode test](../NegativeIsomorphismCertificates/Ratios.md).
* The one-mode paired projective test of [Orders](Orders.md) or [Lines](../NegativeIsomorphismCertificates/Lines.md).
* The paired adjoint test of [Tensors](Tensors.md), or [Orders](Orders.md) with that representation, with the same earlier algebraic inputs.

In particular **no separate special-linear orbit or exclusion test is required**. At the same pins the special-linear orbits are automatically contained in the ordinary ones, but a proof covering an ordinary list need not exclude omissions from a smaller special-linear list. On the ordinary domain both special-linear answers have unique certificates. The same holds for arbitrary prescribed determinant triples. Moreover, take polynomially many such pairs over the same field with independent comparison maps. One may impose a polynomial system of products of signed binary powers of their determinants, mixing different pairs in the equations. The exact number of simultaneous solutions, including zero, has a unique transcript on the intersection of the ordinary domains.

What matters about an ordinary certificate is that it describes enough families of maps to generate all comparisons. An ordinary yes bit or the total count alone is not the input to the proof.

## 1. What information to take from a table

Make a directed graph with objects $X,Y$ as vertices. An edge from one object to another represents a nonempty family of actual ordinary maps with those endpoints. Add formal inverse edges. A path allows a fresh independent choice on each occurrence of a family. All paths yield valid maps by composition.

Use the two-sided ordinary symmetry group on the tagged objects, allowing either orientation. Take the families realizing the table representatives and the terminal stabilizer, separating the two orientations if necessary. For a projected group take the full inverse images of the generators and the kernel. Use each side of each family as an edge with the other side forgotten. The two choices are independent for fixed orientation and prescribed images in these constructions.

All ordinary comparisons are obtained along paths. Indeed the representative families and terminal subgroup generate the full group by successive removal of the current base image. For a projected action the generators lift modulo the kernel, which is included. Every ordinary comparison is one side of an exchange by adjoining its inverse. Follow the initial side through a product expressing that group element. Conversely no path can create an invalid comparison. If no exchange exists return the empty answer.

We need the following operations on an edge. For one or two independent members of that family, count them subject to additional monomial equations in their determinants, with a unique verification of the count. We spell out why the operations are available.

* For all-mode lines, each matrix is a known matrix of normalized column lines times a diagonal matrix. The support test gives monomial equations and the determinant is a constant times the product of the diagonal entries. Apply [the scalar calculation](Isolation.md) with the extra rows, duplicating variables for two members.
* For a specified first projective map, the first matrix is $aF$ for a known $F$. The two other matrices have the module description in [Lines, §4](../NegativeIsomorphismCertificates/Lines.md). Their determinants, in the notation there, are $\det g_0\prod_r z_r^{m_{2r}}$ and $(a^{n_3}\det h_0\prod_r z_r^{m_{3r}})^{-1}$. The first determinant is $a^{n_1}\det F$. All $z_r$ range independently over $C$ with constant joint lift count. Extra equations are again monomial.
* For the adjoint action use [Dimension, §§2, 3 and 5](../TensorAmbiguityAndWidths/Dimension.md). In its fixed-record calculation the graded scalar variables and the determinant variables of the residue units are retained before counting. Determinants are constants times monomials in field norms of these variables. The strict triangular factors have determinant one. Thus impose the extra rows on the retained variables, using separate copies for the two members and norms to $k$ in mixed rows. The monomial counting theorem there applies to this enlarged system. The uniform lift factors and the normalization multiplicity are unchanged per copy, since the equations refer to the determinants of the **actual** maps after undoing the normalization. Any repeated parametrization of a map counts every representative of that map together or none of them.

For a nonconcise comparison treated on the concise quotient, include one free determinant per nonzero radical. The lift factor is the order of the special linear group of the radical times the number of shears, independently of the chosen determinant. Include the fixed basis-change determinants when passing back to the input coordinates. Alternatively correct the determinant of a chosen basis by rescaling a radical vector. For the direct zero and one-dimensional quotient cases the same data follow from free general linear maps or a scalar product equation. A mismatching radical dimension makes comparison impossible.

## 2. Two small coordinates and one cyclic coordinate

Scalar automorphisms of every object include
$$
           (\alpha I,\beta I,(\alpha\beta)^{-1}I).
$$
Their determinant vectors form a subgroup $D_0$ of $C^3$. Its integer matrix of exponents has columns
$$
                (n_1,0,-n_3)^t,\qquad(0,n_2,-n_3)^t .
$$
Use [integer Smith operations](https://doi.org/10.1137/0208040). The unimodular row change is an invertible monomial change of the three determinant coordinates, denoted now by $(a,b,z)$. The column change reparametrizes the two scalar variables bijectively. With positive Smith entries $s_1,s_2$, the scalar image is $C^{s_1}\times C^{s_2}\times\{1\}$, where $C^s$ means the image of powering. Put $e_i=\gcd(s_i,N)$ and $\mu_e=\{u\in C:u^e=1\}$. The quotient map is
$$
  (a,b,z)\longmapsto (a^{N/e_1},b^{N/e_2},z)
          \quad\text{into } B\times C,\qquad B=\mu_{e_1}\times\mu_{e_2}.
$$
Its kernel is exactly $D_0$. Crucially
$$
 |B|=e_1e_2\le s_1s_2=\gcd(n_1n_2,n_1n_3,n_2n_3).
$$
Hence the first two coordinates are enumerable even at arbitrary binary characteristic. Certify each sorted list of roots by its known size and substitution. Since precomposing with scalar automorphisms fills each fiber, the quotient profile determines the original profile.

## 3. Computing the cyclic part by testing closed paths

Replace each object $V$ by states $(V,b)$ for $b\in B$. For each edge family determine which small labels $a\in B$ occur by the counts in §1. For each nonempty part put an edge $(V,b)\to(W,ba)$ with that part as family, for every $b$. The large label on such an edge is its $z$ coordinate, which need not be unique. Include the reverse families. Work in the component of $(X,1)$. If no state over $Y$ is reached, the profile is empty.

The products of large labels around closed walks at $(X,1)$ form a subgroup of $C$, say $\mu_d$ with $d\mid N$. For any state $v$, all large products reaching it form one coset of $\mu_d$ by reversing and concatenating walks. To find $d$, test whether $d\mid h$ for a given divisor $h$ of $N$ as follows.

1. On every reachable edge part require that the $h$th power of the large label be constant. This is an exact two-member count test. If the part has size $m$, impose $(z/z')^h=1$ on two copies and require count $m^2$. On success the common power is the unique field element $c$ giving positive count under $z^h=c$.
2. Propagate a potential with initial value one, multiplying by the edge constants along a fixed spanning tree. Require agreement along **all** edges.

If every closed product has trivial $h$th power, going out along an edge and back by another member of the same family, with paths to and from its tail, proves the first condition. Comparing paths to the same state proves the second. Conversely the potentials telescope. Thus the procedure is exact. When testing a false divisor the failed condition is determined by unique counts or an explicit disagreement. No choice of a counterexample is needed.

Factor $N$ by a uniquely checked sorted factorization. Start at $h=N$ and remove prime factors in fixed order as long as the test passes. This gives $d$, since the test is exactly divisibility by $d$. Recompute the potentials for $d$. For every reachable $(Y,b)$ we have the complete fiber description
$$
                   z^d=c_b .
$$
Indeed the equation contains one attainable value and its kernel is precisely the closed-walk subgroup. This step uses no choice of a generator of $C$ and no enumeration of the possibly very large fibers.

## 4. Eliminating the list before coupling many comparisons

Let $B'$ be the list of reachable small labels over $Y$, and let $b_0$ be its first member. The profile of ordinary comparisons is a coset of the image of the source automorphism group. This follows by composing any fixed comparison with all source automorphisms. Consequently $B'=b_0 L$ for a subgroup $L\le B$, and
$$
         u\longmapsto c_{b_0u}/c_{b_0}
$$
is a homomorphism from $L$ to $C$. Indeed the translated quotient profile is a subgroup with kernel $\mu_d$ over the small coordinates, and raising the large coordinate to $d$ removes exactly that kernel.

All characters $B\to C$ have the form $(x_1,x_2)\mapsto x_1^i x_2^j$ with $0\le i<e_1$, $0\le j<e_2$. Every character of $L$ extends to $B$. To see this, adjoin one element $w$ at a time, of order $m$, whose image modulo the current subgroup has order $r$. The assigned value at $w^r$ has order dividing $m/r$. Since $m\mid N$, powering by $r$ maps $\mu_m$ onto $\mu_{m/r}$. Any preimage defines a consistent extension, as the intersection with $\langle w\rangle$ is generated by $w^r$. The same argument applied in $B/L$ shows that characters trivial on $L$ detect membership in $L$, by starting with a nontrivial character on the cyclic group generated by a nonidentity coset.

Enumerate the polynomial list of characters of $B$. Use every character trivial on $L$ to impose its value one on $b/b_0$. Find the first character $\lambda$ agreeing with the displayed homomorphism on $L$ and impose
$$
                  z^d=c_{b_0}\lambda(b/b_0).
$$
These are ordinary monomial equations after substituting the quotient map of §2. The complete profile has size
$$
               |\mathcal P(X,Y)|=\frac{N^2}{|B|}\, |B'|\,d .
$$
This includes $q=2$, where all groups of scalars are trivial. Nothing requires a common small bound on the orders of the last coordinates.

Finally if the ordinary count is $h>0$, every realized determinant triple occurs exactly $h/|\mathcal P(X,Y)|$ times, by the kernel of the determinant homomorphism on the self-group. For multiple independent pairs, concatenate their monomial systems and the requested equations and count the solutions by Smith reduction over $C$, as in [Lines, §3](../NegativeIsomorphismCertificates/Lines.md). Multiply by the product of the constant fiber sizes. If any ordinary comparison is impossible the simultaneous count is zero. The calculation never branches over a Cartesian product of lists $B'$. The jointly verified data are unique, with fixed encodings, sorted factors and deterministic traversal. Require a domain certificate for **every** pair even when the final answer is already known to be zero.

**Example.** Over $\mathbf F_4$ the [weighted matrix multiplication family](Tensors.md) has a positive ordinary comparison for any two weight lists of the same format. For even matrix size $d_0$ prime to three its attainable determinant triples all have product $(\prod\alpha_i/\prod\beta_i)^{d_0^2}$. In fact every triple with that product occurs. Left and inverse right changes on two adjacent slots can multiply their determinants by $t^{d_0}$ and $t^{-d_0}$ for arbitrary $t\in\mathbf F_4^\times$, leaving the third unchanged. These powers run through the field units and two adjacent pairs generate all product-one triples. Thus the nine attainable triples each have exactly one ninth of the ordinary count. A change of just one weight can eliminate the special-linear comparison while the ordinary comparison and its certificate remain available.

The conclusion uses ordinary **families** of maps with certified lift data. It is not a reduction from unrestricted special-linear decision to a black box answering only ordinary decision.
