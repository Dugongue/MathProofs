# Ordered tensor systems in one cube

We work with ordered linear changes of basis over $K=\mathbb F_q$, $Q=q-1$. The field is promised valid and is common to both inputs. Tensor entries are dense. A system consists of named positive-dimensional spaces, and a list of tensors whose factors are named spaces or their duals, with repetitions allowed. A transporter uses one $g_i\in\mathrm{GL}(V_i)$ per name throughout, with $g_i^{-\mathsf T}$ on dual factors. There is no fixed bound on tensor order. Sizes include explicit lists of all occurrences and the dimensions of unused spaces in unary. Compare systems with the same names, dimensions and ordered lists of tensor types. A determinant row is an equation $\chi(g)=\prod_i\det(g_i)^{c_i}=1$. All results on transporter counts apply also to stabilizers.

## Results

All the following transformations are many-one and uniform $\mathrm{TC}^0$ on flat binary presentations. The five reductions below use only field entries copied from the input or constants $0,1$. An additional exterior-power variant in Section 5 uses $-1$ as well. In particular they are deterministic logspace reductions. A cube means a single order-three tensor under three independent groups of the same dimension.

1. **Ordinary systems to one cube.** Every ordinary system reduces to one concise cube of scalar centroid over every extension field. For the GL action the transporter count is multiplied by $Q^2$. For the SL action it is preserved **exactly**, and the transporter correspondence respects composition. Thus even stabilizers as abstract groups are preserved in the latter reduction.
2. **One coupled row to one SL cube.** Over every field one may impose an arbitrary determinant row of polynomially bounded coefficients. The transporter count multiplier is $Q^2$.
3. **Three coupled rows to one SL cube.** The same multiplier works for three rows if $q$ is polynomially bounded, including binary exponents of any bit length by reduction modulo $Q$. Over arbitrary fields it works for polynomially bounded coefficients whenever source symmetries realize all balanced $L$-th powers in row coordinates for some given polynomially bounded $L$. In particular **rectangular SL three-tensors and simultaneous tuples thereof** reduce to concise scalar-centroid SL cubes without any field-size bound.
4. **Arbitrary binary rows on independent modes.** For simultaneous tensors of the same format, arbitrary binary determinant equations reduce to one SL cube when every prime dividing $Q$ divides the dimensions of at most three positions. This includes every rectangular triple over every field. With three positions the multiplier is $Q^2$, and Section 5 gives a count formula for unbounded order.
5. **Arbitrarily many rows without format hypotheses.** With any number of binary-exponent rows over arbitrary fields there is a parsimonious reduction to a system of purely covariant order-three tensors under special-linear groups. All three names in each relation may be required distinct. This result retains shared groups across relations.

The cubes in 2–4 have the same conciseness and centroid properties as in 1. All count multipliers are independent of ranks, including on zero inputs. The first construction gives literal equality of counting functions under substitution for the SL target, hence also equality for every residue and threshold test with the same parameters. These are reductions among unrestricted or specified isomorphism and counting problems. They supply no decision algorithm for the general target.

For context, [Futorny, Grochow and Sergeichuk](https://arxiv.org/abs/1810.09219) encode systems of order at most three by three-dimensional arrays, and [Grochow and Qiao](https://doi.org/10.1137/21M1441110) reduce higher-order tensor isomorphism to order three. The proof below controls the full transporter and its three determinants.

## 1. Encoding the input as a multiplication with named summands

First form a system of bilinear maps $X\times Y\to Z$ with ordinary basis changes satisfying $h_Z B(x,y)=B'(h_Xx,h_Yy)$. Retain every original space. Use a common fixed line $K$ with multiplication $1\cdot1=1$, so its basis change is the identity. A named dual is forced by an evaluation pairing with values in this line. For each input tensor split its ordered list of factors into three consecutive groups. Use the dual of each of the first two groups and the third group itself to regard the array as a bilinear map. Empty products use the fixed line. A product space is forced by bilinear maps $(x,y)\mapsto x\otimes y$ into successive partial product spaces. These maps force the desired changes uniquely by the spanning property of pure tensors. For the first two groups take the product of the individual duals, with the indicated order. The bilinear map equation is precisely the original tensor equation by contraction. Every original transporter extends uniquely, compatibly with composition.

The auxiliary dimensions are polynomial even with arbitrarily many one-dimensional factors. For example, for an array of volume $M$, take the first factor where the running product exceeds $\sqrt M$ as the middle group alone, using all factors as the first group if there is no such factor. The first and last groups have volume at most $\sqrt M$. Within each group multiply all singleton dimensions together first, then accumulate the remaining factors. The former cost at most the length of the list and the latter partial dimensions sum to at most twice the final dimension by geometric growth. Reordering here only reindexes coordinates. More simply, each partial dimension is at most $M$, which alone suffices for polynomial size.

Now make one bilinear multiplication on a direct sum $A$ of individually named blocks. Require transporters to preserve the blocks and multiplication. There is a new unit line with basis $1$, distinct from the earlier fixed line $K$. The rules $1x=x1=x$ include its own square. For each bilinear map $B:X\times Y\to Z$ use a fresh copy $X_B$ and a fresh line $Kt_B$ with rules
$$
t_B^2=t_B,\qquad x t_B=x_B,\qquad x_B y=B(x,y).
$$
Products on unassigned pairs are zero. All ordered pairs used are disjoint even with repeated names in the input. Idempotence fixes $t_B$, the copy map forces the action on $X_B$, and the final product imposes the desired equation. The unit line is fixed pointwise. We have again extended transporters uniquely. No associativity is required.

## 2. Prescribing exponents

Index the three modes by $a=0,1,2$ cyclically. Write $\sigma_0=\sigma_1=1,\ \sigma_2=-1$. We enlarge $A$ by more named summands, still with the same unit and unique extensions once any designated free scalars have been specified. Write $X_i$ for the resulting blocks, $n_i=\dim X_i$, $h_i$ for the restrictions of a block-preserving algebra transporter, and $b$ for the number of blocks.

We shall use integers $k_{a i}\ge2$, distinct over $i$ for each $a$, with $k_{a i}+1\le b^2$. The sums
$$
R=\sum_i k_{a i},\qquad D=\sum_i n_i k_{a i}
$$
will be independent of $a$. Put $N=\sum_i n_i+R+D$. Given three desired integer rows on the original names, we arrange that
$$
\prod_i (\det h_i)^{\sigma_a-\sigma_{a-1} k_{a-1,i}}
=\chi_a(g). \tag{1}
$$
The rows may also include extra free scalar variables by adjoining arbitrary one-dimensional blocks with no nonunit products of their own.

For each preexisting nonunit block $X$ include a chain of four blocks starting with $X$, then three successive duals. Force each dual by its evaluation product with its predecessor into the unit line. Those pairs are fresh. Their maps have alternating determinants $u,u^{-1},u,u^{-1}$, starting with $u=\det h_X$. Add a fifth, pointwise fixed block of the same dimension. To fix any number of new blocks pointwise introduce fresh idempotent lines $Ks,Kt_1,\ldots,Kt_m$ up to the largest dimension needed. Set $s t_j$ equal to the sum of the $j$-th basis vectors of the fixed blocks having such a vector. Since the blocks are named this fixes every displayed vector. All new blocks have the unit products as before. This also allows extra fixed lines and planes.

Let $c_{aX}$ be the desired coefficient, zero for all intermediate spaces. For the five blocks use in mode $a-1$ the values
$$
c,\quad c+G,\quad c+3G,\quad c+2G+w,\quad c+5G-w,
\qquad w=\sigma_{a-1}c_{aX},
$$
where $G=1+\max |c_{aX}|$ (at least one). Use disjoint intervals starting at $c=2+7G j$ for the successive groups numbered from $j=0$. These five values are distinct and their sum is independent of $w$. Their alternating contribution on the four moving blocks gives exactly $c_{aX}$ in (1). Give every remaining fixed block its own common integer in all three modes outside the used intervals. This proves (1) and the sum assertions. Section 4 gives the size and tuning details.


## 3. The trilinear form

Use the three old spaces $A,A,A^*$ in modes $0,1,2$ and the old trilinear form
$$
T(x_0,x_1,x_2)=x_2(x_0 x_1).
$$
Write $X_{ai}$ for the old block in a given mode, thus $X_{2i}=X_i^*$. Add for every $a,i$ two blocks
$$
Z_{ai}=K^{k_{ai}}\text{ in mode }a+2,\qquad
Y_{ai}=(X_{ai}\otimes Z_{ai})^*\text{ in mode }a+1 .
$$
Each mode now has dimension $N$. Use lower-case letters for the corresponding components of the arguments. Let $Z^{(a)}$ denote all the $Z$ blocks in mode $a$. The new form consists of four parts.

* Include $T$ on the three old spaces.
* For each $a,i$ include the pairing $y_{ai}(x_{ai}\otimes z_{ai})$.
* On $Z^{(0)}\times Z^{(1)}\times Z^{(2)}$ put one pure trilinear form on each triple of blocks. For a given block of dimension $k$, enumerate in lexicographic order the $b^2$ pairs of opposite blocks. Its factor in the first $k$ triples runs through its coordinate functionals, its factor in triple $k+1$ is their sum, and all further factors equal the first coordinate functional. Make these choices independently for the three factors in every triple.
* For each mode $a$ include one product of the first coordinate functional on a $Z$ block in that mode and the unit coordinates of the two opposite old spaces. On $A^*$ the unit coordinate means evaluation on $1$. Choose the first $Z$ block with index different from the unit index.

Every coefficient is an input coefficient or $0,1$. In the following argument a trilinear transporter acts on the three arguments and takes the target form back to the source form. For arrays viewed covariantly the three matrices are inverse transposes of these maps. This convention preserves the determinant-one conditions and the direction of composition.

### Intrinsic blocks

In any mode a slice has rank one exactly when its defining vector is a nonzero decomposable element of an individual $Y$ block. Indeed a nonzero $x_{ai}$ gives a submatrix of rank $k_{ai}\ge2$ between $Y_{ai}$ and $Z_{ai}$, unaffected by all other terms. If there is no old component but $z_{ai}\ne0$, the submatrix between $X_{ai}$ and $Y_{ai}$ has rank $n_i$. If at least two $Z$ components in the slice are nonzero, their $X,Y$ submatrices alone already give rank at least two, since the cross blocks there vanish. For a single nonzero $Z$ component the coordinate functionals in the third part ensure a nonzero entry between opposite $Z$ spaces. The mixed blocks between $X_{ai}$ and the opposite $Z$ in the column mode of $Y_{ai}$, and between $Y_{ai}$ and the opposite $Z$ in the row mode of $X_{ai}$, vanish. Thus the rank is at least two even when $n_i=1$. Finally a sum of pure $Y$ components has rank the sum of their matrix ranks by the direct block supports. These checks also show that no nonzero vector has a zero slice, proving conciseness.

Here and below a statement about rank-one elements refers to matrix rank in $X_{ai}^*\otimes Z_{ai}^*$. Their lines in one block form a connected graph under adjacency when representatives of distinct lines sum to rank one. Lines sharing a factor are adjacent and any two can be joined by changing one factor at a time. Different blocks have no such edges. This argument includes $n_i=1$ and $q=2$. The components span exactly the individual $Y$ blocks. The common radicals of the associated slices in the two opposite modes are the kernels of projection to $X_{ai}$ and $Z_{ai}$. Their codimensions recover $n_i$ and $k_{ai}$ in that order. Hence a transporter preserves every $Y$ block individually and induces invertible maps on each old and each $Z$ block quotient. In particular the new $x$ and $z$ coordinates depend only on the corresponding old $x$ and $z$ coordinates. The only possible off-diagonal maps add old or $Z$ vectors to the $Y$ coordinates.

The pairing determines the restriction to $Y_{ai}$ as the inverse transpose of the tensor product of the two induced maps. To test a shear into $Y_{ai}$, evaluate on a pure $X_{ai}$ vector, a pure $Z_{ai}$ vector and an old or $Z$ vector in mode $a+1$. The pairing indexed by $a,i$ is the only pairing that could contribute after the change of variables. A pairing with a different cyclic index would require the remaining old and $Z$ positions in the reverse cyclic order, or two positions of the same kind. The old and all-$Z$ forms vanish on this triple. So do the last mixed terms, since an old unit and its paired $Z$ block never occur together there. Varying the first two vectors kills the tested shear. This proves block diagonality.

### All transporters

On the old spaces let the first two maps be $P_0,P_1$ and the inverse transpose of the third be $P_2$. The equation on the old summands is
$$
P_2(xy)=P_0(x)P_1(y)
$$
with the product on the right in the target. The first two maps act on the unit by scalars $e_0,e_1$. Setting one argument to the unit gives $P_0=e_0 h$, $P_1=e_1 h$, $P_2=e_0e_1 h$ for the same block-preserving algebra isomorphism $h$. The third old map is therefore $e_2 h^{-\mathsf T}$ with $e_0e_1e_2=1$.

On the $Z$ blocks equality on each triple preserves the three specified covector lines by uniqueness of factors of a nonzero pure tensor up to scales. A map preserving all coordinate lines in the dual and their sum line is scalar. The complete set of triples forces this scalar to be common throughout each mode, say $s_a$, with $\prod s_a=1$. The mixed terms give $s_a e_{a+1} e_{a+2}=1$, so $s_a=e_a$. Consequently the map on $Y_{ai}$ is $e_{a+1}$ times the contragredient of the normalized old action on $X_{ai}$ tensored with the identity on the other factor.

Conversely all these choices give transporters with no further conditions. The ordinary transporters are thus precisely the original ones together with two free scales and any explicitly introduced free variables. The parametrization commutes with composition. The three determinants in the argument convention are
$$
d_a=e_a^N \prod_i(\det h_i)^{\sigma_a-\sigma_{a-1}k_{a-1,i}}
=e_a^N\chi_a(g). \tag{2}
$$
Indeed the normalized old action contributes the first exponent, and the contragredient copies in the preceding pairing contribute the second.

The centroid consists of triples $(P,S,R)$ whose actions in their respective arguments give the same form. For an invertible such triple, $(P,S^{-1},I)$ preserves the form. Its third old action being the identity forces $e_2=1$ on the unit and then $h=I$. Thus $P,S$ are scalar, and conciseness gives the same scalar on all three arguments. Over an algebraic closure every centroid element becomes invertible on adding a suitable common scalar. This proves the scalar centroid assertion after every extension.


## 4. Tuning the side in polynomial size

Here are explicit bounds to account for the auxiliary dimensions, the field length and the bit lengths of coefficients. They are deliberately coarse. Let $P\ge10$ dominate the sum of dimensions of the initial blocks in Section 2, the bit length of $q$, $G$, and any required divisor $L$ of $N$. In the ordinary case use $G=L=1$. In the first construction for three rows over small fields take $L=Q$. We give a bound $O(P^6)$ for the side.

Take $B=10^6 P^2$. Include one extra fixed plane and $B$ extra fixed lines as well as the fixed fifth blocks and their idempotent controls. Thus $B\le b\le 2B$. Outside the extra plane and lines there are at most $10P$ dimensions in total. Assign the remaining fixed indices outside the five-block groups consecutive values just above all intervals, below $B$. Give the plane value $2B$ and the extra lines consecutive values $3B+1,\ldots,4B$. The initial side $N_0$ satisfies $N_0\le20 B^2$. The assignments have room to increase the plane value by $v=0$ or $1$ and increase the line values by a total $u\le B^3/4$. Indeed distribute $u$ evenly among the lines and assign any extra ones to the last lines, retaining distinct values and $k_{ai}+1\le B^2$. These changes preserve (1) since the blocks are fixed and increase the common side by $3v+2u$. Thus any increase between $3$ and $B^3/2$ is possible, including one giving any specified divisibility by $L$. Use identical increases in all three modes.

For ordinary transporters with an SL target we instead want $\gcd(N,Q)=1$. There is a prime $\ell\le32P^2$ not dividing $Q$. Indeed if all primes through $2m$, $m=16P^2$, divide $Q$, then $\binom{2m}{m}$ divides $Q^{\lfloor\log_2(2m)\rfloor}$. At each prime the factorial valuation formula gives a sum of at most that many differences of floors, each at most one. But $\binom{2m}{m}\ge2^m$ by the product formula and $P\log_2(2m)<m$, a contradiction. The least power of such an $\ell$ at least $N_0+3$ is at most $32P^2(N_0+3)< B^3/2$, as required. All choices here use tests on polynomially many candidate integers and powers. Whenever more than one choice is valid choose the first in a fixed order, identically for both sides. In particular $P$ is chosen from the common format and constraints alone.

## 5. Reading the determinant equations

For the ordinary system use zero rows and no extra free variables. Section 3 gives the ordinary multiplier $Q^2$. With the side coprime to $Q$, determinant one forces all three scales to equal one. This proves the parsimonious SL assertion, including the isomorphism of stabilizers.

In this parsimonious case the original matrices are literal submatrices of every SL solution in covariant coordinates. Indeed the third covariant matrix on the old block is $e_2^{-1}h=h$. The original names are individually marked inside it. Thus witness recovery requires only coordinate selection. In particular the restriction of ordinary system isomorphism to trivial stabilizers reduces to the same restriction on SL cubes. More generally each bound on the number of transporters survives unchanged. Given an ordinary solution, computing its unique lift here involves duals and inverses. The copying claim concerns the instance map and recovery from an SL solution.


For a single row $\chi$, take two extra free scalar variables $u,v$ as in Section 2 and set
$$
(\chi_0,\chi_1,\chi_2)=(\chi u,v,(uv)^{-1}).
$$
Multiplying (2) shows that an SL transporter implies $\chi=1$. Given any original transporter satisfying the row, all balanced scale triples are possible and $u,v$ are then fixed uniquely by the first two equations. This gives multiplier $Q^2$ over every field without tuning.

For three rows suppose there is a known positive integer $L$ such that the row image of the original ordinary stabilizer contains
$$
B_L=\{(z_0^L,z_1^L,z_2^L):z_a\in K^\times,\ z_0z_1z_2=1\}.
$$
Use the rows unchanged, with $L\mid N$, and no extra variables. For each fixed balanced scale triple, the required transporter row values are in $B_L$. Right composition by an ordinary source automorphism having those values is a bijection from the transporters with all rows one to the transporters with the required values. This includes the empty case. Summing over the scales gives the claimed multiplier. The reduction never needs the source automorphisms themselves. For $L=Q$ the condition is automatic. Zero rows may be used to fill unused positions.

### Rectangular SL triples and shared tuples

Consider tensors on three independent old spaces of dimensions $m_0,m_1,m_2$ with the same three changes throughout the tuple. Put $L=\operatorname{lcm}(m_0,m_1,m_2)$ and $c=(L/m_0,L/m_1,L/m_2)$. This is a primitive integer row. Choose a unimodular matrix $M$ with column sums $c$. Use its rows as determinant equations. Monomials with exponent matrix $M$ define an automorphism of $(K^\times)^3$ by the integer inverse, so the equations are equivalent to all three original determinants being one.

Indeed the balanced scalar actions $\lambda_i I_{m_i}$ with $\prod\lambda_i=1$ fix every input. For each generator direction $L(e_j-e_2)$, $j=0,1$, in the exponent lattice of $B_L$, let
$$
v=L M^{-1}(e_j-e_2).
$$
Each $v_i/m_i$ is integral, and their sum is $c M^{-1}(e_j-e_2)=0$. Taking $\lambda_i=t^{v_i/m_i}$ realizes the desired direction for every $t\in K^\times$. This proves the hypothesis on $B_L$ even when the tuple is deficient or zero.

The entries of $M$ have polynomial magnitude. To see this explicitly, for positive $a,b$ and $d=\gcd(a,b)$ choose $x,y$ with $ax+by=d$ and $|x|,|y|\le a+b$, using a residue representative for $x$ modulo $b/d$. Right multiplication of $(a,b)$ by the determinant-one matrix with columns $(x,y)^{\mathsf T},(-b/d,a/d)^{\mathsf T}$ gives $(d,0)$. Apply this twice to obtain $cU=(1,0,0)$. In $U^{-1}$ replace the first row by that row minus the other two. The result has column sums $c$ and is unimodular. All choices can be made by parallel enumeration with $L\le m_0m_1m_2$.

This argument also works for any further shared tensors on which the same balanced scalar actions act trivially. For instance, the difference between the numbers of primal and dual occurrences may be the same in all three names in each relation.


### An unbounded number of independent SL modes

There is a further reduction over arbitrary fields. Suppose the original tuples have common format $m_1\times\cdots\times m_d$, with one independent group per position. Suppose **each prime dividing $Q$ divides at most three of the dimensions**, counted with multiplicity. No bound on $d$ is needed. As in the three-mode case it suffices that the system has these names and all balanced scalar actions are symmetries. For polynomial size we use $\prod m_i\le\operatorname{poly}(\text{input length})$, automatic for a nonempty dense tuple.

Write
$$
L=\operatorname{lcm}_i m_i,\qquad
f_i=\gcd(m_i,Q),\qquad l=\operatorname{lcm}_i f_i=\gcd(L,Q).
$$
Let $S$ denote the ordinary determinant tuples realized by balanced scalar actions. In multiplicative notation with $x^c=\prod_i x_i^{c_i}$,
$$
x\in S
\quad\Longleftrightarrow\quad
x_i\in (K^\times)^{m_i}\ \text{for all }i,\qquad x^c=1,\quad c_i=L/m_i. \tag{3}
$$
Necessity follows by substitution. Conversely choose $m_i$-th roots of the entries. Their product is an $L$-th root of unity, and the subgroups of $m_i$-th roots jointly generate the subgroup of $L$-th roots by cyclicity. Thus adjustments make the product one. This also gives
$$
|S|=\frac{\prod_i (Q/f_i)}{Q/l}.
$$
Indeed on the product of individual power subgroups the $c$-character has image precisely the $L$-th powers.

We encode membership in $S$ using three monomials. For each prime $p\mid l$ ignore one index of maximum $p$-valuation among the $m_i$, breaking ties by position. The remaining indices divisible by $p$ number at most two. Assign the first to row $r$ and the second to row $s$ as available. For each such assignment of $i$ add
$$
l/p^{\nu_p(f_i)}
$$
to coefficient $i$ in the assigned row. Start both rows at zero. Then
$$
(x^r,x^s,x^{c-r-s})\in B_l
\quad\Longleftrightarrow\quad x\in S . \tag{4}
$$
In fact a triple lies in $B_l$ exactly when its product is one and its first two coordinates are $l$-th powers, by choosing roots of the first two and their reciprocal product for the third. For the proof write $x_i$ as powers of an abstract generator with exponents $z_i$ modulo $Q$. At a prime $p\mid l$, the $l$-power tests on the two rows require precisely divisibility of the assigned $z_i$ by $p^{\nu_p(f_i)}$. Every contribution from a different prime vanishes modulo $p^{\nu_p(l)}$. Let $j$ be the ignored index. In $\sum_i c_i z_i=0\bmod Q$, $c_j$ is a $p$-unit. For every $i\ne j$, the already known divisibility gives
$$
\nu_p(c_i)+\nu_p(f_i)=\nu_p(L)-\nu_p(m_i)+\min(\nu_p(m_i),\nu_p(Q))\ge\nu_p(l).
$$
This recovers the missing divisibility for $z_j$ and proves (4) by (3). The argument also covers $l=1$.

Use $r,s,c-r-s$ in (1). Tune $N$ to satisfy $\gcd(N,Q)=l$ by choosing $N=l\ell^j$ with $\ell$ from Section 4 and the least $j\ge0$ attaining $N\ge N_0+3$. The same bound applies since $l\le P$ upon including $L$ in $P$. By cyclicity $B_N=B_l$. For any ordinary transporter the scales solving (2) therefore exist exactly when its determinant tuple lies in $S$, and their number is $l^2$ when they exist. All determinant fibers over $S$ have the same size as the determinant-one fiber by right composition with balanced scalars. Thus for this choice of rows the output SL transporter count equals
$$
l^2 |S|\cdot |\operatorname{Iso}_{\prod_i\mathrm{SL}_{m_i}}|.
$$
All primes used to form the rows are bounded by the largest dimension. No discrete logarithms or decomposition of a large field group are used in the reduction.


### Removing the row and coefficient bounds

The preceding reductions can encode arbitrary binary equations on proposed determinant values. For each name used in the determinant test, including all positions used in a balanced scalar test, add a new independent line with multiplier $t_i$. Ordinary bilinear maps between lines implement multiplication, inversion and equality exactly. The map $K\times K\to K$ with coefficient one on three named lines forces the output multiplier to be the product of the inputs. Taking the output to be the fixed line forces the inputs to be inverses. A fixed input copies the other multiplier. Thus any list of binary monomial equations on the $t_i$ can be imposed with $O(1)$ additional lines per bit by successive squares and accumulation, with unique intermediate multipliers. The last equality is to the fixed line. This is an ordinary enlarged system prior to Section 2. The remaining determinant tests relate the proposal $t$ to the actual values $\delta_i=\det g_i$ through
$$
x_i=\delta_i/t_i.
$$
Since a line multiplier is itself a determinant, any bounded row in the $x_i$ remains bounded with the same coefficient magnitudes.

* **One named determinant over arbitrary fields, or up to three over polynomial fields.** Impose $x_i=1$ directly by the one-row or three-row theorem. The proposal and internal line maps are forced uniquely. The resulting multiplier for the constrained transporter count is $Q^2$. There is no bound on the number or bit lengths of equations apart from the explicit input size.
* **Three named determinants with balanced scalar symmetry.** Apply the rectangular unimodular rows to $x$. The earlier proof of the balanced-power condition uses only old scalar symmetries. These fix the added independent scalar system pointwise. The same multiplier $Q^2$ thus works over every field and for all binary equations on these determinants.
* **The varying-order criterion.** Use (4) on $x$. Let $C$ be the subgroup of proposed tuples satisfying all the binary rows. For each $t\in C$, the construction counts ordinary transporters with $\delta\in tS$, each with multiplicity $l^2$. For each $s\in S$, transporters with $\delta=ts$ correspond bijectively to those with $\delta=t$ by composing with a scalar symmetry. Hence
  $$
  l^2\sum_{t\in C}\sum_{s\in S}\#\{g\mid \delta(g)=ts\}
  = l^2 |S|\cdot\#\{g\mid \delta(g)\in C\},
  $$
  where $g$ ranges over original transporters. This holds even when many cosets $tS$ coincide. No compatibility between $C$ and $S$ is required.

The scalar proposal method also gives the following enlargement. Allow the additional fixed coefficient $-1$, represented directly by the prime-field residue $p-1$. Names of dimension at most $c\log_2 H$ for fixed $c$ and input length $H$ can be handled **without using any of the three determinant tests**. Indeed adjoin the spaces $\bigwedge^j V$ and bilinear exterior products
$$
V\times\bigwedge^{j-1} V\longrightarrow\bigwedge^j V,\qquad 2\le j\le\dim V .
$$
The starting space is $V$. These products force the induced maps uniquely because elementary wedges span. The final line has multiplier $\det g_V$, already available when $\dim V=1$. Use it directly in the ordinary line equations. The total of the binomial dimensions is at most $2^{\dim V}\le H^c$. Relations can be written even with all tensors dense. Label basis wedges by subset masks and count selected bits for the insertion position and sign. This is a uniform threshold construction in the stated range, including characteristic two.

Consequently when all constrained names are logarithmic one can use the parsimonious ordinary-to-SL reduction and retain exact transporter counts. With one additional large constrained name over arbitrary fields, or up to three over polynomial fields, the multiplier is $Q^2$. The balanced scalar variants extend likewise if their scalar symmetries act trivially on all the other determinant names used in the equations.

## 6. Arbitrarily many binary rows in a shared SL system

Return to the bilinear system in Section 1, before introducing a common multiplication. For each named space $X$ of dimension $n$, including any intermediate space, use two SL spaces of dimension $n+1$ and the two fixed covariant tensors represented by matrices
$$
P=\operatorname{diag}(I_n,0),\qquad R=\operatorname{diag}(0_n,1)
$$
between them. If $M,N'$ are the two changes, then $MP(N')^{\mathsf T}=P$ and $MR(N')^{\mathsf T}=R$. Adding the equations makes $N'=M^{-\mathsf T}$ and the first then makes $M$ block diagonal. Thus precisely
$$
M=\operatorname{diag}(h,\det(h)^{-1}),\qquad
N'=\operatorname{diag}(h^{-\mathsf T},\det(h))
$$
are possible. The first $n$ coordinates now implement a primal and a dual action and the last coordinates carry the two inverse determinant characters. Encode a bilinear map on the two dual ports and the primal output port with zeros on all extra slices. This takes place only after the order has been reduced to three, so the volume increase is at most eightfold. The fixed pair works for deficient maps, unused spaces and zero tensors without free shears.

To implement a scalar wire use the same pair with $n=1$. Its first space has coordinate multipliers $w,w^{-1}$. A nonzero pure coordinate tensor on three lines equates their product to one. Thus a wire $z$ recording the product of $x,y$ is forced by selecting $x,y,z^{-1}$. A copied scalar uses $x,z^{-1}$, and a final check uses one selected coordinate. Negative exponents select the reciprocal input coordinate. Binary repeated squaring, with a fresh copy for a second occurrence, and multiplication of the selected powers use linearly many wires in the bit lengths. An empty row requires no check. Every new wire is forced uniquely once the original transporter is specified.

Use fixed one-dimensional SL spaces to complete any shorter relation to order three. To keep names distinct inside each relation, make a fresh occurrence copy of a port if needed and force equality of the two matrices by the full identity tensor between that copy and the inverse-transpose partner of the original port. This extra relation has two distinct names and can itself be completed by a fixed line. This proves parsimonious reduction for arbitrarily many rows, including simultaneous GL and SL restrictions.

## 7. Uniformity

Take binary $p$ and a monic irreducible polynomial of degree $e$ over $\mathbb F_p$ as field description, coefficient width $\lceil\log_2 p\rceil$ for field elements and an ordinary full binary header for $p$, including $p=2$. Use explicit length and offset fields for lists and dense row-major arrays, with syntactic parameters and sizes included in the input length $H$. Equivalently use padded tables with indicated active ranges. Circuit outputs can be length-delimited with trailing padding. We make no assertion about recognizing invalid field presentations. All uniformity claims here are DLOGTIME uniform.

We use [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9) for integer division and iterated multiplication in $\mathrm{TC}^0$, together with iterated addition. These suffice to compute $q=p^e$, the required remainders, integer powers of polynomially bounded exponent and the flat coordinate conversions. Prefix sums and products are computed independently in parallel by masking outside each interval. Each mixed-radix coordinate is obtained by division by a suffix product followed by a remainder. Reindexing a list of occurrences or reading a specified bit can be done by parallel equality tests and selection. The products for actual tensor dimensions are polynomial, and even a product of polynomially many polynomial-bit integers has polynomially many bits.

For detail on constructing the descriptions, give every occurrence, partial product, bilinear map, copy and block a label consisting of a fixed number of indices into polynomial ranges. The tensor-product chain is specified by successive positions in a list, with adjacency determined by the absence of any intervening selected position. The group split uses prefix products squared and compared with the volume. The powers in Section 6 are indexed by bit position, and accumulation uses successive selected positions ordered by row, term and bit. Only the descriptions of the gates are needed. In particular there is no circuit evaluation of a variable-length sequence of field operations. The block expansion and scalar tests in Sections 1–3 are a constant number of list transformations. At each stage compact the active indices by counting predecessors. The pure factors of the auxiliary form are selected by the rank of a pair in a Cartesian product. Output bits of structural coefficients and of copied entries are selected by their indices and the bit within the coefficient.

All auxiliary choices in Sections 4–5 can be made by polynomial parallel enumeration. Divisors of small dimensions, prime powers through their maximum and primality of candidate small primes can all be tested by integer division. To form $L$ one may simply take the least positive common multiple up to the array volume. Signed row sums, the prime assignments and the two Bézout searches are likewise bounded parallel tests. The promised polynomial bounds are fixed for each reduction. In particular three binary rows over small fields use residues below $Q$ irrespective of their original lengths. In the cube construction the numerical bound on the coefficients actually used in (1) matters. The proposal variant uses this formula only for small coefficients, allowing arbitrarily large binary coefficients in its auxiliary line equations. The shared-system reduction needs no numerical bound or structural hypothesis.

These operations use a constant number of stages of uniform threshold circuits, with polynomial ranges implemented by padded binary indices. No rank, determinant, root extraction or field multiplication is required to write the reduced instances.

### Arithmetic beyond copying

For comparison, over the same variable fields even the product of polynomially many field elements and a single product of two polynomial-size matrices lie in uniform $\mathrm{TC}^0$. Multiply polynomial representatives before reduction. For $t$ polynomials of degree at most $D$ with nonnegative coefficients below $p$, every integer product coefficient is at most $((D+1)p)^t$. Evaluate at a power of two with bit spacing greater than $t(\lceil\log_2(D+1)\rceil+\lceil\log_2 p\rceil+1)$. Integer iterated multiplication and bit extraction now give the polynomial product, followed by coefficient remainders. Sums of such products are equally available.

For a monic divisor $f$ of degree $e$, write $\tilde f=x^e f(1/x)$. For a polynomial dividend of degree at most $d\ge e$, compute the inverse modulo $x^{d-e+1}$ by the truncated geometric sum
$$
\tilde f^{-1}\equiv \sum_{j=0}^{d-e}(1-\tilde f)^j\pmod{x^{d-e+1}}.
$$
Each power uses the preceding parallel multiplication independently. Reversing the dividend with bound $d$, multiplying by the inverse and truncating to the same precision gives the reversed quotient with bound $d-e$, because the reversed remainder vanishes at this precision. Reverse again and subtract the quotient times $f$. For $d<e$ no reduction is necessary. All degrees and bit lengths remain polynomial. This gives the claimed scalar and two-matrix arithmetic. A logarithmic number of such matrix multiplication levels, as in the [Berkowitz determinant algorithm](https://doi.org/10.1016/0020-0190(84)90018-8), yields uniform $\mathrm{TC}^1$ for determinants. The constant-depth statement for a scalar product of many factors does not imply constant depth for an iterated matrix product.

