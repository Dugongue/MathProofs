# How much can a single bit of the group order encode?

All graphs are finite, simple and given explicitly. Put $a(X)=|\operatorname{Aut}X|$. Write $\mathcal L=\mathsf P^{\mathrm{GI}[O(\log n)]}$ for deterministic polynomial time with logarithmically many adaptive GI decision queries, where $n$ measures the original input length. Reductions for completeness are polynomial-time many-one reductions.

## Theorem 1

Each of the following languages and its complement is complete for $\mathcal L$.

* $a(X)$ is a perfect $k$th power, for any fixed $k\ge2$.
* $\nu_p(a(X))\bmod k$ belongs to $S$, for any fixed prime $p$, fixed $k\ge2$ and nonempty proper $S\subset\mathbb Z/k\mathbb Z$.

Here $\nu_p$ counts the exponent of $p$. In particular the parity of this exponent for $p=2$ is a different question from divisibility of the order by 2. The latter is an example of [modular graph automorphism](https://doi.org/10.1137/S0097539799358227).

The reductions can have connected outputs of diameter two, vertex connectivity at least half the order rounded down, and an odd number of spanning trees. In the perfect-power case they can additionally have the promise that the order is either $u^k$ or $2u^k$ for some positive integer $u$. No value of $u$ is supplied.

### Encoding conventions

Use disjoint palettes for distinct node types and auxiliary roles. We use vertex colors, with fixed meanings shared across a comparison. To remove colors numbered from 1, attach to each original vertex three private paths of lengths $1,2,3+c$ for its color $c$. Old vertices are precisely those of degree at least three. The paths at one vertex are distinguished by their lengths and extend every color-preserving map uniquely. Compress any color list jointly first. An optional separate root joined to every vertex of this encoded graph makes it connected. For at least two old vertices this root is the unique universal vertex. A constant number of uniquely colored singleton vertices can always be adjoined beforehand. These operations preserve the order and transporters. We use different colors or typed roots to forbid unintended interchanges between blocks. Bounded-arity relations can likewise be encoded by one node per tuple and distinct position nodes linked to their arguments. There is exactly one extension on these nodes.

### A single comparison

Write $A,B$ for connected encodings of the two inputs, $a=a(A), b=a(B)$, and $\delta=[A\cong B]$. Form a block of $p-1$ indistinguishable copies of $A$ and one of $B$, all disjoint. Its automorphism order is

$$
  D p^\delta,\qquad D=(p-1)!\,a^{p-1}b.
$$

Indeed, if they are all isomorphic the component permutation factor is $p!$. Otherwise it is $(p-1)!$. Add $k-1$ separately tagged blocks, each containing $p-1$ interchangeable copies of $A$ and a separately distinguished $B$. This gives

$$
                    D^k p^\delta. \tag{1}
$$

This argument uses no order oracle. In particular $p=k=2$ gives $(ab)^2 2^\delta$. An extra distinguished pair of interchangeable vertices flips the square test on these outputs. Thus even a single graph comparison in either direction reduces to the square test.

### Compiling logarithmically many adaptive queries

We spell out the Boolean construction. For graph pairs $(A,B)$ and $(C,D)$ let $[A,C]$ denote a tagged ordered pair of graphs under a new root. Conjunction compares $[A,C]$ with $[B,D]$. Disjunction compares the two unordered pairs

$$
 \{[A,C],[B,D]\}\quad\text{and}\quad\{[A,D],[B,C]\}.
$$

The two possible matchings give precisely the two alternatives. Use a tree of typed roots with child position colors for ordered pairs and identical child roles for unordered pairs. Give leaves their own type, attached under a leaf root. Depth and parent roles can be recorded explicitly. This costs constant duplication per layer, with a single color removal at the end. Hence a polynomial-size, logarithmic-depth, fan-in-two monotone Boolean circuit of GI tests compiles to one polynomial-size GI test, by unfolding. Constants have fixed yes and no pairs.

Clock the machine and reject simulations that exceed its polynomial time or query budget, including on hypothetical answer strings. Pad the oracle machine to exactly $d=O(\log n)$ questions with ignored queries. Simulate it on each possible answer string $s$, viewed as a binary integer with the first answer most significant. Call $s$ feasible if every asserted 1 is true on that path. This is a conjunction of positive GI tests. The greatest feasible string is the actual transcript $t$. The first place any greater string differs would assert 1 for a query truly answered 0 on the shared prefix.

Let $B_r$ be the disjunction of feasibility for $s\ge r$, setting $B_{2^d}=0$. These are single GI comparisons by balanced trees. As Boolean values $B_r=[t\ge r]$. For any selected set $I$ of leaves,

$$
 \sum_{r\in I}(B_r-B_{r+1})=[t\in I].
$$

Apply (1) to each comparison, using separate tags, and implement a minus sign by $k-1$ copies. The order is a $k$th power times $p^{[t\in I]}$, absorbing multiples of $k$ into that power. For perfect powers use $p=2$ and the rejecting leaves. For the residue test choose $c\notin S$ with $c+1\in S$ cyclically and take the accepting leaves. Append $c$ distinguished groups of $p$ interchangeable points, each with order $p!$ of valuation one, using $0\le c<k$. Reversing the chosen leaves gives hardness for complements.

### Upper bound

For each $i$ and $j\ge i$ in a graph on $N$ vertices ask whether an automorphism fixing the earlier vertices takes $i$ to $j$. Individual colors give ordinary GI queries. Let $s_i$ be the sum of these bits in row $i$. Orbit-stabilizer along the chain gives

$$
                     a(X)=\prod_{i=1}^N s_i.
$$

This is the classical counting reduction, also described by [Booth and Colbourn](https://cs.uwaterloo.ca/research/tr/1977/CS-77-04.pdf#page=6). For each prime $p\le N$ compute the row contribution $\nu_p(s_i)\bmod k$ by testing $s_i=j$ for each possible value and looking up the residue. The queries with $p>N$ have residue zero. Use polynomial-time constructible logarithmic-depth sorting networks on bits for the row thresholds, as in [Ajtai, Komlós and Szemerédi](https://doi.org/10.1007/BF02579338). Combine residues by a balanced fixed-modulus addition tree. Perfect powers require all residues zero. This gives polynomial-size fan-in-two Boolean postprocessing of logarithmic depth.

Here is why that depth suffices. Binary search the weight $w$ of the entire list of GI bits using monotone thresholds, each compiled to one GI query. Push negations to leaves by computing both polarities. At actual weight $w$, each negated bit $\neg x_i$ equals $[\sum_{j\ne i}x_j\ge w]$. Substitution now gives a monotone logarithmic-depth circuit, hence just one more GI question. This proves membership, including for the complementary tests. We make no identification with unrestricted polynomial-time truth-table access to GI.

### Preserving order under graph restrictions

First apply the color encoding, with enough rigid singleton tags that the result $H$ has $m\ge4$ vertices and no isolates. Attach one leaf at each vertex to form $Y$ of size $2m$. Removing the leaves recovers $H$ with unique extension. Let $J$ be a tree with three arms of lengths $1,2,2m-3$ at one vertex. It is rigid of size $2m+1$. Take the join $Z=Y\vee J$. In the complement the two parts are connected and of different sizes. Indeed the leaves of $Y$ form a clique in its complement adjacent collectively to all other vertices, and a tree with disconnected complement must be a star. Thus all isomorphisms are preserved. The join has diameter two and deleting fewer than $2m$ vertices leaves both parts nonempty and joined.

Over $\mathbb F_2$ the matrix $I+L_Y$ for the graph Laplacian is

$$
             \begin{pmatrix}L_H&I\\I&0\end{pmatrix},
$$

which is invertible and sends the all-ones vector to itself. A vector $(x,y)$ in the kernel of $L_Z$ satisfies

$$
 (I+L_Y)x=(\textstyle\sum y)\mathbf1,\qquad
 L_J y=(\textstyle\sum x)\mathbf1 .
$$

Hence $x$ is constant with zero sum since $2m$ is even. The tree has one spanning tree, so $y$ is constant by the matrix-tree theorem. The odd order of $J$ makes the two constants equal. The same theorem shows that $Z$ has an odd number of spanning trees. This finishes the restricted hardness proof. The restrictions themselves are polynomial-time testable by distances, vertex cuts and binary rank.

## Corollary 2. Unambiguous and ordinary certificates

Let $L$ be any of the total languages in Theorem 1. The following are equivalent.

1. $\mathrm{GI}\in\mathsf{coUP}$.
2. $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.
3. $L\in\mathsf{UP}$.
4. $L\in\mathsf{coUP}$.
5. $\mathsf P^{\mathrm{GI}}\subseteq\mathsf{UP}\cap\mathsf{coUP}$.

To see the only nonformal step, assume unique polynomial certificates of graph nonisomorphism. Guess the lexicographically first isomorphism. Check it directly and for each prefix and each smaller unused next image require the unique negative certificate for the corresponding pinned GI instance. Pins have distinct colors. The least isomorphism has one full certificate. Any later isomorphism has an earlier feasible branch, which cannot be certified negative. Fixed ordering, canonical length encoding and rejection of unused data give uniqueness as strings. This proves 1 implies 2. Under 2 one can certify every answer of a deterministic polynomial-time GI oracle computation uniquely, proceeding in order, so 5 follows. Theorem 1 and closure under many-one reductions give the other implications.

Likewise $L\in\mathsf{NP}$ or $L\in\mathsf{coNP}$ is equivalent to $\mathrm{GI}\in\mathsf{coNP}$, by the same transcript proof without uniqueness. Also $L\in\mathsf P$ iff $\mathrm{GI}\in\mathsf P$. For the promise of order $u^k$ versus $2u^k$, the one-sided unique certificate criterion in either orientation still holds by the promise-respecting reductions above.

These equivalences do not put the order tests in UP. In particular, a unique integer value of the order is not a uniquely verifiable computation of it.
