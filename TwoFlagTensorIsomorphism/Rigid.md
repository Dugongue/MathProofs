# Determinant tests for representations of finite linear and symplectic groups

Let $k=\mathbb F_q$ be fixed, of characteristic $p$. All tensor comparisons are over $k$. A determinant test on a based space $U$ consists of finitely many spaces, vectors and linear and bilinear maps with distinguished roles $U$ and a based line $D$. It must satisfy two properties.

1. Every map in the specified collection on $U$ extends to an automorphism of the system.
2. Every automorphism of the system with map $x$ on $U$ acts by $\det_k x$ on $D$.

Allowing extra maps on $U$ in the second condition is useful. It lets us ignore extension data between composition factors while still testing the exact determinant.

## 1. Scope

**Theorem.** Suppose a finite group $H$ with normal $p$-subgroup $P$ has a specified quotient
$$
 H/P=\prod_{i=1}^s G_i,
 \qquad
 G_i\in\{\mathrm{GL}_{r_i}(E_i),\mathrm{SL}_{r_i}(E_i),\mathrm{Sp}_{2r_i}(E_i)\},
 \qquad E_i=\mathbb F_{Q_i}\supseteq k.
$$
Let $V_i$ be the natural space of $G_i$ over $E_i$. For **every** $k$-linear representation $\rho:H\to\mathrm{GL}(U)$ there is a deterministic construction of a determinant test for $\rho(H)$ in time polynomial in the input length and
$$
                   \sum_i |V_i|.
$$
The rank, extension degrees, number of factors, and multiplicities in $U$ are unrestricted. The exponent in the polynomial can depend on $k$. It does not depend on the group or its rank.

We specify the algorithmic data. Give matrices on $U$ of generators of $P$ and of chosen lifts of generating lists of the $G_i$ in their individual factors. Give those generating lists also as natural matrices. For a general linear factor include $\operatorname{diag}(\xi,1,\ldots,1)$ with $\xi$ a generator of $E_i^\times$. This is a standard generator and can be prescribed from the outset. All assertions are on the stated representation data. No recognition of an abstractly presented group or lifting of unspecified generators is assumed. The case $P=1$ permits arbitrary representations directly on the indicated matrix groups.

**Consequence for special-linear tensor isomorphism.** In each mode of a tensor pair, suppose every ordinary transporter has its mode map in a union of polynomially many sets
$$
                         b\,\rho(H)\,a^{-1}.
$$
Here $a,b$ are supplied identifications from $U$ to the source and target spaces and can vary with the set. Require polynomial total data and point counts as above. Then prescribed simultaneous determinant comparison reduces deterministically to **one** ordinary three-tensor isomorphism instance over $k$. In particular this applies to raw inputs whenever the covers are computed intrinsically in polynomial time. Nothing requires finding the correct member of a cover or an actual group element.

For example, a supplied permutation representation on the $Q^r$ points of affine $r$-space can use the whole affine general linear group as a cover. The translation subgroup is the normal $p$-group. Any additional $k$-linear representations of that group may be used instead or alongside the permutation module. A semilinear extension adds at most $[E : \mathbb F_p]$ cosets if their linear actions are given. With $r$ growing, the order of the linear group is of order $Q^{r^2}$ up to a bounded factor. Enumerating the group is therefore unnecessary even when enumerating its natural vectors is affordable. In particular the class includes unbounded nonabelian simple composition factors.

Section 8 gives a stronger bound when the input includes standard root generators. It permits arbitrary extension degrees, and in the symplectic case also arbitrary ranks, with no point-count term in the running time.

The proof uses a dimension inequality for irreducible representations. It keeps intermediate tensor products small even when the highest weight has many nonzero coordinates.

## 2. A dimension inequality for deleting simple-root coordinates

Work over $\overline k$ with a simply connected simple algebraic group, fundamental weights $\omega_i$, and simple rational modules $L(\lambda)$ of dominant highest weight $\lambda$. Write $d(\lambda)=\dim L(\lambda)$. We use highest-weight theory and Steinberg's tensor product theorem, as in [1, §2] and [2, §§12–13]. In particular,
$$
\begin{aligned}
 d(\lambda+\mu)&\le d(\lambda)d(\mu),\\
 d(\nu+p\theta)&=d(\nu)d(\theta)
       &&\text{if $\nu$ is $p$-restricted.}
\end{aligned}
$$
For the first inequality the sum of the two highest weights occurs in the tensor product and all other weights are below it in dominance order. Thus a composition factor has that highest weight. No semisimplicity of the tensor product is required. The second equality follows from the tensor product of $L(\nu)$ with the Frobenius twist of $L(\theta)$.

**Lemma.** Let $\lambda=\sum_i a_i\omega_i$ with $0\le a_i<p$. For any subset $I$ of the simple roots let $\lambda_I=\sum_{i\in I}a_i\omega_i$. Then
$$
              d(\lambda_I)\le d(\lambda)^{C_p},
              \qquad C_p=(p-1)^{2(p-1)}.
$$
In particular in characteristic two there is no dimension increase.

**Proof.** If $a_j=p-1$ then
$$
d(\lambda-(p-1)\omega_j)\,d(\omega_j)
=d(\lambda+\omega_j)
\le d(\lambda)\,d(\omega_j).
$$
Cancelling the positive factor shows that any number of coordinates with coefficient $p-1$ can be removed successively without increasing dimension.

For $1\le t\le p-1$ let $[t\lambda]_p$ be obtained by reducing the individual coefficients to $0,\ldots,p-1$. Steinberg's formula and the sum inequality give
$$
 d([t\lambda]_p)\le d(t\lambda)\le d(\lambda)^t .
$$
To erase all unwanted coordinates with a particular nonzero coefficient $a$, choose $t$ with $ta\equiv -1\bmod p$. Replace $\lambda$ by $[t\lambda]_p$, erase the indicated coordinates by the first step, and apply the inverse multiplier modulo $p$ in the same way. This restores every untouched coefficient. The total exponent cost of this stage is at most $(p-1)^2$, regardless of the number erased. There are at most $p-1$ stages. This proves the lemma.

## 3. Tensor products of bounded intermediate dimension

Fix one factor and abbreviate $E=E_i$, $Q=p^f=|E|$, $r=r_i$, $m=\dim_E V_i$. Put $N=Q^m$. We first work over the algebraic closure.

For $\mathrm{SL}_r(E)$ with $r\ge2$ or $\mathrm{Sp}_{2r}(E)$, the finite-group restriction theorem of Steinberg [1, §2], [2, §13] states that the irreducibles in defining characteristic are exactly the restrictions of $L(\lambda)$ for all $Q$-restricted weights, once each. In particular there are at most $Q^m$ of them. A $Q$-restricted weight is a sum $\sum_{j=0}^{f-1}p^j\lambda_j$ with each $\lambda_j$ $p$-restricted. The corresponding module is a tensor product of the Frobenius twists of the $L(\lambda_j)$.

Write $V$ for the natural representation after scalar extension. Each $L(\omega_j)$ occurs as a composition factor of $\bigwedge^j V$, with the exterior index running up to $r-1$ in the special linear case and $r$ in the symplectic case. For type A this follows from the highest exterior vector. For type C take the first $j$ positive weight vectors of a symplectic basis. Their wedge has weight $\epsilon_1+\cdots+\epsilon_j=\omega_j$, and no larger weight occurs, since exterior weights are sums of distinct choices from $\pm\epsilon_i$. Thus the required factor occurs also in characteristic two.

Consider a desired simple module of dimension at most $h$, with $h\ge1$. Each digit module has dimension at most $h$. For a digit $\lambda_j=\sum a_i\omega_i$, build each $L(a_i\omega_i)$ by successively tensoring with $L(\omega_i)$ and retaining the highest-weight composition factor. These intermediate dimensions are at most $2^{m(p-1)}$, since every exterior power has dimension at most $2^m$. Then add the complete nonzero coordinates one at a time, taking the highest-weight factor at each step. Each partial sum is a coordinate deletion of the final digit, so its dimension is at most $h^{C_p}$ by Section 2. All weights in these steps are restricted, and the factors still occur as simple composition factors on restriction to the finite group. Perform the same construction on the required Frobenius twists of the natural space. Finally tensor the finished digit modules. All partial products of their dimensions are at most $h$. Thus every required intermediate simple module has dimension bounded by
$$
                         B=\max(h^{C_p},2^{mp}).
$$
The same conclusion applies to general linear groups as follows. Each of the special linear simples extends to a general linear simple by using the polynomial highest weight with last coordinate zero and successive differences given by its fundamental-weight coefficients. Indeed the algebraic general linear group is generated over $\overline k$ by scalars and the special linear group. The simple polynomial module restricts to the indicated simple algebraic special linear module, and then to its simple finite-group restriction. The exterior and tensor constructions just given work with these polynomial representatives. Addition of the weights preserves the last coordinate zero.

Every finite general linear simple is such an extension tensored by a determinant character. To see this choose a simple special linear submodule of its restriction, and denote its extension by $S$. The nonzero space of special linear homomorphisms from $S$ into the given module carries the induced action of the cyclic determinant quotient. An eigenvector supplies an intertwiner from a determinant twist of $S$ into the given module, necessarily an isomorphism. Consequently there are at most $(Q-1)Q^{r-1}\le N$ simple classes. The determinant line is the top exterior power, and its powers have dimension one. For $r=1$ use just these powers or the trivial module as appropriate.

The field $E$ splits the finite groups here. For clarity, the above labels give simple classes fixed by $Q$-power Frobenius. For the split groups this follows by applying Frobenius to the highest-weight constructions over $\overline k$ with the standard split torus and positive roots, which preserves their highest weights, and then restricting to the $E$-points. The determinant twists are also defined over $E$. Equivalently one can take the simple head of a split highest-weight construction over $E$ using the unique maximal proper submodule of the Weyl module. To pass from invariant classes to a splitting field, the semisimple quotient of the finite group algebra over $E$ is a product of matrix rings over finite extensions. Each extension of degree $a$ gives $a$ absolutely simple factors over $\overline k$ permuted transitively by Frobenius, by separability and the finite division ring theorem. Since the classes are fixed, all $a$ are one. Thus all the occurrences above are valid over $E$ itself.

## 4. Computing and imposing the simple actions

The following implements Section 3 without computing any highest weights. Let $h=\max(1,\dim_k U)$. All calculations with one factor are over its own $E$.

For finite-dimensional matrix modules given by generator matrices, we use deterministic composition series computation over finite fields of fixed characteristic. Here are details of the algorithmic input. Generate the unital matrix algebra by taking linear spans and multiplying by the generators until stable. Compute its radical and matrix-algebra quotient with explicit preimages by [3, Theorem 18], deterministic in time polynomial in the dimension, the logarithm of the field size and $p$. On the successive layers of the radical filtration, split by the central idempotents of the quotient. For a matrix factor over a finite extension, the first diagonal idempotent selects the multiplicity space over that extension. Use a basis there and the first column of matrix units to split into simple modules. Lifting the resulting flags gives the desired composition series. Two simple modules are isomorphic exactly when the linear intertwining equations have a nonzero solution, which then gives an isomorphism.

Introduce the natural space with a free $E$-linear change of basis $g$. In the special linear case pin an orientation vector of the top exterior power. In the symplectic case prescribe the standard nondegenerate alternating form. Thus the allowed maps are precisely the given group. The reasoning uses systems of linear and bilinear maps, implemented as follows.

* Construct the exterior powers successively by the surjections $V\otimes\bigwedge^{i-1}V\to\bigwedge^i V$ on the natural space $V$. Intertwining their bilinear maps forces the exterior actions because products span the codomain.
* A Frobenius twist by $p$ of a module of dimension $b$ is realized inside its symmetric power of degree $p$. Use the successive multiplication maps to impose the symmetric-power actions, then the inclusion of the span of the $p$-th powers of basis vectors. In characteristic $p$ the induced matrix on this subspace is the entrywise $p$-power of the original one. Iterate on the new $b$-dimensional space to obtain the required $f$ twists of the natural module. Each step costs polynomial size since $p$ is fixed.
* A tensor product uses its universal bilinear map. For a computed subquotient $A/B'$ of a module $M$ include the subspace maps $B'\hookrightarrow A\hookrightarrow M$ and the quotient $A\to A/B'$. These force the subquotient action. All subspaces used are invariant under the given group, so every $g$ still extends.

Start with the trivial representation and the simple composition factors of the indicated twisted exterior powers, retaining one representative of each isomorphism class of dimension at most $B$. Repeatedly take pairs of retained representatives, including identical pairs, decompose their tensor product and insert every new simple class of dimension at most $B$. Record a construction with the indicated maps on first insertion. Stop upon closure. By Section 3 every desired simple occurs. There are at most $N$ insertions and products have dimension at most $B^2$. Each pair need only be processed once. Constructions form a directed acyclic list of shared spaces, with repeated use of the same space allowed. This prevents any expansion into an exponentially large tensor power.

All these maps have realizations over $k$. View $E$ as a based $k$-space fixed pointwise by marking a basis, and include scalar multiplication $E\times M\to M$ on every $E$-space. This forces $E$-linearity. All specified $E$-bilinear maps are also $k$-bilinear. No Frobenius on $E$ itself needs to be a $k$-linear map.

## 5. From simple actions to the original module

Compute a composition series of $U$ over $k$ for the given generators of $H$. The normal $p$-subgroup acts trivially on each simple quotient $S$. Indeed every nonzero module of a finite $p$-group in characteristic $p$ has a fixed vector, by induction using a central element of order $p$ and its nonzero fixed subspace. Normality makes the full fixed subspace an $H$-submodule. Thus $S$ carries the product action of the $G_i$ via the supplied lifts.

Fix $S$ and one factor $G_i$. Its restriction to this factor is semisimple over $k$. The sum of the simple submodules of the restriction is nonzero and invariant under the entire product by commutation. Simplicity of $S$ makes that sum all of $S$. Scalar extension to $E_i$ preserves semisimplicity since finite fields are perfect, as is also seen from the split matrix factors of a semisimple algebra after scalar extension.

Take a private copy $S_i$ of the based $k$-space $S$, to carry just the $i$-th action $\rho_i(g_i)$. Split $E_i\otimes_k S_i$ as a sum of simple modules by the algorithm above. Each has $E_i$-dimension at most $h$, hence appears in the list for $G_i$. Compute intertwining identifications with the corresponding listed modules, and include the resulting maps from these listed modules into $E_i\otimes_k S_i$. Their images span the space. Include the bilinear map $E_i\times S_i\to E_i\otimes_k S_i$. Thus the action on $S_i$ is uniquely the required factor action. It exists since the original factor action was over $k$.

We now force the product of those actions on the common space $S$. This step avoids any common splitting field for different factors. In $\operatorname{End}_k(S)$ compute
$$
 A_i=\operatorname{span}_k \rho_i(G_i),
 \qquad A_{\le j}=\operatorname{span}_k(A_1\cdots A_j)
$$
by generating the individual algebras and taking successive spans of products. The algebras for different factors commute elementwise. Include every column map $A_i\to S_i$ in the chosen basis. They force left multiplication by $\rho_i(g_i)$ on $A_i$, since together the columns are injective. Use the bilinear multiplication maps
$$
               A_{\le j}\times A_{j+1}\longrightarrow A_{\le j+1}.
$$
The images span the outputs, and commutation guarantees that the forced action on each output is left multiplication by $\rho_1(g_1)\cdots\rho_{j+1}(g_{j+1})$. Finally take the column maps of the last algebra to $S$. Their images span $S$ since the identity matrix belongs to the algebra. This imposes the required product action on $S$. Every intermediate algebra has dimension at most $h^2$. For an empty product pin $S$ pointwise.

Use the same natural action variables $g_i$ across all the composition factors $S$. Include the inclusions and quotient maps of the composition series of $U$, identifying its quotients with these $S$. Every $\rho(x)$ for $x\in H$ extends, and every admitted map of $U$ has determinant equal to the product of the induced determinants on the successive quotients. Off-diagonal maps between the layers do not enter this determinant.

## 6. The determinant line

The character $\det_k\rho$ kills $P$. It therefore factors through the product of the $G_i$ and is a product of characters of the individual factors. Every character into $k^\times$ kills all $p$-elements. The special linear group is generated by elementary transvections by Gaussian elimination. The symplectic group is likewise generated by symplectic transvections. For the latter, maps of the form $x\mapsto x+c\langle x,v\rangle v$ take any nonzero vector to any other using at most two such maps. If the vectors pair nontrivially use their difference for $v$. Otherwise pass through a vector outside the union of their two orthogonal hyperplanes. Having fixed the first basis vector $e$, the same argument fixes its mate by using transvections in $e^\perp$. More explicitly for mates $u,u'$ with $\langle e,u\rangle=\langle e,u'\rangle=1$, use $v=u'-u$ when $\langle u,u'\rangle\ne0$, and otherwise pass through $u+e$, which pairs nontrivially with both. Then induct on the orthogonal complement of the fixed pair. All these transvections have order dividing $p$. Thus the special linear and symplectic factors have trivial contribution, also in the small fields.

For a general linear factor the character has the form $(\det_E g)^b$ valued in $k^\times\subseteq E^\times$. Evaluate $\det_k\rho$ on the supplied lift of $\operatorname{diag}(\xi,1,\ldots,1)$, and find $0\le b<Q-1$ by listing the powers of $\xi$ in $E$. The enumeration costs at most $Q\le N$ operations. The top exterior line of the natural representation carries $\det_E g$. Use tensor products over $E$ to impose its $b$-th power, with the trivial line for $b=0$. In the chosen basis of this $E$-line, include the $k$-line generated by the basis vector. Its action is the desired $k$-valued character because the power always belongs to $k^\times$. Multiply the resulting $k$-lines in order using bilinear tensor products, with the trivial pinned line for an empty product. This defines $D$ and proves both properties of the determinant test by Section 5.

## 7. A single ordinary comparison

For a chosen set $b\,\rho(H)\,a^{-1}$ in a mode, put the same test on the two sides. Link $U$ to the original mode by $a$ on the source and $b$ on the target. For a desired mode determinant $\delta$ mark the vector $1$ of $D$ on the source and the vector $\delta\det(a)/\det(b)$ on the target. Every admitted comparison now has the correct determinant in the original bases. Every map with that determinant in the specified set extends. Use the three tests together with the original tensor. There are polynomially many triples of choices. An empty list gives a fixed negative comparison.

For completeness, here is a disjunction construction and its tensor encoding. Keep space indices, vector and map occurrences, and any grouping nodes as distinct vertices of a colored directed graph. A bounded number of edge types records argument positions, outputs and group membership. Isomorphisms must preserve the graph and act by linear isomorphisms on the indicated spaces intertwining the matched vectors and maps. At first use individual colors for all roles, with the same color on the two corresponding sides. A trilinear tensor can be treated as a bilinear map to a dual space by including a nondegenerate evaluation pairing to a pinned scalar line.

Given comparison pairs $(A,B)$ and $(C,D')$, form the pair of unordered multisets of ordered pairs
$$
 \{(A,C),(B,D')\},\qquad \{(A,D'),(B,C)\}.
$$
Use a root for each copy with containment edges to its contents, two distinct position types for ordered pairs and identical position types for the outer unordered pair. Take disjoint copies, with matching colors for corresponding roles. The straight matching works exactly if $C\simeq D'$, and the crossed one exactly if $A\simeq B$. Each comparison is used independently. Iterating in a balanced binary tree incurs only polynomial growth, since each level at most doubles the total previous size up to the new roots and edges.

To encode the resulting graph with its spaces, take the coordinate algebra $k^I$ of all indices with its multiplication. Its primitive idempotents are the individual index vectors, so algebra comparisons are permutations. Include the adjacency operators for the edge types and the map sending each index vector to its color vector in a pinned color space. Pin the color space by a single nilpotent shift of its ordered basis and the first vector. Make the direct sum of all indexed spaces a module for $k^I$ by the coordinate projections. This forces a linear comparison on each matched space. For each arity and position, including outputs, form a further direct sum of copies of the appropriate spaces indexed by the corresponding map occurrences. The projection action of $k^I$ now uses the idempotents for the occurrences. Include the linear map adding those copies into the original sum by their tautological identifications. On each individual copy this forces the same map as at the underlying space. Finally include the direct sum of the maps of each arity, with zero mixed terms in the bilinear case, and the vector of all vector occurrences. These constraints enforce precisely the comparison just described, in both directions.

The resulting list uses a constant number of spaces and tensors of order at most three, including duals for input positions. By [4, Theorem 4.1] it reduces in deterministic polynomial time to a single ordinary three-tensor isomorphism instance over $k$. This proves the consequence. The argument does not produce such covers for arbitrary tensors.

## 8. Removing the field-size bound, and all size bounds in symplectic type

**Stronger theorem with root generators.** Keep the quotient and action hypotheses of Section 1. In the input include lifts and natural matrices for all positive and negative root subgroups on an $\mathbb F_p$-basis of the corresponding $E$, in standard split coordinates. For general linear groups these are the root subgroups of the special linear subgroup. In this version we need no specified multiplicative generator. Then the construction takes deterministic time polynomial in the input length and
$$
                    \sum_{i\text{ of general or special linear type}} 2^{r_i}.
$$
In particular there is no point-count term at all for symplectic factors. Arbitrary extension fields are given by bases and arithmetic over $k$.

We replace the closure enumeration in Section 4 by direct recovery of the simple labels. We will also change the treatment of general linear determinant twists, so no multiplicative-group exponent has to be recovered from an unknown character.

### 8.1 Reading one digit by additive translations

Work first on a simple module over $E$ for $\mathrm{SL}_r(E)$ or $\mathrm{Sp}_{2r}(E)$. We may assume positive Lie rank. The simultaneous fixed space of the positive root subgroups is the highest-weight line by [2, §13, Theorems 44 and 46]. It is computed by linear equations on the supplied additive generators. Choose a nonzero vector $v$ there. For a simple root $\alpha$ write
$$
        \langle\lambda,\alpha^\vee\rangle=\sum_{j=0}^{f-1}a_j p^j,
                       \qquad 0\le a_j<p .
$$
Let $X(u)=X_{-\alpha}(u)$ for $u\in E$. The scalar functions on $E$ obtained by applying all linear functionals to $X(u)v$ have basis
$$
                u^n,\qquad n=\sum_j b_j p^j,\quad 0\le b_j\le a_j.  \tag{1}
$$

Indeed work first over the algebraic closure. In the $j$-th restricted digit module the algebraic rank-one group for $\alpha$ acts on the cyclic module of the highest vector with highest weight $a_j$. This cyclic module is the simple $\mathrm{SL}_2$ module $\operatorname{Sym}^{a_j}$ of its natural representation. It is a nonzero quotient of the rank-one Weyl module of that weight, which is already simple for $a_j<p$. This last fact also follows from the monomial basis of binary forms, since all the relevant binomial coefficients are nonzero. Thus the lowering root acting on the highest vector has independent vector coefficients at powers $0,\ldots,a_j$. Taking the twisted tensor product gives independent vector coefficients at exactly the exponents of (1). The powers are independent as functions on $E$, since the largest exponent is at most $Q-1$. Equality of the two function spaces descends to $E$ by linear algebra.

Form the cyclic space $M$ generated by $v$ under the negative root subgroup, by closing under the given additive generators. For $1\le t<p$, consider the space of polynomials in $Z$ of degree at most $t$, with the action $P(Z)\mapsto P(Z+u^{p^j})$. Test by linear equations whether there is a homomorphism from $M$ to this translation module carrying $v$ to $Z^t$. This is equivalent to $a_j\ge t$. Necessity follows on taking the constant term, which must give $u^{tp^j}$ in (1). For sufficiency every coefficient of $(Z+u^{p^j})^t$ belongs to (1). Therefore the assignment $X(u)v\mapsto(Z+u^{p^j})^t$ respects every linear relation among the orbit vectors. It intertwines translations by the additive group law. The test only uses generators and $p$-power arithmetic in $E$. Doing this for all $t,j,\alpha$ recovers the highest weight.

### 8.2 Building only the required factors

Apply this procedure to the simple direct summands of the individual restrictions $E_i\otimes_k S_i$ in Section 5. For a general linear factor first restrict its simple summands to the special linear group. They remain simple by Section 3. Build each required special linear or symplectic simple separately following the weight additions of Section 3, starting with just the relevant fundamental indices. At a step decompose the product or exterior power by Section 4 and test the labels of its simple factors by Section 8.1. Choose one with the requested label. Build a digit before twisting it, then apply the iterated symmetric-power construction directly to that finished digit. Combine digits in order. The intended label is known at every step. A final linear intertwiner identifies the resulting module with the required one. These are polynomially many steps in the ranks and extension degrees.

For type C there is an important improvement to the bound $B$. If the $i$-th coefficient of some digit is positive, the Weyl orbit of that digit's highest weight has size at least
$$
                          2^i\binom ri .
$$
In decreasing nonnegative signed-permutation coordinates there is a strict drop after coordinate $i$, with the next coordinate taken as zero for $i=r$. The positions of the first $i$ absolute values and their signs can be chosen freely. The distinct orbit weights occur in the module by the algebraic normalizer of the torus. Its dimension is at most $h$ since it is a digit of a module of dimension at most $h$. Moreover
$$
                 \binom{2r}{i}\le (2^i\binom ri)^2 .
$$
To see this, view the $2r$ positions as two copies of $r$ positions. In either copy any subset of size at most $i$ lies in some $i$-element subset, giving at most $2^i\binom ri$ possibilities per copy. All earlier exterior powers are no bigger, since $i\le r$. Thus the required exterior dimensions are at most $h^2$, and the intermediate bounds of Section 3 become $\max(h^{C_p},h^{2p})$. Twisting a finished digit uses symmetric powers of degree at most the fixed $p$ on a space of dimension at most $h$. The symplectic form itself enforces the correct natural group. This proves polynomial cost without bounding the rank. In type A the bound $2^{r}$ covers the exterior powers, including the top exterior power for determinant conditions.

### 8.3 General linear twists without a field enumeration

For each general linear factor use a free natural $\mathrm{GL}_r(E)$ action. Build the extension of each required restricted simple with polynomial highest weight of last coordinate zero, as in Section 3. In an exterior power use the standard highest wedge, and at addition of two weights take the tensor of the model highest vectors. Compute the cyclic span of this vector under the finite special linear group by closure under its generators. This span is stable under the full general linear group, because the diagonal torus preserves the highest line and normalizes the special linear group.

Compute the semisimple head of that span for the full finite general linear group, by quotienting by the image of the radical of the acting algebra as in Section 4. Among its simple summands choose one with the desired special linear label by Section 8.1. To see that one exists, the algebraic cyclic module of the given vector has the desired simple highest-weight quotient. Its quotient map on the finite cyclic span is still onto since the highest vector survives and the finite restriction is simple. This argument is valid after scalar extension, which suffices since $E$ splits the finite group. Every summand of the head receives the generating vector nontrivially, so the chosen one has the correct torus character on its highest line. Together with its special linear label this singles out the desired determinant twist. Indeed different twists have different characters on $\operatorname{diag}(x,1,\ldots,1)$ as $x$ varies. The procedure never needs to evaluate those characters. This proves correctness inductively, since an intertwining identification with the polynomial model matches the unique highest lines. The Frobenius twists and finished digit products are already simple with their prescribed polynomial extensions.

Now transport this polynomial model to the requested simple summand by a special linear intertwiner. The two general linear actions in these coordinates differ by scalar matrices because for each element their ratio commutes with the absolutely irreducible special linear action. Permit an arbitrary additional scalar $z\in E^\times$ on the model, implemented by tensoring with a free $E$-line. This includes every true action even though the actual scalar character was never determined. For $r=1$ use a trivial polynomial model and a free scalar.

Read the determinant of this enlarged action on an $E$-simple summand of dimension $l$. For the polynomial model of highest weight $\nu=(\nu_1,\ldots,\nu_r)$ its determinant is
$$
          (\det_E g)^{\,l(\sum_j\nu_j)/r}.
$$
Indeed on the algebraic diagonal torus the determinant monomial has equal exponents by coordinate permutations. Their sum is $l\sum_j\nu_j$ by scalar action, proving integrality as well. Elementary unipotents have determinant one. The extra scalar multiplies the result by $z^l$. Both powers have polynomial bit length and are imposed by tensor multiplication on $E$-lines along binary addition chains. Multiply the resulting lines over all simple summands of $E_i\otimes_k S_i$. Its multiplier is in $k^\times$ because the imposed map there is the scalar extension of a $k$-linear map on $S_i$. The included $k$-line on the basis vector thus reads exactly that map's $k$-determinant.

Use these lines separately for each simple layer $S$ and general linear factor. For special linear and symplectic factors use determinant one as in Section 6. The extra general linear scalars cause no error in the product construction. In fact the column maps force every admitted factor map $x_i$ on $S_i$ to preserve $A_i$ by left multiplication, so $x_i=x_i I\in A_i$. Hence the different factor maps still commute, and the map forced on $S$ is their product. All genuine maps extend as before. Multiplying the determinant lines on all layers therefore gives exactly the determinant of the admitted map on $U$. This finishes the stronger theorem.

## References

1. F. Lübeck, [Small degree representations of finite Chevalley groups in defining characteristic](https://doi.org/10.1112/S1461157000000838), §2.
2. R. Steinberg, [Lectures on Chevalley groups](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf), §§12–13.
3. G. Ivanyos and Y. Qiao, [Algorithms based on *-algebras, and their applications to isomorphism of polynomials with one secret, group isomorphism, and polynomial identity testing](https://arxiv.org/abs/1708.03495), Theorem 18.
4. Z. Chen, J. A. Grochow, Y. Qiao, G. Tang and C. Zhang, [On the complexity of isomorphism problems for tensors, groups, and polynomials III: actions by classical groups](https://arxiv.org/abs/2306.03135), Theorem 4.1.
