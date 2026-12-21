# Arithmetic circuits as sections of the matrix multiplication orbit closure

Write $V_N=\overline{\mathrm{GL}_{N^2}^3\cdot\mathrm{MM}_N}$ over $\mathbb C$ and let $W_N$ be the closure of the full matrix algebra in the space of algebra laws under a single basis change. In both cases use reduced vanishing ideals. We will construct sections common to the two varieties.

**Product theorem.** Let $g(X,b)$ be a division-free arithmetic circuit in ordinary parameters $X$ and $h$ bits $b$, with binary addition, subtraction and multiplication, and arbitrary complex constants. Count gates and input nodes in $s$. For every $N\ge c(s+1)$, for an absolute constant $c$, there is an affine-linear map $\Phi$ on the parameters $X,t$, giving unital algebra tables with radical cube zero, such that
$$
 \Phi^*I(V_N)=\Phi^*I(W_N)=
 \left(\prod_{b\in\{0,1\}^h}\big(t-g(X,b)\big)\right).
$$
Pullback means the generated ideal on the parameter space. Multiplicities in the product are intentional. The parameter $t$ need occur in just one entry. For a circuit without scalar inputs other than zero and one, setting all parameters to zero gives a binary table.

**Applications.**

* For every large $N$ there is a binary unital multiplication table outside $V_N$ such that every polynomial vanishing on $W_N$ but nonzero on the table has degree $2^{\Omega(N)}$ or more. This holds in particular for every equation of $V_N$ detecting the table.
* For either ideal, every generating family has a member of border arithmetic circuit size at least $\exp(\Omega((\log N)^2/(\log\log N)^2))$. This uses the permanent theorem cited in [the transfer argument](Transfer.md), including its allowance for arbitrary intermediate degrees.

The starting point is a projective matrix product criterion for degenerating a matrix algebra. We include the criterion with the local analytic detail required here. The key strengthening of its use in membership reductions is to recover the ideal of a product, including points where many branches coincide.

## 1. An analytic chart for partial matrix products

Fix a positive integer $r$, disjoint index sets $I,J$ and a partially specified array of nonzero $r$ by $r$ matrices $M_{ij}$, $i\in I,j\in J$. Let $N=r+|I|+|J|$. Give a central vertex $*$ size $d_*=r$ and each other vertex size $d_a=1$. Use a vector space with corners $U_{ab}$ of dimension $d_ad_b$ and one distinguished vector $e_a$ in each diagonal corner. Define a multiplication table $A$ as follows.

* Left and right multiplication by $e_a$ select corners with the corresponding first and second index. The $e_a$ are mutually orthogonal idempotents.
* Among products of the remaining basis vectors the only nonzero ones allowed are $U_{i*}\times U_{*j}\to U_{ij}$, given by the specified bilinear forms $M_{ij}$ in the fixed bases. Missing pairs give zero.

The corner rule gives associativity and unit $e=\sum e_a$. The remaining vectors span an ideal with cube zero and split semisimple quotient, hence the radical. The table entries depend affinely on the array.

If there exist matrices $P_i,Q_j$ with $P_iQ_j$ a **nonzero** scalar multiple of $M_{ij}$ on every specified pair, then $A\in W_N$. Indeed first approximate the matrices by invertible ones, so their products converge projectively as required. In the full matrix algebra use blocks of the indicated sizes, with block identities for the $e_a$. Choose bases of the row and column corners given by the stacked rows of $P_i$ and the concatenated columns of $Q_j$. Choose a basis scalar in each specified output corner to obtain convergence to the indicated $M_{ij}$. Complete all other corner bases arbitrarily.

Rescale each basis vector by a small parameter to a weight. Give the idempotents weight zero, the selected row and column bases weight two, specified outputs weight four and all remaining vectors weight three. All products of radical basis labels except the desired ones acquire positive net exponent by the block rule. At each approximation choose the rescaling sufficiently small to make these unwanted structure constants tend to zero. The rescaling is independent of the convergence rate of the projective products. This proves the assertion.

In the other direction we need a local construction **on the ambient tensor space**. Near any one table of this form we construct holomorphic arrays $\widehat M_{ij}(T)$ agreeing with $M_{ij}$ along the whole local family. For $T$ in the matrix multiplication orbit in the neighborhood, these arrays admit invertible $P_i,Q_j$ with the prescribed projective products.

First normalize the bilinear tensor $T$ to the law
$$
       T'(x,y)=T\big(T(-,e)^{-1}x,T(e,-)^{-1}y\big)
$$
using the fixed $e$. The two operators are invertible near the table. This fixes all our tables. If $T(x,y)=c(a(x)b(y))$ with invertible maps $a,b$ to the matrix space and $c$ from it, the law in coordinates given by $c$ becomes $X b(e)^{-1}a(e)^{-1}Y$. Both matrix inverses exist by invertibility of the operators. Absorbing the middle matrix shows this law is isomorphic to full matrix multiplication.

Choose distinct complex $\alpha_a$ and form the operator of left multiplication for $T'$ by $\sum\alpha_a e_a$. Its spectral projections around small disjoint circles about the $\alpha_a$ are holomorphic in $T$ by the resolvent integral. Apply each to the vector $u$ obtained by solving $T'(u,e)=e$. On full matrix laws $u$ is the unit, and the projections are left multiplications by orthogonal idempotents summing to the unit, since the spectral projections are polynomials in the operator. The resulting vectors are those idempotents. On our entire family of tables they are exactly $e_a$.

Project each original corner basis vector by left and right multiplication by the respective resulting vectors, in fixed order. The combined list is still a basis near the table. On full matrix laws these independent vectors lie in the respective corners and hence are corner bases by the direct sum. In particular each idempotent has matrix rank $d_a$ by the dimension of its diagonal corner. Read off the specified product entries in the moving basis to define $\widehat M_{ij}$. On full matrix laws, in block coordinates adapted to the idempotents the row and column bases are invertible arrays and the output basis vectors are scalars, proving the promised projective product assertion. No associativity is required of general ambient tensors in order to define the holomorphic functions.

## 2. Linear and bilinear tests on unknown projective vectors

We describe an encoding with bounded matrix size $r$. There are two kinds of nodes, row and column. A node carries a vector of bounded length, up to scalar. There are boundedly many types on each side. A specified pair of types carries a fixed list of bilinear equations with coefficients $0,\pm1$, to be imposed at whichever edges of that type are present. For each edge we also specify a distinguished product of two coordinates which will be nonzero at the intended solutions. Some column nodes with two coordinates $(a,b)$ require the extra constraint $b=c a$, with $c$ an external parameter or constant.

Use an anchor row and column with specified product the identity. For actual invertible products, gauge by the inverse of the anchor row on the right of all rows and the inverse change on the left of all columns. The anchor row becomes the identity and the anchor column becomes projectively the specified anchor product, invertible near the family. Add a new fixed column for a row test and fix it against the row anchor. Similarly fix a testing row against the column anchor, multiplying its observed anchor value on the right by the inverse of the observed anchor product. Thus these testing matrices are holomorphic in the local observations, and on our family can be set arbitrarily to nonzero matrices. Individual representatives may be rescaled.

Write $Z=P_i$ for a row unknown and $Z=Q_j^{\mathsf T}$ for a column unknown. A test $ZB\in\mathbb C C$ uses a testing matrix $B$ and prescribed output $C$, transposing both and reversing the product for column tests. Here and below use all two-by-two minors with the observed output viewed as a vector to express proportionality, allowing zero for the unknown product. These are holomorphic equations linear in $Z$. Matrices described by lists of columns are padded by zero columns.

First encode the vector at each node as a projective matrix $Z$ whose slots (columns) are zero or signed copies of individual coordinates times designated standard basis vectors. Here are exact linear tests, including their scheme content.

* Reserve one positive slot per coordinate. Each used slot $\nu$ with label $a$ is tested by $B=[e_\nu]$, $C=[e_a]$.
* Copy a coefficient from a slot $\mu$ of label $a$ to a slot $\nu$ of label $b$ by $B=[e_\mu,e_\nu]$, $C=[e_a,e_b]$. To make a negative copy, first copy into a fresh auxiliary slot $\gamma$ with the desired label $b$, then take $B=[e_\gamma,e_\gamma+e_\nu]$, $C=[e_b,0]$.
* Force an unused slot $\nu$ to zero by $B=[e_\mu,e_\nu]$, $C=[e_a,0]$ with $\mu$ a positive slot of label $a$.
* Impose the optional parameter condition using the two positive slots as in the copy test, replacing the second column of $C$ by $c$ times its basis vector.

Each condition says exactly that all entries other than the prescribed ones vanish or that two scalar coefficients satisfy the indicated linear relation. A constant unit entry of $C$ makes this true as equations over parameter rings. The positive slots give a linear inverse to the matrix encoding before the optional parameter condition.

To implement the edge equations, reserve disjoint slot sets for each pair of types. A slot in this set is zero on all other row or column types. Use a slot per signed monomial of each bilinear equation, with the signed coordinate on the row side and unsigned coordinate on the column side. Give the two copies output labels so that the outer product contributes to one matrix entry per equation. Also place the distinguished product at a separate entry with coefficient one. The positive slots and auxiliary slots from the linear encoding are private to their own side, having zero opposite slots. Choose $r$ once large enough for these slots and the output labels, which requires only constant size. For each edge specify the matrix unit of the distinguished entry. Since $P_i Q_j$ sums the outer products, the proportionality equations give exactly the bilinear equations after the linear substitutions.

These tests are necessary in the holomorphic chart of Section 1 on the dense orbit. Conversely suppose all vector constraints hold and all distinguished products are nonzero. Then the table belongs to $W_N$. Indeed one may perturb the coordinate vectors slightly so all coordinates are nonzero, keeping signed copying and unused slots exact. This ensures that all the linear tests have nonzero products and correct limits, as the optional parameter test uses a first coordinate nonzero in the applications. The distinguished products stay nonzero as well, and all specified products have the required projective limits. Use the fixed test matrices and identity anchors literally and apply the approximation construction in Section 1. This argument also explains why allowing zero in the linear tests creates no difficulty here.

## 3. Projective variables for a circuit

A column wire has coordinates $(a,b)$, representing $b/a$. All primary wires have type zero. For every binary gate create two separate input copies of types one and two, even for repeated inputs. To copy between types use a row $(H,U)$ and impose $Ua=Hb$ separately on the original wire and the copy. Use a different row type for each of the two copy operations. Each input parameter or scalar is fixed by the optional parameter test on a primary wire.

For a Boolean input introduce a row $(H,U)$ of its own type and use the two equations on the one incident wire
$$
                    Ua=Hb,\qquad U(b-a)=0 .
$$
If $a=0$ these force $H=U=0$, impossible. Thus $a,H\ne0$ and in the normalized chart this is exactly the reduced Boolean equation.

For a gate use a row $(H,U,V,Z)$ of type determined by the operation. The input copies are indexed by $1,2$ and the output by $0$. Impose
$$
       U a_1=H b_1,\qquad V a_2=H b_2,\qquad Z a_0=H b_0.
$$
On the first edge also impose $Za_1=Vb_1$ for multiplication or $(Z-U\mp V)a_1=0$ for addition or subtraction. The distinguished product is $Ha$ on each edge here and in the preceding constructions.

In circuit order, finiteness of both inputs forces $H\ne0$, since otherwise $U,V,Z$ would all vanish. It then forces $a_0\ne0$, and the output is exactly the desired value. The copy equations likewise propagate finite values. Finish with the parameter test for $t$ on the output, introducing a fresh output by adding zero if necessary. There are only constantly many types and boundedly many tests per node apart from fan-out, with only linearly many edges in all. Extra isolated vertices permit any larger $N$.

Normalize all $a,H$ to one. For fixed parameters and **omitting the final test**, there is one solution per bit string, and they are reduced. Indeed in this chart the equations successively eliminate every coordinate in favor of the Boolean coordinates with equations $b^2=b$. The omitted test imposes exactly $t-g(X,b)=0$. These descriptions include the original matrix coordinates because the signed copying constraints are linear eliminations, with one normalization slot per projective matrix.

## 4. Recovering the ideal

First arrange distinct branches by replacing $g$ by
$$
                 g'(X,z,b)=g(X,b)+\sum_{i=1}^h z_i b_i
$$
for additional parameters $z_i$. This costs only linear size. Let $\Psi$ denote the family just constructed for $g'$ and $P'$ the product of its branch factors. Since every branch is realized in $W_N$ by Sections 1–3, polynomial division gives
$$
              \Psi^* I(V_N)\ \subseteq\ \Psi^* I(W_N)\ \subseteq\ (P').
$$

Fix **any** parameter point and use the ambient holomorphic observations from Section 1 near the table there. The proportionality equations of Section 2 define a closed incidence in a product of projective matrix spaces over that neighborhood. The fixed testing nodes and anchors have been eliminated by the gauge. With the final test omitted the fiber consists of the finitely many reduced solutions of Section 3. At each, a square subsystem of the equations has invertible Jacobian in the unknown projective coordinates, since the tangent space of this fiber is zero. The holomorphic implicit function theorem therefore gives an ambient local candidate for each branch. Any solution near the point must be one of these by compactness. On the parameter slice, these candidates are exactly the normalized circuit evaluations by uniqueness.

For each candidate take the minor of the last proportionality test comparing the two designated entries against the two entries $1,t$ of the specified result. More precisely, use their observed values and the testing matrix obtained from the anchor as in Section 2. Up to sign the minor on the slice is $t-g'(X,z,b)$, since the positive anchor slot of the output wire is normalized to one. Multiply these residuals over all candidates. This holomorphic germ vanishes on the dense matrix multiplication orbit wherever it meets the neighborhood, since there all tests have a solution. It vanishes on $V_N$ there by density in the complex topology, and restricts to $P'$ up to sign.

By [the analytic test](Transfer.md), $P'$ belongs to the completed pullback ideal of $V_N$ at every parameter point. This membership descends to each local ring by faithful flatness of completion and hence holds globally, since a nonzero class survives in some localization at a maximal ideal. This proves equality throughout. Specialize $z=0$ to obtain the asserted ideal identity for $\Phi$, including repeated branches, by applying the specialization to the generators. All prescribed arrays are constant binary or have individual parameter or scalar entries, and the final parameter occurs in a single test in a single entry. This proves the product theorem.

## 5. Consequences

Take a circuit with $k$ squarings of an input $x$ and no bits. Set the output parameter $t=1$. The resulting line has both pullback ideals $(1-x^{2^k})$. Its point at $x=0$ is binary and lies outside both varieties. Every equation detecting this point must restrict to a nonzero polynomial divisible by $1-x^{2^k}$, so has degree at least $2^k$. For every sufficiently large $N$ we can take $k=\Omega(N)$ by the size estimate and padding.

For the circuit conclusion take the signed subset products of [the transfer argument, Section 3](Transfer.md). The sign is $\prod_j(2b_j-1)$ and the full circuit has size $O(n^2)$, with $2$ obtainable by addition. Choose $n$ a sufficiently small constant times $\sqrt N$, rounded down. The table entries are affine in $X,t$, using only polynomially many operations. The product theorem verifies the hypotheses of the local transfer, proving the claimed lower bound for both ideals, even for generators required only locally at the table $X=0,t=0$.

This last assertion does not say that every polynomial detecting the binary point of the degree argument needs a large circuit. The two applications use different slices.
