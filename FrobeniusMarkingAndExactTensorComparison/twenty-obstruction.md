# A rigid family with a full matrix factor and both false signs at low degree

The two degree obstructions can coexist on a **single designated vertex of growing even dimension** with a noncommutative simple moment algebra. The visible tables still allow deterministic recovery. This distinguishes a failure of the stated algebra and degree tests from a lower bound for ordinary tensor decisions.

Let $n$ run through sufficiently large odd integers prime to three. There are ternary diagrams of polynomial size with trivial geometric stabilizer scheme and a designated vertex $W$ of dimension $n-1$ having the following properties.

1. In the self-comparison, through polynomial calculus degree $c n/(\log n)^5$ for an absolute $c>0$, imposing **any** permutation matrix on the standard sum-zero representation $W$ remains consistent in the truncated equations. This includes a reflection. On $W$ the ordinary forward first-moment algebra is the full $M_{n-1}(k)$ for $k=\mathbb F_3$. Every letter space $X_i$ has full $M_n(k)$ as well.
2. A determinant program in the entries on $W$ cannot be certified by the single-copy bounded-degree test in that range, or by the two-copy version with the corresponding factor-two allowance. The failure holds however the determinant program is arranged, provided it agrees with the determinant on the indicated permutations.
3. Any polynomial separating the two geometric orbits augmented with the determinant on $W$ has degree at least $(n-1)(2^n-1)$ in the sense below.
4. From arbitrary isomorphic presentations one can recover the comparison without an oracle, including the unique sign. No coordinate lines or matching are supplied.

These statements strengthen the simultaneous scalar example in [the field calculation](twenty-arithmetic.md). The new feature is that the false symmetries act irreducibly on the very vertex whose determinant is tested.

## Ingredients

Take $n$ letters and $m=\lceil 10n\log n\rceil$ ordered rows of three distinct letters, with binary incidence matrix $B$. Require full column rank, connected incidence hypergraph, and for every nonempty collection of
$$
t\le R=\lfloor n/(\log n)^5\rfloor
$$
rows, a binary sum of weight at least $t/2$ and never one.

For existence take independent uniform triples. A set of $j\le n/2$ letters meets a triple exactly once with probability at least $j/(2n)$ for large $n$. Summing the probabilities that no such triple occurs over all these sets gives $o(1)$, covering connectivity and small supports of kernel vectors. For $j>n/2$ the probability of three hits is bounded below by a positive constant, so a union bound also excludes large kernel supports. The probability that some $t$ rows touch fewer than $7t/4$ letters is bounded by
$$
\binom mt\binom n{\lfloor 7t/4\rfloor}
\left(\frac{7t}{4n}\right)^{3t}
\le \left(C\log n\,(t/n)^{1/4}\right)^t.
$$
The sum through $R$ tends to zero. Touching at least $7t/4$ letters forces at least $t/2$ singleton letters. Weight one is excluded for $t\ge3$, and also directly for one or two rows.

Choose $n$ column labels $b_a\in\mathbb F_2^m$ in pairwise distinct cosets modulo $\operatorname{im} B$. This is possible since $2^{m-n}\ge n$. Give every letter $i$ a space $X_i=k^n$ with basis $e_{ia}$, and pin a unit on a scalar line. Give each $X_i$ the standard dot product into this line. For row $r=(i,j,l)$ use the bilinear arrow
$$
M_r(e_{ia},e_{jb})=\delta_{ab}(-1)^{(b_a)_r} e_{la}.
$$
Here $a,b$ are coordinate indices and $b_a$ denotes the binary column label. Add spaces $Z_1,\ldots,Z_n$ with $Z_0=X_1$ and componentwise square-product arrows
$$
Z_{j-1}\times Z_{j-1}\to Z_j,\qquad (u,v)\mapsto (u_a v_a)_a .
$$
Finally include $W=\{w\in Z_n: \sum_a w_a=0\}$ by its inclusion. There is no extra pairing imposed on $W$ or on the $Z_j$ for $j>0$.

## Rigidity and genuine comparison

For each row take the triples of endomorphisms satisfying
$$
M_r(Au,v)=M_r(u,Cv)=D M_r(u,v).
$$
In the given coordinates these triples are precisely three copies of the same diagonal matrix, with the same entries in corresponding positions. This follows on distinct basis indices by vanishing, and on equal ones by comparison of the nonzero coefficients. It holds over every coefficient algebra. Each comparison must conjugate this algebra to its partner, matching the primitive coordinate projectors on the three spaces. Over a general commutative coefficient ring a permutation may vary across idempotent components. Indeed an automorphism of the split product algebra gives orthogonal idempotents as entries of the images of the coordinate projectors. Splitting by those finitely many idempotents gives actual permutations on each piece. On each nonzero piece connectivity forces one common permutation $\pi$.

The dot products force the monomial multipliers to be signs. Since two is invertible, splitting further by idempotents makes them literal signs. Write the multipliers as $(-1)^{u_{ia}}$. For self-comparison the row equations are
$$
B u_{\bullet a}=b_a+b_{\pi(a)} .
$$
The choice of the labels forces $\pi=1$ and full column rank forces $u=0$. All tower actions are then forced by surjectivity on linearized products, and $W$ by inclusion. This proves scheme-theoretic triviality.

The same argument gives an algorithm on two presentations. Recover the simultaneous projectors for each row by the displayed linear equations and splitting the diagonal algebra, for instance by successive ternary eigenspaces of a basis. Propagate a choice of ordering through the connected hypergraph on each side. Choose unit vectors on the resulting lines, possible for presentations of this family. The nonzero table coefficients in these frames give the binary labels up to addition of incidence columns in the sense of the displayed system. Match by equality of cosets and solve for the unique signs by binary linear algebra, now using the two lists of labels. Force the remaining maps by the product and inclusion equations and verify all arrows. The calculation works under arbitrary changes of vertex frames.

## The low-degree quotient

Use forward and reverse arrow equations, both inverse identities and entry field equations. The degree-$D$ calculus consists of linear combinations and repeated multiplication of any derived polynomial of degree less than $D$ by a variable, allowing arbitrary degree drops. Take $D\ge3$ and $8D\le R$.

Fix any permutation $\pi$. Formally send the forward map on $X_i$ to
$$
e_{ia}\mapsto x_{ia} e_{i,\pi(a)}
$$
and the reverse map to its transpose. The $x_{ia}$ are formal commuting involutions. Use the permutation alone on every positive tower level and its restriction on $W$, with the genuine inverse on the reverse side. The scalar line acts identically. The linear pins on $W$ specifying this restriction therefore hold exactly.

After this affine substitution and reduction by squares, it suffices to satisfy one signed parity system per column with rows
$$
x_{ia}x_{ja}x_{la}=(-1)^{(b_a)_r+(b_{\pi(a)})_r}.
$$
More precisely each nontrivial forward or reverse row error is a signed difference of two monomials whose supports differ by the corresponding triple. Pairings, inverses, cubing and the first tower product use $x_{ia}^2=1$ and the other equations already hold. No assignment to the formal signs is assumed.

Use supports on all pairs $(i,a)$, and rows with their column indicated. Any nonempty set of at most $R$ of these rows still has boundary weight at least half its size by summing over columns. For supports $S,T$ of size at most $D$ declare $S\sim T$ when their symmetric difference is the boundary of at most $\lfloor R/2\rfloor$ rows. Such a witness is unique because two witnesses differ by at most $R$ rows with empty boundary. It has length at most $4D$ by expansion. Composition of witnesses by symmetric difference uses at most $R$ rows and the boundary bound again reduces the length to at most $4D$. Thus this is an equivalence relation. The product of the indicated row signs for the unique witness defines a consistent relative sign on each class, since these products multiply under composition.

Map a monomial after substitution to its class basis vector with this relative sign from a fixed representative. The kernel contains the initial equations. If a polynomial of degree less than $D$ maps to zero, every signed class sum vanishes. Toggling any one coordinate preserves each relative sign because the symmetric difference is unchanged, and all toggled supports still fit the budget. The new sums therefore vanish as well, even if classes merge. The same holds for multiplication by constants or linear combinations of variables. This proves by induction that the kernel contains the whole calculus. The constant one survives. In particular there is no refutation with the specified restriction on $W$.

Dualizing, a functional taking one to one on the quotient realizes the indicated permutation on $W$ in the first moments. The forward self-moments form an algebra by the substitution argument of [gate compression](twenty-algebra.md). On $W$ they contain the full matrix algebra. In fact the differences between identity and a transposition act by
$$
(e_a-e_b)(e_a-e_b)^t.
$$
Taking $b=n$, these vectors form a basis of $W$ and their covectors a dual-space basis since the dot product restricts nondegenerately for $3\nmid n$. Products for distinct $a$ have cross coefficient one, giving every rank-one basis matrix. On $X_i$ a single moment can independently select any one $x_{ia}$ among its entries. Indeed two such singleton supports at distinct columns cannot be equivalent, since each would require a weight-one boundary within a column. Vary $\pi$ to get all matrix units. Thus the semisimple quotient of the joint moment algebra really has a large matrix factor, since a surjection onto a full matrix algebra kills the radical.

## Consequence for sign programs

Take an arithmetic branching program with affine edge labels in the $W$ map (and optionally its inverse). Assume its value on each indicated permutation is that permutation's determinant on $W$. In particular any formal determinant program on this vertex qualifies. A single-copy certificate has a node class at each node in the degree budget, starts at one, satisfies the sum-of-products recurrences in the calculus and ends at the claimed constant sign. All edge multiplications must fit the budget.

Under the quotient for $\pi$ every edge label is constant, so every node equals its genuine value on that permutation times the class of one. The last constant must be the permutation sign, since the complementary line of all ones in $Z_n$ is fixed. Even and odd permutations both occur in the argument. No constant works.

For the two-copy version, let the initial label be $b(hg)$ for a nonzero class $b$ and the last be its product by the proposed sign. The edge labels act on $g$ only. If the two separate degree budgets are at most $d$, substitute $h=u g^{-1}$ with a fresh independent formal automorphism $u$. Product substitution is valid by the composition proof in the gate note, inversion exchanges the two sets of variables, and multiplication on the shared $g$ factor uses at most twice the budget. To be explicit, multiplication of two classes represented in degrees at most $d$ is well defined here modulo the **larger** degree-$2d$ calculus, because a degree-$d$ derivation can be multiplied throughout by any fixed monomial of degree at most $d$. The initial and final labels reduce to $b(u)$ and its signed multiple by the inverse identities. Keep the original budget on $u$ so that $b(u)$ is nonzero. Contract on $u$ by a functional taking $b(u)$ to one. This gives the forbidden single-copy certificate whenever $8(2d+2)\le R$, allowing two spare degrees for recurrences.

This obstruction also survives adding auxiliary maps if the displayed substitutions extend to them by polynomials of bounded degree with their defining errors killed by the same signed-support quotient. More precisely, degree at most $h$ in the formal signs costs a factor $h$ in the calculus budget by multiplying one letter at a time. This conditional observation does not restrict arbitrary new gates.

## Independent geometric obstruction on the same vertex

Let $G$ be the product of all general linear groups of the vertices, $x$ the diagram and $\chi(g)=\det g_W$. Over the algebraic closure let $F(w,z)$ vanish on $(gx,\chi(g))$ and be nonzero at some $(P x,-\chi(P))$. Multiply $P$ on the right by a diagonal change acting as $t_j I$ on $Z_j$ for $j\ge1$, as $t_n I$ on $W$, and identically elsewhere. Put $t_0=1$. Only the tower products change before applying $P$. They are multiplied by
$$
u_j=t_j/t_{j-1}^2 .
$$
The inclusion remains fixed. The $u_j$ are independent torus coordinates and the new determinant is
$$
\chi(P)\prod_{j=1}^n u_j^{(n-1)2^{n-j}} .
$$
Restrict $F$ by these data coordinates, leaving $z$ free. Since $P$ acts linearly on the tables, total degree does not increase. The restriction is nonzero by the chosen opposite point at $u_j=1$. By density and polynomial division in $z$ it is divisible by $z$ minus the displayed monomial, proving the claimed exponential lower bound.

The algebraic and geometric tests therefore both fail on the same growing designated space. The argument does not bound circuit size, nor does it apply to algorithms extracting coordinate projectors from the individual multiplication tables and solving their coupled compatibility equations.
