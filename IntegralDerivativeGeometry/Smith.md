# Integral universality of the middle derivative matrix

For a squarefree homogeneous form of degree $2k$ with coefficients zero or one, let $C_j$ be the integer matrix indexed by subsets of sizes $j$ and $2k-j$. An entry is one exactly when the subsets are disjoint and their union is a listed monomial. Over every field its rank is the dimension of the span of order-$j$ derivatives. For integer matrices write $U\sim V$ when they have the same nonunit nonzero Smith factors, ignoring zero rows, zero columns and identity summands.

**Theorem.** Let $A(x)$ be an integer symmetric matrix with even diagonal. Its dimension and absolute entries are bounded by $2^{p(|x|)}$ for a fixed polynomial $p$. Assume the dimension and individual entries are computable in polynomial space from the input and indices. A deterministic logspace transducer for this fixed family outputs a polynomial-size list of monomials of an absolutely irreducible homogeneous multilinear form $F_x$ with coefficients zero or one such that
$$
 C_k(F_x)\sim A(x).
$$
Every other derivative matrix is totally unimodular. In particular all rank drops from characteristic zero are exactly those prescribed by $A$, at the middle order alone. This also describes the characteristic dependence of the length of the apolar algebra.

The output is an explicit polynomial even when the desired matrix has exponentially many rows. The equivalence concerns torsion. Neither nullity nor the number of unit pivots is specified by it.

The rule monomials originate in [Huang, §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md). We extend the complementary endpoint construction of [Parity](../DerivativeDimensionWords/Parity.md). The key is to let exponentially many endpoint pairs share output configurations. This makes a single extra monomial implement a sum of symmetric matrix units on an integral kernel.

## 1. Removing signs and addressing pairs

First reduce to a nonnegative matrix. Write $A=P-N-N^{\mathsf T}$ where $P$ is its entrywise positive part, $N$ has the absolute values of the negative entries strictly above the diagonal, half their magnitudes on the negative diagonal and zero elsewhere. Replace $A$ by
$$
 \begin{pmatrix}P&I&N\\ I&0&I\\ N^{\mathsf T}&I&0\end{pmatrix}.
$$
Its lower two-by-two block is unimodular with itself as inverse. Integral block elimination leaves $A$. The new matrix is nonnegative with even diagonal and has the same type of address access. Denote it by $A'$.

Use all binary strings $a$ of one fixed polynomial length as addresses. Each address specifies two names $u(a),v(a)$ both in a common register format. The list is implicit. The two names are computed in polynomial space. Its matrix is
$$
 \sum_a (e_{u(a)}e_{v(a)}^{\mathsf T}
                    +e_{v(a)}e_{u(a)}^{\mathsf T}).
$$
For each $i<j$ use $A'_{ij}$ copies. For $i=j$ use $A'_{ii}/2$ copies. Fixed-width fields for the two indices and a copy counter suffice. Each unused address gets its own two distinct otherwise unused names. Its summand then supplies an invertible two-by-two block. Omitted isolated vertices only supply zeros.

## 2. Routing both ends of the list

Implement two deterministic polynomial-space computations on $m$ binary cells, with polynomially many controls including head position. The cells include an address register and sufficiently many work cells. Choose $m\ge 2$. A rule inspects and rewrites one cell and changes control. As usual a fixed-alphabet step is a bounded sequence of bit operations. The input $x$ can be written by a hardwired sequence. Use private outer controls $s,t$. At $s$ the initial tape has address $a$ and zeros in all work cells. At $t$ it has the bitwise complement of this entire tape. The second computation decodes the complemented address. Both paths run **from** their outer controls to a common terminal control with no outgoing rule, leaving exactly the corresponding name in a fixed register with all other cells cleared. The two programs have disjoint internal controls. Their outputs may coincide.

Start each program with a private inspection of every cell in a fixed order. At an address cell inspect either bit by flipping it and immediately flipping it back through a private intermediate control for that value. At a work cell allow only the prescribed bit, again flipping twice. The first flip is essential. On a subset missing that cell it gives a singleton column, whereas a preserving rule could carry the missing cell across the inspection. Subsequent operations cannot return to these inspections. Subdivide every subsequent step through a private control, writing on the first half and checking and preserving the written bit on the second. Thus all ordinary controls have phase zero and all intermediate controls phase one. In particular both outer controls and the terminal have phase zero.

Enforce acyclicity on **all full configurations**. Add a binary timeout counter with more bits than needed to count the configurations of the original halting computations. Each simulated step increments it, halting on overflow. Clock subroutines are unrolled acyclic bit scans. Starting inside a subroutine can at worst give one uncontrolled increment before the first full simulated boundary or halt. From then on the counter strictly increases at each full step until exit. Initialization and cleanup have no loops. Subdivision and the final parity adjustment preserve this property. Every full configuration has outdegree at most one. Hence each undirected component is a tree with a single sink, determined by following the outgoing edges. The valid outer nodes merge precisely according to equality of names. All outer paths to their named sinks have even length.

Every rule list here is of polynomial length and generated with logspace counters and repeated input scans. The transducer prints the finite controls, the location-specific bit operations, the hardwired initialization and the clock mechanism. It never computes any matrix entry. Polynomial space bounds and register lengths are fixed in advance for the family.

## 3. One matching on an incidence matrix

Use tape literals $l_{i,0},l_{i,1}$ with set $L$, and write $R_i$ for the product of all literals outside cell $i$. Use a variable $Z_v$ for each control. For each rule $\rho$ reading bit $b$ at $i$ in control $v$ and writing $b'$ into that cell on moving to $v'$, use private $W_\rho,y_\rho$. Take the sum
$$
 \sum_\rho W_\rho y_\rho R_i (Z_v l_{i,b}+ Z_{v'} l_{i,b'})
       + Z_s Z_t \prod_{\ell\in L}\ell .
$$
Here $k=m+1$. Each monomial contains two variables from the combined list of states and rules. In the derivative blocks with both on one side, the index on that side determines at most one monomial. These blocks are totally unimodular. In the block with one on each side the matrix is
$$
 \begin{pmatrix}B_j&M_j\\M_{2k-j}^{\mathsf T}&0\end{pmatrix}.
$$
Here $M_j$ has state rows and rule columns, and $B_j$ matches outer rows with the opposite outer control and the complementary literal subset. A state row using a private $y$ has at most one entry in $M_j$, and a column incident to such a row has only rows of this kind. They never meet the matching.

On a pure literal row $Z_v I$, an incident column with exactly one read-cell literal in the row always has a second endpoint. It carries that literal to the written one. A doubled cell disables reading. A missing cell gives a singleton for a flipping rule and can give a doubleton for a preserving rule. In particular no doubleton links a full configuration to a malformed one. Throughout, every doubleton has opposite control phases. Signing phase-one rows and expanding minors at singletons proves total unimodularity of $M_j$ at every order, including on malformed components.

In this support graph, every outer row except a correctly initialized complete assignment belongs to a component containing no other outer row. Indeed the initial inspection travels injectively along private preserving steps until the first defect. At an empty cell the incident forward columns are singletons. At a doubled cell or a forbidden work bit there is no forward edge. At earlier cells each allowed bit has its own uniquely reversible two-flip path. There are no entrances from later computation to an internal inspection control. The private controls for $s,t$ are distinct. This proves isolation also for invalid subsets of middle size.

Only at $j=k$ can a matching edge have a valid endpoint, and its other endpoint is then valid by complementarity. All other edges pair private components, one edge per pair. Joining two totally unimodular blocks by a single unit entry preserves total unimodularity. In a square minor the imbalance of row and column counts fixes whether that entry must be used, leaving a product of minors up to sign. This proves the off-middle assertion and disposes of invalid matching edges.

## 4. Integral elimination

At the middle write $M=M_k$. For each genuine tree component the kernel of $M^{\mathsf T}$ on its state rows is generated by the vector with entries $(-1)^{\rm distance}$ from the terminal sink. No singleton touches a full configuration. In particular this is a primitive integral generator. Different components give independent generators.

Here is the integral block argument. On the good components use unimodular row and column changes reducing $M$ to an identity block and zeros. All nonzero Smith entries are units by total unimodularity. Use the transposed changes in the opposite half of the symmetric matrix. The zero-row combinations can be taken to be exactly the kernel basis above since any two integral bases differ by a unimodular matrix. The paired pivot coordinates form a block
$$
 \begin{pmatrix}D&I\\I&0\end{pmatrix}
 \quad\text{with inverse}\quad
 \begin{pmatrix}0&I\\I&-D\end{pmatrix}.
$$
The remaining coupling to this block is only through its first half. Hence integral elimination gives zero Schur correction. The surviving matrix on the kernel coordinates is precisely the restriction of $B_k$ to that basis. Each address contributes its two symmetric entries with positive sign because both endpoints are at even distances, including twice the unit on a diagonal coincidence. This is the addressed list matrix of Section 1. All other uncoupled incidence pieces contribute only units and zeros.

Finally add one disjoint squarefree monomial of the same degree. Interior matrices become direct sums up to zeros and the endpoint matrices remain totally unimodular. Absolute irreducibility follows because a factorization would partition the variables between homogeneous positive-degree factors by multilinearity. Recombining monomials from the two disjoint summands would force a mixed monomial. This proves the theorem.

## 5. Exact torsion and exceptional primes

Given a positive integer $N$ of polynomial bit length computed in polynomial space, the torsion subgroup of the middle cokernel can be made exactly cyclic of order $N$. For even $N$ take $[N]$. For odd $N$ choose $\delta\in\{1,-1\}$ so that $b=(1+\delta N)/4$ is integral. Take
$$
 \begin{pmatrix}2&1\\1&2b\end{pmatrix}.
$$
The determinant is $\delta N$ and the entries generate the unit ideal. Padding with a unit block is unnecessary if the matrix dimension varies. The rank drops by exactly one precisely in the prime characteristics dividing $N$. For example, choosing $N=1$ or a fixed prime according to a polynomial-space decision gives PSPACE-completeness of detecting a rank drop at that prime, by the [implicit rank upper bound](../GeometricIPSAndDerivativeBits/RankBits.md). All these statements allow sparse unit-coefficient inputs. Computing the torsion order itself on this family recovers the entire positive integer directly.

More generally take a block sum for a list of cyclic orders computed by index in polynomial space, even of exponential list length. One can use fixed address slots per block and zero-pad the scalar case. This prescribes the entire finite abelian torsion group. In particular for distinct supplied primes $p_i$ and polynomial-space multiplicities $w_i$ with polynomial bit length, take $w_i$ blocks of order $p_i$ and pad unused slots with zeros. Then the dimension drop in characteristic $p_i$ is **exactly** $w_i$, with no other exceptional characteristics. This gives independent outputs in different characteristics on a single polynomial. The input bounds here cover polynomially many supplied primes. The equivalence also preserves the number of nonzero Smith factors divisible by each prime power.

For comparison, [Newman](https://arxiv.org/abs/1707.09271) treats efficient prescribed homology torsion in simplicial complexes. Here the presentation is constrained to be a complementary-subset derivative matrix, and every noncentral matrix is totally unimodular.
