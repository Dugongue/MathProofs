# Short order descriptions and smart queries to Unique-SAT

Write $\log=\log_2$. The degree of a permutation action is the size of the set acted on. A **smart** computation asks only formulas with zero or one satisfying assignment along its actual path, using the corresponding bit as the answer. There is no promise on a hypothetical continuation after an incorrect answer. All verifiers below have one encoding per witness. Circuits for deterministic tests give parsimonious CNF by requiring the correct value at every gate and a true output.

## 1. How many bits does a permutation group order need?

[Beals, Chang, Gasarch and Torán, Theorem 6.3 and Section 7](https://www.cs.umd.edu/~gasarch/papers/numauto.pdf#page=17) give an oblivious enumeration with description length $O(\sqrt{n\log n})$ and a lower bound of order $\sqrt{n/\log n}$. We match the latter by grouping the alternating factors together. The remaining simple factors have a sparse set of possible types at each scale.

**Theorem 1.** There are uniform deterministic algorithms, polynomial in $n$, with the following properties. From generators of any $H\le S_n$ one can compute a string of

$$
O\left(\sqrt{n/\log(n+2)}\right)
$$

bits from which a decoder given only $n$ and that string recovers $|H|$. The input generating list may be of polynomial size. In particular, the log of the number of possible orders is $\Theta(\sqrt{n/\log(n+2)})$, even for automorphism groups of simple graphs, asymptotically. The code need not be the same for distinct groups of the same order. Oblivious enumeration means the decoder can generate a list covering all orders given the degree alone, with polynomial work per index. It may also emit other numbers.

### A bound on the composition factors

For simple $T$ let $m(T)$ be its smallest index of a proper subgroup. Give $C_2$ weight zero and every other simple $T$ weight $m(T)$. Write $w(G)$ for the sum of these weights over composition factors with multiplicity. It is additive over normal subgroups by Jordan–Hölder. Also $w(G)\le |G|$, since the sum of a nonempty list of integers at least two is at most their product.

We use two standard consequences of the classification of finite simple groups.

1. For nonabelian simple $T$, $|\operatorname{Out}(T)|=O(m(T))$.
2. Excluding alternating groups, the number of simple types with $m(T)\le x$ is $O(x/\log(x+2))$. A list covering them with this bound, with their orders and minimum degrees, can be formed in time polynomial in $x$.

Here are details of the inputs. Use the minimum-index tables in [Guest, Morris, Praeger and Spiga, Table 4](https://arxiv.org/pdf/1301.5166#page=16) and the simple group order and outer automorphism formulas in Conway, Curtis, Norton, Parker and Wilson, *Atlas of Finite Groups*, introductory tables. For alternating groups $m(A_d)=d$ for $d\ge5$ and the outer order is at most four. Sporadic groups and small exceptional parameters cost a constant. For groups of Lie type with field parameter $q=p^f$ and rank $r$, the diagonal, field and graph factors give outer order $O((r+1)f)$, including twisted types. The minimum degrees are at least $c q$ for an absolute $c>0$, and at least $c q^{r/2}$ in the unbounded-rank classical families for $r\ge 6$, immediately from the table. Thus $r=O(\log(x+2))$ and the first bound follows. At bounded ranks there are constantly many families per prime power up to $O(x)$, hence $O(x/\log(x+2))$ types by the prime number theorem and the elementary $O(\sqrt x\log(x+2))$ bound on higher powers. For classical ranks at least six the crude count $O(x^{1/3}\log(x+2))$ suffices. Cyclic groups contribute just the primes. Loop over the indicated parameters and apply the formulas, using one convention for isomorphic types. Duplicated descriptions would also be harmless. Only integers of polynomial bit length occur.

**Lemma 2.** For some absolute constant $C$ and all $G\le S_n$, $n\ge1$,

$$
w(G)\le C(n-1).
$$

**Proof.** First suppose a direct power $T^k$ of a nonabelian simple group is faithful and transitive of degree $n$. Then

$$
n\ge k\, m(T).
\tag{1}
$$

To see this let $U$ be a point stabilizer. It contains no direct factor. Write $r$ for the number of coordinates on which $U$ projects properly and $s=k-r$. The image on the $s$ full coordinates is a product of diagonal copies of $T$ on disjoint sets of coordinates. Indeed on adding a full coordinate the kernel of projection to the preceding coordinates is either that whole factor or trivial by normality. In the latter case the new coordinate is a surjection from the old product, so is an isomorphism on one factor and trivial on all others by commutation.

No singleton diagonal block can occur. The image of $U$ on the $r$ proper coordinates has no $T$ composition factor, as one sees by taking successive projections with kernels inside proper subgroups of $T$. In the image on the full coordinates, the image of the kernel of projection to the proper coordinates is normal, and its quotient is a quotient of the image on the proper coordinates. That quotient must be trivial since all composition factors on the full side are $T$. A singleton block would now give a direct factor in $U$. Thus

$$
[T^k:U]\ge m(T)^r |T|^{\lceil s/2\rceil}.
$$

If $s>0$ then $s\ge2$ because singleton blocks were excluded. Using $|T|\ge 2m(T)$ gives (1), since $(2m)^{\lceil s/2\rceil}\ge sm$ for $s\ge2$, $m^r\ge rm$ for $r\ge1$, and a product of two integers at least two dominates their sum.

Now induct on $n$. An intransitive action splits by restriction to an orbit and action of its kernel on the complement. A transitive imprimitive action with $b$ blocks of size $a$ has quotient of degree $b$ and kernel inside $S_a^b$. Successive projections give the bound $C(b-1)+bC(a-1)=C(n-1)$. The degree-one case is immediate.

In a primitive action choose a minimal nontrivial normal subgroup $N$. It is transitive by its orbit partition, and is a direct power of a simple group by characteristic simplicity. If abelian it is regular, since its point stabilizers are all equal. Thus $n=p^e$ and a point stabilizer acts faithfully and linearly on $N$. For $p=2$ the cost of $N$ vanishes and induction on the other $n-1$ points suffices. For odd $p$, the linear action on lines has degree $u=(n-1)/(p-1)$ with kernel of size at most $p-1$ by scalarity. Therefore

$$
w(G)\le ep+(p-1)+C(u-1)\le C(n-1)
$$

for $C\ge4$, since $ep\le n$ and $u\le(n-1)/2$.

Otherwise write $N=T^k$ and $m=m(T)$. The centralizer of $N$ in $G$ is trivial or transitive, by primitivity. It acts freely since it centralizes a transitive group. If transitive, $N$ also acts freely, so both are regular and the centralizer is isomorphic to $N$ by left and right regular actions. Factoring out the product of $N$ and its centralizer leaves a subgroup of $\operatorname{Out}(T)^k\rtimes S_k$, by conjugation on the simple direct factors. Thus

$$
w(G)\le 2km+k|\operatorname{Out}(T)|+C(k-1).
$$

Here the middle term follows by successive projections and $w(F)\le|F|$ for each subgroup of the outer group. Since $n\ge km$ and $m\ge5$, choosing $C$ sufficiently large in the first classification bound absorbs the first two terms in $C(n-k)$. This proves the lemma. $\square$

### Proof of Theorem 1

Use polynomial-time permutation group composition series and simple factor recognition, as in [Kantor and Luks, P10 and P12](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). Take dyadic scales $y=1,2,4,\ldots$ up to $Cn$.

* For simple types other than alternating factors $A_d$ ($d\ge5$) and $C_2$ of weight in $[y,2y)$, store the multiplicity vector. Its length is $O(y/\log(y+2))$ and its coordinate sum is at most $Cn/y$.
* For the factors $A_{d_i}$, store their number $a$ and consider $F=\prod_i d_i!$. Since $\sum_i d_i\le Cn$, the sequence of valuations $e_p=v_p(F)$ for primes $y\le p<2y$ is weakly decreasing and bounded by $2Cn/y$ for $y\ge2$. Indeed Legendre's formula is a sum of decreasing floors. Store the successive drops, including the final drop to zero. These are again nonnegative vectors of length $O(y/\log(y+2))$ and sum $O(n/y)$. The alternating contribution is $F/2^a$.
* The number of factors $C_2$ needs only $O(\log(n+2))$ bits by divisibility by $n!$.

A vector of length $u$ with sum at most $v$ has $\binom{u+v}{u}$ possibilities by adding a slack coordinate. Its lexicographic index is computable and invertible in polynomial time by counting completions with binomial coefficients. Use the actual dictionary size or number of primes for $u$ and a fixed upper bound for $v$. Encoding each vector takes at most

$$
1+\min(u,v)\log\!\left(e(1+\max(u,v)/\min(u,v))\right)
$$

bits for nonzero parameters. To sum, put $Y=\sqrt{n\log(n+2)}$ and $Z=n/Y$. Scales $y<n^{1/4}$ contribute $O(n^{1/4}\log(n+2))$ by coding entries separately if preferable. At the other scales the two bounds for $u,v$ are constant multiples of $Z(y/Y)$ and $Z(Y/y)$ respectively. The binomial coefficient is increasing in each argument, so scales with $2^j\le\max(y/Y,Y/y)<2^{j+1}$ cost $O(1+Z(j+1)2^{-j})$ each. There are constantly many per $j$. Summing gives $O(Z)$ bits. Sizes can be precomputed from $n$ alone, with unused indices decoded to a fixed default. This proves the claimed uniform upper bound.

For the lower bound take primes between five and $cY$ for a sufficiently small fixed $c>0$. There are $\Theta(Z)$ such primes with sum at most $n$ by the prime number theorem. Among their subsets fix a common sum attained by at least $2^{\Theta(Z)}/(n+1)$ choices. Use one cycle of each selected length and fill with isolated vertices. The number of isolated vertices is fixed. The cycles have distinct lengths, and each contributes its dihedral order $2p$. Removing the common factorial of the isolated vertices and taking the odd part recovers the chosen primes. This yields the lower bound. $\square$

In particular the reversal from a short index to an order needs no group generators. The lower bound concerns lists independent of the input graph and does not lower-bound a decision procedure's number of queries.

## 2. Smart computations with few affirmative answers

Distinguish $M$, where valid witnesses exist exactly on positives and the maximum score is then attained once, from $M_{\rm tot}$, where every input has a unique maximum witness and a polynomial-time predicate of it gives the answer. Scores are polynomially bounded nonnegative **values**. Empty inputs to a partial witness relation can be handled by shifting scores by one and adding a fixed dummy at zero, with default decision zero. See [the score conventions](../IsomorphismOrdersAndOrbitCharacters/Classes.md).

**Theorem 3.** For total languages the following conditions are equivalent.

1. Membership in $M_{\rm tot}$.
2. Smart polynomial-time access to Unique-SAT using at most one affirmative answer on each actual path, with either decision allowed at that answer.
3. The same access with any constant bound on the number of affirmative answers.
4. The same access in any constant number of adaptive rounds of polynomial-size parallel batches, **followed by** smart access with a constant bound on the number of affirmative answers. The final stage may be fully adaptive.

Requiring the decision in part 2 to be affirmative exactly when an affirmative answer occurs gives precisely $M$. A further equivalent variant of part 4 permits any polynomial number of batches of known widths $q_i$ whenever $\prod_i(q_i+1)$ is polynomially bounded. This includes a logarithmic total number of adaptive queries before the final stage.

**Proof.** Scan scores from highest to lowest. At each score ask first for a witness giving decision one, then for a witness giving decision zero. Halt at the first affirmative answer. All earlier scores were empty and the first occupied score has only one witness, so every query made is promised. The positive-only variant simply asks for existence at each exact score.

Conversely pad the final stage to a fixed polynomial number of calls with unsatisfiable queries. Guess its answer vector restricted to at most the permitted number of ones, and guess all earlier batch vectors. For each yes answer require one satisfying assignment and for each no answer no additional data. Simulate deterministically using these guessed bits. Score the resulting record by the lexicographic rank of

$$
(\text{first batch yes count},\ldots,\text{last batch yes count},
\text{final stage answer vector}).
$$

Use ordinary lexicographic order on binary vectors with $1>0$, ranking only vectors within the weight bound. Mixed radices and binomial counting give polynomially bounded ranks computable in polynomial time. At a first mistaken batch only yes answers can have been omitted, since the batch questions are the genuine ones. This strictly lowers the count. With all batches correct, the first mistaken final answer similarly omits a yes and lowers the lexicographic rank. The true record wins uniquely by smartness and supplies the decision. For the positive-only converse with at most one yes, just use the queries generated on the all-no path in order, giving earlier questions higher priority and using satisfying assignments as witnesses. On negatives they are all empty and the first nonempty one on positives has a unique assignment. $\square$

Smart GI membership was established by [Crasmaru, Glaßer, Regan and Sengupta, Theorem 2](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf#page=9) via Arvind–Kurur. For distinctions between adaptive and nonadaptive promise queries see [Spakowski and Tripathi](https://ccc.cs.uni-duesseldorf.de/~spakowski/papers/SpakowskiTripathi_HierarchicalUnambiguity_MFCS06.pdf). Theorem 3 bounds the affirmative answers of the resulting procedure. The reverse conversion may increase the number of rounds. Smart simulations compose by following genuine calls. Their signed-count simulation multiplies the number of satisfying assignments on guessed yes answers and one minus that number on guessed no answers. A first error contributes a zero factor, irrespective of later invalid queries. Thus unrestricted smart access still gives $\mathsf{SPP}$ by summing signed products on accepting transcripts. The bounded-answer equivalence does not assert the converse for unrestricted access.

## 3. One source group, many comparisons and the exact order

Use the polynomial-time subgroup invariant $\rho$ of [the subgroup score theorem](../GraphAndTensorIsomorphismRecovery/Recovery.md). It increases strictly under proper subgroup inclusion and ranges from zero to $\lambda_n=\lfloor(3n-1)/2\rfloor-b(n)$ on $S_n$ for $n\ge1$, with $b(n)$ the binary digit sum. Its ingredients include the [Cameron–Solomon–Turull chain theorem](https://doi.org/10.1016/0021-8693(89)90256-1) and polynomial-time composition factor recognition. For an elementary variant use $\lfloor\log|H|\rfloor$ with maximum $\lfloor\log(n!)\rfloor$ by Lagrange.

Use the canonical table of a permutation subgroup for a fixed vertex ordering. At each point list, sorted by image, the lexicographically least permutation realizing each attainable image while fixing the earlier points. Tables are unique and generate the group by undoing images successively. Given a proposed table, recompute it on its generators and compare. Coset minimization fixes the smallest attainable next image and continues with its point stabilizer. All these operations run in polynomial time by [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). The subgroup test for $H\le K=\operatorname{Aut}(X)$ checks the generators.

**Theorem 4.** Suppose polynomial-time verification accepts canonical tables for the groups $H\le K$ in a family including $K$ itself, with integer score in $[0,l-1]$ maximized strictly at $K$. For one source $X$ the following deterministic smart bounds hold.

* Either decision on $(X,Y)$ takes at most $l$ calls and at most one affirmative answer.
* After at most $l-1$ calls, at most one affirmative, a single parallel batch can return any polynomial list of comparisons from $X$, one call per target, and any desired bits of the full table or polynomial-time functions thereof, one call per bit. Targets can also be selected adaptively at the same cost per comparison.
* The exact order costs at most $l-1+O(\sqrt{n/\log(n+2)})$ calls in all. Hence unrestricted exact order takes at most $\lambda_n+O(\sqrt{n/\log(n+2)})$ calls. Allowing $O(n/\log n)$ extra calls limits the total number of affirmative answers for exact order to $1+O(\sqrt n/(\log n)^{3/2})$.

Here $l=\lambda_n+1$ always works for graphs. The same conclusions hold for explicitly encoded colored hypergraphs on $n$ points, with polynomial time measured in actual input length.

**Proof.** Attach to a table one isomorphism $g:X\to Y$ least in $gH$. On a positive input all transporters lie in a single left coset of $K$, giving exactly one highest witness. On negatives the relation is empty. Scan the exact scores downward and stop on a yes. Either answer convention is available by changing the output.

For the second assertion scan just the table scores, inferring the bottom level if all higher levels were empty. With the true score fixed there is one feasible table. Each comparison query guesses this table and the least transporter jointly. Every bit query guesses the table and tests the bit. Thus no table has to be transmitted to the deterministic machine. Theorem 1 supplies the short order string. For the last bound let its padded length be $z=\Theta(\sqrt{n/\log n})$. Encode it as a subset of size $r=\lceil 4z/\log n\rceil$ of $m=\lceil n/\log n\rceil$ positions. For large $n$,

$$
\log\binom mr\ge r\log(m/r)\ge z.
$$

Lexicographic subset ranking and inversion use binomial coefficients. Ask for the indicator bits in parallel, obtaining exactly $r$ affirmative answers there. Bounded degrees can be handled directly. $\square$

For a polynomial batch with $s$ distinct sources one can use a single affirmative answer during score discovery by summing the scores of the $s$ tables and descending through at most $\sum_i(l_i-1)$ levels above zero. The unique maximum tuple is then available inside any subsequent bit test. To obtain **any polynomial-time Boolean function of the comparison bits** with just one affirmative answer altogether, append a guessed affirmative subset of the $t$ comparisons with least transporters relative to the guessed source tables. Add the subset size to the sum of scores. A false affirmative has no certificate. The maximum therefore contains all true affirmatives and is unique. Apply Theorem 3, with at most $2(1+t+\sum_i(l_i-1))$ calls. In particular a large shared source incurs its score cost just once.

### Hidden partitions and quotient scores

**Theorem 5.** Suppose $K=\operatorname{Aut}(X)$ is transitive on $n$ points. Fix a polynomial-time computable nonempty list of allowed divisors $d$ of $n$ satisfying

$$
d\le c\log(n+2),\qquad \Omega(d)\le c
$$

for an arbitrary fixed constant $c$, where $\Omega$ counts prime factors with multiplicity. Assume some $K$-invariant partition has block size on the list. Put $b=\max_d n/d$. All bounds in Theorem 4 hold with $l=\lambda_b+1$. In particular a hidden block size that is prime and of order $\log n$ gives $O(n/\log n)$ smart queries for either decision and for exact order.

If all eligible induced actions of $K$ on blocks are primitive, $l=O(\log^2(n+2))$ suffices for decisions and for access to the table inside subsequent bit tests. The same bound applies when eligibility forces the number of blocks to be prime. The hypothesis $\Omega(d)\le c$ may be dropped if an input-specified set of $O(\log(n+2))$ vertices is required to contain the block of vertex one in every eligible partition, retaining the promise that at least one eligible partition exists.

**Proof.** Restrict guesses to transitive $H\le K$. Enumerate all eligible $H$-invariant partitions. Indeed the block of vertex one determines all others by transitivity. Starting from equality, generate an invariant equivalence by adjoining pairs $(1,v)$ from this block and closing under the group generators and equivalence. Whenever the current block is too small, choose $v$ in the desired block outside the current one. At each step the new common block size strictly increases by an integer factor and divides $d$. Thus at most $\Omega(d)$ pairs suffice. Try every such list and remove duplicates. In the variant with a specified set just enumerate its subsets containing one and test their translates using generators, rejecting if there are overlapping distinct translates. For this test it suffices to traverse at most $n$ disjoint translates before success or rejection.

For each partition $\mathcal P$ so found, color every block separately, retaining original colors as well. Compute the full color-preserving automorphism group $K_{(\mathcal P)}$ by [Arvind, Das, Köbler and Toda, Theorem 7](https://drops.dagstuhl.de/storage/00lipics/lipics-vol008-fsttcs2010/LIPIcs.FSTTCS.2010.327/LIPIcs.FSTTCS.2010.327.pdf#page=6), in $2^{O(d)}$ times a polynomial in input size. Require $K_{(\mathcal P)}\le H$. Reject empty partition lists. The full group passes, and this test computes the actual kernel on the entire object, including all inter-block constraints.

Give $H$ score

$$
\min_{\mathcal P}\rho(H^{\mathcal P}),
$$

where $H^{\mathcal P}$ is the permutation image on blocks. This is at most $\lambda_b$ by inclusion into $S_b$. Choose any minimizing partition for $K$. It is also on the list for each surviving $H$. If $H<K$, equality of their images there is impossible, since $H$ already contains the full kernel. Consequently the score at $H$ is strictly smaller than at $K$. The minimizing partition is never guessed as an extra witness.

For the primitive version use the polynomial-time list of $O(\log^2(n+2))$ possible final scores for each degree from [the primitive group estimate, Theorem 4](../IsomorphismWitnessBounds/Queries.md). At a partition of degree $e$ replace $\rho$ by the number of entries of the degree-$e$ list at most $\rho$, and take the minimum as before. At the minimizing partition for $K$ its actual score is listed, so a smaller subgroup image strictly loses there. There is no union cost over the degrees. $\square$

If a partition is supplied and invariant, with kernel computable in polynomial time, restrict the guesses to groups containing that kernel and use the quotient score directly. Transitivity is then unnecessary. The hidden-partition theorem makes no sublinear assertion for unrestricted graphs.

## 4. Scope of smart reductions

The descending search works equally well if a matrix stabilizer of order $h$ has valid polynomial-length records with values dividing $h$ and exactly one record with value $h$. Use the integer log score. If this record gives a polynomial-time coset selector, test the record at the recovered score and a selected transporter jointly. With ambient group $J$ this uses at most $\lfloor\log |J|\rfloor+1$ decision calls, without transmitting the record. Even without a selector, the exact order alone takes at most $\lfloor\log |J|\rfloor+1$ calls under the record hypothesis. If the true score is $r$, descent used at most $\lfloor\log |J|\rfloor-r+1$ calls, and the top binary digit is known so the remaining $r$ digits can be queried in parallel at that score. This is a sufficient hypothesis. A family with many records attaining $h$ cannot be substituted directly. For variable tensor order the polynomial clock refers to the dense input length.

In descent the exact-level and threshold tests alone force a top-down schedule only in an opaque model where all count profiles are possible and the algorithm sees only earlier replies. With highest unexcluded level $k$, a unique word there and two at any specified lower level make that lower query unsafe. This argument cannot preclude exploiting the input, omitting a forced final answer or replacing the tests. Likewise many representatives guarantee some crowded prefix bucket, even though a chosen bucket may be empty or unique. For example a first bit can single out the identity. A bottom-up enumeration of cosets that additionally reads satisfying assignments must charge the bit queries as well as the existence tests.
