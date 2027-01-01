# Simultaneous prime valuations of one automorphism order

Let $p_1,\ldots,p_k$ be distinct primes, $k\ge1$, and let $b_i$ be the isomorphism bit of the $i$-th input pair, with one meaning isomorphic. Put $P=\max(5,p_1,\ldots,p_k)$. All constructions take polynomial time in the total explicit input length and $P$, so the primes may be given in unary. In particular one may use the first $k$ primes since the prime number theorem gives $p_k=O(k\log(k+1))$.

**Theorem.**

1. For finite simple graph pairs there is a single connected graph $G$ such that
   $|\operatorname{Aut}G|=u^2\prod_i p_i^{b_i}$ for some positive integer $u$.
2. For ordinary three-tensor comparisons over a common explicitly represented finite field, there is a single symmetric concise three-cube $Z$ with scalar centroid over the algebraic closure such that
   $\nu_{p_i}(h(Z))\equiv b_i\pmod 2$ for every $i$. Here $h$ is the order of the stabilizer under any **one prescribed** convention among independent GL, independent SL, simultaneous GL and simultaneous SL. The construction can depend on the convention. No correction of the returned bits is needed.
3. In a second tensor version one output works for **all four** conventions simultaneously, with
   $h(Z)=C_h u^2\prod_i p_i^{b_i}$.
   The four positive integer factors $C_h$ are explicit functions of the side parameter and field alone.

The bit in part 2 is the parity of an exponent in the prime factorization of a group order. The input question in both tensor versions is ordinary independent GL equivalence. The constructions are linear in the largest input side or vertex count for any fixed list of primes.

The starting points are the [one-prime tensor test](../RefinementAndTensorStabilizers/Higher.md), [packing comparisons in graph certificates](../GraphCertificateTransport/Isomorphism.md) and the [symmetric construction and exact stabilizer factors](../TensorIsomorphismAndFieldSpectra/Symmetric.md). The argument below separates the requested prime coordinates and removes the output correction in part 2.

## An elementary identity for multiplicities

Use positive rationals modulo squares, writing $[z]$ for the class of $z$. For an even integer $r\ge4$ put $c_r=\binom r2$. Products of the $[c_r]$ for $r\le \max(10,P+1)$ give every $[p]$ for primes $p\le P$, with no residual prime classes.

Indeed $c_4=6$, $c_6=15$, $c_{10}=45$. Therefore

$$
[5]=[c_{10}],\qquad [3]=[c_6 c_{10}],\qquad [2]=[c_4 c_6 c_{10}].
$$

For any larger prime take $c_{p+1}=p(p+1)/2$. Every prime dividing $(p+1)/2$ is smaller than $p$. Cancel these classes by induction. Retain just the parity of each chosen multiplicity index $r$ at every step. Thus each prime has an effectively determined set $L_p$ of at most $P+10$ indices with

$$
\left[\prod_{r\in L_p} c_r\right]=[p].
$$

Trial division on integers at most $P+1$ suffices for the induction.

## One block of the construction

Use objects that are uniquely decomposed into components and whose automorphisms permute isomorphic components with independent internal maps. Take two such single components $X,Y$ of the same size and let $b$ be their isomorphism bit. Include two copies of $X$ and $r-2$ copies of $Y$. Their contribution to the order is

$$
a(X)^2 a(Y)^{r-2}\,2!(r-2)!\,c_r^b ,
$$

where $a$ denotes the component automorphism order. For an isomorphic pair the permutation factor is $r!$, and for a nonisomorphic pair it is $2!(r-2)!$. All internal orders occur to even powers.

Include a second block with the same multiplicities, using a fixed inequivalent pair of single components at a fresh size. The product of the two contributions has class exactly $[c_r]^b$. Give every block its own size to prevent exchanges between blocks. For pair $i$ take these doubled blocks for each $r\in L_{p_i}$. The total order has class $\prod_i[p_i]^{b_i}$. Since the product of the indicated primes is squarefree, an integer order in this class is an integer square times that product.

## Graphs

For each block allocate a distinct size $s$ at least four greater than the largest original graph order. For equal-order inputs pad each graph with isolated vertices to order $s-1$, then add a universal vertex. This is the only universal vertex because of the padding. Removing it and cancelling equal numbers of isolated vertices recovers the original comparison. For fixed negative pairs use an edgeless graph and a one-edge graph on $s-1$ vertices before adjoining the universal vertex. Different input orders can also use this fixed negative pair.

Use disjoint unions of the resulting connected components. The order formula follows from permutation of connected components. Finally add one vertex adjacent to the entire union. It is the unique universal vertex since the union had at least two components. This makes the graph connected without changing its group.

## Symmetric cubes

We recall exactly the facts used from [the symmetric reduction](../TensorIsomorphismAndFieldSpectra/Symmetric.md). It sends an ordinary cube $T$ of side $s$ to a symmetric concise cube $F_T$ of side $12s+33$ with scalar centroid over every extension. Two images are ordinarily equivalent exactly when their sources are. For a concise source the order under each of the four conventions is its ordinary independent stabilizer order times a known factor $C_h(s,q)$.

For each block use distinct source sides $s$ at least the maximum input side and at least two. Zero-pad a same-format pair to the allocated cube. An ordinary equivalence extends, and any equivalence of padded forms gives an equivalence of their quotients by the three kernels. Since the original formats agree, this lifts by matching the kernels, proving reflection. Use zero and a tensor with just one nonzero entry for a fixed negative pair, also for unequal formats. Apply $F$ to each padded source to obtain the single components.

Take direct sums in the three ordered slots. For clarity the centroid consists of triples of endomorphisms that act identically when inserted in their respective slots. In a sum of concise forms each such triple is block diagonal. Testing one argument in one block and the other two in a different block forces an off-diagonal map to vanish by conciseness, and the argument applies to each slot. Thus the centroid is a product of scalar algebras. Automorphisms conjugate its primitive idempotents, which are the block projections. This proves the required permutation and independent-map formula for ordinary stabilizers.

Write $D$ for the resulting concise sum and $t$ for its side. Apply $F$ once more. For $Z=F_D$ the four orders are $C_h(t,q)$ times the ordinary order of $D$, proving part 3.

For part 2 allocate in advance a second collection of doubled blocks, one collection for each $p_i$ using precisely $L_{p_i}$, all at fresh sides. Use fixed comparisons with a bit $e_i$ still to be chosen. In the first block of each doubled block use identical zero sources for bit one or the fixed negative pair for bit zero. Its companion always uses the negative pair. The total side $t$ is now fixed independently of all answers and of the $e_i$.

Calculate $e_i=\nu_{p_i}(C_h(t,q))\bmod 2$. These computations only require the explicit products in the cited order formulas and repeated exact division by the specified primes. Their bit costs are polynomial in $t$ and $\log q$. The new ordinary order of the sum has class $\prod_i [p_i]^{b_i+e_i}$. The outer factor adds another $e_i$ to each designated valuation parity, so the output bit is $b_i$ as required. All primes outside the requested list are irrelevant to this last assertion.

There are $O(k(P+10))$ blocks with $O(P+10)$ components each, and the successive allocated sides grow by one per block. Both tensor applications of $F$ have linear side growth. This proves the size and time claims.

## Decision consequence

For either setting take one input and prime two. A two-sided unambiguous polynomial-time decision of the indicated valuation parity on the constructed outputs would decide the original isomorphism problem in $\mathrm{UP}\cap\mathrm{coUP}$. The tensor implication holds even for a test confined to simultaneous determinant-one stabilizers on symmetric cubes with scalar centroid. The construction does not supply that test. The results are informal mathematical proofs.
