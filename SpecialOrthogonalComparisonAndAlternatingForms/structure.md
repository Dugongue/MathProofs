# Duality on simple factors and a local index bound for fixed signs

Work over $k=\mathbb F_3$. Diagrams have named based spaces, linear and bilinear maps and vector pins. A comparison is a tuple of invertible maps respecting the data. On an indicated direct sum $X$ of vertices measure the determinant of the induced map, with repetitions allowed. Denote the source automorphism group by $H$. One may include all the measured subquotients as vertices by their inclusions and quotient maps.

The reversal problem asks whether $H$ has a negative element for this measurement. Fixed-sign comparison promises that $H$ has none and asks whether a positive comparison exists. The ordinary comparison may be empty. Write $O_r$ for a sign problem in which the measured vertex has a named symmetric form of radical dimension at most $r$, preserved exactly. In particular $O_0$ is special orthogonal comparison in diagrams. The same names with the fixed-sign promise or in the reversal version will always be specified explicitly.

## 1. The reduction

**Theorem 1.** From any pair one can deterministically construct an ordinary comparison with additional matched sections and a single measured symmetric form. Its comparison set projects bijectively to the old one. Its determinant equals the requested sign up to a known factor in $\{\pm1\}$, equal to one on self-comparisons with the same bases and choices. The radical dimension of the new symmetric form can be taken to be
$$
           r_0=\sum_{\{i,i^*\},\,i\ne i^*}
                 [m_i+m_{i^*}\text{ odd}]\,d_i e_i .
$$
The data are computed by finite-dimensional linear algebra and deterministic finite-algebra algorithms. Here $i$ indexes simple types of a dual-closed matrix algebra, $i^*$ is the dual type, $m_i$ is its composition multiplicity on $X$ and its simple module has dimension $d_i$ over $E_i=\mathbb F_{3^{e_i}}$. Count each pair once. The construction includes the alternative of outputting a certified empty comparison.

In fact the only contributions which may be unknown are the following.

* Each pair occurring in $r_0$ contributes a general linear map of degree $d_i$ over $E_i$.
* Among self-dual types only orthogonal ones of odd $e_i$ and odd $m_i$ need be kept. Each contributes a map preserving a nonsingular symmetric form.

If all the contributing general linear degrees are at most $w$, one can instead take a nonsingular form in cost $2^{O(w)}\operatorname{poly}(N)$, including the cost of writing the new input. If the orthogonal contributions also have degrees at most $w$, ordinary TI decisions suffice within that bound. Here $N$ denotes explicit input size. There is no bound on the number of factors, the extension degrees or the radical filtration length.

The criterion concerns representations supplied by the diagram and its comparison equations. No generators of $H$, comparison matrix, matched composition series or invariant form on $X$ are required as input. The conclusion for logarithmic general linear degrees is a reduction to $O_0$, whose relation to unrestricted ordinary TI remains unsettled. Under the fixed-sign promise the query is itself a fixed-sign query. The automorphism version carries reversal to the corresponding reversal problem.

### A dual-closed matrix algebra for the pair

Adjoin every dual space by evaluation. For a comparison $g$ on the vertices, its action on each dual is inverse transpose. On each side form the sum $V$ of the original vertices and their duals, paired by the orthogonal sum of the standard hyperbolic forms. Write $V'$ for the analogous target sum. On $V\oplus V'$ take the orthogonal sum of the two forms and write $a^*$ for adjoint. Let $p,p'$ project to the two sides. Check the signatures and dimensions first.

Construct a unital algebra $\mathcal A\le\operatorname{End}_k(V\oplus V')$ of two-by-two blocks. Every block is componentwise on the vertex labels, preserving the original and dual labels separately. Include $p,p'$ and take closure under adjoint. Require that every genuine source or target automorphism and every cross-comparison in either direction belongs to its respective corner as a matrix supported there. We use $g$ also for the rectangular block supported in $p'\mathcal A p$ of a cross-comparison. Thus
$$
                    g^*g=p,\qquad gg^*=p'.
$$

Here are deterministic choices for the algebra. Keep the linear arrows as intertwining equations, together with the arrows representing named bilinear forms $B:U\to W^*$ and the transposes on duals. Include identity constraints between any copies that are meant to have the same action. The spaces of all block maps intertwining these systems, with the corresponding equations on both sides, form a unital algebra closed under adjoint. In particular every indicated arrow intertwines **every** block, including noninvertible ones. Extra bilinear data with moving output may be ignored in constructing this algebra, but always remain in the actual comparison.

To tighten the choice, in each corner take first moments of the comparison equations through any fixed degree at least two. Use forward maps on the original and dual vertices as variables, express preservation of evaluations, all arrows and pins by polynomial equations, and include the field equations if desired. Take the linear functionals on polynomials through the chosen degree annihilating each equation times every monomial within the degree limit. Their values on the matrix entries form a linear space of candidate blocks. Genuine evaluations lie in it. Include the linear intertwining equations just described. Generate the algebra by the resulting spaces, their adjoints and $p,p'$. This stays in the initial intertwining algebra because it was already closed. Computing the subspaces and closing the algebra take polynomial time at fixed degree. No correctness claim about individual candidate blocks is needed.

### Matched simple sections

Let $J$ be the Jacobson radical of $\mathcal A$. It is stable under adjoint, since the radical is the largest nilpotent ideal. Obtain an explicit presentation
$$
               \mathcal A/J=\prod_i M_{n_i}(E_i)
$$
by [Rónyai's algorithm as stated by Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). The deterministic version is polynomial at fixed characteristic. Denote the column simple module of block $i$ by $S_i$. Reject ordinary comparison if $p,p'$ have different ranks there, since $g$ and $g^*$ would induce inverse maps on the images. Otherwise $n_i=2d_i$ with $d_i=\dim_{E_i}pS_i=\dim_{E_i}p'S_i$.

Take the $\mathcal A$-module $M=X\oplus X'$ using the chosen vertex labels, duplicating actions on repeated summands. Decompose the successive quotients $J^jM/J^{j+1}M$ into column simples by the given matrix units, and order these summands to refine to a composition series. Explicitly separate the central components and take an $E_i$-basis of the image of the first diagonal matrix unit in each. The other matrix units carry each basis vector to a full set of column coordinates for its simple copy. Lifting the partial sums gives the required filtration. This counts the multiplicities $m_i$. Applying $p$ and $p'$ gives two flags. Every genuine comparison matches them because each term is an $\mathcal A$-submodule and the two cross-maps are inverse on their sides. The action between paired sections of type $i$ is exactly the same matrix
$$
                    g_i:pS_i\longrightarrow p'S_i
$$
in all copies, using the chosen coordinates. Inclusions, projections and the marked coordinate identifications implement these statements with unique induced maps. In particular $m_i$ is also the multiplicity on $X$ over the source corner $p\mathcal A p$. To see this directly, that corner modulo its nilpotent ideal $pJp$ is the product of the $M_{d_i}(E_i)$.

Use the same ordered field basis to expand source and target $E_i$-bases into $k$-bases. Thus field determinants take norms in these coordinates and any additional frame change is counted separately. In adapted bases the sign on $X$ is the product of $(\det_k g_i)^{m_i}$. Multiply by the known ratio of the determinants of the target and source adapted basis matrices to return to the original bases. All even multiplicities disappear. To ensure the self-comparison convention one may choose a source filtration and use identical frames on the two copies whenever the input is a self-pair. More generally the total correction on such a pair must be one if every newly measured map for the identity is written as the identity.

### Dual types and the residual form

For a simple $\mathcal A$-module $S$, its dual has action $(a f)(v)=f(a^*v)$. This defines the involution $i\mapsto i^*$ on simple types, visible on the central factors. A perfect $k$-pairing between $S_i$ and $S_{i^*}$ satisfying
$$
                     B(av,w)=B(v,a^* w)
$$
is found by linear equations. Any nonzero such pairing is perfect by simplicity. Since $p,p'$ are self-adjoint, the pairing restricts perfectly to the two source spaces and to the two target spaces. These restrictions with matrices $B_0,B_1$ satisfy
$$
                     g_i^t B_1 g_{i^*}=B_0
$$
for every genuine comparison. All matrices in this formula use $k$-coordinates.

For a two-element orbit, if both multiplicities are odd the contribution is the known ratio $\det B_0/\det B_1$. If just one is odd keep the corresponding section. This gives precisely $r_0$. For a singleton orbit take a symmetric or alternating part of a nonzero pairing. At least one is nonzero, hence perfect. Prefer an alternating pairing whenever one exists. In this case the sign is
$$
                     \operatorname{Pf}(B_0)/\operatorname{Pf}(B_1)
$$
by the Pfaffian congruence identity. The two nonzero Pfaffians can for example be obtained by alternating Gaussian elimination, tracking the basis determinants. This identity holds in characteristic three by the integral polynomial identity for Pfaffians.

Suppose only a symmetric pairing is available. The involution on the center field $E_i$ must be trivial. Indeed if it acted nontrivially one could choose a nonzero $z$ with $z^*=-z$ by subtracting conjugates, and $B(zv,w)$ would be a perfect alternating pairing. With trivial center action, $B$ comes from an $E_i$-bilinear symmetric form $C$ by trace. To compute it impose
$$
           \operatorname{Tr}_{E_i/k}(a C(v,w))=B(av,w)
               \quad\text{for all }a\in E_i .
$$
Trace duality gives existence and uniqueness. The central adjoint identity gives bilinearity in both variables, and symmetry follows as well. The form is perfect. On the full matrix factor the involution is exactly its adjoint by the same identity. The restrictions $C_0,C_1$ to the two sides are nonsingular. The $E_i$-linear $g_i$ is an isometry of these forms.

If $e_i$ is even, the $k$-determinant is already fixed by
$$
          \det_k g_i
          =(\det_{E_i} g_i)^{(|E_i|-1)/2}
          =\left(\frac{\det C_0}{\det C_1}\right)^{(|E_i|-1)/4}.
$$
The exponents are integers. An inconsistent value can be rejected, since a true comparison gives a sign. For odd $e_i$ keep the section with the symmetric trace form. Call such a simple type orthogonal. In counting the orthogonal contributions below only odd multiplicities and odd field degrees are retained.

Take the direct sum of the retained symmetric spaces and the retained general linear sections, with zero form on the latter. This has radical dimension $r_0$. All markings are respected automatically and their maps are uniquely forced. The discarded factors and all frame changes supply the known correction. To impose the corrected sign one can reflect a target basis, transporting all affected tables. For a zero-dimensional residual sum the answer needs only the ordinary test and the scalar correction. A pinned symmetric line can always be included to realize a requested frame change. In particular a self-pair permits the same choices on both sides by using the known identity comparison to identify both sets of coordinates.

### Paying for natural dimension only

For a small retained degree $d_i$ mark multiplication by an $E_i$-basis in the simple coordinates to express $E_i$-linearity. Adjoin the successive exterior powers over $E_i$, linked by their wedge maps with the natural space. Products span and force every map. Their total $k$-dimension is at most $e_i2^{d_i}$. On the top $E_i$-line we now have multiplication by $u=\det_{E_i}g_i$ in the named bases. To turn this into a sign, use repeated squaring and multiplication of line actions, using the ordinary bilinear multiplication table of $E_i$ at each gate. If two lines act by $v,w$, their output acts by $vw$, uniquely by spanning. An addition chain for $(|E_i|-1)/2$ needs only $O(e_i)$ gates. Mark the $k$-line generated by one in the result. Its induced map is exactly $\det_k g_i$. This line automatically preserves the standard symmetric form on $k$. The same construction works on an orthogonal factor of small natural degree.

Replacing all general linear contributions this way gives a nonsingular symmetric form on the remaining orthogonal sum with the new lines. If all retained degrees are small, multiply all sign lines down to one and prescribe its action by a pin. These ordinary decision queries use systems of bounded tensor arity. To pass to ordinary three-tensor isomorphism, give each argument occurrence a separate copy linked to its space by an identity arrow. Pack the bilinear arrows on disjoint ports into a direct sum, and mark summand projections and the linear arrows by an indexed family of operators. A shift and the first basis vector fix the index space pointwise. Pins use a fixed line. This is a bounded signature to which [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14) applies. All steps have the stated cost. $\square$

### Exact intermediate problems

The restriction $r_0\le r$ on the dual-closed construction using the named linear arrows and forms is equivalent to $O_r$ under polynomial-time reductions, with nondecreasing size bound $r$ and ordinary padding allowed. One direction is Theorem 1. For the converse the named symmetric form yields a module homomorphism $X\oplus X'\to X^*\oplus (X')^*$ for the block algebra. Here duality of the module is the one defined by adjoint, since the hyperbolic evaluation identifies each dual label with the dual of its corresponding module. Restrict to the source corner. The form map has kernel dimension at most $r$ there. Its image is a common subquotient of $X$ and its dual. The multiplicities of type $i$ in these two modules are $m_i$ and $m_{i^*}$, so the kernel dimension is at least
$$
              \sum_{\{i,i^*\},\,i\ne i^*}|m_i-m_{i^*}|\,d_i e_i
              \ \ge\ r_0 .
$$
This gives the converse including on the fixed-sign promise. On an empty comparison one may first reject matching-dimension or rank failures in the construction. Equivalently define the restriction to accept such certified failures as admissible negative instances. The same argument on the source alone applies to reversal.

In particular the family with all contributing general linear degrees at most $O(\log N)$ is equivalent to $O_0$ because the named nonsingular case has none. This still permits arbitrarily many unbounded orthogonal sections. The criterion also allows large paired types of identical parity even when their multiplicities do not agree.

## 2. A local two-part bound including orthogonal types

Use the source corner $R=p\mathcal A p$, its congruence ideal $I=pJp$, and the group
$$
           G=\{a\in R^\times:a^*a=p\}.
$$
This group acts on every original vertex. The adjoint condition says that its actions on the dual vertices are forced by those on the original vertices. The actual automorphism group $H$ is precisely the subgroup satisfying the original table equations. In particular $H\le G$. For this result the algebra must cover **all** vertices and the equations must have arity at most three.

The image of $G$ modulo $I$ is the full group of isometries in the quotient with involution. Its kernel has odd order as a subgroup of $1+I$ with corner identity understood. For surjectivity, lift a quotient isometry to a unit $a$ and set $u=a^*a$. It is self-adjoint in the odd-order group $1+I$. Some power $v$ of $u$ satisfies $v^2=u^{-1}$, and $av$ is an isometric lift. The quotient is a direct product indexed by the involution orbits on simple factors. For a pair of factors swapped by adjoint, one matrix can be chosen freely and the other is forced by the perfect pairing. This gives the factor $\mathrm{GL}_{d_i}(E_i)$. For a retained orthogonal type the group is the full orthogonal group of the $E_i$-form from Section 1. We need no classification of the other factors.

For each retained type or pair $i$, let $G_i\le G$ be the preimage of that **single** group factor with all other factors fixed at the identity. Define the local loss
$$
                    b_i=\nu_2([G_i:G_i\cap H]).
$$
This charges couplings which prevent a movement on that factor alone. The index of the projected image of $H$ in the factor would not suffice.

**Theorem 2.** If the measured sign is trivial on $H$, every contributing factor of Theorem 1 satisfies
$$
  d_i\le 2b_i+1\quad\text{in the general linear case},\qquad
  d_i\le 2b_i+2\quad\text{in the orthogonal case}.
$$
More precisely, if a bound fails there is a reversing automorphism in $H\cap G_i$. In particular, suppose an integer $B$ is promised to bound $b_i$ on each contributing factor of degree larger than $2B+2$. Then a positive sign test, reversal, and fixed-sign comparison reduce to ordinary TI decisions within total cost $2^{O(B)}\operatorname{poly}(N)$. This requires no bound on the sum of the local losses. For fixed-sign comparison it suffices that the local bounds hold on inputs satisfying its promise. The numerical hypothesis here is a promise and is not certified by assigning an arbitrary small value to $B$.

### A diagonal subgroup with disjoint swaps

Fix a contributing factor and abbreviate $d=d_i$, $b=b_i$. Assume the measured sign is trivial on $H\cap G_i$. In a general linear factor take the diagonal torus $T$ whose entries range independently over the cyclic Sylow two-subgroup of $E_i^\times$. Let $W$ be generated by swaps of $\lfloor d/2\rfloor$ disjoint pairs of positions. On an orthogonal factor use an orthogonal basis and take all diagonal signs as $T$. By scaling basis vectors the nonzero norms take at most two values, so at least $(d-2)/2$ disjoint equal-norm pairs can be swapped. Use the elementary abelian group $W$ of these disjoint swaps. In either case write $s=\dim_{\mathbb F_2}W$.

The signed action of $T$ on $X$ is nontrivial in **each** of its $d$ coordinates. For a general linear factor a generator of the cyclic Sylow subgroup has norm $-1$, and the two multiplicities sum to an odd number. For an orthogonal sign change, $e_i$ and $m_i$ are both odd. These statements follow from the composition series and so hold for every lift. The character in question is the determinant sign, regarded as a character into the multiplicative group of the algebraic closure.

The two-group $T\rtimes W$ lifts isomorphically to a two-subgroup of $G_i$ by taking a Sylow two-subgroup of its preimage, since the kernel is odd. Conjugate the lift inside $G_i$ into a Sylow two-subgroup containing a Sylow two-subgroup of $H\cap G_i$. This just changes all the coordinates by conjugacy. For the aligned group, identified abstractly with $T\rtimes W$, put
$$
             L=(T\rtimes W)\cap H,\qquad U=L\cap T,\qquad
             P=\operatorname{im}(L\to W).
$$
By the Sylow orders and the coset injection into the larger two-group,
$$
               [T\rtimes W:L]=[T:U]\,2^{s-\dim P}\le2^b .       \tag{1}
$$
No assertion that the displayed monomial group is itself Sylow is needed.

### How many independent swaps can survive?

Let $C$ be the character subgroup annihilating $U$ in $\widehat T$. Then $|C|=[T:U]$. Identify characters with exponent vectors, one per coordinate, in $\mathbb Z/2^a\mathbb Z$ for the common coordinate order $2^a$. Three facts hold.

1. $C$ is invariant under the pair swaps in $P$, since $L$ normalizes $U$ and conjugation on $T$ only sees the permutation part.
2. $C$ covers every coordinate, since it contains the determinant character described above.
3. $C$ is generated by vectors with at most three nonzero coordinates.

For the last fact diagonalize the aligned $T$ on the vertex spaces over the algebraic closure. Every weight on one vertex uses at most one coordinate. Indeed the restriction to $T$ splits across composition factors since $T$ has order prime to three. The natural factors after field extension supply single-coordinate weights, their field conjugates or their inverses, and the remaining factors are trivial. In these bases each nonzero entry of a named tensor imposes one weight equation on $T$ involving at most three positions. A pin or a linear map uses fewer. The common kernel is exactly $U$, because all genuine equations on all vertices are being imposed. Finite abelian character duality gives assertion 3.

We claim
$$
                         \log_2 |C|\ \ge\ \dim P .              \tag{2}
$$
This uses the support bound and works over cyclic two-power coordinates without passing to residues modulo two. Partition the $s$ disjoint pairs into sets $B_0,A_0$. In $B_0$ the two entries agree on every vector of $C$. In $A_0$ some vector distinguishes them. For each pair of $B_0$ some generator is nonzero there by coverage. It occupies both coordinates of that pair and hence no other pair of $B_0$, since its support has size at most three. The projection on the union of $B_0$ therefore has size at least $2^{|B_0|}$.

The kernel of this projection contains every difference $w c-c$ for $w\in P$ and $c\in C$. Choose vectors $c_1,\ldots,c_t$ whose distinguished pairs cover $A_0$. Write $A_j$ for the pairs newly distinguished at step $j$, using the first such step for each pair. In adjoining the differences for $c_j$, all earlier differences are zero on $A_j$. The new differences there have at least $2^{\dim(P|_{A_j})}$ distinct restrictions. A swap on a distinguished pair gives a nonzero difference even when it has order two. Thus the logarithm of the kernel size is at least
$$
         \sum_j\dim(P|_{A_j})\ge \dim(P|_{A_0}).
$$
Together with $|B_0|$ this is at least $\dim P$, proving (2).

Combining (1) and (2) gives $b\ge s$, which proves both degree bounds. If a contributing degree exceeds $2B+2$ under the promise, a reversal exists and both comparison signs occur whenever ordinary comparison succeeds. Otherwise Theorem 1 uses only small factors. Reversal in that case is the negative sign test on a self-comparison. This proves Theorem 2. $\square$

### An example of independent losses

Take any number $t$ of disjoint named odd-dimensional spaces of dimension $n\ge3$ and on each pin a nonzero vector. Measure their joint determinant. In forming the envelope retain the original and dual vertices, ignoring the pins only in that overgroup. The isometry group there is $\mathrm{GL}_n(3)^t$. Every local index is the size $3^n-1$ of the nonzero vector orbit, of two-valuation one. The global two-valuation is $t$. Theorem 2 applies uniformly when $t$ grows. This example illustrates the parameters. Reversal is also immediate here by reflecting one complementary vector.

The unresolved situation includes a large general linear factor paired with its dual in the envelope, appearing with unequal parity on the measured space, on which the actual action has a large local loss. The fixed-sign promise alone does not provide a small loss. Restricting the allowed automorphisms to positive sign can be exactly what makes that index large.

## 3. Combining the two primes

The determinant on $X$ reduces to the product on the surviving sections with a known correction by Theorem 1. Write $W_i$ for the underlying ternary space of one such section. Use its nonsingular trace form for an orthogonal type. Define $D_i$ to be the ordinary general linear group on $W_i$ in the unpaired case and the ordinary orthogonal group there in the orthogonal case. For this statement use the **ternary** group, even if the simple module has extra field structure.

**Corollary.** Fix $a\ge1$ and choose an ordered list of surviving sections. At each step consider the projection $P_i$ to the next section of the actual source stabilizer of the preceding section maps fixed pointwise. Suppose
$$
                         \nu_3([D_i:P_i])\le a^2
$$
on the list. For every remaining contributing factor with natural degree greater than $2a+2$, suppose the local two-loss of Theorem 2 is at most $a$. Then the full sign set on $X$ can be found in $3^{O(a)}\operatorname{poly}(N)$ total cost with ordinary TI decisions. The division into the two regimes and the bounds are promised. In particular the conclusion holds if each listed section satisfies the three-bound already for the projection from $H\cap G_i$, which fixes every other section. One can use a hidden flag bound of the corresponding recovery theorem instead at any listed stage.

**Proof.** Check ordinary feasibility first. If an unlisted section has degree greater than $2a+2$, Theorem 2 gives a source reversal, and both signs are possible. Otherwise proceed along the list, applying [orthogonal recovery](algebra.md) or [general linear recovery](../HiddenFlagsAndTensorOrientation/counting.md) as appropriate. At the identity branch each step supplies generators for the next projection. At any feasible cross branch it supplies a projected map, since the source group of that marked comparison is the same pointwise stabilizer. Pin the entire projected matrix and continue.

One can complete each projected generator separately through the rest of the list using just **one** continuation, with the identity for every earlier map. Also complete the initial cross-comparison and the identity branch. At the end test the remaining signs by the small natural degree construction of Theorem 1, accounting for the determinants of all pinned sections and frame changes. The terminal identity branch gives the sign image of the final kernel. At each previous stage, one lift per projected generator together with the next kernel generates the current group. Induction therefore gives the exact sign image on the original source. One cross sign gives the translate. This requires one generator chain, with only a polynomial in the list lengths and output sizes of additional searches. No product of branching factors occurs. $\square$

For example if the surviving unpaired natural degrees are logarithmic and there is just one large ternary orthogonal section, an upper bound $O(\log^2 N)$ on the three-loss in that orthogonal group suffices even when its local two-loss is unbounded. Conversely a large local three-loss can be harmless when the local two-bound forces a reversal. A small individual index on the original projection of every section need not survive pointwise stabilization, which is why the corollary specifies the groups at each step.
