# Low moments of Boolean constraints and gaps in Schmidt rank

**Written proof for independent review.** All reductions below are deterministic polynomial-time many-one reductions with explicit rational arrays. The parameters $k,t$ are fixed integers with $k\ge 1$ and $t\ge k+1$. Dimensions vary with the input.

## A moment theorem

From a Boolean circuit construct a nonzero rational positive semidefinite matrix $G$ on $V^{\otimes t}$, where $V$ has a specified coordinate basis indexed from zero. Its entries are nonnegative and invariant under every permutation of the $2t$ indices, including permutations between the row and column. Put $W=\operatorname{im}G\subseteq\operatorname{Sym}^t V$. The following hold.

* If the circuit is satisfiable, $G$ is an average of $x^{\otimes 2t}$ for zero-one vectors $x$ with $x_0=1$. In particular $W$ has a basis of such $t$-th powers.
* Otherwise every nonzero $C\in W$, even over the complex numbers, has first flattening of rank greater than $k$. If $t\ge 2k$, the same conclusion holds for **every** bipartition into two nonempty sets of indices.

Here the first flattening separates the first index from the remaining $t-1$. The image space can be specified by a rational basis. For $k=2,t=3$ this gives a space of symmetric cubics spanned by Boolean cubes in the positive case and containing no nonzero tensor supported on a two-dimensional space in the negative case.

The proof uses the idea of representing a bit by several shares, as in the literature on [private circuits by Ishai, Sahai and Wagner](https://doi.org/10.1007/978-3-540-45146-4_27). We give the complete construction, including why the calculated matrix stays positive semidefinite for an inconsistent circuit.

## 1. Homogeneous quadrics

Use AND and NOT gates and require the output to be one. Satisfiability for these circuits is NP-hard by [Boolean satisfiability](https://doi.org/10.1145/800157.805047), since formulas can be evaluated by such gates. Let $D=32(t+1)$. For each wire take $D$ bit variables whose XOR is to equal its value. All additions and multiplications of bits in the following description are in $\mathbb F_2$.

For each gate make a list of terms $b_i$ whose sum must vanish.

* For AND with inputs $u,v$ and output $w$, list all $D^2$ products $u_i v_j$ of input shares and all $D$ output shares $w_i$.
* For NOT list the input and output shares and a single constant one.
* To require the final output to be one, list its shares and one constant one. A prescribed constant wire can likewise be imposed by a list of shares and the prescribed constant.

Introduce a separate bit for each product with its defining equation. Repeated occurrences in a list are still distinct positions. On the positions of each list put a complete graph with fresh bit variables $m_{ij}=m_{ji}$ on its edges. Require at each vertex $i$ that
$$
 b_i=\bigoplus_{j\ne i} m_{ij}.
$$
Use a fixed order and successive prefix XOR bits, starting at zero, with a final equality to $b_i$. The sum of the vertex equations forces even total parity. Conversely any even list is realizable, for instance by setting all edges off a star to zero and solving at its leaves. Thus the bit equations are feasible exactly when the original circuit is satisfiable.

Over characteristic zero use $a+b-2ab$ for XOR, ordinary multiplication for AND, and impose the Boolean equation on each bit. Homogenize to quadrics in the coordinate variables of $V$ with a fresh coordinate $x_0$. Call the resulting list $\mathcal Q$. It includes $x_i^2-x_0 x_i$ for every $i>0$. Consequently any nonzero complex common zero can be scaled to $x_0=1$ and is an actual bit solution. Every equation uses at most three bit variables besides the homogenizing coordinate.

## 2. Computing consistent small marginals

For a satisfying assignment, sample the share vectors independently by wire, each uniformly subject to its prescribed parity. Given the shares, sample the edge labels in each graph independently of the other graphs and uniformly subject to the vertex equations. Products and prefix bits are determined. Set $x_0=1$.

We calculate the marginal of any $s\le 2t+3$ queried coordinates without using an assignment. In a graph mark the vertex of a queried prefix and both endpoints of a queried edge. Mark also the position of any queried product in its own list. At most $2s$ vertices are marked over all graphs. Use independent fair shares for the direct queries and the terms at the marked vertices. This needs at most $5s<D$ distinct shares, with identical shares always reused. In each graph sample all edges incident to marked vertices uniformly subject just to the marked equations. Compute the queried coordinates.

Indeed the shares used have that uniform marginal for any prescribed wire parities. For fixed shares in a satisfying assignment, the unmarked vertices induce a nonempty connected clique. Every allowed assignment on the incident edges has equally many completions, since the remaining vertex equations have even total residual parity and are a linear system with fixed kernel. This proves the calculation.

Even without a satisfying assignment these rules are mutually consistent on the indicated sizes. One may first sample **all** shares independently and uniformly without imposing wire parities. For a set of marked vertices extend the specified vertex parities on that set to any even list by assigning parities outside it. The incident edges have the same marginal for every extension by the preceding completion argument. The same extension works for any smaller marked set. Projecting therefore gives exactly the smaller marginal. Each local defining equation holds with probability one when all its variables are queried. In particular the last prefix equals the required term because its vertex was marked.

Define the entries of $G$ as the expectations of products of the $2t$ indicated coordinates according to this rule. Thus $G$ has the symmetry and nonnegative entries asserted above and $G_{0\ldots 0}=1$. Every calculation only involves boundedly many bits for fixed $t$, since each list has length at most $D^2+D+1$. Enumeration suffices. On a satisfiable instance $G$ is the claimed average, whose image is the span of the sampled powers by the real Gram identity, also after scalar extension.

On **every** instance and for every column $C$ of $G$,
$$
 \langle q f,C\rangle=0\qquad
 (q\in\mathcal Q,\ f\text{ homogeneous of degree }t-2).
 \tag{1}
$$
Pair forms with symmetric tensors by evaluating each monomial on the corresponding entry. For a monomial $f$ use the joint marginal of its variables, the column indices and all variables of $q$. At most $(t-2)+t+3$ bits are needed. Consistency and the local equations give (1). Linearity extends (1) to all of $W$.

## 3. Positivity for every circuit

Here is a Gram representation even if there is no global satisfying assignment. Sample the shares independently without parity requirements as in Section 2. Conditional on these shares, expand each product of $t$ coordinates in characters of the edge bits,
$$
 \sum_E c_E\,\chi_E,\qquad
 \chi_E=(-1)^{\sum_{e\in E} m_e}.
$$
The coefficients depend on the shares. Each prefix bit is one half of one minus the character of an initial segment of a star. Each edge bit has the same formula with one edge. Thus each occurring edge set has a vertex cover of size at most $t$ over all graphs, taken from the marked vertices of that product.

Group all occurring sets into classes, declaring $E,F$ equivalent if their symmetric difference is a cut in each graph. For the joint marginal of two products, use the uniform full edge distribution with extended even parities from Section 2. The expectation of $\chi_E\chi_F$ vanishes for different classes. Indeed the solutions are a coset of the kernel of the incidence matrix over $\mathbb F_2$. A character sums to zero unless its index is in the row space, precisely the cuts. For a cut $\delta(S)$ the character equals the sign of the sum of vertex parities on $S$ by adding the vertex equations.

Fix a representative $R$ occurring in each class. For each member $E$ write $E\mathbin{\triangle} R=\delta(S_E)$ using the smaller side of each cut in each graph, choosing the empty side for an empty cut. Each such side lies in the union of the two covers. Indeed all vertices outside that union lie on the same side because they form a clique with no cut edges, and they constitute a strict majority. Thus $|S_E|\le 2t$. For equivalent $E,F$ the set $S_E\mathbin{\triangle}S_F$ has size at most $4t$ and is the smaller side of their difference in each graph, since every graph has more than $8t$ vertices. Applying the same cover argument to $E,F$ directly shows that this difference lies among the vertices marked by the two queried products. Its parities therefore agree with the actual terms $b_i$ calculated from the shares, regardless of how the list was extended.

Set $\sigma_E=(-1)^{\sum_{i\in S_E} b_i}$ using those terms at all vertices. The conditional character expectation for equivalent $E,F$ is exactly $\sigma_E\sigma_F$. Hence for each product take the real vector with one coordinate per class, equal to the sum of $c_E\sigma_E$ in that class. The inner product for two products, averaged over the independent shares, is their entry of $G$. This proves positive semidefiniteness.

## 4. Recovering a common zero from small rank

Suppose $0\ne C\in W$ has first flattening of rank $r\le k$ over $\mathbb C$. Its column space $U\subset V$ has dimension $r$. By symmetry $C\in U^{\otimes t}$, as is seen by extending a basis of $U$ in each coordinate. Thus it pairs with forms by their restrictions to $U$. Equation (1) holds on $U$ since every form there extends to $V$.

If $x_0$ vanishes on $U$, take $r$ coordinate restrictions forming a basis of $U^*$. Their squares belong to the restricted equations. Every degree $t>r$ monomial in this basis is divisible by one of the squares, contradicting $C\ne0$ by (1).

Otherwise choose a basis $x_0,z_1,\ldots,z_{r-1}$ of restricted coordinates. Modulo $z_i^2-x_0 z_i$, degree $m\ge r-1$ forms identify by setting $x_0=1$ with all functions on the Boolean cube of dimension $r-1$. Indeed the square-free monomials in the $z_i$, padded with $x_0$ to degree $m$, span by reduction and are independent by evaluation on subsets. If there is no common zero there, for each cube point choose an equation nonzero at that point. Multiply by the point indicator divided by the value of the equation, represented in degree $t-2\ge r-1$. These products span all degree $t$ forms modulo the Boolean relations. Again (1) forces $C=0$. Thus a nonzero common zero exists, proving the first rank assertion.

For the assertion on other cuts, let $h_j$ be the rank of the flattening separating $j$ indices. It equals the dimension in degree $j$ of the quotient by the homogeneous ideal of forms whose contraction with $C$ is zero. Indeed the contraction map on monomials has exactly the flattening rows, with repetitions removed. Equivalently a degree $j$ form belongs to the ideal if its product with every degree $t-j$ form pairs to zero, with degrees above $t$ included automatically. This description proves the ideal property. It contains the Boolean quadrics by (1).

Order monomials by graded lexicographic order with $x_0$ the smallest variable. The monomials which are not leading monomials of ideal elements form a basis in each degree by ordinary row elimination. Every divisor of such a monomial is again of this kind since leading terms multiply. These basis monomials have exponent at most one at each positive index because of the Boolean quadrics. If $h_j\le j$, every basis monomial of degree $j+1$ must be divisible by $x_0$. Otherwise it has $j+1$ distinct degree $j$ basis divisors. Dividing by $x_0$ gives an injection and proves $h_{j+1}\le h_j$.

Now if a nontrivial cut has rank at most $k$, use $h_j=h_{t-j}$ to choose $j\ge t/2$. For $t\ge 2k$ we get $h_j\le j$, so iteration gives $h_1=h_{t-1}\le k$. This proves the assertion.

## 5. Complexity consequences

**Minimum nonzero matrix rank.** Flatten a rational basis of $W$ using the first index, padding with zeros to square matrices if desired. It is NP-hard to distinguish spaces having a basis of rational rank-one matrices from spaces in which every nonzero complex matrix has rank greater than $k$. In particular the minimum nonzero rank has a gap from one to above any fixed constant. One can take $t=k+1$. For a different setting with a growing gap over finite fields of characteristic two, see [Strong Inapproximability for a Promise Rank Problem](https://arxiv.org/abs/2605.11545).

**Quantum separability and Schmidt number.** Take $t=2k$ and divide $G$ by its positive trace. The resulting rational density matrix on $t$ parties is invariant under partial transpose on every set of parties, since this merely interchanges indices. In particular it has positive partial transpose. It is NP-hard to distinguish the following cases.

* The state is a mixture of tensor powers of the same one-party pure state within each term. This follows by normalizing the sampled vectors and incorporating their squared tensor norms into the weights.
* Every nonzero vector in its range has Schmidt rank above $k$ across every nontrivial bipartition. Schmidt rank here is the matrix rank of the vector after grouping the parties. Every vector of positive weight in any pure-state ensemble lies in the range, by taking expectations against kernel vectors. Consequently the Schmidt number, the minimum possible largest Schmidt rank in such an ensemble, exceeds $k$ on every cut. Even mixing vectors of rank at most $k$ across cuts allowed to vary by vector cannot produce this state.

The gap is in rank. No quantitative distance from separable states is claimed. For weak membership hardness see [Gharibian](https://arxiv.org/abs/0810.4507).

**Nonnegative symmetric powers.** The same arrays give hardness of membership in the cone of sums of nonnegative multiples of $x^{\otimes 2t}$ with $x$ entrywise nonnegative. A negative instance cannot even be a sum with nonnegative weights and unrestricted real vectors, since each nonzero vector power in the middle matrix decomposition would have to lie in the range.

All arrays have polynomial size for fixed parameters. In particular the Gram entries have bounded bit length for fixed $t$, and rational bases have polynomial bit length by minor bounds. The proof makes no assertion of priority, peer review or formal verification.
