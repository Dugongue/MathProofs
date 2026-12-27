# Moving the radical cut in a balanced product

Work over $k=\mathbb F_3$. Let $\beta:V\times V\to N$ be a symmetric bilinear map with spanning image. We seek the signs on $N$ of actual equivalences $(g,h)$, retaining any further constraints on those equivalences. This includes the single cubic syzygy problem: for $Q\subset S^2 V$ take $N=S^2 V/Q$. If $VQ=S^3V$, $\dim V$ is odd and $\dim N$ even, the two exact sequences in *One cubic kernel suffices for unrestricted ternary orientation* identify the determinant on the cubic syzygies with the determinant on $N$ up to known frame changes.

We give an ordinary tensor isomorphism reduction using the algebra of adjoints. The parameter measures **multiplicities and losses in balanced products**. It does not charge for the sizes of the simple matrix factors or the degrees of their centers. Unlike a decomposition of both input axes followed by the full tensor square, only paired factors ever meet. Distinct depths can use distinct cuts. Even very large paired multiplicities cost nothing in the exponent when both are even and their product survives intact.

## All cuts at a given depth have the same image

First quotient $V$ by the common radical, retaining the original tables in every query. For simplicity still denote the quotient by $V$. Form the algebra
$$
R=\{x\in\operatorname{End}_k(V):\exists x^*,\quad
\beta(xu,v)=\beta(u,x^*v)\}.
$$
The adjoint is unique by nondegeneracy in the common-radical sense, and symmetry gives an involution. Both are determined by linear equations. Every true equivalence induces a star isomorphism by conjugation. Let $J$ be the Jacobson radical, stable under the involution. Set
$$
M_a=J^a V/J^{a+1}V,\qquad N_t=\langle\beta(J^tV,V)\rangle.
$$
For every $a+b=t$,
$$
N_t=\langle\beta(J^a V,J^b V)\rangle.
$$
Indeed moving the second radical power through the pairing gives $(J^b)^*J^a=J^t$ as spans. Raising either index sends the product into $N_{t+1}$. Consequently every cut gives a canonical surjection
$$
M_a^{\rm right}\otimes_{R/J}M_b\longrightarrow N_t/N_{t+1},
\qquad x\cdot r=r^*x.
$$
These balanced spaces are ordinary linear quotients by the spans of the balancing relations. Use the explicit radical and simple matrix quotient algorithm of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495) on the finite algebra over the fixed field.

Write $R/J=\prod_i M_{d_i}(E_i)$ and let $i^*$ denote the partner under the involution. On $M_a$ let $m_{ai}$ count the copies of the natural column module of factor $i$. The piece balanced over factor $i$ is, as a vector space over $E_i$, a tensor product of dimensions
$$
u=m_{a,i^*},\qquad v=m_{b,i}.
$$
In fact the first right module is a sum of row modules and the second left module a sum of column modules. A row tensored over the matrix ring with a column yields just the scalar pairing by the matrix-unit relations. The center on the right module is understood through $*$. This argument works for fixed and exchanged factors, including an involution nontrivial on a center.

After matching the simple factors and their center identifications, the map on this balanced summand in corresponding bases has form $C\otimes D$ on these multiplicity spaces. To see this, the remaining algebra map is conjugation by some $P\in\mathrm{GL}_{d_i}(E_i)$ by Skolem–Noether. The column map is $P$ on the natural factor times a multiplicity map, and the row map uses $P^{-1}$ on the right times the other multiplicity map. The two natural maps cancel exactly under the pairing. No actual implementing matrix needs to be recovered. In particular the multiplicity matrices may be introduced existentially in the ordinary query by tensor-product arrows.

## The cost of a sign

Choose a cut for each $t$, and order its balanced summands. Filter $N_t/N_{t+1}$ by their successive image sums. Use corresponding target order in each matched case. A step is a quotient of the underlying rational space of one $E_i$-tensor product. Its kernel need not be $E_i$-linear. Extend the step and this quotient map from $k$ to $E_i$. The rational domain now splits into Frobenius copies, each of dimension $uv$ over $E_i$. Order the copies by matched embeddings and filter the step by their successive image sums. A resulting jump of dimension $r_j$ is a quotient of one $u$-by-$v$ tensor product. Include zero jumps in the cost formula, but discard an entire rational step when its dimension is zero.

Define
$$
p(u,v)=\max\big(\{0\}\cup\{u:v\text{ odd}\}\cup\{v:u\text{ odd}\}\big),\qquad
b(u,v,(r_j))=\min\{\max_j r_j,\max(uv-\min_j r_j,p(u,v))\}.
$$

**Theorem.** The attainable output signs are recoverable with polynomially many ordinary tensor isomorphism decisions and $2^{O(B)}\operatorname{poly}(L)$ work and query size for input length $L$, where $B$ is the largest rational step cost $b(u,v,(r_j))$ in these filtrations. For fixed source orders one may independently minimize the maximum cost over all cuts at every depth. The method permits any polynomial-size additional original constraints, with all automorphism tests using the corresponding source self-comparison.

There are two options per **whole rational step**. First take exterior determinants directly on all its split jumps at cost at most $2^{\max_j r_j}$ per jump. Multiply the resulting scalars over $E_i$, with the adapted-frame corrections, to get the original rational determinant.

Alternatively use the exact sequence from the entire rational balanced summand to this rational step. Its kernel is filtered over $E_i$ by intersection with the successive partial sums of conjugate copies. The kernel jumps have dimensions $uv-r_j$ by subtracting the ranks of consecutive restrictions. Thus their determinants cost at most $2^{uv-\min_j r_j}$ per jump. The full rational determinant of the balanced summand in aligned frames is
$$
\operatorname{Nm}_{E_i/k}(\det C)^v\operatorname{Nm}_{E_i/k}(\det D)^u .
$$
Only here, **after the norm**, can even powers be discarded. Odd contributions cost $2^{p(u,v)}$ by exterior products on the indicated multiplicity spaces. The rational step sign is the full sign divided by that of its kernel with the fixed change-of-frame correction. These two alternatives give the claimed cost. In particular over the prime field a step of dimension $r$ costs $\min(r,\max(uv-r,p(u,v)))$ in the exponent. Mixing the two options separately on individual extension-field jumps without further justification would not give this parity argument.

All frames can be chosen by linear algebra. For an exact sequence take a kernel basis followed by lifts of the quotient basis, multiplying by the fixed ratio of source and target basis determinants when returning to the original frames. Apply this rule successively also to filtrations, including the original filtration of $N$. For extension steps use the rational basis extended to $E_i$ before refining. The determinant after extension equals the original ternary element. Center identifications between models with different field coordinates are treated as known frame changes.

## Why the decision queries suffice

Use the tensor of evaluation of $R$ on $V$ to force the conjugation action. Include the quotient and its center. Mark primitive central idempotents and Frobenius conjugates of field generators supported on individual factors. For each degree use a common field model. One can use generators in the maximal prime-power degree subfields instead, since these generate each field jointly. In each such subfield choose an element outside the unique maximal proper subfield. The resulting polynomial list is permuted, and fixing its action determines every center identification.

By successive pins find one attainable list match and generators of the projected source action. For each prefix fixed in the source, try every candidate next image and complete each feasible case greedily. These are point-stabilizer transversals. Every question retains the full original diagram. On the identity match, on each projected generator and on the chosen transporter match, test the two output signs using the above determinant construction. Signs in the identity fiber and one lift sign per generator generate the source sign subgroup. Translate by any one transporter sign. This uses no generating list on the full spaces. Failure of ordinary isomorphism gives the empty set.

For clarity, inclusions and quotient arrows force the maps on modules, balances and successive images. A scalar extension is linked by the embeddings against a basis of the extension; linearity over that field is enforced by its basis multiplication operators. After the center match, use two new ports for the multiplicity maps and their bilinear tensor-product map onto the balanced summand in aligned coordinates. Every true transporter admits the required lift by the row-column cancellation, and any lift has the same induced balanced map. On each small space the chain of exterior multiplications starting in degree one forces the top line since the products span. Multiply line scalars by field multiplication. For norm signs multiply Frobenius conjugates using linear cubing and link the resulting scalar to a ternary line by inclusion. Pin only the final product. These fixed-arity diagrams pack by the direct-sum port construction of *Restricting joint signs to arbitrary tensor subquotients* and [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). There are polynomially many cuts to evaluate separately, without enumeration of their combinations.

## A family with cost zero and unbounded multiplicity

Let $U,W$ have even dimensions $u,v\ge2$. On $V=U\oplus W$ take
$$
\beta((x,y),(x',y'))=x\otimes y'+x'\otimes y\in U\otimes W.
$$
The adjoint algebra is the two scalars exchanged by $*$. Indeed evaluating an adjoint pair on two vectors in $U$ forces its off-diagonal blocks from $U$ to $W$ to vanish by choosing independent input vectors. The same holds on $W$. Cross terms then force the two opposite diagonal maps to be equal scalars. Either balanced summand already fills the entire output. Its multiplicities are $u,v$, both even, and the other rational step is zero. Thus the only possible sign information is in the projected permutation and frame changes. The result holds even under extra constraints coupling this product to other tensors, since the independent scalar and factor choices need not themselves lift. When $u=v\equiv2\pmod4$, exchanging the two sides is possible for the unmarked product and has sign $(-1)^{u(u-1)/2}=-1$ on the output. Adding a common radical of dimension congruent to one modulo four places this example in the odd-dimensional cubic domain when $u=v$; all cubics have a factor killed by the product.

The test is not universal. For scalar adjoint algebra with a single large multiplicity and with both image and kernel large, the displayed bound can be exponential. Its gain is the use of balanced images at every available radical cut together with the exact output character, rather than reconstruction of the input maps.
