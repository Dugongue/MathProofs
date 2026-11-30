# Tensor isomorphism and symmetric IPS

## The bounded-border-rank question

Galesi, Grochow, Pitassi and She ask whether tensor isomorphism for tensors of bounded border rank is polynomial-time decidable, and what degree Polynomial Calculus needs. The following gives deterministic polynomial-time decision at every fixed border-rank bound in their geometric model and uniformly over finite fields for arithmetic isomorphism. The proof gives explicit upper bounds in the original, uncompressed transporter variables. [Galesi–Grochow–Pitassi–She, §7.4 and Theorem 1.2](https://arxiv.org/html/2305.19320#S7.SS4)

**Theorem.** Suppose two equal-format three-tensors over a field $K$ both have border rank at most $b\ge1$. If they are nonisomorphic over $\overline K$, the original cubic action and quadratic two-sided inverse equations have a Nullstellensatz refutation, and hence a Polynomial Calculus refutation, of degree $2^{O(b^2)}$. Over $\mathbf F_q$, if there is no $\mathbf F_q$-isomorphism and the usual equations $z^q-z=0$ are included, the refutation degree is $O(qb^2)$. The statements hold on the larger class with all three flattening ranks of both tensors at most $b$.

At a fixed $b$, geometric isomorphism is decidable using polynomially many field operations. Over $\mathbb Q$ with the standard bit encoding this is deterministic polynomial bit time. Arithmetic isomorphism over $\mathbf F_q$ is also deterministic polynomial bit time with $q$ supplied in the input, for the standard representation of a finite field.

### Support compression

For a tensor $A$, let $U_i^A$ be the image of its $i$th flattening. A tensor lies in $U_1^A\otimes U_2^A\otimes U_3^A$. Indeed it lies in the subspace given by each separate mode support, and the intersection of these three subspaces is the product of the supports, as is seen in adapted bases. A rank at most $b$ tensor has every flattening rank at most $b$. The same holds throughout the closure of the rank-at-most-$b$ locus, since the flattening minors of order $b+1$ vanish there.

Use independent bases for $A$ and $B$ that put their mode supports first. An ambient transporter restricts to an isomorphism on all three supports, since the other two modes act invertibly in each flattening. Conversely, three invertible support maps taking $A$ to $B$ extend to ambient transporters by adjoining arbitrary isomorphisms of the complements. The extension works over the same field as the support maps. If support dimensions differ, both problems have no transporter.

### Bounded-degree certificates for the compressed equations

Write $X_i,Y_i$ for the forward and inverse witness matrices. The original action is $(X_1\otimes X_2\otimes X_3)A=B$, and $Y_iX_i=X_iY_i=I$. A degree bound on a certificate for one intermediate equation means a bound on each axiom times its polynomial coefficient in the corresponding ideal identity. Multiplying such a certificate by $d$ variables increases its degree by at most $d$.

For distinct $i,j,k$, apply $Y_j$ and $Y_k$ in the two other modes of the action. By $Y_jX_j=Y_kX_k=I$, this certifies
$$
(X_i\otimes I\otimes I)A=(I\otimes Y_j\otimes Y_k)B,
$$
with the displayed operators placed in their respective modes. The certificate degree is at most five. The action equations are multiplied by two inverse-variable entries, and telescoping the two contracted products multiplies the quadratic inverse equations by at most three variables. The coefficients on the right outside $U_i^B$ in mode $i$ vanish. The mode-$i$ fibers of $A$ span $U_i^A$, so constant linear combinations certify the vanishing of the block of $X_i$ from $U_i^A$ to the complementary coordinates of $U_i^B$.

Apply instead $Y_i$ in mode $i$ of the original action and use $Y_iX_i=I$. This certifies
$$
(I\otimes X_j\otimes X_k)A=(Y_i\otimes I\otimes I)B
$$
in degree at most four. Reading the coefficients outside $U_i^A$ proves in degree at most four that the block of $Y_i$ from $U_i^B$ to the complementary coordinates of $U_i^A$ vanishes.

Let $P_i,Q_i$ be the forward and reverse rectangular support blocks of $X_i,Y_i$. Restricting the coefficients in the action equations to the three target supports gives the compressed action without any degree overhead, since $A$ is supported on its source blocks. The support blocks of the two inverse identities give $P_iQ_i=I$ and $Q_iP_i=I$ upon subtracting terms with one vanishing block. These inverse identities have certificates of degree at most six. This includes the case of unequal support dimensions. When both tensors are zero they are isomorphic. The compressed system allows empty rectangular blocks, so if exactly one tensor is zero, products whose dimensions have a zero inner index give the expected constant contradiction.

The compressed system has at most $6b^2$ variables and degree at most three. Its geometric inconsistency gives a degree $2^{O(b^2)}$ Nullstellensatz refutation by the effective Nullstellensatz, using the general bound employed by Galesi, Grochow, Pitassi and She. A finite linear system for the certificate coefficients descends a certificate over $\overline K$ to $K$. Substituting the certificates for the compressed equations increases the bound by at most six. A linear change of variables restores the original bases and does not increase degrees. Expanding the multipliers into monomials turns the resulting certificate into a Polynomial Calculus refutation. [Effective Nullstellensatz application in §4](https://arxiv.org/html/2305.19320#S4)

For the arithmetic finite-field case, let $N\le 6b^2$ be the number of compressed variables and let $f_1,\dots,f_s$ be its equations other than the field equations. The absence of a common zero allows a choice, at each point of $\mathbf F_q^N$, of functions $h_i$ with $\sum_i h_i f_i=1$ pointwise. Interpolate all $h_i$ with individual variable degrees at most $q-1$. Dividing $1-\sum_i h_if_i$ by the monic field equations reduces it to a polynomial with individual degrees at most $q-1$ and never increases total degree. This remainder is zero because it vanishes throughout the finite grid. The certificate degree is therefore at most $N(q-1)+3$ before substitution. A linear combination of variables over $\mathbf F_q$ has its field equation equal to the same linear combination of their field equations, by Frobenius. Thus the base changes used above preserve the field-axiom degree.

### Decision algorithm and prior work

Compute the support bases by Gaussian elimination and decide the compressed system. At fixed $b$, the geometric Nullstellensatz certificate can be tested by a constant-size linear system of coefficient equations. Basis computation and transformation have polynomial bit cost over $\mathbb Q$. For arithmetic isomorphism, the compressed system without field equations is an instance of deterministic finite-field solvability in a fixed number of variables. Theorem 6.1.1 in Kayal's thesis gives polynomial time in the input bit length, including $\log q$. Support extension proves the correctness of both algorithms. Neither test needs to recognize border rank. [Kayal, Chapter 6, Theorem 6.1.1](https://eccc.weizmann.ac.il/static/books/Derandomizing_some_number_theoretic_and_algebraic_algorithms/)

An earlier project note already gave the geometric degree conclusion as a consequence of a more general bound for tensors with one bounded mode rank. That argument also uses support compression. The finite-field degree calculation and the decision statements above make the two parts of §7.4 explicit. For comparison, the geometric PC degree can grow at least linearly with the allowed bound $b$ along the hard family in Theorem 1.1. Their graph-based instances have side length $n$, one slice of matrix rank at most $n$ and at most $n-1$ other slices of rank at most one. Summing the slice decompositions bounds each tensor's rank, and hence border rank, by $2n-1$. The worst-case dependence on the growing parameter remains open between this inherited linear lower bound and the exponential upper bound. [Galesi–Grochow–Pitassi–She, Theorem 1.1](https://arxiv.org/html/2305.19320#S1.SS1) The proof here is informal.


## Optimal symmetric proof size for matrix pigeonhole

Dawar, Grädel, Kullmann and Pago ask for the precise size complexity of symmetric IPS refutations of the rational matrix pigeonhole principle. For $N>m\ge1$, the minimum circuit size under the full $S_N\times S_m$ symmetry is $\Theta(N^2m)$, both with and without placeholder linearity. For the published $N=m+1$ case this is $\Theta(m^3)$. Circuit size counts gates as in their §2.1. The explicit upper bound also counts wires. [Dawar–Grädel–Kullmann–Pago, Definition 19 and §6.3](https://arxiv.org/html/2504.16820#S6.SS3)

### Upper bound

Write $r_i=\sum_j x_{ij}-1$ for the pigeon axioms, $c_{\{i,i'\},j}=x_{ij}x_{i'j}$ for the collision axioms, and $a_{ij}=x_{ij}^2-x_{ij}$ for the Boolean axioms. With $s_j=\sum_i x_{ij}$ and $S=\sum_j s_j$ we have
$$
S-N=\sum_i r_i,\qquad
s_j^2-s_j=\sum_i a_{ij}+2\sum_{\{i,i'\}}c_{\{i,i'\},j}.
$$
It suffices to refute the auxiliary system with $s_j$ as variables, $s_j^2-s_j$ as its Boolean axioms and $S-N$ as its sum axiom. After that, replace the $s_j$ by the column sums and replace the auxiliary placeholders by the displayed linear combinations of the original placeholders. The substitution preserves both IPS identities and placeholder linearity.

Here is an $O(m^2)$-size symmetric circuit for this auxiliary subset-sum refutation. Let $w_j$ be the placeholder for $s_j^2-s_j$ and $R$ the placeholder for $S-N$. Put $p_i=\sum_j s_j^i$ and $B_k(S)=\binom{S}{k}$ as a polynomial in $S$. Define
$$
E_1=0,\qquad E_i=\sum_j w_j\sum_{h=0}^{i-2}s_j^h\quad(2\le i\le m+1).
$$
Substitution of the Boolean axioms sends $E_i$ to $p_i-S$, including $i=1$. Let $L_0=0$ and for $1\le k\le m+1$ define
$$
L_k=\frac1k\sum_{i=1}^k(-1)^{i-1}
\left(p_i L_{k-i}+ B_{k-i}(S)E_i\right).
$$
On substituting the Boolean axioms, $L_k$ becomes $e_k(s)-B_k(S)$, where $e_k$ is the elementary symmetric polynomial in $s_1,\ldots,s_m$. The induction follows by subtracting the Newton recurrence for $B_k$ from that for $e_k$. For $B_k$, the generating series is $(1+t)^S$ with logarithmic derivative $S/(1+t)$, so all the power-sum inputs in its recurrence are $S$. For $e_k$, the generating series is $\prod_j(1+s_j t)$ with logarithmic derivative $\sum_j s_j/(1+s_jt)$. The difference of the $i$th summands uses
$$
e_{k-i}p_i-B_{k-i}S=(e_{k-i}-B_{k-i})p_i+B_{k-i}(p_i-S).
$$
This proves the identity even for $k=m+1$, when $e_{m+1}=0$. Form the univariate polynomial $D(S)=(B_{m+1}(S)-B_{m+1}(N))/(S-N)$ and use the certificate
$$
-\frac{L_{m+1}+R D(S)}{B_{m+1}(N)}.
$$
Its denominator is the nonzero integer $\binom{N}{m+1}$. All placeholders set to zero give zero. Substituting the auxiliary axioms gives one.

The powers, partial sums, and $E_i$ use $O(m^2)$ gates and wires, using identical recurrences for every $j$. The recurrence for the $L_k$ uses $O(m^2)$ wires and gates. One can compute the $B_k$ by $B_0=1$ and $B_k=B_{k-1}(S-k+1)/k$, and compute the univariate $D$ by Horner evaluation. Under a permutation of the holes, every column-indexed gate is sent to its counterpart, and the gates for $S,p_i,E_i,L_k,B_k,D$ are fixed. Under the substituted construction, a pigeon permutation permutes the wires in column sums, permutes the row placeholders in the aggregate, and sends the Boolean and collision placeholders and their wires to their counterparts. In each case this is a syntactic circuit automorphism. The original placeholder sum gadgets have $O(N^2m)$ gates and wires in total.

### Lower bound

A valid refutation has a collision-placeholder input feeding the output. Otherwise set every pigeon to the same hole and all other entries to zero. This makes every row and Boolean axiom zero. The purported refutation would then evaluate to zero by the all-placeholders-zero identity and to one by the axiom-substitution identity. The group $S_N\times S_m$ is transitive on the $m\binom N2$ distinct collision placeholders and acts by output-preserving circuit automorphisms. Their entire orbit must feed the output, so there are at least $m\binom N2$ input gates. This holds for nonlinear as well as linear symmetric IPS.

### Relation to prior work

The authors' workshop slides subsequently announce a polynomial symmetric IPS bound. The column-sum reduction also appears in Proposition 21 of *Hard CNF Instances for Ideal Proof Systems*, where it is used for a width bound on read-once oblivious algebraic branching programs. The contribution here is the explicit quadratic-size symmetric subset-sum subcircuit and the matching lower and upper bounds for the specified rational matrix encoding. The proof is informal. [2025 workshop slides, slide 10](https://www.cl.cam.ac.uk/~btp26/slidesPC25workshop.pdf) · [ECCC 2026/070, Proposition 21](https://eccc.weizmann.ac.il/report/2026/070/)


## Deterministic soundness of the 3-XOR to monomial cubic reduction

Galesi, Grochow, Pitassi and She leave open in the paragraph after Theorem 6.6 whether their target is unsatisfiable whenever the input 3-XOR instance is unsatisfiable. For the all-ones choice of source coefficients permitted in their construction, the answer is yes for every simple support of ordered triples, without rigidity. The argument also gives an exact criterion and explicit counterexamples for arbitrary choices of signs. [Galesi–Grochow–Pitassi–She, Theorem 6.6 and proof](https://arxiv.org/html/2305.19320#S6.SS1) · [CCC 2023 version](https://doi.org/10.4230/LIPIcs.CCC.2023.4)

Let $S$ be the set of ordered triples used by the construction, with three distinct indices in every triple and one sign equation for each triple. Let $T$ have coefficient $1$ at each element of $S$ and zero elsewhere. Let $T'$ have coefficient $s_\tau\in\{-1,1\}$ at $\tau\in S$ and zero elsewhere.

Over a field of characteristic different from two, a solution to the paper's monomial equations is a matrix $D P_\pi$ where $\pi$ permutes the variables and $D$ is diagonal with entries $d_i\in\{-1,1\}$. A transporter from $T$ to $T'$ must have $\pi S=S$, because sign scaling does not change the support. Every such permutation fixes $T$ exactly, since all its supported coefficients are identical. Therefore $D$ itself is a transporter. Its entries give a satisfying assignment, since in the ordered position $\tau=(i,j,k)$ the transporter equation says $d_i d_j d_k=s_\tau$. Conversely, any satisfying assignment gives that diagonal transporter.

The forward witness substitution of the paper, $A=A'=\operatorname{diag}(d_1,\ldots,d_n)$, remains linear. The substituted transporter equations are the original 3-XOR equations. The substituted inverse equations are the sign-square axioms. The off-diagonal row and column monomial equations vanish, and the degree-three sign equations follow by one multiplication from a sign-square axiom. Thus this is a deterministic $(1,3)$-many-one PC reduction over a field in the authors' sense, with the same side length. Definition 6.4 permits the same ordered triple to be sampled repeatedly. Repetitions with the same sign can be discarded. Opposite signs on one triple already give a degree-three PC contradiction over a field of characteristic different from two. In this case send the input to the same-side-length pair consisting of the zero tensor and a tensor with one supported triple of coefficient one. Substitute zero for the target witness variables and derive the resulting constant equations from the degree-three contradiction. The ring-valued decision reduction can use the same no-instance for opposite signs, since the original two opposite equations are inconsistent whenever $2\ne 0$. The argument for simple supports applies also to a literal signed-monomial witness over such a commutative ring.

For the actual polynomial witnessing equations over such a ring $R$, an apparent solution can be localized at a maximal ideal containing $\operatorname{ann}_R(2)$, which is proper and ensures $2$ remains nonzero. In the local ring the witness is invertible, so each row contains a unit. The pairwise-product equations force all other entries in the row to vanish, and the column equations force the unit positions to form a permutation. The sign equation on a unit forces its square to be one. The same support argument removes the permutation. The square roots of one in a commutative ring form an elementary abelian $2$-group. There is a homomorphism to $\{-1,1\}$ fixing $-1$, by extending the nonzero element $-1$ to a basis of the subgroup generated by the witness entries and $-1$. Applying the homomorphism to the diagonal witness gives the required Boolean sign solution in the original ring. Thus the equisolvability statement for the specified polynomial equations holds over commutative rings.

### Exact role of the source signs

Write signs as bits over $\mathbf F_2$. Let $H$ be the clause-variable incidence matrix, let $a$ label the source coefficients, and let $b$ be the desired right-hand sides, so the target labels are $a+b$. A support permutation $\pi$ transports the source labels to $\pi a$. A diagonal sign adjustment changes those labels by an element of $\operatorname{im} H$. It follows that a monomial transporter with permutation $\pi$ exists if and only if
$$
b+a+\pi a\in\operatorname{im} H.
$$
Consequently the reduction for a fixed $a$ is sound for all choices of $b$ exactly when $[a]$ is fixed by every ordered-support permutation in $\mathbf F_2^S/\operatorname{im}H$. The reverse implication uses $b=a+\pi a$ when $[a]\ne[\pi a]$.

For example, take two disjoint ordered copies of the four triples $(1,2,3),(1,4,5),(2,4,6),(3,5,6)$. Each variable appears twice within its copy, so the parity of the right-hand sides in each copy must be zero for solvability. Mark just one triple in the first copy with source sign $-1$. Let $\pi$ swap corresponding variables of the two copies, and set $b=a+\pi a$. The 3-XOR instance has odd parity in both copies and is unsatisfiable, yet the swap itself is a transporter. Disjoint padding by all-positive clauses leaves the counterexample valid and can meet the density range of Theorem 6.6 for sufficiently large side lengths. This proof is informal.
