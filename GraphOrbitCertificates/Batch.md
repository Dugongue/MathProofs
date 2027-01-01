# Two-sided ambiguity along successive projections

Fix two explicitly encoded graphs $X,Y$ of the same order $n$, allowing named colors. Write $G=\operatorname{Aut}(X)$ and $G'=\operatorname{Aut}(Y)$. On positives the isomorphisms are $fG=G'f$ for every comparison $f$. We count the accepting words of polynomial-time verifiers, using one encoding per bijection.

This chapter separates three quantities. One is the number of possible next images. Another is the number of them still distinguishable after using groups available **on both sides**. The third is the number of bits required to find a possible image inside an upper permutation group. In particular a bound on accepting words need not shorten the guessed string.

## 1. Arithmetic of the two-sided test

Let $A\le G$, $B\le G'$ be arbitrary subgroups given by generators or computed deterministically in polynomial time. On a positive pair there is a verifier with at most
$$
       \gcd([G:A],[G':B])=\frac{|G|}{\operatorname{lcm}(|A|,|B|)}
$$
accepting paths. Negative inputs always have none. The verifier need not know either index. A polynomial gcd suffices for FewP on the corresponding promise. Relatively prime indices suffice for UP.

**Proof.** Use the [two-sided comparison test](../GraphPinsAndAmbiguity/History.md). Check the guessed isomorphism $f$ and require it least in $f\langle A,f^{-1}Bf\rangle$. It suffices to minimize in one ordinary coset, by following point orbits and stabilizers. The least true comparison always passes. Every surviving map is least in its double coset $BfA$, which lies inside the tested coset. Each double coset has size divisible by both $|A|$ and $|B|$ since both actions are free and preserve the double coset. Summation proves the bound.

For each verifier in Sections 1–3 the direct isomorphism check ensures soundness. The stronger ambiguity conclusions use the indicated inequalities on positives.

## 2. Taking the gcd separately in each layer

Use a deterministic rule for requesting restrictions of a comparison in succession. For example, take one named color class of vertices at a time. More generally the next source and target sets of features are chosen from earlier answers, with the following requirements on a prefix that extends to a genuine comparison.

* Every extension induces a bijection between these two feature sets. The true source and target automorphisms fixing all previous features pointwise act on the respective new sets. These actions and comparison maps respect composition and identity.
* All sets, actions and choices are polynomial-time accessible on individual permutations. There are polynomially many stages, and a completed sequence determines the comparison. One can always request the whole vertex set as a final stage.
* For the current prefix compute generators for any subgroups $A_i,B_i$ of the two groups fixing earlier features pointwise. The choices are deterministic on that prefix. They may use both inputs.

These requirements apply, for instance, to vertices, ordered tuples or blocks of invariant partitions that are transported by all extensions. We use distinct tags when different sorts occur. Impose a polynomial clock and reject inconsistent data throughout.

Let $M_i$ and $M'_i$ be the **images** of the two full residual groups on the current feature sets, and $P_i,Q_i$ the respective images of $A_i,B_i$. On an extendible prefix the orders of $M_i,M'_i$ agree. Write $m_i=|M_i|$, $a_i=|P_i|$, $b_i=|Q_i|$.

**Theorem 1.** A polynomial-time verifier has at most
$$
 \max_f\ \prod_i\frac{m_i}{\operatorname{lcm}(a_i,b_i)}
       =\max_f\ \prod_i\gcd(m_i/a_i,m_i/b_i)
$$
accepting paths on positive inputs. Take the maximum over all true comparisons, evaluating the parameters along their respective prefixes. The product of the $m_i$ along any such path is $|G|$.

**Proof.** Guess a complete comparison $f$ once. At each stage require its induced map $u$ to be least in
$$
                 u\langle P_i,u^{-1}Q_i u\rangle .
$$
The comparisons extending the prefix form one coset of the full residual source group. Indeed, two extensions differ on the right by a source automorphism fixing all previous features, and composition with any such automorphism gives an extension. Consequently the possible next maps form a single coset $uM_i=M'_iu$. The tested coset lies inside it. Recursively choosing the least possible next map proves existence of a passing comparison.

The number of different next maps among passing comparisons is bounded by Section 1 applied to this projected coset. The number of leaves of a finite rooted tree is at most the maximum, over its paths to leaves, of the product of the branching numbers. This follows by always descending to a child with the largest number of descendant leaves. The completed sequence is injective on comparisons, proving the bound. Finally the successive group orders telescope by the kernel formula, with trivial final kernel by injectivity.

If the initial groups are simply restricted to the successive stabilizers, their projected orders also telescope. For each prime the sum of the minima of the two local index valuations is at most the minimum of their sums. Thus the bound improves or matches the single gcd. It remains valid when new subgroups are recovered after matching each layer. One may enlarge the local subgroups by any previous subgroups fixing all earlier data, taking pointwise stabilizers in the successive actions.

For example, on $2s$ uniquely named pairs, with no edges, suppose the source group available to the verifier flips the first $s$ pairs and the target group flips the last $s$. Both indices are $2^s$. Taking the pairs as separate layers gives one path. This separates the numerical bounds, as the single double coset already gives one path. To see a difference from the initial double-coset count, let both starting groups flip only the first $s$ pairs and recover the remaining flips after the first layer. There are $2^s$ initial double cosets and just one surviving path. These examples illustrate the estimates on easy graphs.

**A total language.** For a fixed schedule of named layers, suppose the subgroup choices on each side use only that input and the preceding layer sets, without using the matching of the layers. For example they can be computed by giving separate colors to the earlier features. Suppose further that positive integers $u_i,v_i$ divisible by the respective full projected group orders are available deterministically in polynomial time. One may always use the factorial of the layer size. Reject any input where
$$
            \prod_i\frac{\gcd(u_i,v_i)}
                              {\operatorname{lcm}(a_i,b_i)}>T(n).
$$
All data are determined before guessing, so this recognizes exactly the positive pairs satisfying the displayed budget in the direction $\le$. It has at most $T(n)$ accepting words. The test thus gives total UP and FewP languages for $T=1$ and a fixed polynomial $T$, respectively, without recognizing any promise on the unknown groups. One may use the order of the full group preserving an invariant coarsening of the induced structure on a layer whenever that order can be computed in polynomial time.

## 3. Adaptive single images

A single moving point need not form an invariant layer. There is a different bound for this case. At any extendible prefix of paired vertices compute any two subgroups $A,B$ of the true pointwise prefix stabilizers as before. Choose the next unmatched source point $x$ and fix an order of the unmatched target points, both deterministically from the prefix. Let $V$ be the set of possible images of $x$ under all extensions. This is a single full residual target orbit. Order the $B$-orbits in $V$ by their first elements as $V_1,\ldots,V_r$. Put $s=|Ax|$.

**Theorem 2.** In the product bound of Theorem 1 a step assigning $x$ can instead use the factor
$$
                  \#\{j : \sum_{\ell<j}|V_\ell|\le |V|-s\}.
$$
The expression is for analysis. No knowledge of $V$ is required.

**Proof.** Require $f(x)$ least in its orbit under $\langle fAf^{-1},B\rangle$. This is a subgroup of the residual target group, so the least possible image always passes. If the chosen image is in $V_j$ then it must be the first element of that orbit. The join orbit contains $f(Ax)$, and cannot meet any earlier $B$-orbit since it would then contain that entire orbit and its first element. This proves the bound. Use the same tree argument as before. The point and layer tests may be interleaved, provided the prefix still means an exact list of feature and point images.

In particular if $s+|V_1|>|V|$ there is only one choice. This allows either side to be exact at each step, or both to be incomplete. More generally one gets FewP if the sum of the logarithms of the factors is $O(\log n)$ along every true comparison. One can also impose all these tests on the [short pin verifier](../GraphPinsAndAmbiguity/History.md) when the prescribed source pins are assigned first in a fixed order, with the remaining points assigned in ordinary vertex order. The greedy least comparison in this order is the least extension inside its pin fiber. It therefore survives both tests.

## 4. Short guesses from a common upper action

Suppose all permissible next maps in a layer lie in a known coset $wW$, with $W$ a permutation group supplied by generators on the source layer. Then $M_i\le W$ on any extendible prefix. An upper bound on its index is
$$
               D=\frac{|W|}{\operatorname{lcm}(a_i,b_i)} .
$$
In fact any available upper bound $D$ on the index can be used, independently of the two-sided test. The actual subgroup and even the decision problem for extension of a next map may be unknown.

**Theorem 3.** On a layer of size $t$ one can restrict the candidates to a fixed list addressed by $O(\log(t+2)+\log D)$ bits, each entry evaluated in polynomial time in $t$, the group description length and $\log(D+1)$. The list contains an extendible map whenever the prefix is extendible and the index bound holds. Use just $w$ at index one.

Consequently in a layered verifier with common upper cosets one can guess just these addresses, provided the final images allow polynomial-time reconstruction and checking of the full comparison. For example the layers may be disjoint named sets covering all vertices. The sum of the bit bounds over the stages suffices by induction. The comparison at the end is checked directly. With a variable budget, take a polynomial clock and cap the total number of guessed bits by the desired bound. Completeness then requires the bound along the constructed path, for which an upper bound along every extendible path suffices.

There is a useful version for a simultaneous batch. Suppose a **single** common upper coset for the entire list of projected maps is given, possibly the direct product of the separate cosets. Suppose the true maps form one subcoset therein, of index at most $D$. This holds on a positive input for a fixed list of transported structures with all maps induced by the same comparison, since simultaneous projection is a homomorphism on the source group. In the direct product case, one may take the product of the layer index bounds computed on successive stabilizers, by the telescoping formula. One address of length $O(\log(t+2)+\log D)$ now suffices for the entire batch, with $t$ the total layer size. This removes the additive logarithmic cost per layer. If the remaining extensions can be decided in polynomial time, polynomial $D$ gives deterministic polynomial time by trying the list. Quasipolynomial $D$ gives polylogarithmically many guessed bits. The batch need not be a faithful action when a separate extension test is used.

The list may repeat maps, and a least map in the sense of Section 2 need not occur. This is a separate verifier. Counting one path per address is safe. Neither a conversion of arbitrary GI-query batches into common upper cosets nor a general small-index bound is assumed.

### Proof of the list theorem

We construct a list in $W$ hitting every left coset of every subgroup of index at most $D$. Multiplication by $w$ then gives the assertion. All logarithms are binary.

For the starting distribution use [Arvind, Mukhopadhyay, Nimbhorkar and Vasudev, Theorem 4.7 and Appendix C](https://arxiv.org/pdf/1201.3181#page=11) at a fixed constant error of $1/16$. It gives in deterministic polynomial time a polynomial-size list in an arbitrary permutation group of degree $t$ whose average left translation, on functions orthogonal to constants in the regular representation, has operator norm at most $1/16$. Use both directions of edges in the undirected Cayley graph. The trivial group is immediate. Round the list to a binary address space of size at least sixteen times its length, using the next power of two and counts differing by at most one. The sum of the absolute changes in weights is at most $1/16$, so the new norm is at most $1/8$. The starting address length is $O(\log(t+2))$.

For small errors we give the access details since a polynomial in $D$ is too expensive for evaluating a single guessed word. The argument uses [derandomized squaring](https://eccc.weizmann.ac.il/eccc-reports/2005/TR05-092/) and a [small-bias construction](https://doi.org/10.1002/rsa.3240030308).

Suppose the current list has $s$-bit indices $i$ and entries $g_i$. For an integer $e\ge 1$ construct a random binary mask $Z$ of length $s$ whose nonconstant parity expectations have absolute value at most $2^{-e}$. Let $h$ be the smallest power of two at least $e+\lceil\log(s+1)\rceil$. In the field of order $2^h$, choose independent uniform $x,y$ and set
$$
                 Z_j=\ell(yx^j),\qquad 0\le j<s,
$$
for any nonzero binary linear functional $\ell$. A nonempty parity corresponds to a nonzero polynomial $P$ of degree below $s$. Unless $P(x)=0$ the parity is uniform by varying $y$. The root bound proves the assertion. The field is constructed by repeated quadratic extensions. In the current field choose $c$ outside the image of the binary linear map $v\mapsto v^2+v$, whose kernel has size two. Linear elimination finds $c$ and $T^2+T+c$ is irreducible. Its quotient gives the next binary basis and multiplication table in polynomial cost. This suffices through dimension $h$ in time polynomial in $h$.

Use index $(i,x,y)$ to output $g_i g_{i+Z}$, with binary vector addition. If the old average has norm at most $\alpha$ on the nonconstant subspace, the new average has norm at most
$$
                           \alpha^2+2^{-e}.
$$
Indeed the transition from $i$ to $i+Z$ has operator norm at most $2^{-e}$ away from constants by the parity basis. For unit vectors $u,v$ orthogonal to constants, write the matrix coefficient of the product average as the averaged inner product of the arrays $g_i^{-1}u$ and $g_{i+Z}v$, writing group elements for their translation operators. Replacing the second index by an independent uniform one changes this by at most $2^{-e}$ by applying the transition estimate coordinatewise and Cauchy–Schwarz. The independent term is at most $\alpha^2$.

Begin with a bound $2^{-a}$ at $a=3$. Set $e=2a$ and replace $a$ by $2a-1$ in each round, stopping once $2^a\ge 2D$. There are $O(1+\log\log(D+2))$ rounds and the sum of their $e$ values is $O(1+\log D)$. If the final address length is $S$, each round adds $2h=O(e+\log(S+1))$ bits. Thus
$$
 S\le C\big(\log(t+2)+\log D+(1+\log\log(D+2))\log(S+1)\big)
$$
for an absolute $C$. Using $\log(S+1)=O(\sqrt S)$ and absorbing half of $S$ on the right gives $S=O(\log(t+2)+\log D)$, since $(1+\log\log(D+2))^2=O(1+\log D)$. An indexed word can be evaluated recursively. Each round doubles the number of calls, so the recursion has only polynomially many nodes in $\log(D+2)$.

For $L\le W$ of index $d\le D$, normalized indicators of left cosets in the regular representation form an orthonormal basis of a copy of the coset action. The norm estimate on the complement of constants bounds the error of each entry from $1/d$ by $1/(2D)$. The column indexed by $L$ therefore puts positive mass on every coset. This proves the list theorem.

### Scope

The arithmetic and list tests preserve correlations between layers by working with actual residual stabilizers. A projection that merely preserves the data already read may be strictly larger. In particular the [nonadaptive GI search theorem of Kaled](https://hexagonmath.org/2612.12758v1) takes the **true decision answers** as input to its decoder. The list theorem applies to unknown projected transporters covered by an explicit upper coset with the stated index bound. It does not supply those decision answers unconditionally.

## 5. An exact truncated count from one short nondeterministic count

Here is an application where the distinction between addresses and different maps matters. The emphasis on checking multiplicities at each reduction is shared with [Gregory Morse's Reduction Atlas](https://gregorymorse.github.io/NP-complete/atlas/). We give the full counting argument.

Suppose $wW$ is given on $t$ points and membership of a map in the desired set $C\subseteq wW$ is decidable in deterministic polynomial time. Assume $C$ is empty or a coset of a subgroup of $W$. For example, take all graph comparisons inside $wW$, testing each directly. Given an integer $D\ge1$ in binary, one can compute
$$
 \begin{cases}
       |C| & \text{if } |C|\ge |W|/D,\\
       0 & \text{otherwise}
 \end{cases}
$$
from a **single** accepting-path count with $O(\log(t+2)+\log D)$ nondeterministic bits and polynomial time per branch. This does not require any promise on the index. Equivalently the count is that of satisfying assignments of one polynomial-size CNF with this many input variables and a unique assignment to all auxiliary variables satisfying its gate definitions for each input. Thus when $D$ is polynomial the truncated count is deterministic polynomial time by enumeration.

**Proof.** Use the preceding list with parameter $4D^2$, accepting exactly the addresses whose translated entry lies in $C$. Write $L$ for the number of addresses, $c$ for the count. If $C$ is nonempty put $d=|W|/|C|$. The operator norm proof works at **every** index and gives
$$
                         |c/L-1/d|\le 1/(8D^2).
$$
The count vanishes if $C$ is empty. Distinct reciprocals $1/j$ for $1\le j\le D$ differ by at least $1/D^2$, and every reciprocal with index greater than $D$ is at distance at least $1/(D(D+1))$ from that list. Thus an empty set or a larger index cannot mimic an index in range.

Binary search in the decreasing sequence of reciprocals finds the unique $j\in[1,D]$ within the tolerance, if any, using exact rational arithmetic and polynomial cost in $\log(D+1)$ and the address length. Return $|W|/j$ in that case and zero otherwise. Obtain $|W|$ by successive point stabilizers. For the CNF version unroll the polynomial-time address test as a circuit, give every gate one variable and include clauses enforcing its exact truth table. Every address uniquely determines the gate variables by forward evaluation. A final unit clause on the output leaves exactly $c$ assignments.

In the graph case one can take $W=S_t$. This version counts comparisons exactly if the source has at most $D$ different labeled copies and the graphs are isomorphic. It returns zero on all other pairs. A smaller explicit ambient coset permits the same argument with the number of copies measured inside that coset's source group.
