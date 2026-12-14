# Prescribing the characteristic dependence of a single Betti number

Fix a polynomial $q$. Let $F(x,p)$ be any nonnegative integer function with polynomially many output bits, computable in polynomial space for primes $p<2^{q(|x|)}$. Set $F(x,p)=0$ on larger primes and at $p=0$.

**Theorem.** In deterministic polynomial time from $x$ one can construct a homogeneous prime toric ideal, a multidegree $b$ and an order $i$ such that, simultaneously over every field $K$,

$$
\beta_{i,b}(S/I_A;K)=F(x,\operatorname{char} K).
$$

The matrix $A$ has distinct binary columns and an all-ones row. Its codimension is at most $\lceil\log_2 N\rceil+5$ for $N$ columns. A second construction gives the same function as one multigraded Betti number of the quotient by a squarefree quadratic monomial ideal. The defining data and queried indices in both constructions are independent of the field.

For example, one polynomial-size family has a Betti number equal to one in **every prime characteristic below $2^n$**, and zero in every other characteristic. One may impose any polynomial-space test on the primes in this interval, or prescribe multiplicities. The proof also gives a polynomial-size family of order complexes whose only reduced integral homology group is cyclic of order $2^{2^n}$.

## 1. A realization theorem for matrices

Suppose $M=M(x)$ is a $2^a$ by $2^b$ integer matrix, each magnitude written with $2^h$ bits including leading zeros. Here $a,b,h$ are nonnegative polynomially bounded lengths computable in polynomial time from $x$. Assume the sign and each addressed bit of a matrix entry can be computed in polynomial space from $x$, the row and column indices, and the bit index. These are uniform hypotheses on the family, with fixed machines and polynomial space bounds.

We will construct in polynomial time a poset whose order complex is homotopy equivalent to the mapping cone of a map between wedges of $d$-spheres, $d\ge2$, with integral degree matrix $M$. In particular the reduced integral homology in degrees $d$ and $d+1$ is $\operatorname{coker} M$ and $\ker M$, respectively, with no other reduced homology.

This construction uses the following elementary method from [Polynomial space in a pair of spheres](PolynomialSpaceTopology.md). On $n$ bits the basis symbols $e_s$ index the spheres in a wedge model of the join of $n$ discrete triples, with $d=n-1$. A pattern fixes some bits, leaving all others free. One cone over a subjoin gives one column per compatible string $s$. At a free position retain the whole triple. At a fixed position retain the specified value and the basepoint, except on selected fixed positions where we retain both Boolean values and orient their difference starting at the specified value. Selecting zero, one or two positions gives respectively

$$
e_s,\qquad e_s-e_{s^j},\qquad
e_s-e_{s^j}-e_{s^k}+e_{s^{jk}},
$$

where superscripts flip the indicated bits. The last identity is the tensor product of two differences. The poset construction in Section 2 of that paper applies separately to each cone. It allows repeated or omitted source patterns, so the matrix may be rectangular. The size is polynomial in $n$ and the number of patterns. Integral row and column operations by unimodular matrices preserve the homotopy type of the mapping cone, and adjoining or deleting identity blocks does also.

We first give an addition circuit description of $M$ and then realize it by these three types of columns.

### An exponentially large addition circuit with short addresses

Use two unassigned symbols $X_i^+,X_i^-$ per row, and a symbol $Z$ set to zero. Introduce sum gates $U=V+W$, each with its own symbol, and allow certain designated outputs to be set to zero by additional relations.

For each row, designate $X_i^++X_i^-$ as a zero output. For each pair $(i,j)$ form the multiple of $X_i^+$ or $X_i^-$ by $|M_{ij}|$, choosing the sign of $M_{ij}$. Starting at $Z$, read the bits from most to least significant, doubling the preceding value by a sum gate and adding the chosen symbol or $Z$ by a second gate, according to the bit. Finally sum these multiples over $i$ for each $j$ using successive partial sums starting at $Z$, and designate each final column sum as a zero output.

There are polynomial-length addresses for all symbols. For precision, use separate fixed type prefixes for the two input families, the zero symbol, the doubling and addition gates indexed by $(i,j,\text{bit position})$, the partial sums indexed by $(i,j)$, and the row and column outputs indexed by $i$ and $j$. Copy each output to its own address by adding $Z$ if necessary. Use fixed-width index fields with unused bits zero. The families of inputs, outputs, zero symbols and sum gates are unions of polynomially many patterns. Reserve exactly one address for $Z$. Unused addresses can be set to zero, partitioning failures of padding by the first nonzero padding bit. The two parents of every sum gate can be computed from its address in polynomial space. Only bit access, sign access and elementary arithmetic on short indices are required.

The relation columns for this description are $e_Z$, the sum relations $e_U-e_V-e_W$, the unused-address columns, and a unit column for each designated output. Eliminate gates by substitution in topological order. These are unit pivots, each splitting off an identity block over the integers. Next eliminate the negative input symbols using the row output relations. The remaining columns are exactly the columns of $M$ on the positive inputs.

### Implementing a sum by two bit flips

We must realize all the sum relations using only polynomially many patterns. Extend every address $u$ by two branch bits, a work register, circuit scratch and phase bits. A canonical address has branch bits $00$, zero work and scratch, and the designated entry phase. At canonical addresses use the following columns.

* For an input give no column. For $Z$ and unused addresses give a unit column.
* For every sum gate give the two-flip column on its branch bits. It has signs $+,-,-,+$ on the copies $00,10,01,11$ of that address.
* For each designated output give the additional unit column.

The $11$ state will be set to zero. States $10$ and $01$ with clean work and scratch will be identified with the two canonical parent addresses, respectively. These rules implement addition even for repeated parents.

Here are details ensuring that no unintended relations or spheres arise from the other states. Every noncanonical string gets exactly one column, either a unit or an identification with a string differing in one bit. Following these identifications always terminates at a unit or a canonical string.

At the entry phase give a unit to every $11$ string and to every noncanonical $00$ string. The latter test partitions into polynomially many patterns using the first nonzero work or scratch bit. For branches $10,01$ enter a simulation of the polynomial-space parent algorithm for the given branch, defining its answer on nonsum addresses to be $Z$. Encode its start with the address in the address register and zero work. The branch bits remain unchanged during the computation. The machine has a polynomial-length counter initialized to zero, increasing on each nonhalting step. It is long enough for all genuine runs by the deterministic configuration bound. On completion set the address to the answer, clear work and set the branch to $00$. Malformed configurations or timeout may instead return $Z$ in the same format. From **every** running state the counter forces a return in finite time.

One step of this clocked machine is a polynomial-size circuit on the address, work and branch registers. Use fresh scratch for each gate, store all outputs separately, copy them back and clear scratch. Realize this sequence cyclically by the single-bit procedure in Section 3 of [Polynomial space in a pair of spheres](PolynomialSpaceTopology.md). In detail, the phase register has a single one at the active instruction or two consecutive ones during passage to the next instruction. The entry phase is a separate stage. When running, it turns on the next phase bit. Each assignment stage sets a bit using at most two other bits. If incorrect, flip it. Once correct, turn on the next phase bit. A consecutive pair turns off the earlier phase bit in cyclic order. Use at least three stages. Invalid phases get unit columns, with a disjoint pattern partition by zero ones, nonconsecutive pairs, or first three ones. Every running case is a polynomial list of disjoint patterns with one fixed bit to flip, by enumeration of the local truth table.

An arbitrary midway state advances to an entry phase in finitely many flips. Each subsequent full pass from a running entry implements exactly one clocked machine step, regardless of initial circuit scratch. Thus no cycle of identifications occurs among noncanonical strings. Their columns can be eliminated by unit pivots in order of increasing distance to termination. In particular the two-flip column on a canonical gate becomes exactly its desired sum relation. This completes the realization theorem.

## 2. Prescribing the field dependence

Choose a polynomial $s=s(|x|)$ such that $F(x,p)<2^s$ on the specified primes. Index a diagonal matrix by pairs $(u,j)$ with $0\le u<2^{q(|x|)}$ and $0\le j<2^s$. Its diagonal entry is $u$ when $u$ is prime and $j<F(x,u)$, and one otherwise. Its bit access uses polynomial space, even with trial division for the primality test. Apply Section 1 to obtain an order complex $D$ on $m$ vertices. Then

$$
\widetilde H_d(D;\mathbb Z)
\cong\bigoplus_{p<2^{q(|x|)},\ p\ \mathrm{prime}}(\mathbb Z/p)^{F(x,p)}
$$

and every other reduced integral homology group vanishes. Over $K$ the diagonal matrix has nullity $F(x,\operatorname{char} K)$. Its kernel and cokernel therefore give precisely that Betti number in degrees $d+1$ and $d$.

Let $G$ be the incomparability graph of the poset. Then $D=\operatorname{Ind}(G)$. Its graph has an edge because the original levels contain triples of incomparable points. Apply the binary construction in Section 2 of [Polynomial space in a single toric Betti number](ToricSyzygies.md) to $G$. At order $i=m-d-1$ the resulting toric quotient has multigraded Betti number $\dim_K\widetilde H^d(D;K)$, as claimed. The construction has codimension $\lceil\log_2 m\rceil+5$ and at least $m$ columns.

For the squarefree quadratic version take the edge ideal of $G$. The Stanley–Reisner ring of $D$ is its quotient. By [Hochster's formula](https://arxiv.org/abs/math/0408016) the Betti number of the quotient at order $m-d-1$ in the all-ones multidegree has the same value. This case also follows directly from the Koszul complex. The summand indexed by a subset survives in this multidegree exactly when its complement is a face of $D$, and the differential becomes the reduced coboundary after complementing indices and adjusting orientation signs.

## 3. A single large torsion element

For $x=1^n$ take the one-by-one matrix with entry $2^{2^n}$. It meets the bit access hypothesis with $h=n+1$, since only the bit of index $2^n$ is set, counting from zero at the least significant bit. The resulting order complex is homotopy equivalent to the mapping cone of a sphere map of degree $2^{2^n}$. It has just one nonzero reduced integral homology group, cyclic of that order.

This is a bound for a family of polynomial size in $n$ with growing dimension. The order displayed is doubly exponential in the family parameter $n$. [Newman's prescribed torsion theorem](https://arxiv.org/abs/1707.09271) addresses the separate question of minimizing vertex counts in fixed dimension.
