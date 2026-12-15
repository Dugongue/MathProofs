# Hidden symmetric slices over every finite field

Let $K=\mathbb F_q$ have characteristic $p$, let $V=K^n$, and take $r>0$ independent slices in
$\Gamma^d V=(V^{\otimes d})^{\mathfrak S_d}$ for $d\ge2$. Write $S$ for their span and $T$ for the tensor with these slices in an additional indexing mode. A monomial is the sum of the **distinct** basis words of given multiplicities. This convention matters when the characteristic divides $d!$.

Consider spaces which over an algebraic closure have a monomial basis in some coordinates **and** are spanned by pure tensors. No coordinates or pure tensors need be supplied.

**Theorem.** On dense input over a field given in a polynomial basis there is a deterministic polynomial bit time recognition algorithm for this class, with no restriction on characteristic or order. On acceptance it computes an integer $a$ and a bit $b$ such that for every extension degree $e\ge1$ and grouped power $h\ge1$,

$$
 R_{\mathbb F_{q^e}}(T^{\otimes h})=r^h
 \quad\Longleftrightarrow\quad
 a\mid e\quad\text{and}\quad (b=0\text{ or }q^e\ge d).
$$

Here $R$ is ordinary tensor rank, and each mode is grouped with its corresponding modes in the other copies. The integer $a$ is the order of a permutation on at most $n$ letters. Rejection leaves rank outside the class undecided.

Given an explicit extension in a polynomial basis with the inclusion of $K$, where equality holds, a rank decomposition can also be constructed. With a supplied primitive element of the prime field and the [cyclic root algorithm](Roots.md), this takes polynomial space and deterministic time polynomial in the explicit one-copy input and field presentation times $\exp((2\sqrt6+o(1))\sqrt{\ln p\ln\ln p})$ as $p$ grows. Tensoring specifies the grouped decomposition. Only this constructive bound uses Zhang's estimate, through the root algorithm.

## Recognition by linear algebra

A nonzero pure tensor in the invariant space is a scalar multiple of $v^{\otimes d}$, since interchanging two factors makes them proportional. In monomial coordinates the coefficient at multiplicities $\alpha$ in this power is just $v^\alpha$. In a monomial presentation call a set of coordinates complete if every degree-$d$ monomial on that set belongs to the space. A power belongs exactly when its support is complete. Over an infinite field powers on a complete set span the entire invariant space there, since a polynomial vanishing on every vector is zero. Thus our class consists precisely of hidden monomial spaces in which every allowed monomial has complete support.

Compute by linear equations
$$
 A=\{X\in\operatorname{End}(V)\mid\partial_X S\subseteq S\},
$$
where $\partial_X$ sums the actions in individual slots. Require closure under ordinary multiplication. In hidden coordinates write $i\preceq j$ if replacing one $i$ by $j$ always preserves allowed monomials, including $i=j$. This is transitive by successive replacement. For $i\ne j$ acting on the orbit sum of type $\alpha$ with $\alpha_i>0$, the coefficient of the replacement under $\partial_{E_{ji}}$ is $\alpha_j+1$, by counting which occurrence of $j$ was changed. Different directed replacements have distinct targets. **A forbidden replacement must have $\alpha_j=0$**, because the old support is complete. Its coefficient is therefore one in every characteristic. This proves
$$
 A_{\overline K}=\langle E_{ji}\mid i\preceq j\rangle.
$$
All invertible elements of this algebra preserve $S$ by actual substitution, since all resulting words arise by successive permitted replacements and the result is symmetric. Mutual replacement defines blocks. In a linear extension of their order the algebra is block triangular with full diagonal blocks and full blocks along strict comparisons.

Compute $J=\{x\in A\mid\operatorname{tr}(xy)=0\text{ for all }y\in A\}$ and $Z=Z(A/J)$. Use the trace on $V$. The kernel is an ideal by cyclicity. In the hidden presentation $J$ consists of the strict blocks by pairing against matrix units, and $Z$ has one scalar coordinate per block. These calculations commute with scalar extension. Require $J^n=0$, $1\le m=\dim Z\le n$, and the $q$-power map on $Z$ invertible. The latter test excludes nilpotents, so $Z$ is a product of finite fields by the Chinese remainder theorem.

Lift the inclusion of $Z$ in $A/J$ to a unital algebra map to $A$. Having lifted modulo $J^i$, take a unital linear lift $f$ modulo $J^{i+1}$. Solve for a linear correction in $I=J^i/J^{i+1}$ making it multiplicative and unital. The equations are linear since $I^2=0$. To see consistency, extend scalars to split $Z$ and write $e_j$ for its coordinate idempotents. With $D(x,y)=f(x)f(y)-f(xy)$, multiplication via $f$ on $I$ defines left and right $Z$-actions. Associativity gives
$$
 xD(y,z)-D(xy,z)+D(x,yz)-D(x,y)z=0.
$$
Setting $h(y)=\sum_j e_jD(e_j,y)$ gives $xh(y)-h(xy)+h(x)y=D(x,y)$ by substituting $(e_j,x,y)$ in this identity and using $e_jx=x_j e_j$. Also $h(1)=0$, so $f-h$ works after extension. Linear consistency descends.

Each lifted coordinate idempotent over the algebraic closure projects onto a subspace $V_j$ of the original block dimension. In the hidden presentation its diagonal is identity there and zero elsewhere. Applying the corresponding projector to every original basis column gives a triangular change with identity diagonal belonging to $A^\times$. The recovered blocks therefore give the required presentation in arbitrary bases of the blocks. Frobenius permutes the projectors.

## A test without splitting the center

For every tuple of distinct blocks of length $k\le\min(m,d)$ let $U$ be their sum. Call the tuple complete when $\Gamma^d U\subseteq S_{\overline K}$. Check that the sum of these complete spaces is all of $S_{\overline K}$. This suffices, since in block bases the sum has the desired monomial description. Necessity follows from the support criterion and free replacement within each block. In detail, any monomial on the blocks of an allowed monomial is obtained by first choosing one representative variable per block in its support, using completeness on the representatives, then replacing within blocks.

Here is an implementation over $K$. For a product of finite separable fields the trace pairing of the regular representation is nondegenerate, as seen after splitting. For dual bases $z_i,z_i^*$ the element $\Delta=\sum_i z_i\otimes z_i^*$ becomes the indicator of equal labels, since the coordinate idempotents are self-dual after splitting. In $R=Z^{\otimes k}$ restrict to the summand cut out by $\prod_{i<j}(1-\Delta_{ij})$, using slots $i,j$. This retains ordered distinct tuples. In each slot insert one leg of $\Delta$ and let the other leg act on $V$ by the lifted map. Summing these $k$ operators gives the projector $P$ to $U$ componentwise.

Apply $P^{\otimes d}$ over the retained algebra to the standard monomial basis of $\Gamma^d V$. The resulting columns span $\Gamma^d U$ componentwise because the projector acts identically there. Apply a basis of the annihilator of $S$ to the columns. The common kernel of multiplication in the retained algebra by all resulting entries is precisely the summand for complete tuples. Multiply the original projected columns by a $K$-basis of that kernel and extract every coefficient in a fixed algebra basis. Take the span in the ambient tensor space, accumulating across $k$. After scalar extension this gives exactly the requested sum, since coefficient extraction spans all linear functionals, including the coordinate evaluations after splitting. Check equality with $S$. Set $b=1$ if any complete tuple has $\dim U\ge2$, detectable by testing whether any two-rowed minor of $P$ is nonzero on the complete summand. Otherwise set $b=0$.

Every tuple algebra here has dimension at most $n^d$. The matrices, tensor products over those algebras and linear systems use polynomially many field operations in the dense input size, including when $d$ varies. For $n=1$ return $a=1,b=0$ directly. The $K$-linear $q$-power map on $Z$ permutes the split coordinates up to reversing the action on labels, so its order equals the order $a$ on labels. Indeed each field factor of degree $u$ contributes a cycle of length $u$. Start with $m!$ and divide out each prime repeatedly while the smaller exponent still gives identity on $Z$, testing by matrix powering. All prime factors are at most $m$. This gives $a$ in polynomial bit time without computing the splitting field.

## Descent and the field-size obstruction

If rational powers span after an extension, each allowed monomial occurs with nonzero coefficient in some such power. Its vector has complete block support invariant under the extension Frobenius. Replacing any one occupied label by its Frobenius translate must therefore preserve every allowed monomial containing that label. Iterating around the orbit gives mutual replacement. As the blocks were the mutual replacement classes, all labels are fixed. This includes any unused block, since all unused coordinates are mutually replaceable. Hence $a\mid e$.

When the labels split, take block bases over the extension of size $Q=q^e$. If $b=1$ and $d>Q$, choose coordinates $x,y$ in a complete sum of dimension at least two. Then $(x^Qy-xy^Q)x^{d-Q-1}$ is a nonzero functional on the slice space vanishing on every rational power. Conversely, for $d\le Q$ homogeneous polynomials of degree $d$ are determined by their values on the vector space. Reduce modulo the relations $x_i^Q=x_i$. Distinct degree-$d$ monomials stay distinct, even for $d=Q$ where only pure $Q$th powers change. Reduced polynomials are determined by their values by successive univariate interpolation. Thus powers span each complete space. If $b=0$ only lines are needed at any degree. This proves sharpness on $\Gamma^d K^2$.

For explicit recovery, split the center by separating the eigenvalues of multiplication by each basis element on the successive common eigenspaces of its regular representation. The characteristic polynomials split over the given extension and the factorization consequence of [Roots](Roots.md) supplies their factors. Each final common eigenspace is a coordinate line since the basis separates characters. Project the identity onto each line along the others to recover the idempotents. Use their lifts to find the blocks by linear equations.

In each complete sum choose $\min(Q,d+1)$ distinct values $t_0=0,t_1,\ldots$ by enumerating polynomial basis representations. Use vectors with entries $t_{i_j}$ for $\sum_j i_j\le d$. These nodes determine all reduced monomials of total degree at most $d$. Indeed the products $\prod_j\prod_{u<i_j}(x_j-t_u)$ form a triangular basis with nonzero diagonal evaluation in total-degree order. The number of nodes is at most $\binom{n+d}d\le(n+1)^d$. Select independent powers and solve for the slices. The number of block tuples is polynomial in $n^d$ as well.

Finally the indexing flattening bounds rank below by $r$, with equality exactly for a pure slice basis. Indeed in a length-$r$ expression the $r$ pure tensors across the other slots must span the entire slice space, and conversely the coefficients in a pure basis give such an expression. In a grouped pure element of $S^{\otimes h}$, exchange any two slots at just one copy. Contracting all other copies in each slot independently shows that all nonzero column vectors of the one-copy flattenings in those two slots are proportional. The resulting two-vector tensor is invariant under exchange, with nonzero contractions chosen in the remaining slots. Every grouped factor therefore splits across copies by successive rank-one flattenings, with the same line in each slot of a given copy. Contracting away other copies puts the individual powers in $S$. Conversely all products of such powers work. The pure span dimension consequently raises to the $h$th power, proving the assertion without a symmetry requirement on the decomposition.
