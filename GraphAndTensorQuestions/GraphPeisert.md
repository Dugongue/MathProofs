# Recognizing Peisert graphs from their adjacency matrices

**Theorem.** There is a deterministic polynomial-time test for isomorphism of an arbitrary simple graph to the ordinary Peisert graph of its order. Upon acceptance the test supplies a field labeling of the vertices.

**Corollary.** One can decide in deterministic polynomial time whether a graph is characterized by its symmetries. One can also decide graph isomorphism in deterministic polynomial time under the promise that at least one of the two inputs is characterized by its symmetries.

The corollary addresses [Grochow and Urisman, Open Question 1.9 and the paragraph following it](https://arxiv.org/pdf/2606.26244v2#page=10). It uses the [reduction to Peisert recognition](../TensorAndGraphInvariants/GraphRecognition.md). The recognition theorem itself is proved independently below.

## 1. The coordinate functions to be recovered

Let $q=p^{2t}$ with $p$ prime, $p\equiv 3\bmod 4$ and $t\ge 1$. Write $K=\mathbb F_q$, take a generator $w$ of $K^\times$ and put $H=\langle w^4\rangle$. The graph on $K$ has adjacency defined by differences in $H\cup wH$. This is the Peisert construction in [Muzychuk, Proposition 2 and the following discussion](https://arxiv.org/pdf/2005.05563#page=2). Since $8\mid q-1$, negation preserves each coset. Varying the generator or taking the complement gives isomorphic graphs, since every union of two cyclically consecutive quartic classes is a scalar multiple of the displayed union.

Assume for the proof of recovery that there is an unknown field labeling $x$ of the vertices giving this model. Our target is a polynomial-size list containing the lines spanned **modulo constant functions** by the $2t$ functions
$$
y_i=x^{p^i},\qquad 0\le i<2t.
$$
All spaces and linear operations use $K$. Products of functions are pointwise. The monomials $\prod_i y_i^{a_i}$, $0\le a_i<p$, form a basis for the space of all functions, since these are the powers of $x$ from $0$ through $q-1$. Indices on $y$ are cyclic, so $y_i^p=y_{i+1}$.

Let $A$ be the adjacency matrix and $J$ the all-ones matrix. Put
$$
P=2A+I-J,\qquad C=\langle P_u-P_v : u,v\text{ vertices}\rangle,
$$
where $P_u$ denotes row $u$ as a function on vertices. For $m=(q-1)/4$ and $\iota=w^m$, the row at label zero is
$$
F=\alpha x^m+\beta x^{3m},
\qquad \alpha=(1-\iota)/2,\qquad \beta=(1+\iota)/2.
$$
Indeed the four nonzero quartic character values $1,\iota,-1,-\iota$ give signs $1,1,-1,-1$. Both coefficients are nonzero. Every row is a translate of $F$. We handle $q\in\{9,49,81\}$ separately by testing all bijections, a bounded cost.

## 2. Characteristics at least seven

### Recovering the affine functions

Put $r=2t$, $N=r(p-1)$ and $d=N/2$. Let $R_h$ denote the span of the basis monomials of total degree at most $h$. Reduction of $y_i^p$ decreases degree. In particular the associated graded algebra for these spaces is the truncated polynomial algebra with $y_i^p=0$ for all $i$.

Set $b=(3p-1)/4$ and $c=(p-3)/4$. The base $p$ digits of $m$ alternate $b,c$ starting at the units place, since $b+pc=(p^2-1)/4$. Write $a$ for this digit vector and $a'$ for the vector with $b,c$ interchanged, the digits of $3m$. Thus
$$
F=\alpha y^a+\beta y^{a'}
$$
is homogeneous of degree $d$. Translation by $s\in K$ substitutes $y_i+s^{p^i}$ for $y_i$. It follows that $C\subseteq R_{d-1}$ and its image in $R_{d-1}/R_{d-2}$ contains every $\partial_i F$. Indeed, differences with the row at zero give linear combinations with coefficient vectors $(s^{p^i})_i$, spanning $K^r$ by independence of the $y_i$.

We claim that the span $C^2$ of all pairwise products equals $R_{N-2}$. First consider the top degree $N-2$ in the graded algebra. In $(\partial_i F)(\partial_j F)$ the terms coming twice from the same monomial vanish, because even $2b-2>p-1$. The remaining term is
$$
\alpha\beta (a_i a'_j+a'_i a_j)\,
y^{(p-1)\mathbf 1-e_i-e_j},
$$
where $e_i$ is the $i$th unit vector and $\mathbf 1$ is the all-ones vector. The parenthesis equals $2bc$ or $b^2+c^2$, congruent to $6/16$ or $10/16$ in $K$, both nonzero. All monomials in this degree occur.

For the lower degrees, $C^2$ is translation invariant. Whenever it contains a representative with leading monomial $y^u$, differencing its translates gives representatives with leading parts spanning the nonzero partial derivatives of $y^u$, by the same coefficient-vector argument. Every exponent being differentiated is at most $p-1$. Every monomial of degree below $N-2$ divides one of degree $N-2$. This proves surjectivity in every graded piece, hence the claim.

Taking the orthogonal complement for the ordinary sum-of-products pairing gives
$$
(C^2)^\perp=R_1.
$$
In fact any monomial of degree below $N$ sums to zero over $K$, since its exponent as a power of $x$ is below $q-1$ and even the constant sums to zero. Thus $R_1$ is orthogonal to $R_{N-2}$, and their dimensions add to $q$. This recovers $R_1$ directly from the rows.

### Separating the coordinate lines

Let $V=R_1/(K\cdot 1)$. All $R_h$ can now be formed by multiplying functions from $R_1$. Multiplication identifies the degree $d$ part of
$$
T=\operatorname{Sym}(V)/(v^p : v\in V)
$$
with $R_d/R_{d-1}$. This is well-defined independently of representatives and is an isomorphism by the monomial basis. Every row yields the same element $\bar F$ there.

Take the space of linear endomorphisms of $V$ whose extensions by the product rule to $T$ carry $\bar F$ into its span. The product rule respects the defining ideal in characteristic $p$. These are linear conditions on the endomorphisms.

In the unknown basis $y_i\bmod K\cdot 1$ every such endomorphism is diagonal. Indeed, an off-diagonal coefficient replacing $y_i$ by $y_j$ contributes the monomial with exponent $a-e_i+e_j$ with nonzero coefficient factor $\alpha a_i$. The exponents are valid since $1\le c\le b\le p-2$. Distinct replacements give distinct terms within this monomial family. No term from the other family, including its unchanged monomial, can coincide. In fact
$$
\lVert a-a'\rVert_1=2t(b-c)>4
$$
since $b-c=(p+1)/2$, and each replacement changes the vector by distance two. Thus every off-diagonal coefficient vanishes.

The diagonal vectors $h$ allowed are exactly those satisfying $(a-a')\cdot h=0$ in $K$. When $r\ge 4$, this hyperplane separates all coordinate positions, since $a-a'$ has full support and is not proportional to any $e_i-e_j$. Thus in these dimensions the common eigenlines are exactly the desired lines. For $r=2$ simply take all $q+1$ lines of $V$.

## 3. Characteristic three

Here $q=9^t$ with $t\ge 3$. Set $z_i=x^{9^i}$ and $u_i=z_i^3$, with indices modulo $t$, so $u_i^3=z_{i+1}$. Write $z^a u^b$ for the basis of monomials with every digit in $\{0,1,2\}$. We call a monomial pure when it uses a single family of variables, and mixed when both families occur.

Now $x^m=\prod_i z_i^2$ and $x^{3m}=\prod_i u_i^2$. Consequently
$$
C=\left\langle 1,\ z^a,\ u^a : a\in\{0,1,2\}^t,\quad a\ne 2\mathbf 1\right\rangle.
$$
Indeed, expansion of the translates and subtraction of $F$ omit the two top monomials. Each remaining nonconstant pure monomial occurs with a nonzero coefficient times a distinct positive power of the translating parameter. The coefficient of the constant is the sum of two further such terms with distinct exponents. These powers are independent functions of the parameter since all exponents are below $q$. This proves equality.

We will recover the space
$$
W=\left\langle 1,\ z^a,\ u^a : a\in\{0,1\}^t,\quad a\ne\mathbf 1\right\rangle.
$$
Denote by $W^+$ the same space with the two omitted multilinear monomials included.

### A linear operation using cubic forms

For any subspace $L\subseteq C$, take the formal generic element $f$ of $L$, whose coordinates in a basis are independent indeterminates. Form the homogeneous quadrics obtained by projecting $f^2$ to the quotient of the function space by $C$. Let $I_2(L)$ be the span of their scalar components, and $I_3(L)$ the span of products of those quadrics by arbitrary linear forms on $L$. Define
$$
B(L)=\bigcap_{\ell\in L^*,\ \ell^3\in I_3(L)}\ker\ell.
$$
This operation uses linear algebra. Intersect $I_3(L)$ with the span of cubes of basis coordinates, then take coefficientwise cube roots of a basis, using the inverse field Frobenius. The results span the required linear forms. All degree-three identities here are formal polynomial identities. Every element $g\in L$ with $g^2\in C$ lies in $B(L)$ by evaluation. In particular, whenever $W\subseteq L$, we have $W\subseteq B(L)$, by applying this observation to the spanning monomials of $W$.

We show
$$
W\subseteq B(C)\subseteq W^+,\qquad B(B(C))=W.
$$

For the first upper bound, write
$$
f=h+\sum_{a\ne0} A_a z^a+\sum_{b\ne0} D_b u^b
$$
with the top indices excluded as in the description of $C$. Call an index high if it has a digit $2$. For high $a$ and high $b$ we have
$$
A_a D_b\in I_2(C).
$$
In fact a product of two pure $z$ monomials can only produce $u$ digits at most one, by carrying exponents $3,4$ via $z_i^3=u_i$. Two pure $u$ monomials likewise give $z$ digits at most one, including the cyclic carry. Thus the coefficient of $z^a u^b$ in $f^2$ is exactly $2 A_aD_b$ in this case. The monomial is mixed and absent from $C$.

Fix $i$. Temporarily omit from $f$ all high $u$ terms, obtaining $f_0$. As an ordinary polynomial in the $z$ variables, with the retained $u$ terms written using $u_j=z_j^3$, write
$$
f_0=R+V z_i+U z_i^2+T z_i^3
$$
with coefficients in the remaining $z$ variables. Here $U$ involves only high $A$ coordinates. All exponents in $f_0^2$ are at most six in each variable. More generally the monomials with exponents from zero through eight in each $z$ variable are a basis, by the base-nine expansion. Thus no reduction occurs in $f_0^2$. Terms with $z_i$ exponent four or five project unchanged to the quotient by $C$, since neither exponent occurs in $C$.

Assign arbitrary values in $K$ to the other formal $z$ variables, writing $U,V,T$ also for the resulting linear forms. The coefficients of $z_i^4,z_i^5$ after this evaluation in $f_0^2$ are
$$
U^2+2VT,\qquad 2UT.
$$
In the full square $f^2$, take the corresponding coefficient functionals on its base-nine expansion and make the same evaluation. They give elements of $I_2(C)$. Their differences from the two displayed expressions are sums of quadratic terms each containing some high $D_b$. Multiplying the first difference by $U$ therefore gives an element of $I_3(C)$, by the high-index products proved above. The second difference already belongs to $I_2(C)$. Indeed a base-nine digit five requires $z_i$ digit two, which cannot come from multiplying two pure $u$ terms. Thus each omitted contribution at digit five pairs a high $D_b$ with an $A_a$ having $a_i=2$.

We obtain
$$
U^3+2UVT\in I_3(C),\qquad 2UT\in I_2(C).
$$
Subtracting $V$ times the second expression from the first gives $U^3\in I_3(C)$. Thus all the evaluated $U$ vanish on $B(C)$. These evaluations span all coefficients $A_a$ with $a_i=2$, since the remaining formal variables have individual degrees at most two and can be assigned independently in $K$. These assignments concern coefficient functionals on a polynomial basis and require no independence of the values $z_j(x)$ at a vertex.

Running the argument for each $i$ and interchanging the families via $(z_i,u_i)\mapsto(u_i,z_{i+1})$ eliminates all high coordinates. This proves $B(C)\subseteq W^+$.

For any $W\subseteq L\subseteq W^+$, the two coefficients of the pure top monomials $z^{2\mathbf 1},u^{2\mathbf 1}$ in $f^2$ are exactly the squares of the coefficients of $z^{\mathbf 1},u^{\mathbf 1}$ in $f$. Indeed there are no carries in products within either multilinear family and every mixed product of nonconstant pure terms stays mixed. Both top monomials are absent from $C$. The corresponding coefficient cubes therefore lie in $I_3(L)$, giving $B(L)=W$. Applying this to $L=B(C)$ proves the asserted recovery.

### Separating the coordinate lines

Let $\mu:\operatorname{Sym}^2 W\to K^q$ be multiplication of functions. Take the space of endomorphisms $D$ of $W$ with $D(1)=0$ for which
$$
g\odot h\longmapsto D(g)\odot h+g\odot D(h)
$$
preserves $\ker\mu$. Here $\odot$ is the formal symmetric product. These are linear conditions. In particular for any $g,h,gh\in W$ we obtain
$$
D(gh)=D(g)h+gD(h)
$$
by using $g\odot h-1\odot(gh)$.

For $i\ne j$ we have $z_i z_j\in W$ since $t\ge3$. In $D(z_i)z_j+z_iD(z_j)$, any nonconstant pure $u$ term in $D(z_i)$ produces a mixed monomial which cannot cancel against a term with $z_i$ in place of $z_j$. Any pure $z$ term in $D(z_i)$ involving $z_j$ produces a monomial with digit two at $j$, also impossible in the second summand. These monomials must be absent since the sum lies in $W$. As this holds for every $j\ne i$, we have
$$
D(z_i)\in\langle 1,z_i\rangle,\qquad D(u_i)\in\langle 1,u_i\rangle
$$
with the second inclusion following by the same argument in the other family. The product rule determines $D$ on all remaining monomials of $W$.

Conversely the formal partial derivatives $\partial_v$ and operators $v\partial_v$, for each variable $v$ among all $z_i,u_i$, satisfy the linear conditions. Indeed, in every product of two basis members of $W$ the exponents are at most two, so equality of sums of such products as functions is ordinary polynomial equality in the formal variables. Differentiation preserves all these equalities, and the stated operators preserve $W$.

On $W/(K\cdot 1)$, the common eigenlines of these endomorphisms are exactly the coordinate lines. The operators $v\partial_v$ have distinct joint weights on the nonconstant multilinear basis monomials, and each monomial of degree at least two is sent by a suitable partial derivative to a different nonconstant monomial. The inclusions just proved show that every coordinate line is indeed invariant under all the endomorphisms.

## 4. Polynomial bounds and verification

The constructions can be applied on arbitrary inputs. Reject inadmissible orders. A field of the indicated size and a generator may be found by exhaustive tests of monic polynomials for irreducibility by trial division and enumeration of powers of field elements, all polynomial in $q$. The three bounded exceptions from §1 can be treated directly.

Use the spaces defined by the adjacency matrix. If dimensions or identities required for a construction fail, reject. In particular in §2 require $\dim R_1=r+1$ and $1\in R_1$, and check the claimed degree $d$ multiplication map is well-defined and invertible. The truncated polynomial basis has $p^r=q$ monomials. The degree spaces can be generated by successive multiplication by $R_1$ with linear span taken at each step. Even an enumeration of all monomials of degree at most $N$ in $r$ variables costs at most $\binom{rp}{r}\le(ep)^r\le q^2$ terms. In §3 the quadratic and cubic spaces have dimensions at most $O(q^2)$ and $O(q^3)$. They are constructed by formal expansion in a basis. The independent assignments to formal variables in the proof are used only to show a span identity. The operation $B$ itself uses just the linear spaces of homogeneous forms and inverse Frobenius.

To find common eigenlines, process a basis of the endomorphism space one member at a time. Starting with the entire quotient, intersect each surviving space with each eigenspace of the next member over $K$, discarding zero intersections. One can try all $q$ scalars. At every step the spaces are in direct sum, so their number is bounded by the dimension. This works without commutativity. If a final common eigenspace has dimension greater than one in a case where the proof requires lines, reject. For $r=2$ in §2 use the list of all lines instead.

Lift one nonzero representative of each candidate line to a vertex function $g$. For each such function test every $ag+b$ with $a\in K^\times$, $b\in K$ for bijectivity and for agreement with the Peisert adjacency rule on every pair. Accept only upon exact agreement. On the model the list contains the line of $x$ modulo constants, so these tests include the required labeling. Conversely a successful test certifies an isomorphism on any input. All spaces, numbers of operations, and field-operation costs above are polynomial in the number of vertices.

## 5. The symmetry question

A graph is characterized by its symmetries if the invariant graphs for its full automorphism group are, up to isomorphism, itself, its complement and the two trivial graphs. Peisert graphs belong to this class. Translations reduce ordered pairs to differences, multiplication by $H$ acts transitively in each quartic class, and $x\mapsto wx^p$ induces $j\mapsto 1-j$ on quartic indices modulo four. Thus the edges and the distinct nonedges each form one orbit.

By [the recognition reduction](../TensorAndGraphInvariants/GraphRecognition.md), all remaining types in the class have polynomial-time tests on arbitrary graphs, with polynomially many candidate descriptions for a given order. Adding the test proved here gives a decision procedure for the class. For each input record only successful models from the classification with admissible parameters. For instance, only square grids qualify in the Hamming family, even though the auxiliary local tests also use rectangular grids. At bounded exceptional orders one can test the defining property directly and use canonical labels obtained by enumerating all bijections. Intersection of the lists certifies isomorphism, and isomorphic inputs in the class have a common description. If at least one input belongs to the class, disjoint lists therefore certify nonisomorphism. This proves the corollary.