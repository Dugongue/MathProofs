# A fixed periodic matrix preserving distances, topologies and compositions

For Gram matrices on countably many columns use the topology of entrywise convergence and the distance
$$
\Delta(Q,Q')=\sup_{i,j}|Q_{ij}-Q'_{ij}|.
$$
Even on compact sets for the first topology the distance can induce a much finer topology.

**Theorem.** There are an absolute rational $\lambda>0$ and a single translation invariant matrix on $\mathbb Z^2$ with the following property. It has finitely many types per site, nearest-neighbor rows, at most two entries per row and seven per column counting nonzeros, unit column norms and coefficients in $\{0,3,4,5,6,8,10\}/15$. For unit vectors in dimension three the minimum of the supremum of row norms is $1/3$. Fix one pair of columns. For every countable category take a diagram of nonempty compact metrizable spaces $X_p$, each equipped also with a metric $d_p$ of diameter at most one. Then the following are equivalent.

1. The metrics are lower semicontinuous on the respective compact squares. The arrows are continuous for the compact topologies and nonexpansive for the metrics.
2. The objects occur on distinct fibres of the fixed Gram entry among minimizers. The identifications $F_p$ are homeomorphisms satisfying
$$
\Delta(F_p(x),F_p(y))=\lambda d_p(x,y).
$$
Every arrow acts by a reindexing of the columns. These index functions compose strictly in contravariant order and take identities to identities.

More generally allow arbitrary arrow sets with countably many objects. The exact additional requirement in item 1 is that countable families of continuous nonexpansive real functions recover each metric as the supremum of absolute differences, with only countably many pullbacks of each function at each source. For topological arrow spaces with continuous composition one can require pointwise continuity of the index functions in the arrow exactly when those pullbacks can also be required to depend locally constantly on the arrow.

Thus one matrix works for every compact metric space of diameter at most one and every countable diagram of nonexpansive maps. Taking discrete metrics on arbitrary compact metrizable spaces also recovers topological universality for all countable diagrams. The prescribed maps act on the selected fibres and need not preserve the full system outside them.

## Proof

Necessity follows by taking all Gram entries divided by $\lambda$. Each is continuous and nonexpansive. Their differences recover the distance, and their pullbacks are among the corresponding functions at the source. Continuity of selections makes each such pullback locally constant in the arrow.

For sufficiency take the indicated countable families, translating the ranges into $[-1,1]$. In the countable category case these families always exist under item 1 by the compact separation argument of *Exact distances on spaces of rank-three Gram minima*, Section 1, using the [topometric Urysohn lemma](https://arxiv.org/abs/1010.1600). In detail, for each rational $r>0$ the open set of pairs at distance greater than $r$ is covered by open sets on which some continuous nonexpansive real function separates the pair by more than $r$. Take countable subcovers. The functions separate points, hence give topological embeddings by compactness. Add zero for singleton spaces.

We combine the distance construction in that article with *One periodic matrix for every countable diagram, with strictly composable column maps*. Two issues require changes. Long programs can amplify distances if they add input-dependent registers directly. Also, the local calculations repeated on arbitrary data for the sake of column transport must obey the same distance estimates as the actual histories.

### A bounded instruction language

Use the marked square lattice and its code convention from Sections 1–3 of the periodic construction. Keep separate the registers depending only on the word and position from registers depending on the input. All comparison instructions merely impose requirements and have no effect on control. For variable data allow
$$
-x,\qquad (x+y)/2,\qquad xy/2,
$$
copying, zero and one. Each operation sends nonexpansive functions bounded by one to functions with the same two properties. Shifting the separated code is not such an operation, but occurs only in fields constant on a fixed fibre.

These operations still test every weak polynomial inequality over the rationals using a fixed number of work registers. Clear denominators and list the signed monomials with repetitions, say $m$ terms of maximum degree $D$. Ignore the zero polynomial. Compute each monomial from its sign by $D$ successive half-products, padding with factors one. Before incorporating term $i$ for $1\le i\le m$, halve it $i-1$ more times. Average it with the running sum initialized to zero. Its final coefficient is then
$$
2^{-D-(i-1)-(m-i+1)}=2^{-D-m}.
$$
Thus the final sign is correct, and every instruction preserves the required bounds.

As in the periodic construction the input to the tests is $(u,t,y)$, with $u$ the object identifier, $t$ the saved tail code, and $y$ the free sequence. The head moves by scheduled unit steps. All discrete fields can use Boolean indicators. The code, flags, position markers, identifier, defaults and observed scalar at the origin are constant within each marked fibre. Conditional rules on a fixed finite neighborhood use simultaneous polynomial tests with these Boolean indicators. Every scalar field lies in $[-1,1]$.

### Geometry on every local tuple

Use the constants and measurement construction of *Exact distances on spaces of rank-three Gram minima*, Sections 2–4. For **each** scalar field $x$, even the code, store the scaled register $a=\beta\lambda x$. Give it a companion $s$ determined by
$$
s^2(1-a^2/\beta^2)=a^2,\qquad sa\ge0,\qquad |a|\le\beta\lambda .
$$
These tests and all local update tests, after symbolic substitution for $x$, are rational polynomial tests on the small registers. The measured unit and fixed unit of that construction are
$$
T_x=\lambda xD_0+\sqrt{1-\lambda^2 x^2}\,e_3,\qquad D_0=(3/5,4/5,0).
$$
Their inner product reads $\lambda x$. Use this observation for the origin code. It still determines the whole program and its object prefix.

Calculate each polynomial by the small-operand method of that paper, repeating monomials, multiplying from initial signed magnitude $1/16$ and averaging on a balanced tree. All gate outputs used as operands are then bounded by $1/16$. To duplicate a calculation on an arbitrary tuple of data registers, retain their own companions and measuring units. Omit only the final checks of the simulation equations and inequalities on this duplicate. No unsigned square-root choice is left free. It uses the very same families of column functions as the original on a full cube, including any fixed auxiliary units and signed copies. Routing copies already determined units. Explicitly, in both periodic constructions the equality of neighboring units is imposed before scaling by $\|8U-3V\|\le5$, using an opposite copy for the minus sign. These occurrence weights fit the same padding lists.

Here is why the cited distance estimates apply even across different neighborhoods. If every logical scalar is nonexpansive, $a,s$ have Lipschitz constants at most $2\beta\lambda$. Products of small operands and balanced averages do not increase this bound. The incidence gates give all ordinary moving units Lipschitz constant at most $C\beta\lambda$ and absolute product with $D_0$ at most $\rho<1$ for absolute $C,\rho$ independent of the polynomials. This includes the normal used to produce $T_x$. The same estimates hold when an input happens to be constant on the fibre. The remaining construction constants form a fixed finite list apart from measured units. First take $\beta$ small enough that $C\beta<(1-\rho)/4$ as in the cited construction. Then take $\lambda$ so small that
$$
\rho+C\beta+\lambda/\sqrt{1-\lambda^2}<1 .
$$
For a measured unit paired with an ordinary moving unit this bounds the Lipschitz constant of the inner product by $\lambda$, by changing one factor at a time. The finitely many fixed directions other than $\pm D_0$ admit the same estimate after further decreasing $\lambda$, using their own strict gap and zero speed. The directions $\pm D_0$ are exact. Two measured units cost at most $2\lambda(\lambda+\lambda/\sqrt{1-\lambda^2})$, and two ordinary ones at most $2C\beta\lambda$. These suffice for small $\lambda$. Rational constants in polynomial tests are handled by multiplicities, so shrinking $\lambda$ requires no new fixed directions. The sign cycles and singleton padding preserve the estimates and give the stated numerical bounds.

### Choosing the data and the program

Let $a_0$ be the number of logical scalar arguments of the fixed local calculations. At each object build a family of real functions on $X_p\times[0,1]$. Start with the chosen measuring coordinates and all their pullbacks, and include all clipped rational affine functions of the last variable $t$ alone. Close under the bounded data instructions. This is a countable pullback-stable family. For each fixed $t$ all its functions are nonexpansive on $X_p$. Enumerate them in a sequence $y_p(x,t)$ in which each ordered $a_0$-tuple occurs infinitely often in consecutive positions.

Use distinct identifiers $u_p=2^{-j(p)}$ for positive integer indices $j(p)$. Program the lattice to test membership in the closure of
$$
\bigcup_p\{(u_p,t,y_p(x,t)):x\in X_p,\ 0\le t\le1\}.
$$
This uses the bounded instructions on rational balls in finite projections, by the sign calculation above. The remaining code $t_*$ of this program after the object prefix is now fixed. Since each identifier is isolated among identifiers, the successful inputs at $p$ are precisely $y_p(x,t_*)$. Reading them recovers $x$ continuously. Every history and all columns are unique up to the frame. The unmarked all-inactive choice with defaults attains the minimum independently of the program.

Every scalar argument in the resulting history belongs to the chosen family evaluated at $t_*$. This includes shifted codes since at each position the preceding digits are fixed on the fibre. The duplication on consecutive tuples therefore makes each distinct local column function occur infinitely often. As in the periodic proof label the columns at each object by their unit-valued functions and a copy number, transport functions by pullback and preserve the number. This composes literally. If local constancy is required, it passes to every label by finite dependence and continuity of composition. The estimates above now bound the Gram distance by $\lambda d_p$. Products of measuring units with $D_0$ on the initial row give the reverse inequality by the original coordinates. $\square$
