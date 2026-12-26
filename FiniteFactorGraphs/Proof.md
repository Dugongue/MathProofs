# Division by a finite p-cardinal is equivalent to P = PSPACE

Write $dA$ for $d$ tagged copies of a language $A$ of finite binary strings. A p-equipollence is a bijection computable in polynomial time in both directions on the indicated inputs. Write $A\simeq_p B$ when one exists. Polynomial time imposes no requirement to decide the languages. Algorithms with polynomial clocks and arbitrary defaults elsewhere suffice.

**Theorem.** For each fixed integer $d\ge2$, the following are equivalent.

1. For all languages $A,B$, if $dA\simeq_p dB$ then $A\simeq_p B$.
2. $\mathsf P=\mathsf{PSPACE}$.

Consequently the assertion of [Grochow, Open Question 4.38](https://arxiv.org/pdf/2301.07123#page=21) is equivalent to this class equality. Every fixed finite nonempty language of tags can be replaced by its size. Size one always cancels. The theorem does not decide whether the two complexity classes coincide.

The positive implication from the class equality uses finite component counts. For the reverse implication the main issue is that a proposed untagged bijection can make arbitrary jumps. Even with such jumps, the integer imbalance it transports across a finite cut can be measured by inspecting only a short list of vertices on the outside. We use three ways of joining the same paths on the inside. No list of integer imbalances works for all three.

## 1. Removing the tags in polynomial space

Given a p-equipollence of tagged languages, give each word of $A$ a left vertex with $d$ numbered ports and each word of $B$ a right vertex with $d$ numbered ports. Match ports by the given bijection. This gives a bipartite multigraph regular of degree $d$. Both directions of the port matching are computable in polynomial time. We seek an untagged pairing within each component. It need not use graph edges.

Use size $2+|v|$ for a vertex. Choose $c\ge2$ integral such that adjacent sizes are bounded by the $c$th power of one another. Put $t_0=2$ and $t_{j+1}=t_j^c$. Band zero contains sizes at most two and band $j>0$ contains sizes in $(t_{j-1},t_j]$. Edges skip no band. Let $G_j$ be the induced graph through band $j$, with $G_{-1}$ empty.

At stage $j$, in each component $C$ of $G_j$ we leave unmatched precisely the absolute difference in side counts, on the larger side, in a suffix of the new band in length-lexicographic order. To see how, call the components of $G_{j-1}$ in $C$ its children. A child with left excess $a>0$ has at least $da$ edges leaving its left side, since its internal edges use equal numbers of ports on the two sides. They reach new right vertices in $C$. Summing over all left-heavy children, each such new vertex accounts for at most $d$ edges. Thus there are enough new right vertices for all the old unmatched left vertices, and likewise on switching sides.

On each side match the old unmatched vertices in sorted order to an initial segment of the opposite new list. Match the two residual new lists in order until one is exhausted. This leaves exactly the specified suffix and works also at stage zero. Each vertex is matched by the end of the following stage.

For a vertex in band $j$ only stages $j,j+1$ can supply its pair. Test membership in the prescribed suffix at stage $j$ to determine which one does. For either stage the old unmatched lists are determined by child component counts and the suffix rule, without recomputing earlier pairings. Thus one needs only bounded nesting of component, counting and ordered selection operations, up to size $t_{j+1}\le(2+|v|)^{c^2}$.

These operations require polynomial space even on arbitrary languages. Extend the two port routines by polynomial clocks and defaults, and work on all side-labelled words, retaining only mutually certified port matches. No edge incident to a designated vertex is lost and none joins such a vertex to an outsider. The finite cutoff graphs can now be queried without membership oracles. They have at most exponentially many vertices with names of polynomial length. Connectivity uses polynomial space by recursive path halving, enumerating all intermediate vertices at each step, with depth at most the bit length of the vertex bound. Ordered counts and ranks use polynomially many bits by enumeration and recomputation. Give default replies on inconsistent inputs. This supplies both partner functions in polynomial space with polynomial output lengths. If $\mathsf P=\mathsf{PSPACE}$ their lengths and individual bits are polynomial-time computable, as desired.

## 2. Avoiding one of three values

We use a special case of the principle behind the membership comparability results of [Ogihara](https://doi.org/10.1137/S0097539793258131). Here is a direct proof in the precise form needed.

**Lemma 1.** If for every polynomial-space function $h$ with values in $\{0,1,2\}$ there is a polynomial-time function with values in that set differing from $h$ everywhere, then $\mathsf P=\mathsf{PSPACE}$.

*Proof.* Fix any polynomial-space decision procedure. On input $x$ use fixed-width configurations of polynomial bit length $m$, and keep halting configurations stationary. The computation has halted by time $2^m$ since a repeated nonhalting configuration would prevent termination. Write $C(t)$ for its configuration at time $t$.

Define one polynomial-space function on queries specifying $x$, two times $u,v$ up to $2^m$ in binary and three distinct equal-length strings of length at most $2m$. Return the index in $\{0,1,2\}$ of the string that is a prefix of $C(u)C(v)$ if there is one. Otherwise return zero, also on malformed queries. This uses polynomial space by simulation.

An avoiding routine gives a polynomial-time list of at most two possibilities for $C(u)C(v)$ containing the truth. Begin with the empty prefix. Extend the surviving prefixes by both bits. While there are more than two, query any three of them and delete the one indexed by the routine. Such a deletion is safe whether or not the true prefix was among those three. Repeat through length $2m$.

Compute $C(2^m)$ by solving intervals $[l,r]$ starting with $[0,2^m]$, knowing the actual configuration at the left endpoint. For a unit interval take one step. Otherwise query the list for the midpoint and right endpoint. If all list entries have the same midpoint configuration, it is correct, so recur on just the right half. If two distinct midpoint configurations occur, recur on just the left half. The resulting midpoint selects a unique entry and hence the right endpoint. The queries always concern the original computation on $x$. There is only one recursive call per level and depth $m$. This gives polynomial time for the decision procedure. $\square$

## 3. Three partitions implemented by regular components

Fix $d\ge2$ and a polynomial-space function $h$ as in Lemma 1. For each binary input $z$ we build a disjoint graph with $d^2$ infinite tails indexed by $(i,j)\in(\mathbb Z/d\mathbb Z)^2$. It will have $d$ components, each with $d$ tails. Two tails belong to the same component exactly when they have the same value of the following function for $a=h(z)$.
$$
 \pi_0(i,j)=i,\qquad
 \pi_1(i,j)=j,\qquad
 \pi_2(i,j)=i+\mathbf 1_{\{j=0\}}\pmod d .
 \tag{1}
$$
All vertices have degree $d$ counting multiplicity. The finite part of each component has one more left than right vertex. Its vertex names have length bounded by a polynomial in $2+|z|$, despite the possible exponential number of vertices. Each tail consists of right-left pairs numbered $t\ge1$ in unary. The tail names can be written down without evaluating $h$. The graph has polynomial-time port computations in both directions.

**Reversible computation.** We give the details ensuring these properties. Use the recursive reversible simulation idea of [Bennett](https://doi.org/10.1137/0218053). On input $z$ let $F$ be the single-step configuration function computing $h(z)$, with stationary halting states, extended by defaults on invalid configurations. Use $m$ bits per configuration, polynomial in $2+|z|$, so $2^m$ steps suffice.

A sequence of invertible register operations, with clean temporary registers, implements
$$
 (U,V)\longmapsto (U,V\mathbin{\oplus} F^{2^k}(U))
$$
for $0\le k\le m$, using bitwise exclusive or. For $k=0$ this is a single polynomial-time involution. For $k>0$ use a fresh zero register $W$. Apply the level $k-1$ sequence from $U$ into $W$, then from $W$ into $V$, then undo the first sequence. This restores all temporary registers. One extra register per level suffices and the sequence has length $3^k$. An operation at a given binary index and its inverse are computable in polynomial time by descending the three blocks, reversing indices and operations as needed. The space for all registers and indices is polynomial.

Start with the initial configuration in $U$, the other computation registers zero, and arm registers $(r,j)$ modulo $d$. Compute the final configuration in $V$ at level $m$. Controlled by its output $a$, permute the arm registers by
$$
 (r,j)\longmapsto
 \begin{cases}
 (r,j)&a=0,\\
 (j,r)&a=1,\\
 (r-\mathbf 1_{\{j=0\}},j)&a=2 .
 \end{cases}
$$
Use the identity for any invalid control. Undo the computation, leaving the arm registers in their permuted state and restoring every computation register. The program has length $L=2\cdot3^m+1$. For its output arm $(i,j')$ we have $\pi_a(i,j')=r$.

**Vertices and ports.** For each $r$ take a left center with $d$ emanating arms indexed initially by $j$. Each arm has a right-left pair of vertices for every program prefix length $k=0,\ldots,L$, named by $z$, the binary index $k$, the full current registers including the current arm registers, and the side. Only actual runs from the stated initial values supply vertices. Distinct runs at the same index are disjoint by invertibility. No copy of the initial arm name is needed in the vertex label.

Join the center to each first right vertex by one edge. Within every pair put $d-1$ edges, and from each left vertex to the next right vertex put one edge. After the last program pair continue the same pattern along the infinite tail with the output arm name. A tail vertex records just $z$, its arm name, the positive unary index and the side, with fixed format tags distinguishing the types of vertices. Use unambiguous binary encodings with length at least $|z|$ and, for a tail vertex, at least its index. The tail name can be computed in time polynomial in $2+|z|+t$.

Use corresponding ports for the $d-1$ parallel edges, the remaining port for the single edge at each paired vertex and the arm index for the center port. A transition between program pairs uses just one indexed operation or its inverse. At the last transition the computation registers are known even from the tail side by restoration, and the final arm name is the tail name. The first transition uses the specified initial registers. Thus the port procedures are polynomial time on graph vertices, with no need to recognize actual runs. The construction gives the components (1) and the excess one by the center and the balanced program pairs. Call all centers and program pairs the **interior**. Its syntactic format can be distinguished from tail format in polynomial time.

## 4. The integer test on tails

Suppose there are polynomial-time routines on the two sides that, for every input graph, restrict on each component to mutually inverse bijections between its sides. We first explain how to compute a trit different from $h(z)$.

All images of interior vertices under the two routines have length at most a fixed polynomial $b(2+|z|)$, by the name bounds. For each tail $(i,j)$ enumerate its right and left vertices through unary index $b(2+|z|)$. Compute the integer
$$
 w_{ij}=
 \#\{\text{enumerated right vertices sent to the interior}\}
 -
 \#\{\text{enumerated left vertices sent to the interior}\}.
$$
Use only the interior format with input $z$ for the test. Under the hypothesis there are no spurious images. These polynomially many evaluations count all pairs crossing the cut, since an outer endpoint paired with an interior vertex is also an image of an interior vertex. Pairs between tails contribute nothing, even if they join different tails.

In a component the pairs internal to the interior consume equal numbers of vertices on its two sides. The left excess one therefore gives
$$
 \sum_{\pi_{h(z)}(i,j)=r}w_{ij}=1\qquad\text{for every }r.
 \tag{2}
$$
For arbitrary integers $w_{ij}$ at least one of the three proposed trits fails these equations. Indeed if ordinary and shifted row sums are all one, subtracting the equations gives $w_{r,0}=w_{r-1,0}$ for every $r$. Then the first column sum cannot be one, as $d\ge2$. Output the first failing trit. This takes polynomial time and avoids $h$.

The same argument works on an individual input if the component and inverse requirements hold on every interior vertex and every queried tail vertex. In particular, failures at only finitely many inputs $z$ would still give a polynomial-time avoiding routine by hardwiring answers for those inputs.

## 5. Why arbitrary languages force the component test

Suppose $\mathsf P\ne\mathsf{PSPACE}$. Choose $h$ admitting no polynomial-time avoiding routine by Lemma 1. Enumerate all pairs of polynomially clocked routines on vertex names, including possible default failures. For every such pair there are infinitely many input graphs on which some component fails the test of Section 4. More explicitly, there is a vertex in the finite list consisting of the interior and the queried portions of the tails at which at least one of these defects occurs.

* Its image is not an actual opposite-side vertex of the same component.
* Its image is an actual opposite-side vertex of that component but the reverse routine does not return the starting vertex.

Indeed, without either defect on this list all terms counted in (2) give genuine inverse pairs and all pairs incident to the interior are accounted for. If only finitely many inputs had defects, Section 4 would contradict the choice of $h$.

We now select a union of whole components. At each stage only finitely many input graphs have been decided, meaning that their retained and discarded components have been fixed permanently. For the next pair of routines take an undecided input graph with a defect, a witnessing vertex $v$ and its proposed image $u$. Normally retain just the component of $v$ in this graph and discard all its other components. This permanently defeats an invalid image, a wrong round trip or an image in a different component of this same graph.

If $u$ is an actual opposite-side vertex of a different input graph, take the following precautions.

* If its graph is undecided, discard that entire graph and use the normal choice on the witness graph.
* If $u$ was already discarded, use the normal choice as well.
* If $u$ was retained but the reverse routine does not send it to $v$, the normal choice forces a wrong round trip.
* If $u$ was retained and the reverse routine sends it to $v$, discard the whole witness graph instead. The reverse routine now fails on $u$.

Thus every pair of routines fails permanently. Discard any remaining undecided graphs. Let $A$ and $B$ be the retained left and right vertex languages. The port correspondence of Section 3 is still a p-equipollence $dA\simeq_p dB$, since the selection retained entire components. Yet $A\not\simeq_p B$ by the enumeration. This proves the reverse implication and the theorem.
