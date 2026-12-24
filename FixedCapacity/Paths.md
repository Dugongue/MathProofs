# Exact identities for graph powers from paths of states

All graphs are finite, simple and nonempty. Write $`X^n`$ for the strong power, $`\alpha`$ for independence number and $`\omega`$ for clique number. Two letters are confusable if equal or adjacent, and distinguished otherwise. A code is a set with every two distinct words distinguished in some position. Its maximum size at length $`n`$ is $`\alpha(X^n)`$. Concatenation gives

```math
\Theta(X)=\sup_{n\ge1}\alpha(X^n)^{1/n}
=\lim_{n\to\infty}\alpha(X^n)^{1/n}.
```

Write $`qX`$ for the disjoint union of $`q`$ copies of $`X`$. The order $`X\preceq Y`$ means that a map from $`X`$ to $`Y`$ preserves distinguished pairs. It respects disjoint unions and strong products, as used in the [asymptotic spectrum of graphs](https://arxiv.org/abs/1807.00169). Such a map restricts to an injection on every code.

## The finite identity

Let $`P`$ be any vertex-transitive graph on $`q`$ states. Form the graph

```math
H=\overline{P\boxtimes\overline P},\qquad w=\omega(P)\alpha(P).
```

Its letters are all ordered pairs of states, called transitions. No edge of $`P`$ is required to make a transition. Two distinct transitions $`(u,v),(u',v')`$ are distinguished exactly when $`u,u'`$ are equal or adjacent in $`P`$ and $`v,v'`$ are equal or nonadjacent in $`P`$. In particular $`\alpha(H)=w`$, by projecting an independent set to its two coordinates and taking the product of a largest clique and a largest independent set of $`P`$ for equality.

**Theorem 1.** For every graph $`B`$ and integer $`n\ge1`$,

```math
\alpha(H^n\boxtimes B)=q^{n-1}\alpha(H\boxtimes B). \tag{1}
```

In particular $`\alpha(H^n)=wq^{n-1}`$ and $`\Theta(H)=q`$.

**Proof.** Replace a transition $`(u,v)`$ by any path of $`n`$ steps from $`u`$ to $`v`$ through an arbitrary sequence of $`n-1`$ intermediate states. The word sent is the list of its consecutive transitions.

To see what failure to distinguish would mean, compare two paths with initial states equal or adjacent. If the current states are adjacent and the corresponding transitions fail to distinguish, then the next states must be adjacent. Indeed the transitions are different, so equal or nonadjacent targets would distinguish them. If the current states agree, then either the next states agree or they must be adjacent. Consequently paths without a distinguishing step either coincide throughout or end at adjacent states. This proves that all lifts of a distinguished pair of transitions are distinguished. It also separates different lifts of the same transition.

Take a maximum code on $`H`$ with side graph $`B`$. For each member keep its auxiliary vertex and use every one of the $`q^{n-1}`$ lifts of its transition. If two code members are distinguished only by the auxiliary vertices, this distinction still works. The resulting code proves the lower bound in (1) without using transitivity.

For the upper bound take any code in $`H^n\boxtimes B`$. In each of the first $`n-1`$ positions independently choose a uniform automorphism $`\pi`$ of $`P`$. Keep the words for which the transition there has the form $`(u,\pi(u))`$ in each such position. Each word survives with probability $`q^{1-n}`$. No retained pair can be distinguished in these positions, since an automorphism preserves both equality and adjacency. The last position with the auxiliary graph therefore supports all surviving words as a code. Taking expectations gives (1).

In a Cayley graph the translations act regularly. Partition each of the first $`n-1`$ transition alphabets by the unique translation carrying the source to the target. Within each class no pair is distinguished. Sending the translation indices and the last position gives $`H^n\preceq q^{n-1}H`$. In the other direction we used a lift of one common code, which suffices for (1). $`\square`$

The example $`P=C_5`$ gives a vertex-transitive graph on $`25`$ letters with independence numbers $`4\cdot5^{n-1}`$ and capacity $`5`$. No power attains capacity. Formula (1) applies without any assumptions on the auxiliary graph or how it changes with $`n`$.

## Exact transfer for arbitrary graphs

For an arbitrary graph $`G`$ take $`L(G)=H\boxtimes G`$. Then

```math
\alpha(L(G)^n\boxtimes B)
=q^{n-1}\alpha(H\boxtimes G^n\boxtimes B). \tag{2}
```

In particular for $`X=G^n\boxtimes B`$ this quantity lies between

```math
\frac{w}{q}\,q^n\alpha(X)
\quad\text{and}\quad q^n\alpha(X).
```

The lower bound uses a product of independent sets. The upper bound uses the random automorphism argument once on $`H\boxtimes X`$. This proves

```math
\Theta(L(G)\boxtimes D)=q\Theta(G\boxtimes D)
```

for every fixed graph $`D`$, by setting $`B=D^n`$. In particular the ordinary capacities of $`G`$ and $`L(G)`$ have the same Turing degree. The choice of $`P`$ can be made once for all $`G,D`$.

**Simultaneous substitutions.** In any polynomial in graph variables, using disjoint union for addition and strong product for multiplication, replace each designated variable $`G_i`$ by $`L(G_i)`$. Compare with the polynomial using $`qG_i`$ at each of those places. The coefficients can themselves be graphs. Then for every auxiliary graph, the first independence number after adjoining the auxiliary graph lies between $`w/q`$ times the second and the second itself. Indeed in any monomial with $`d>0`$ designated occurrences, combine the copies of $`H`$ to use (1) and the two bounds above with $`d`$ in place of $`n`$. A monomial with $`d=0`$ is unchanged. Add over the monomials with repetitions, since there are no edges between summands.

The loss is independent of the polynomial degree. Applying the comparison to every power of the polynomial proves equality of the two capacities, including in parallel with any fixed further graph.

## A diameter-two variant

Write $`X[Y]`$ for the lexicographic product, replacing each vertex of $`X`$ by $`Y`$ and completely joining the copies at adjacent vertices. Consider both $`J=H[G]`$ and $`J=G[H]`$. Each has

```math
wq^{n-1}\alpha(G^n\boxtimes B)
\le\alpha(J^n\boxtimes B)
\le q^{n-1}\alpha(H\boxtimes G^n\boxtimes B). \tag{3}
```

Indeed both products contain the strong product as a spanning subgraph with the coordinates appropriately ordered, proving the upper bound. For the lower bound take a code in $`H^n`$ and a code in $`G^n\boxtimes B`$. Use their Cartesian product. If the outer strings are different, the outer distinction works or, when $`G`$ is outer, the auxiliary letter distinguishes. If the outer strings agree, the inner distinction or auxiliary letter works. Compare the [general lexicographic product bounds](https://arxiv.org/abs/2608.06573). Thus the same capacity transfer holds in both orders.

If $`P`$ and $`\overline P`$ have diameter two, so do $`H`$ and $`\overline H`$. The latter is a strong product and has the maximum of the two diameters. For $`H`$, adjacency results from a nonedge between distinct sources in $`P`$ or an edge between targets in $`P`$. A two-step connection can use the first condition on the first step and the second on the next, since both state graphs have positive minimum degree. The graph $`H`$ has nonadjacent distinct letters by construction. Both $`H[G]`$ and its complement $`\overline H[\overline G]`$ consequently have diameter two. Distinct vertices above one outer letter can use any neighbor of that outer letter.

## Simultaneous gaps at all fixed lengths

There are abelian Cayley choices of $`P`$ of arbitrarily large order $`q`$ for which both $`P`$ and its complement have diameter two, with

```math
w=O((\log q)^6).
```

We give a short existence proof. On $`\mathbb F_2^m`$, of order $`q=2^m`$, include each nonzero difference independently with probability $`1/2`$. Join distinct vertices whose difference is included. For any fixed nonzero $`d`$, the elements outside $`\{0,d\}`$ pair off as $`\{x,x+d\}`$. The probability that no pair has both differences included is $`(3/4)^{q/2-1}`$, and the same holds for both excluded. A union bound shows that every such $`d`$ has both representations with probability tending to one. This gives the required diameters.

Let $`r=2m+4`$. Among sets of $`r`$ vertices with all unordered sums of distinct elements different, the probability that some set is a clique or independent is at most

```math
2q^r 2^{-\binom r2},
```

which tends to zero. But every set of more than $`r^3`$ elements contains such an $`r`$-set. At each stage with $`s<r`$ elements chosen, avoid those elements and sums of triples of chosen elements, at most $`s+s^3`$ forbidden choices. No two new pair sums coincide and no new pair sum equals an old one. Thus both clique and independence numbers are at most $`r^3`$ for a suitable simultaneous choice.

Fix $`G`$, and take $`J`$ to be $`L(G)`$ or either lexicographic version. By fixing the $`G`$-string and the auxiliary vertex, for every $`n\ge1`$,

```math
\alpha(J^n\boxtimes B)\le wq^{n-1}|V(G)|^n |V(B)|.
```

In particular, given a finite cutoff $`t`$ and factor $`D>1`$, one can choose a **single** $`P`$ so that simultaneously for $`1\le n\le t`$,

```math
\alpha(J^n)^{1/n}<\Theta(J)/D.
```

Indeed $`\Theta(J)=q\Theta(G)`$ and the normalized upper bound is at most $`(w/q)^{1/n}|V(G)|`$. The same choice works for all graphs of any prescribed bounded order, and $`H[G]`$ also gives the two diameter conditions. The delay is compatible with the exact rate identity at every auxiliary input. For $`H`$ alone, if $`N=q^2`$ is its order, the exact formula gives

```math
\frac{\Theta(H)}{\alpha(H^n)^{1/n}}
=(q/w)^{1/n}=N^{1/(2n)-o(1)}
```

at every fixed $`n`$ along this family.

## Forcing nonattainment while preserving the input degree

Take any $`P`$ with $`w<q`$ and fix $`k\ge1`$. Write $`T=\Theta(G)`$ and let

```math
Z=H\boxtimes(G\sqcup E_k),
```

where $`E_k`$ is edgeless of order $`k`$. The same conclusions below hold for either order of the lexicographic product in place of the strong product, since (3) preserves capacity and the strong product bounds the finite code sizes above. Then

```math
\Theta(Z)=q(T+k),\qquad
\Theta(Z)^n-\alpha(Z^n)\ge(1-w/q)(qk)^n
\quad(n\ge1). \tag{4}
```

Indeed $`\Theta(G\sqcup E_k)=T+k`$. The upper bound follows by expanding powers and using $`\alpha(G^i)\le T^i`$. For the lower bound, for any $`0<s<T`$ there is $`c>0`$ with $`\alpha(G^i)\ge cs^i`$ for all $`i\ge0`$ by convergence, taking $`G^0`$ to be one vertex. The same expansion gives at least $`c(s+k)^n`$. Taking roots and letting $`s`$ increase proves the identity. For the deficit, in the expansion of $`Z^n`$ each term using $`i`$ copies of $`G`$ and fixed edgeless labels elsewhere contributes at most $`q^n T^i`$. Each of the $`k^n`$ terms with $`i=0`$ contributes exactly $`wq^{n-1}`$. Subtracting this loss proves (4).

Thus no finite power attains the capacity of $`Z`$, even if that of $`G`$ was attained in one use. For any $`0<\varepsilon<1`$, taking $`k`$ sufficiently large using $`T\le|V(G)|`$ makes $`qk>(1-\varepsilon)\Theta(Z)`$. Taking $`Z=H[G\sqcup E_k]`$ and choosing the large state graphs above also gives diameter two for both $`Z`$ and its complement. The same ratio estimate for the first $`t`$ powers applies with $`G\sqcup E_k`$ as input. Choose $`k`$ first and then the state graph, so all of these properties hold simultaneously.

The degree transfer in (4) is exact since one recovers $`T`$ by division and subtraction. Consequently any Turing degree occurring for ordinary capacity also occurs on a graph with the stated nonattainment property. Likewise (3) preserves any occurring degree under the two diameter conditions and arbitrary prescribed finite gaps. These implications do not give a first example of noncomputable ordinary capacity.
