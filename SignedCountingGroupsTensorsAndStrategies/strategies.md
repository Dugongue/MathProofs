# Which observations suffice for an isomorphism?

A challenge chooses changes of coordinates independently. Each output space has an observer who sees only specified inputs. Together they must return an isomorphism. One observer may need a table with exponentially many entries. We give a small simultaneous test and count the tables themselves.

Earlier work on [collapsibility](https://arxiv.org/abs/cs/0607106) studies universal restrictions in ordinary quantifier prefixes. Here observations can be incomparable, groups vary with the instance and a relation may be implicit and of unbounded arity.

## 1. Independent inputs

For finite groups let
$$
 X\subseteq U\times V,\qquad U=\prod_{i\in I}U_i,\quad V=\prod_{j\in J}V_j
$$
be empty or a left coset $xH$. Outputs may also be torsors with ratios acting on the common source. Observer $j$ sees $D_j\subseteq I$. A winning strategy consists of functions $f_j:U_{D_j}\to V_j$ such that
$$
                (u,(f_j(u|_{D_j}))_j)\in X\quad\text{for every }u.
$$
Put $J_i=\{j:i\in D_j\}$, choose generators $L_i$ of $U_i$ and write $\iota_i$ for insertion into coordinate $i$. Subproducts fix all omitted coordinates.

**Theorem 1.** A strategy exists exactly when there are

* a base play $x_0=(1,v)\in X$,
* for every $i$ and $s\in L_i$ a play $x_{is}\in X$ with input $\iota_i(s)$ and output $v_j$ whenever $j\notin J_i$.

Equivalently, once a base play exists, require $\pi_i(H\cap(U_i\times V_{J_i}))=U_i$ for every $i$.

**Proof.** A strategy supplies these plays. Conversely the ratios $x_0^{-1}x_{is}$ belong to $H$ with the indicated support. For each $t\in U_i$ choose a word on generators and inverses giving $t$, empty at identity. Evaluate it on the ratios to get $h_i(t)$ projecting to $\iota_i(t)$. Use
$$
                      x_0\prod_{i\in I}^{\text{fixed order}} h_i(u_i).
$$
This belongs to $X$, projects to $u$ and each output uses only its allowed observations. No section need be a homomorphism. The order works even for noncommuting lifts. $\square$

With polynomial-size word circuits constructible on demand this witness gives efficient response circuits. For permutations use stabilizer tables with shared words. For special linear groups use elementary additions on an additive basis of the field, binary powering and elimination. Signed interchanges and diagonal pairs follow from $w(a)=E_{12}(a)E_{21}(-a^{-1})E_{12}(a)$ and $w(a)w(-1)$ where $E_{ij}(t)=1+t e_{ij}$. For general linear groups supplied generators suffice for existence. Evaluation additionally needs a word procedure.

**Information cost.** For nonnegative independent link costs $c_{ij}$ and a feasible base play, the minimum cost equals
$$
 \sum_{i\in I}\min_{B\subseteq J}
 \left\{\sum_{j\in B}c_{ij}:\
 \pi_i(H\cap(U_i\times V_B))=U_i\right\}.
$$
An impossible minimum is infinite. The tests separate by input after taking ratios. Shared opening charges would change the optimization.

## 2. Exact signed decision

**Theorem 2.** With polynomial total generator data for challenges, the following games have an integer decision gap under the static results indicated in the [proof guide](README.md). All permit incomparable observations and arbitrarily many quantifier blocks.

1. Dense tensor comparison over any explicit finite field with shared, dual and twisted slots and determinant-product conditions. Each universal coordinate may range over a generated subgroup of a vertex group. Special linear challenges have the lists described above.
2. Finite additive and ring diagrams in the formats of *Exact signed counting for tensor and solvable group isomorphism* that allow pins and identifications of comparison maps. The [tree theorem](diagrams.md) applies on fixed labelled leaves with these operations on shared physical maps.
3. Simultaneous abstract permutation-group comparisons, marked subgroups, arrows and coupled tensor data of [Theorem A](groups.md). A challenge may prescribe an automorphism of a factor by images of generators while different observers choose other group maps and intertwiners. Challenge generators must be valid automorphisms.
4. Any polynomial-time tested matrix coset, possibly empty, in the mixed products of polynomially bounded characteristic of *Matrix cosets from tests on products of fields*, Theorem 1. A fixed signed element test is also allowed. This is a promise bound unless the format guarantees the coset property.

**Proof.** Make one copy per prescribed play. Pin the inputs and identify every unobserving output with its base copy. For tensors use marked source basis vectors and prescribed images for pins and reuse a vertex for equal maps. Internal existential variables, including local gauges, are private to each copy. Projection of a coset is a coset. In the abstract case use generator images and diagonal equality of maps. Intersecting the product coset with these constraints gives an empty set or a coset by taking ratios about a common point. Apply a single joint test. Alternatively test a base comparison and independent homogeneous self-comparisons, each with its unobserving outputs pinned to identity. Theorem 1 proves both compilations. $\square$

For an ordinary prefix give each existential move the preceding universal inputs. Earlier responses in a deterministic strategy are functions of those inputs. No recursive substitution per quantifier occurs. For dense field tensors the earlier modular search theorem also gives witnesses to the small test in $\mathrm{FP}^{\mathrm{Mod}_\ell\mathrm P}$ for every fixed prime $\ell$. Together with word circuits this constructs distributed strategies.

## 3. The number of strategies

Assume a win exists. Put $K=\{v:(1,v)\in H\}$ and
$$
 B(S)=\{j:S\subseteq D_j\},\quad K_S=K\cap V_{B(S)},\quad
 d_S=\prod_{i\in S}(|U_i|-1).
$$

**Theorem 3.** Counting actual functions gives exactly
$$
                           \prod_{S\subseteq I}|K_S|^{d_S}.
$$
The empty support contributes $|K|$, so uniqueness is equivalent to $K=1$. On any downward closed family of supports containing the empty set, keep exactly those factors to count legal local tables restricted to those plays. Every such partial strategy extends if the full game is winnable.

**Proof.** Fix a reference strategy. Its pointwise right differences to all other strategies are precisely functions $g:U\to K$ local in each coordinate. Order subsets by a linear extension of inclusion. For each $S$ take a table $a_S$ on $U_S$ equal to identity whenever any argument is identity. We claim the ordered expansion
$$
                          g(u)=\prod_S a_S(u|_S)
$$
is unique with all remaining entries freely chosen in $K_S$.

At a play supported exactly on $S$, only subsets of $S$ contribute. Determine the final entry by multiplying $g$ on the left by the inverse of the preceding product. If observer $j$ misses some $i\in S$, compare with the play deleting $i$. Its $j$th output is unchanged, and earlier factors containing $i$ have trivial $j$th coordinate by induction. The other factors have unchanged arguments and order. Thus the new entry has trivial $j$th coordinate. Conversely any such assignment gives a local $K$-valued function. There are $d_S$ free entries at $S$. On a downset the recursion needs no outside coefficients and omitted entries can be assigned freely. $\square$

## 4. Counting hardness on lines

Represent a bit $x$ by $(-1)^x\in\mathrm{GL}_1(\mathbb F_3)$. A parity equation compares a single nonzero one-entry tensor on the indicated lines with a prescribed sign. Even a long list of slots costs linear space.

**Theorem 4.** For binary linear games with arbitrary dependencies the base-two logarithm of the strategy count, defined as zero on infeasible instances, is $\#\mathrm P$-complete under polynomial-time Turing reductions. Hardness holds for one homogeneous equation with no input in it and every observer missing exactly two inputs.

**Proof.** Feasibility is polynomial by Theorem 1 and elimination. Each support contributes $\dim K_S$ to the logarithm. Guess the support and an integer between one and that dimension with unique encoding.

Given a simple graph on $n\ge2$ vertices, use one input per vertex and a response $z_e$ per edge seeing all inputs except the two endpoints. Require $\sum_e z_e=0$. For $S$ there are $m_S=|E(G[I\setminus S])|$ available edges and the dimension is $m_S-[m_S>0]$. Thus the logarithm equals
$$
                 |E|2^{n-2}-2^n+\#\mathrm{IndependentSets}(G).
$$
Each edge contributes on $2^{n-2}$ supports. Zero-edge complements are exactly independent sets. One query recovers the count. Hardness already holds for bipartite graphs by complementation of [Provan and Ball's vertex covers](https://doi.org/10.1137/0212053). $\square$

The logarithm is polynomial-time computable for nested observations. More generally generate all distinct intersections of observer sets, including $I$, by successively intersecting the current family with each new set and retaining previous members. Group supports by their least containing intersection $C$. The number in this group is $2^{|C|}$ minus the counts at all strict subintersections. The available coordinates are constant in each group. This costs polynomial time in input and number of intersections, which is at most $|J|+1$ in the nested case.

## 5. A sharp threshold for one extra Boolean relation

Keep the sign constraints and pins. Allow repeated use of a fixed bit relation $R$ required at every play.

**Theorem 5.** If $R$ is empty or affine, feasibility on lines stays in polynomial time. Otherwise it is $\mathrm{NEXP}$-complete with arbitrary dependencies, $\mathrm{PSPACE}$-complete with ordinary prefixes and $\mathrm{NP}$-complete without challenges. The reduction from dependency quantified Boolean formulas preserves the number of strategies exactly. Thus counting inherits the hardness of [DQBF model counting](https://arxiv.org/abs/2511.07337) under the same reductions.

**Proof.** A nonempty relation closed under $a+b+c$ for triples of members is affine by translating one member to zero. Otherwise choose $a,b,c\in R$ with $a+b+c\notin R$. Evaluate $R$ on
$$
                           a+(a+b)x+(a+c)y.
$$
These uniquely forced affine coordinates give the binary test forbidding precisely $x=y=1$.

Enforce $z=x\wedge y$ by $x=z+u,\ y=z+v$ with pairwise exclusion among $z,u,v$. Each input pair forces a unique triple. Negation is affine. Apply these gates to the Boolean formula, pin the output to true, and give the new variables all inputs. They are forced pointwise and introduce no extra strategy choices. For a prefix put them last. Long parity equations can also be split uniquely. The arbitrary-dependency lower bound follows from [Chen, Huang, Lu and Tan](https://arxiv.org/abs/2208.06014). The others follow from quantified Boolean formulas and satisfiability. Guessing exponential tables and scanning plays, depth-first evaluation, and guessing a tuple give the respective upper bounds. Linear elimination gives the affine case. $\square$

The exclusion test itself is a disjunction of two unary tensor pins. The hardness theorem allows the relation at many sites. It gives no such conclusion for a single occurrence.
