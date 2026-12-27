# A projective jump for countable circuit meets

Use arbitrary binary languages with the product topology and the three nonuniform oracle circuit orders of [Exact pairs with one prescribed endpoint](../UniversalSpectra/Intervals.md). At length $m$, budget $k\ge1$ allows $(m+2)^k$ inputs, gates and wires in total including ordered oracle inputs. The unrestricted order has binary AND, OR, negation, constants and oracle gates. The bounded-round $\mathrm{NC}^1$ order imposes depth $k\lceil\log_2(m+2)\rceil$ and at most $k$ oracle gates along any path. The $\mathrm{TC}^0$ order allows unbounded AND, OR and majority and imposes depth $k$. Use one budget over all lengths, with arbitrary circuit choice at each length. Degrees identify mutually reducible languages. Write $0$ for the degree of the empty language.

**Theorem.** For a nonempty sequence of upper degrees consider the test that a given language represents their greatest lower bound.

1. In the unrestricted order the test is $\boldsymbol{\Pi}^0_3$-complete. Whenever a countable meet exists it is already the meet of some finite initial segment. Existence itself is $\boldsymbol{\Sigma}^0_4$-complete, even for decreasing sequences.
2. In either restricted order the test is $\boldsymbol{\Pi}^1_1$-complete, even with candidate $0$ and all but one upper language fixed. The same fixed sequence and the same continuous reduction work in both orders. On the full family produced by this reduction, a meet exists exactly when it is zero. In particular existence is coanalytic-hard and non-Borel. We make no coanalytic upper-bound claim for general existence.
3. In the hard family every finite subfamily has a nonzero common lower bound. When the whole cone is nonzero it has cofinality at least the dominating number $\mathfrak d$, and contains a continuum of pairwise incomparable nonzero degrees with pairwise meet zero. In the unrestricted order the same entire family of upper bounds always has a meet, equivalent to the varying upper language.

The hardness in (2) holds effectively on uniformly computable input sequences for the lightface $\Pi^1_1$ test. Thus the Borel bounds for [finite meets](../IntrinsicUniversality/Degrees.md) cannot persist to countable meets. All completeness assertions on spaces of languages use continuous reductions from zero-dimensional Polish spaces.

## 1. Finite determination without depth bounds

Write $I_j$ for the intersection of the principal ideals of the first $j$ languages $H_1,\ldots,H_j$, and $I$ for the entire intersection. The padding below adapts [countable interpolation](../NonuniformInterpolation/Proof.md). For any language $Y$ we claim
$$
 I\subseteq\downarrow Y\quad\Longleftrightarrow\quad
 \exists j\ \ I_j\subseteq\downarrow Y .
$$
If the right side fails, choose $Z_j$ in $I_j$ not reducible to $Y$. Pad its length $n$ to
$$
 M_j(n)=2^j(2(n+2)^{p_j}+1)
$$
with $p_j$ at least the budgets of its first $j$ reductions. Here the reductions are to $H_1,\ldots,H_j$. Ignore trailing input bits. For fixed $j$ the language on these lengths alone, zero elsewhere, is equivalent to $Z_j$, so at arbitrarily large such lengths its table fails budget $j$ from $Y$. Indeed a successful tail would suffice after hardwiring finite exceptions. Choose one such length per $j$ in increasing order. Form $Z$ from these single padded tables, zero elsewhere. It fails every fixed budget from $Y$. For each $i$, all its tables with $j\ge i$ have reductions to $H_i$ at a common budget since the original circuit size is at most the padded input length. The finitely many other tables cost a fixed budget. Hence $Z$ contradicts the left side.

By [the finite ideal theorem](../CircuitDegreeUniversality/Proof.md), each finite inclusion test here is $F_\sigma$. The candidate test is the conjunction
$$
 (\exists j\ I_j\subseteq\downarrow Y)\quad\land\quad
 (\forall i\ Y\le H_i).
$$
This gives the third-level bound. When true, $I_j=\downarrow Y$ for the indicated $j$. Thus existence is equivalent to
$$
 \exists j\ \bigl(I_j\text{ principal}\quad\land\quad
 \forall i\ I_j\subseteq\downarrow H_i\bigr).
$$
Finite principality is also $F_\sigma$ by the same theorem, giving the fourth-level bound.

For sharpness use the continuous Boolean embedding $S\mapsto e_S$ modulo finite sets of [Boolean factors and exact traces](../ExtremalCrossings/Degrees.md), above zero. Identify indices with row-column pairs of an arbitrary binary array. Let $H_j$ keep the complement of the ones in the first $j$ rows, via this embedding. The degrees decrease. The initial full degree $e_{\mathbb N}$ is the meet exactly when every row is finite. A meet exists exactly when only finitely many rows are infinite, since this means eventual stabilization. The array tests are respectively third-level universal and fourth-level existential complete by [the array argument](../IntrinsicUniversality/Degrees.md), §4. This proves (1).

## 2. One varying endpoint

Let $T$ be a tree of finite sequences of natural numbers, with the empty tree allowed. Replace it by the tree $T^+$ consisting of the empty node, the nodes $(0)^\frown s$ for $s\in T$, and all nodes $(r)^\frown 0^j$ for $r\ge1$ and $0\le j\le r$. Here $0^j$ means $j$ zeros. This continuous transformation preserves existence of an infinite branch and ensures nodes of arbitrarily large finite length.

Use a fixed computable enumeration without repetition of all pairs $(s,u)$ of finite sequences of the same positive length. Coordinates start at zero. Put
$$
 D_T=\{(s,u):s\in T^+\},\quad
 A_{j,k}=\{(s,u):|s|>j,\ s(j),u(j)\le k\}.
$$
Use the same sparse embedding as above, now chosen simultaneously in the three orders, with bottom zero and full language $H$. Its representatives $H_S$ consist of a fixed hard table at each selected length and zeros elsewhere. The full language and its sequence of marked lengths can be chosen computably. Take sufficiently spaced lengths as in the cited proof and at stage $t$ choose the first table failing budget $t$ in all three versions. Such tables exist for all sufficiently large lengths by counting circuit descriptions, and the finite tests are decidable. Only the Boolean meets and order reflection will be needed.

For each $j$ use [the effective exact-pair construction](../IntrinsicUniversality/Degrees.md), §§2–3, with endpoint $H$ and list $H_{A_{j,k}}$ for $k\ge1$. It gives a fixed language $Y_j$ with
$$
 \downarrow H\cap\downarrow Y_j
 =\bigcup_{k\ge1}\downarrow H_{A_{j,k}}
$$
simultaneously in the two restricted orders. We also require $H\le Y_j$ in the unrestricted order. As in the cited proof, overwrite table $n$ in list entry $n+1$ by the corresponding table of $H$. Each entry changes on just one length and retains its degree. The row at index $n+1$ in the path construction can be followed with polynomial size at unrestricted depth on inputs of length $n$. This yields the extra reduction. The languages $Y_j$ are uniformly computable.

Take the upper sequence
$$
 H_{D_T},\ H,\ Y_0,\ Y_1,\ \ldots .
$$
All fixed endpoints are independent of $T$. In the unrestricted order $H_{D_T}$ is below every listed degree. In the restricted orders, a degree $x$ lies in the common cone exactly when
$$
 x\le e_{D_T},\qquad
 \forall j\ \exists k\ x\le e_{A_{j,k}} .
$$

Every finite part has a nonzero lower bound. Choose a single $s$ in $T^+$ longer than all the tested coordinates by at least two. Let $u$ range over sequences of this length, zero except at the last coordinate. This gives an infinite set of pairs contained in $D_T$ and in each tested $A_{j,k}$ for a sufficiently large $k$. Its embedded degree works.

## 3. Branch extraction and cofinality

Given a nonzero common lower bound $x$, choose $k_j$ witnessing the last condition for each $j$. For every $r\ge1$ the finite intersection
$$
 D_T\cap\bigcap_{j<r} A_{j,k_j}
$$
is infinite since its degree dominates $x$ by the Boolean meet property. In particular $T^+$ has nodes of length $r$ bounded coordinatewise by the $k_j$, by taking prefixes. These bounded nodes form a finitely branching tree of unbounded height. Recursively choosing a child of unbounded remaining height gives an infinite branch.

Conversely fix any branch $b$ of $T^+$. For each $f\in\mathbb N^{\mathbb N}$ form the infinite set
$$
 S_f=\{(b\upharpoonright r,f\upharpoonright r):r\ge1\}.
$$
It is contained in $D_T$ and almost contained in $A_{j,k}$ whenever $k\ge\max(1,b(j),f(j))$. Hence $e_{S_f}$ is a nonzero common lower bound. Different $f$ give sets of finite intersection, proving the antichain assertion. If a member $x$ of the cone dominates $e_{S_f}$ then its chosen bounds $k_j$ must satisfy $k_j\ge f(j)$ at every coordinate by order reflection. Every cofinal family therefore gives a pointwise dominating family in Baire space, in particular one dominating under eventual comparison. Its size is at least $\mathfrak d$, which is uncountable by diagonalization. This rules out a greatest element.

## 4. Exact hyperdegrees of witnesses

For computable $T$ the hyperdegrees of **languages** representing nonzero members of the common cone in either restricted order are exactly the upward closure of the hyperdegrees of branches of $T$. Hyperdegrees identify reals mutually hyperarithmetic in one another. The assertion collects all representatives, since a nonuniform degree does not itself specify a hyperdegree.

Indeed given such a representative $Z$, for each $j$ use its Turing jump $Z'$ to find a pair $(k_j,p_j)$ certifying reduction to $H_{A_{j,k_j}}$ at budget $p_j$. For fixed parameters this is a universal number quantifier over tests decidable relative to $Z$, since each length permits only finitely many circuits and the target language is uniformly computable. The coordinate bounds now define the finitely branching tree of §3 effectively in $Z'$, including a computable-in-$Z'$ finite bound on each level. Existence of extensions to every depth is decidable in $Z''$. Choosing the first viable successor throughout gives a branch of $T^+$ and hence of $T$ computable in $Z''$.

Conversely let a branch of $T$ be hyperarithmetic in a real $A$. Prefix the branch by zero to give $b$ and take $f$ the bits of $A$. The representative $H_{S_f}$ is hyperarithmetic in $A$. It also computes $A$ by ordinary Turing reduction. Indeed at any desired positive depth search the effective list of pairs at that depth until the marked table has a one. Each selected hard table is nonzero and exactly one pair at that depth is selected. Its second component supplies the desired prefix of $A$. This proves the claim.

In particular a uniformly computable upper sequence can have nonzero common lower bounds but **no hyperarithmetic representative of any nonzero common lower bound**, even though every finite part has a computable nonzero lower bound by §2. Take a recursive tree with branches but no hyperarithmetic branch by [Kleene's theorem, as stated in Gregoriades, Theorem 2.4 and §3.1](https://arxiv.org/pdf/1701.03735#page=28).

## 5. Complexity and geometry

Reducibility is a countable union over budgets of closed finite-table conditions. Failure of the candidate test is either failure of a lower-bound comparison or existence of a language below all bounds and not below the candidate. This is analytic. The construction above reduces well-foundedness to the candidate test with candidate zero, and to existence. Recall that a closed subset of Baire space times Baire space is the branch set of its tree of paired prefixes. At input $x$ retain the second prefixes paired with the corresponding prefixes of $x$. This is a continuous tree map with a branch exactly on the projection. Thus well-foundedness is coanalytic-complete. The same proof applies to recursive trees for the effective assertion, using the recursive-tree normal form for lightface analytic predicates. On uniformly computable families the comparison tests are arithmetic, giving the matching effective upper bound for the candidate test.

There is also a single geometric realization. In the [four-dimensional arithmetic body](../IntrinsicUniversality/Lattices.md), §1, encode the varying language by a set vertex using a fixed computable enumeration of words. All fixed upper languages have uniformly arithmetic bit predicates. The assertion that every set vertex coding a common lower language reduces to the empty language is a single first-order formula of the ordinary face order, by the interpretation of second-order arithmetic there. Its truth set on the Cantor sort is coanalytic-complete in the Euclidean topology, since the sort is homeomorphic to language space and the varying endpoint map is continuous. The same conclusion transfers to the six-observation face and the sum-optimal index coding face by §3 of that result.

These proofs are informal. The separation is between relations on representatives of nonuniform degree orders.
