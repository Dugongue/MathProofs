# Products over Boolean witnesses as linear sections of a Segre secant

Let $k$ be algebraically closed, $X$ a list of indeterminates and $b=(b_1,\ldots,b_h)$ Boolean inputs. Consider an arithmetic branching program $g(X,b)$ with edge weights affine-linear in its inputs. Write $v$ for its size counting vertices, edges, variables and all terms in the edge weights. Let $R=k[X,t]$. Define
$$
             P(X,t)=\prod_{b\in\{0,1\}^h}(t-g(X,b)).
$$
Repeated factors are retained. Let $V_r$ be the reduced variety of tensors of border rank at most $r$ in $k^r\otimes k^r\otimes k^r$. Write $C_r$ for the reduced closure of spans of length-at-most-$r$ schemes on the Segre.

**Theorem.** There is an explicit affine-linear embedding $T$ from the $(X,t)$ space to the tensor space, with $r=O((v+1)^2)$, for which
$$
           T^*I(C_r)=T^*I(V_r)=(P)
$$
as ideals of $R$. The first $r-1$ slices have rank one, all $r$ slices are independent, and $t$ occurs in a single entry of the last slice. At every parameter with $P=0$ the tensor has ordinary rank $r$. Everywhere else rank, border rank and border cactus rank are $r+1$.

The distinction between an equality of ideals and a statement about sets matters here. There can be exponentially many witnesses at one point, and even a single factor can occur with exponentially high multiplicity.

The construction builds on [Ganz, *Defining degree and universal linear sections of the unit tensor orbit closure*, §§2–6](https://hexagonmath.org/pdf/2612.02199v1). We use his isolated-point extension with two different matrix factors. The additional steps are to compactify a branching program with free Boolean choices, and to use a Fitting ideal even where the length of the rank-one section jumps far above $r$. They give the product of all branches without enumerating them. See also the [circuit transfer](Transfer.md).

## 1. A finite relative witness scheme

Temporarily adjoin independent variables $z_1,\ldots,z_h$ to $R$ and replace $g$ by $g+\sum_i z_i b_i$. The resulting functions $g_b$ of $X,z$ are pairwise distinct. Denote the new ring by $S$.

Use projective coordinates with anchor $u$, Boolean coordinates $b_i$, and one coordinate per additional gate in the computation. Variables $X,z,t$ are base parameters, not projective coordinates. Use
$$
 b_i^2=u b_i .
$$
Write the program in topological order using the unit source, additions, multiplication by affine-linear forms in the base variables, and multiplication of a computed value by a Boolean input. Indeed, split each weighted edge into the term independent of the bits and one term for each bit present. For a gate $y=L$ where $L$ is a linear combination of earlier coordinates with affine-linear coefficients impose
$$
                 u y=u L,\qquad y^2=y L.
$$
For a gate $y=p b_i$ with earlier coordinate $p$ impose
$$
                 u y=p b_i,\qquad y^2=y p .
$$
At the output coordinate $o$, use $u o=t u^2$. Insert unused gates computing each $X_j,z_i$ from copies of $u$ so the tensor will separate the base variables. Split fan-out by binary trees of unit copies, including copies of the Boolean inputs and the unit source. When a bit is copied the multiplication gate uses that copy. Use at most two inputs at a linear gate. The count of coordinates and equations is $O(v+1)$.

There are no geometric points at $u=0$, since the bits and then each gate vanish successively by their square equations. Thus $u=1$ covers the projective scheme. In this chart the gate definitions eliminate all additional coordinates, the second gate equations are consequences of the first and bit equations, and the resulting scheme is exactly
$$
                   \coprod_{b\in\{0,1\}^h}\operatorname{Spec} S/(t-g_b).
$$
Indeed the Boolean algebra is a product of copies of $S$ by the Chinese remainder theorem. In particular different choices remain disjoint inside the witness space even when their output values coincide.

## 2. An affine-linear three-tensor

Let $a$ be the number of projective coordinates. Use the linear space of matrices
$$
             G(M)=\operatorname{diag}\big(M,\widehat q_1(M),\ldots,\widehat q_e(M)\big)
$$
where $M$ is a symmetric $a$ by $a$ matrix, and the $q_i$ are the preceding homogeneous quadrics with each monomial replaced by its corresponding matrix entry, without factors of two. Its projective rank-one section is the scheme above. In a chart where one diagonal entry of $M$ is normalized to one, the minors make $M$ the square of the pivot column and kill each extra diagonal entry. These charts cover because $M=0$ forces the entire matrix zero and a nonzero rank-one symmetric matrix has a nonzero diagonal entry.

Let $H=G(E_{uu})$ and take as kernel basis the images under $G$ of all other symmetric coordinate matrices, denoted $D_j$, counting an off-diagonal pair as a single basis element. The $D_j$ have affine-linear entries independent of $t$. Each is supported on a bounded number of rows and columns, with positions fixed by the program. In fact any monomial other than $u^2$ involves a coordinate different from $u$, which occurs in its defining equations and at most two uses, with a possible extra output or bit equation. Thus 20 rows and 20 columns suffice.

Use the two-sided extension of Ganz, Theorem 3.1 and §6.3, with $\ell=6$ and $s=a(a+1)/2-1$. Indeed $2(\ell-1)(\ell-2)\ge20$. Write each $D_j$ as the product of a matrix of its indicated columns and the transpose of the constant coordinate inclusion, padding to 20 columns. This ensures affine-linear dependence in that construction. After adding $3\ell s$ rows and columns, it supplies $2\ell^2s$ independent rank-one matrices. Their span meets the original graph in the span of the $D_j$, each $D_j$ being a fixed signed sum of its lifts. The projective rank-one section after adjoining the zero-padded $H$ is, over $S$, the disjoint union of the $2\ell^2s$ specified copies of the base and the original section. Here the extension works in families as explained in §6.3 of the cited paper. Its private auxiliary blocks are constant, and its two mixed blocks are linear functions of those blocks over $S$.

Use these matrices followed by $H$ as the
$$
                        r=2\ell^2s+1
$$
slices, padding the matrix size to $r$. We can assume $a\ge2$ by adding a dummy gate. With $e\le 2a+1$ checks, $a+e+3\ell s\le r$. The affine embedding follows because the graph matrices are recovered by fixed linear combinations, and their check entries include the base variables up to sign. In particular $t$ occurs only on the indicated diagonal of $H$. Over each graph $t=g_b$ the rank-one witness has $uu$ entry one, so it equals $H$ plus a combination of the $D_j$. Replacing $H$ by that witness gives a basis of $r$ rank-one slices after a shear.

## 3. The Fitting ideal at arbitrary collisions

Consider the universal projective rank-one section of the slice space on the open set where the $r$ slices are independent. Near every point of our family this section is finite over the ambient tensor space. Indeed its fiber there is finite, so choose a hyperplane in projective slice coordinates missing that fiber. The projection of the intersection with this hyperplane is closed by properness. On the complementary neighborhood the morphism is both affine and proper.

On that neighborhood let $A$ be the finite module of functions of the universal section. We have
$$
                         \operatorname{Fitt}_{r-1}(A)\subseteq I(C_r).
$$
In fact every point on $C_r$ there has fiber length at least $r$. For an actual tensor in the span of a length-at-most-$r$ Segre scheme, the matrix linear forms restricted to the scheme via the first two factors have image of dimension at least $r$. A form in their kernel annihilates every slice by multiplication by the third factor coordinates. Thus this dimension equals the length $r$, the kernel is precisely the annihilator of the slice space and the projected scheme lies in its rank-one section. Multiplying by a linear form nonvanishing on the support gives dimension at least $r$ in every higher degree of the section. These bounds on the graded quotient by the restricted minors persist by closure, since in each degree they are upper rank bounds on the matrix of multiples of the minors. In large degree the quotient dimension equals the length for a finite section. This proves the fiber bound. The indicated Fitting ideal vanishes at those points by its presentation minors, proving the inclusion since $C_r$ is reduced.

Fitting ideals commute with arbitrary base change, and formation of the section and its algebra commutes with base change here. On our family the module is
$$
                   S^{r-1}\oplus\bigoplus_b S/(t-g_b).
$$
Its $(r-1)$st Fitting ideal is exactly $(\prod_b(t-g_b))$, by the diagonal presentation. Thus locally at every closed point, hence globally, the pulled-back ideal of $C_r$ contains this product. Conversely every equation of $V_r$ vanishes after substitution on every graph $t=g_b$ by the shear in Section 2. Since these linear-in-$t$ factors are distinct primes, it restricts to a multiple of the product. Use $V_r\subseteq C_r$ to conclude both equalities over $S$.

Finally set $z=0$. Equality of ideals persists under substitution, even if factors coalesce. Off the zero set, border cactus rank exceeds $r$, while moving $t$ to any root changes a single entry, so ordinary rank is at most $r+1$. The slice independence proves the rank assertions on the zero set as well.

## 4. A permanent specialization

Take $X=(X_{ij})$ of size $n$ and
$$
                 g_b(X)=\prod_{j=1}^n(2b_j-1)
                       \prod_{i=1}^n\Big(\sum_j b_j X_{ij}\Big).
$$
This is a branching program of size $O(n^2)$ after replacing each product $b_jX_{ij}$ by a path of length two. Thus $r=O(n^4)$. All branches are homogeneous of degree $n$ in $X$. Summing over the bits gives the permanent by inclusion-exclusion on missing columns. The pulled-back generator has $t$ degree $2^n$, and the coefficient of $t^{2^n-1}$ is the negative permanent. This last identity alone does not bound the circuit size of arbitrary polynomial multiples.

## 5. Linear size in the sparse permanent case and Hamiltonian cycles in all characteristics

If each row has at most three permitted positions, including the restricted permanent families of OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent* (November 24, 2026), Corollary 3.5, the same program has size $O(n)$ and the side length is $O(n^2)$. This gives $2^n$ degree in one coordinate and the sparse permanent as the first nonleading coefficient simultaneously.

For all characteristics one may instead obtain the directed Hamiltonian cycle polynomial on any loopless simple directed graph with $n\ge2$ and at most three incoming and three outgoing edges per vertex. Use one bit per edge and a Boolean circuit of $O(n\log n)$ gates. Require exactly one incoming and one outgoing selected edge per vertex. Give each vertex a binary position from zero to $n-1$ with vertex one at zero. Require successive positions modulo $n$ on every selected directed edge. These tests use $O(\log n)$ gates per vertex or edge by ripple increment and binary comparisons. A selected cycle must have length divisible by $n$, so successful edge sets are exactly the tours. Their position assignments are unique.

Use additional Boolean variables for gate outputs and include a test for acceptance. Every local relation in this circuit has bounded arity. Its indicator on Boolean inputs is the sum, over the permitted local patterns, of the products of the bits or their complements specifying that pattern. Multiply all these indicators together and then by
$$
               \prod_i \sum_{j: \ i\to j} X_{ij} b_{ij}.
$$
This expression has a branching program of size $O(n\log n)$, by concatenating programs for its factors. The successful witnesses are unique for each tour, and all other witnesses give zero. The tag argument permits precisely those repeated zeros. Hence the first nonleading coefficient of the product, up to sign, is the directed Hamiltonian cycle polynomial. The side length is $O(n^2\log^2 n)$ and no division, counting modulo an auxiliary prime, or extraction of roots is used.

## 6. Local circuit lower bounds at every sufficiently large side length

**Corollary.** Fix any characteristic, and work over an algebraically closed field of that characteristic. For every sufficiently large $r$, at an explicit point $Q_r$ of $V_r$, every polynomial family generating $I(V_r)$ in the completed local ring of the ambient space has a member of border arithmetic circuit size at least
$$
                \exp\left(c\,\frac{(\log r)^2}{(\log\log r)^2}\right)
$$
for some absolute $c>0$. The same conclusion holds independently for $I(C_r)$ at the same point. We count binary addition, subtraction and multiplication gates with scalar inputs free. Border size uses Zariski closure of circuit outputs, allowing arbitrary degrees. These assertions use the unrestricted circuit theorem of OpenAI cited in Section 5 as an external mathematical input.

**Proof.** Use the Hamiltonian cycle specialization with the complete directed graph on $n$ vertices and no loops. The edge and position test still has polynomial size. Use a binary tree to check at least one and at most one selected incidence at each required vertex, keeping the count truncated at two. This and all position tests take $O(n^2\log n)$ gates. The construction yields side $r_0=O(n^4\log^2 n)$. Take $n=\lfloor r^{1/6}\rfloor$. For large $r$ add $r-r_0$ new diagonal rank-one slices on disjoint fresh row and column positions. This preserves the proof exactly. Each new slot contributes one reduced point to the rank-one section over the entire base, since a pivot in any one block kills the other blocks by two-rowed minors. The module in Section 3 acquires one free summand for each such point.

Set $Q_r=T(0,0)$. All the $g_b$ are homogeneous of degree $n$ or zero. The product $P$ is homogeneous of weight $D=n2^h$ assigning weight one to $X$ and $n$ to $t$. By the proven ideal equality, if all generators pulled back to multiples $P H$ with $H(0,0)=0$, then their combinations with local series coefficients could not produce $P$. Hence one member pulls back to $P H$ with $H(0,0)=a\ne0$.

Apply the following two specializations successively to its circuit output after composition with $T$:
$$
 \frac{(PH)(sX,s^n t)}{a s^D}\longrightarrow P(X,t),\qquad
 \frac{1-P(zX,1)}{z^n}\longrightarrow \sum_b g_b(X).
$$
These are algebraic limits in all characteristics. Each coefficient is regular at the indicated zero of the scaling parameter, and the nonzero scalars are Zariski dense. For fixed circuit size the output degrees are bounded, so substitutions for nonzero scalars act by regular coefficient maps in finite-dimensional spaces. Starting with an element of a circuit closure therefore gives the same statement for the next circuit closure. Both transformations together cost polynomially many additional gates in $r$, since all powers of the scaling parameters are scalar inputs. The sum is the directed Hamiltonian cycle polynomial. Its unrestricted degree-component border bound in OpenAI, Theorem 1.1, gives the conclusion after reducing the constant in the exponent. This argument does not require distinct summands, division by the number of witnesses, or closure under extraction of high-degree factors.

In particular every global generating family has a hard member. This proves no such assertion for an arbitrary list with the same radical. For a single equation the proof applies when its pullback has the least possible weighted order $D$.
