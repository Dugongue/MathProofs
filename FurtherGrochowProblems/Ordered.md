# Circuit degrees of ordered IPS certificates

[Grochow and Pitassi, Open Question 7.8](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=42) asks whether every degree within VNP occurs for their ordered certificates. We consider the c-degree part, using their [single-index convention](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=40). All families and reductions are nonuniform. A polynomial-size arithmetic oracle circuit for $f_n$ may make multiple calls to $g_{t(n)}$ for a single index $t(n)=n^{\Theta(1)}$. We use formal polynomials over a fixed field $K$. A degree is realized if it contains the ordered certificates of some polynomial-size family of unsatisfiable CNFs.

**Results.**

1. If $\mathrm{VP}_K\ne\mathrm{VNP}_K$, the realized **intermediate** c-degrees contain a lattice copy of the subsets of the positive integers modulo finite differences. This uses clause order alone on one fixed family of minimally unsatisfiable CNFs of width at most three, over every field. Intermediate means strictly above VP and strictly below the VNP-complete degree.
2. Universal realization is equivalent to a single polynomial bound on the two-way circuit cost between individual projections of the directed Hamiltonian cycle polynomial and weighted prefix sums of **satisfiable** CNFs. If it fails, the missing intermediate degrees also contain such a lattice copy.
3. Over $\mathbb F_2$, the assumption $\oplus\mathrm P\not\subseteq\mathrm P/\mathrm{poly}$ implies failure of universal realization. Under this assumption even the explicit family using the hard order at every size in §2 is intermediate.

These statements leave open the unconditional yes-or-no answer for universal c-degree realization. The general study of intermediate c-degrees, including countable order embeddings and minimal pairs, goes back to [Bürgisser, *On the Structure of Valiant's Complexity Classes*](https://dmtcs.episciences.org/articles/260). Here the order embeddings respect a prescribed certificate construction or its complement.

## 1. A normal form using satisfiable prefixes

For a bit $a$ put $b(1,x)=x$, $b(0,x)=1-x$ and let $w_a(X)=\prod_j b(a_j,X_j)$ for a bit vector $a$. Take a list of clauses $C_1,\ldots,C_m$, with distinct variables inside each clause and no complementary pair. Write $S_i$ for the variable set of $C_i$ and $\alpha_i$ for its falsifying local assignment. Let $f_i$ be the corresponding product of falsifying weights on $S_i$. Write
$$
W_i(X)=\sum_{a\ \mathrm{satisfying}\ C_1,\ldots,C_i}w_a(X),\qquad W_0=1.
$$
For an unsatisfiable list the [Grochow–Pitassi certificate](https://arxiv.org/pdf/1404.3820#page=27) is $G=\sum_i Y_i B_i$, where $B_i$ sums weights of assignments first failing at $C_i$, omitting the weights on $S_i$. Two formal identities are
$$
B_i=W_{i-1}|_{X_{S_i}=\alpha_i},\qquad W_i=W_{i-1}-f_i B_i .
\tag{1}
$$
Specialization selects the required bits with weight one. Restoring their weights gives exactly the loss in passing to the next prefix.

For a satisfiable list $D$ of length $\ell$ define
$$
V_D(X,T)=\sum_{i=0}^{\ell}T_i W_i(X).
$$
The realized degrees are exactly the degrees of families of these polynomials for polynomial-size satisfiable ordered lists.

Indeed truncate an unsatisfiable list immediately before its first unsatisfiable prefix. Formula (1) recovers $G$ from the truncated $V_D$, since all later coefficients after the first unsatisfiable prefix are zero. Conversely, extract $B_i$ by setting its placeholder to one and the others to zero and use (1) to obtain $V_D$ from $G$. All calls use the same index. In the other direction any satisfiable list can be extended by contradictory units on a fresh variable, and its truncation then includes the first unit. The extra prefix sum is the last original sum times a literal weight, and the original sums are retained. Thus this extension preserves the desired degree. The conversions have polynomial overhead even at individual indices.

For example every family of graphs of polynomial order gives a realized degree over every field via
$$
Z_H(X)=\sum_{A\subseteq V(H)\ \mathrm{independent}}
\prod_{i\in A} X_i\prod_{i\notin A}(1-X_i).
$$
Use the clauses $\neg x_i\vee\neg x_j$ for edges $i<j$, ordered by increasing $j$. The full sum is $Z_H$. A prefix consists of the induced graph on labels below $j$ and a partial star at $j$. The contribution with $j$ absent is $1-X_j$ times the weight sum for the induced graph. With $j$ present, multiply $X_j$ by the absence weights of its already processed neighbors and by the sum on the earlier induced graph deleting those neighbors. Both smaller graph sums are specializations of $Z_H$ setting the deleted variables to zero, and later free bits sum out. This gives the reverse reduction for all prefixes, including the graph with no edges.

## 2. Two orders on one minimally unsatisfiable family

We need an easy order and one order outside VP whenever VP differs from VNP. The latter follows by extracting one formal coefficient. We give the construction to make the field dependence explicit.

Begin with any list of two-literal clauses $D_j$ on distinct variables. Give each clause a fresh bit $r_j$ and the block
$$
(\neg r_j\vee D_j),\qquad
(\neg r_j\vee\neg\ell)\quad(\ell\text{ a literal of }D_j).
$$
Use a further bit $r_0$ with unit $\neg r_0$. For $m\ge1$ blocks, include a chain on fresh $t_1,\ldots,t_m$,
$$
(r_0\vee t_1),\qquad
(\neg t_j\vee r_j\vee t_{j+1})\quad (1\le j<m),\qquad
(\neg t_m\vee r_m).
$$
The blocks force all $r_j$ off while the chain requires some $r_j$ on. Removing one block clause permits its bit alone on. Set both literals of $D_j$ false if its first clause was removed, and just the corresponding literal true if a later clause was removed. Removing the unit permits $r_0$ alone on. With only $r_j$ on set $t_i$ true exactly for $i\le j$. Removing any chain clause permits all selectors off, with the transition from true to false at that missing clause, including the boundary cases. This proves minimal unsatisfiability.

In the easy order put the unit first, then complete blocks with the clause containing $D_j$ first in each block, then the chain from left to right. Every $B_i$ is zero or a product of literal weights. Passing a complete block forces precisely its bit off. For a first failure inside a block, fix the failed clause to its falsifying bits. Failure of a later clause makes the corresponding literal true, so the first clause passes and any preceding later clauses in that block just force their own literals false. In the chain all selectors are off and the earlier chain bits must be true. In each case free variables sum out independently. Thus the easy certificates $E_n$ have polynomial-size circuits.

In the hard order first take the clause containing $D_j$ from every block, then the unit, then all remaining clauses. Extract the unit coefficient and set the polynomial inputs $r_j$ for $j>0$ to one. By (1) this gives the weighted satisfying sum of the $D_j$.

Use $n$ cyclic layers of candidate arcs $(i,j)$, $i\ne j$ in $[n]$, with tail $1$ required in layer one. Each candidate has a bit $a$. Include binary conflicts forbidding two chosen candidates in one layer, two with the same tail, or two in successive cyclic layers whose head and next tail disagree. For each candidate impose $\neg a\vee u_a$ on a fresh bit $u_a$. In each layer give one extra bit a conflict with every candidate of the layer. These are all the $D_j$.

Give all candidate and extra bits a common input $T$, and set $u_a=X_{ij}$ for a candidate of arc $(i,j)$. If $L$ is the number of candidates, a compatible selection of $s$ candidates contributes its arc monomial times
$$
T^s(1-T)^{L-s}(1-T)^s=T^s(1-T)^L .
$$
Only the extra bits of occupied layers are forced off. The $u_a$ for selected candidates are forced on and all others sum out. Consequently the coefficient of $T^{L+n}$ is $(-1)^L HC_n(X)$, where $HC_n$ sums directed Hamiltonian cycles. A full selection gives exactly one such cycle and the prescribed starting tail removes cyclic repetitions.

We use [Valiant's VNP-completeness of directed $HC$ over every field](https://arxiv.org/pdf/2606.26653#page=4) under p-projections. If the hard certificates $H_n$ had polynomial-size circuits, the indicated coefficient would also. At each gate retain all coefficients through $L+n$ and use truncated convolution at multiplication. This works over small fields and does not require a degree bound on the intermediate gates. Thus $\mathrm{VP}\ne\mathrm{VNP}$ implies $H\notin\mathrm{VP}$. This extraction from a circuit description does not provide an oracle reduction over a small field. Both orders belong to VNP by the assignment sum for $G$, since testing the first failure on bits uses polynomially many polynomial-degree operations.

## 3. A lattice of intermediate degrees

We give the general argument. Let $H\in\mathrm{VNP}\setminus\mathrm{VP}$ and $E\in\mathrm{VP}$. Choose integers $n_j$ strictly increasing so that
$$
n_{j+1}>n_j^{(j+1)^2},\qquad
\mathrm{size}(H_{n_j})>n_j^j .
\tag{2}
$$
Here size is unrestricted arithmetic circuit size over $K$. Such choices exist since any eventual polynomial size bound would put $H$ in VP. For $A$ a subset of the positive integers, use $H_{n_j}$ when $j\in A$, and $E_n$ at all remaining indices, obtaining $F^A$. Nonuniform selection preserves VNP. Then
$$
F^A\le_c F^B\quad\Longleftrightarrow\quad A\setminus B\text{ is finite}.
\tag{3}
$$
In the forward direction, at any sufficiently large $j\in A\setminus B$ an allowed oracle index for size $n_j$ misses every hard position of $F^B$, by (2). Replacing the easy oracle by its circuit would contradict (2) for unbounded such $j$. In the other direction use the same index for the common hard entries, computing the easy entries without an oracle.

The union gives a least upper bound, by choosing the appropriate upper-bound reduction at each index. The intersection gives a greatest lower bound even in the ambient c-degrees. Indeed suppose $U$ reduces to both families. At an index where at least one reduction uses an easy entry, eliminate that oracle. Otherwise both reductions use hard indices polynomially related to each other, so by (2) they eventually use the very same index. This entry is available in the intersection. The choices here are nonuniform. Thus (3) preserves both lattice operations.

To place the entire copy strictly between VP and the VNP-complete degree, replace $A$ by
$$
A^*=\{3j:j\ge1\}\ \cup\ \{3j+1:j\in A\}.
$$
Each $A^*$ contains infinitely many indices and omits infinitely many. It lies strictly between the empty and full sets in (3), and taking stars preserves unions, intersections and comparison modulo finite differences. The family for the full set is in VNP, which proves strictness below the complete degree. Applying this to the two orders in §2 proves part 1. The same CNFs are used at all choices of $A$, with only their orders varying.

## 4. An individual-polynomial criterion

For a polynomial $P$ let $r(P)$ be the smallest common bound on the following three sizes, or infinity if there is no choice.

* The size of a satisfiable ordered CNF $D$, counting variables, clauses and literal occurrences.
* The size of an arithmetic circuit for $P$ with oracle $V_D$.
* The size of an arithmetic circuit for $V_D$ with oracle $P$.

Count gates and wires. There is no bound on the number of oracle calls other than circuit size. A circuit may ignore its oracle.

**Theorem.** Every c-degree within VNP is realized if and only if there is a constant $c$ such that for all large $n$,
$$
r(P)\le n^c\qquad\text{for every projection }P\text{ of }HC_n.
\tag{4}
$$
Use only essential variables of $P$, relabeled from a list of length $n^2$.

Suppose (4) holds. For a VNP family $g$ each $g_j$ is a projection of some $HC_{n(j)}$ with $j^{1/a}\le n(j)\le j^a$ eventually. This is the usual p-projection completeness, and smaller sizes can always be padded by forcing a chain of new vertices immediately after vertex one, transferring each old outgoing variable there to the last vertex of that chain. Unused input variables can be dropped or restored at polynomial cost. The witnesses in (4) give a family $V_{D_j}$ c-equivalent to $g$ at identical indices. Section 1 proves realization.

Now suppose (4) fails. Choose increasing $n_j$ with the spacing in (2), and at each choose a projection $P_j$ of $HC_{n_j}$ with
$$
r(P_j)>n_j^{2j}.
\tag{5}
$$
For each subset $A$ use $P_j$ at $n_j$ when $j\in A$, and zero at every other index. Denote the family by $U^A$. These are VNP families by projection and nonuniform selection. The size bound in (2) holds at the chosen entries for large $j$. Otherwise the empty CNF with $V_D=T_0$ and circuits ignoring the oracle would contradict (5).

No infinite $A$ gives a realized degree. Indeed suppose $U^A$ were c-equivalent to a family $V_{D_m}$ of polynomial-size satisfiable lists. For sufficiently large $j\in A$, take the reduction from $P_j$ to $V_{D_m}$ and then that from $V_{D_m}$ to $U^A_t$. Both $m$ and $t$ are polynomially related to $n_j$ in both directions, and both circuits and the description of $D_m$ have sizes bounded by a fixed power of $n_j$. If $t$ is a zero position, the second circuit can ignore its oracle, replacing the zero calls by constants. Otherwise spacing forces $t=n_j$. Either case gives precisely a pair of circuits violating (5).

Apply §3 to the family with all selected entries present and to the zero family, ignoring any finite initial exceptions. Restricting to $A^*$ produces the claimed lattice inside the missing intermediate degrees. In particular even a single missing degree within VNP implies continuum many missing intermediate degrees. To see explicitly that the quotient lattice has an antichain of this size, encode the finite prefixes of each infinite bit sequence as positive integers. Different sequences yield infinite sets with finite intersection.

## 5. The two-element field

For $K=\mathbb F_2$ the values of any ordered certificate on field inputs have polynomial-size Boolean circuits. In (1) each $B_i$ on bit inputs checks the preceding clauses after forcing the falsifying bits of $C_i$. The sum against the placeholders is then a parity of products of bits. Thus every family c-reducible to such certificates has Boolean evaluations in $\mathrm P/\mathrm{poly}$, by replacing oracle calls with these circuits and field operations by Boolean gates.

If any such family were VNP-hard under c-reductions, this would put $\oplus\mathrm P$ in $\mathrm P/\mathrm{poly}$. Indeed a parity language is given by the parity of witnesses accepted by a polynomial-size Boolean verification circuit on input and witness bits. Use another bit per gate for a record of its output. Over $\mathbb F_2$ multiply the output bit by the product of the tests
$$
1+z_g+\operatorname{op}_g
$$
for gate output bits $z_g$, where $\operatorname{op}_g$ is the constant-degree arithmetic expression for the gate on its incoming bits. For each witness there is a unique consistent record. Summing over witness and gate output bits gives a VNP polynomial in the input variables, agreeing with the language on bits. The degree of the summand is polynomial because it uses separate gate output bits. This is the finite-field evaluation obstruction used more generally for intermediate families by [Mahajan and Saurabh, §3](https://arxiv.org/pdf/1603.04606#page=5).

Consequently $\oplus\mathrm P\not\subseteq\mathrm P/\mathrm{poly}$ excludes the complete degree from all orders over $\mathbb F_2$. It also implies $\mathrm{VP}\ne\mathrm{VNP}$ there by the same gate output argument. The explicit hard order in §2 is therefore intermediate under this assumption, and both lattice conclusions apply.
