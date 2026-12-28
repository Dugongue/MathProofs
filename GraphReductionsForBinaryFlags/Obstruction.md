# How much of a flagged tensor must a graph witness read?

We study trilinear forms over $\mathbb F_2$ with an unordered family of completely flagged blocks in each of the three ordered modes. An isomorphism permutes blocks within their modes and preserves their flags. This is $\mathcal F(\infty,1)$ over the binary field. We give a family with **one long flag**, all other blocks lines, and an exact tradeoff for local graph encodings.

In the family with parameter $m$, every tensor is concise and rigid. Comparing it to a fixed member tests a parity on $m$ separate bits. Suppose each edge of a graph encoding reads at most $a$ bits. Even if we can select any one graph isomorphism on each yes instance, computing the image of a single vertex in the worst case requires at least $\lceil(m-a)/2\rceil$ bit queries. This is sharp for every $1\le a\le m$. The lower bound permits arbitrarily many auxiliary vertices. It makes no assumption of a homomorphism on automorphisms.

We prove the more general result for binary linear subspaces. We then give a GI reduction with unknown block permutations when the requisite equations can be listed equivariantly. The lower bound concerns simultaneous locality of the encoding and its witnesses. It does not separate unrestricted decision problems.

## 1. A rigid family

Let $M$ be a binary $m\times k$ matrix of rank $k\ge1$, with row forms $\alpha_i$, and let $C=\operatorname{im} M\le\mathbb F_2^m$. For $t\in\mathbb F_2^m$ construct $T_t$ as follows.

* The first mode has one block with the standard complete flag, in coordinates $(v,h)\in\mathbb F_2^k\oplus\mathbb F_2$.
* The second mode has $2m$ line blocks with coordinates $y_{ib}$ for $1\le i\le m$ and $b\in\mathbb F_2$.
* The last mode has $2m+1$ line blocks with coordinates $z_0,z_i,z'_i$.

Use the form

$$
 \begin{aligned}
 T_t((v,h),y,z)
 &=z_0\sum_{i,b}y_{ib}\big(\alpha_i(v)+b h\big)\\
 &\quad + h\sum_{i=1}^{m}
 \left(z_i\sum_{j\le i,\,b} y_{jb}+z'_i y_{i,t_i}\right).
 \end{aligned}
 \tag{1}
$$

Each tensor entry in these coordinates reads at most one bit of $t$.

**Lemma 1.** $T_t$ and $T_u$ are isomorphic if and only if $t+u\in C$. Whenever an isomorphism exists it is unique. All three mode radicals are zero.

**Proof.** A permitted first-mode substitution has the form

$$
 (v,h)\longmapsto (Av+ph,h)
$$

with $A$ upper unitriangular. The slice at $z_0$ is the unique one nonzero on the penultimate flag space $h=0$. Of the others, the slices at $z_i$ have respective support sizes $2i$ on the second-mode lines, and the slices at $z'_i$ have size one. Thus the successive prefix supports recover each pair $\{y_{i0},y_{i1}\}$ individually. The singleton slices identify the marked member of each pair. The second-mode permutation therefore flips the pairs by $t+u$, and the third-mode matching is forced.

Comparing the slice at $z_0$ now gives

$$
 MA=M,\qquad Mp=t+u.
$$

Full column rank gives $A=I$ and makes $p$ unique if it exists. Conversely these equations, with the specified flips, give the required substitution.

For conciseness, the first mode is detected by $h$ and the spanning row forms. On the second mode the prefix sums give all pair sums by successive differences. Together with the $m$ marked entries these are a basis of the dual. They also give $2m$ independent slices in the third mode. The remaining slice is independent by restriction to $h=0$. $\square$

## 2. Local tests and the width of a relation

Write $\mathrm{wt}(q)$ for the number of nonzero coordinates of $q$. Define

$$
 D(C)=\min\{d\ge0\mid
   C^\perp=\langle q\in C^\perp\mid\mathrm{wt}(q)\le d\rangle\}.
 \tag{2}
$$

For a set of coordinates $I$ use $\pi_I$ for projection. The exact local closure is

$$
 C_{\le d}
 =\bigcap_{|I|\le d}\pi_I^{-1}(\pi_I C)
 =\langle q\in C^\perp\mid\mathrm{wt}(q)\le d\rangle^\perp.
 \tag{3}
$$

Indeed the equations on $\pi_I C$ pull back to precisely the equations of $C$ supported on $I$. In particular, for $d<D(C)$ there is a false input $t\notin C$ agreeing with a member of $C$ on each set of at most $d$ coordinates. Different sets may use different members.

In (1) keep the whole first and second modes, $z_0$, every $z_i$, and only those markers $z'_i$ with $i\in I$. For $t\in C_{\le d}$ and $|I|\le d$ this restriction is isomorphic to the corresponding restriction of $T_0$. Use a vector $p$ with $Mp$ agreeing with $t$ on $I$, and flip the pairs by $Mp$. Every retained third-mode line can be fixed.

For even parity take $m\ge2$, $k=m-1$ and the columns of $M$ to be $e_i+e_m$ for $1\le i<m$. Then $D(C)=m$ and the first flag has dimension $m$. A single marked bit changed from zero gives inequivalent tensors whose restrictions agree on **every proper subset of the markers**, with the entire control slice and every pair retained. This gives a width obstruction even with the full long mode present in each test.

## 3. A lower bound for local constructions with auxiliary vertices

Fix the family (1) and the comparison $T_0\cong T_t$. Allow two structures $G_t,H_t$ of arity at most $r\ge2$ on fixed labelled finite ground sets. The sets can differ between the two sides. We impose the following bounds.

1. Each relation entry on the left is computed by a deterministic decision tree reading at most $a_L$ bits of $t$, and each entry on the right by one reading at most $a_R$ bits. These are bounds per entry, including unary colours. A fixed reference has $a_L=0$.
2. For each $t\in C$ choose one isomorphism $f_t:G_t\to H_t$. At each left vertex $v$ the answer $f_t(v)$ is computed by a deterministic decision tree reading at most $s$ bits on this promise.

All trees may depend on the named entry or vertex, on $M$, and on the family size. They can query adaptively. They need have no computational or uniformity bound besides the queries. The witness condition requires that the answers at different vertices belong to the same chosen isomorphism. No condition is imposed on how choices for two different parameters are related. The same bounds apply if a query instead reads an individual tensor coefficient of (1).

**Theorem 2.** If $G_t\cong H_t$ exactly for $t\in C$, then

$$
 a_L+a_R+rs\ \ge\ D(C).
 \tag{4}
$$

**Proof.** Put $d=a_L+a_R+rs$ and suppose $d<D(C)$. Choose $t\in C_{\le d}\setminus C$. Run the vertex trees on $t$, giving a proposed map $f$. A promise tree can be completed arbitrarily on unused paths and truncated at its promised depth. In fact every transcript here agrees with a promised one by (3).

For two distinct vertices the union of their queries has size at most $2s\le d$. Choose one $c\in C$ agreeing on that union. Each decision tree follows the same path on $t$ and $c$, so the two images are distinct. This proves injectivity. Both ground sets have the same size since $0\in C$, giving bijectivity.

For a relation of arity $j\le r$ and a left tuple, run its $j$ vertex trees, the left relation test there, and the right relation test on the proposed images. In total these use at most $js+a_L+a_R$ distinct coordinates. A single $c\in C$ matches all the answers. In particular the images queried on the right are exactly the images under $f_c$. Since $f_c$ preserves and reflects this relation, the two answers for $t$ agree. This holds for every tuple, making $f$ an isomorphism at the false input. $\square$

For simple graphs with a fixed reference, (4) reads $a_R+2s\ge D(C)$. A separate bounded set of input bits attached to each vertex would be a special case of these adaptive trees. The theorem also applies when vertices carry arbitrary precomputed data independent of $t$.

**Even with the tensor isomorphism supplied.** In the even parity family, the unique isomorphism from $T_0$ to $T_t$ on the promise $t\in C$ has $A=I$ and $p=(t_1,\ldots,t_{m-1})$ in Lemma 1. Its second-mode permutation flips by $t$ and its third-mode permutation is the identity. Every single matrix entry of this isomorphism or its inverse, and the image of any single line block, can be read using at most one bit of $t$. A procedure constructing individual graph vertex images by probes of these kinds is subject to the same bound, counting each probe as one query. Reading the full image vector of the last first-mode basis element would reveal the entire $p$ and is outside this single-entry convention.

**Variable vertex sets.** The same bound holds for active subsets of fixed ground sets if activity is a unary predicate within the relation bounds and both the chosen map and its inverse admit the stated vertex queries, returning an absent symbol on inactive vertices. For each proposed image the claim that it is absent precisely at an inactive vertex is checked with at most $s+a_L$ or $s+a_R$ queries. For a nonabsent image, applying the proposed inverse recovers the original vertex by the same transcript argument with $2s$ queries. Do this in both directions to obtain a bijection of the active sets. The relation argument is unchanged, taking relations to be false on tuples with an inactive entry.

## 4. Matching upper bound

**Theorem 3.** For fixed arity $r\ge2$ and nonnegative integer bounds $a_L,a_R$ with $a_R\ge1$, the minimum possible vertex query bound in this model is

$$
 s=\max\left\{0,\left\lceil\frac{D(C)-a_L-a_R}{r}\right\rceil\right\}.
 \tag{5}
$$

Polynomially many vertices suffice. For $r=2$ ordinary uncoloured simple graphs attain the bound. For $a_L=0$ the right-hand construction applied to $t=0$ gives the fixed reference.

**Proof.** Choose a basis of $C^\perp$ with all weights at most $D(C)$. This is a size assertion for each fixed $M$. We do not assume that a basis of minimum maximum weight is given by an efficient uniform procedure. Any supplied basis gives the same upper construction with its largest weight. The even parity example has just one specified check.

Use separate vertices for each basis check. Partition its support into sets

$$
 A_L,\quad A_R,\quad B_1,\ldots,B_r,
 \qquad |A_L|\le a_L,\quad |A_R|\le a_R,\quad |B_j|\le s.
$$

Such a partition exists by (5). Empty sets are permitted. Write $t(B)$ for the sum of the bits of $t$ in $B$.

For each $B_j$ form a binary tree adding its bits. Every wire has two vertices indexed by zero and one, with a distinct fixed colour for the wire. Any matching on them is a translation by a bit. At a leaf for $i\in B_j$ mark zero on the left and $t_i$ on the right. To mark a value use an edge from a uniquely coloured fixed vertex to the designated value. For an empty $B_j$ use a single wire marked at zero on both sides.

At each addition gate on wires $x,y,z$, add four vertices of one new colour. They correspond to triples $(a,b,c)$ with $a+b=c$, each adjacent to the three indicated wire vertices. Use distinct wires at each of the three places. The gate can be matched exactly when the translations of the input wires add to the translation of the output wire. Indeed a matching must carry each triple to the translated triple, and this rule suffices. Hence the translation forced at the terminal wire of tree $j$ is $t(B_j)$.

On the ordered terminal wires put the relation

$$
 \sum_{j=1}^r x_j=t(A_L)\quad\text{on the left},\qquad
 \sum_{j=1}^r x_j=t(A_R)\quad\text{on the right}.
$$

Use a separate relation for each check when $r>2$. For $r=2$ simply put the indicated edges between the two terminal wires. The forced translations carry the first relation to the second exactly when the entire check sums to zero. Wire and gate colours are distinct across checks. This proves the decision equivalence. When there are no checks use the same singleton on both sides.

The dynamic entries are only the marks on the right and the terminal relations, with the required respective query bounds. On a yes input every wire or gate vertex image uses only the bits in its own $B_j$, since translating a gate triple requires the three wire translations from that same tree. The marked vertices outside the wires stay fixed. Thus $s$ queries suffice per vertex, attaining (4).

For graphs, replace each fixed vertex colour by three attached pendant paths of lengths one, two and a distinct colour length at least three. The old vertices have degree at least three and the new vertices have degree at most two. The lengths recover the colours, and a matching extends uniquely. An attached vertex has the query cost of its old endpoint. All added edges are static in the fixed vertex labels. There are at most $m$ checks, each using $O(m+r)$ vertices before colour removal. The path construction preserves polynomial size. $\square$

For even parity and a single dynamic bit per edge, an optimal witness may need to read half the input even though every individual edge is local. The construction explains the role of the extra vertices. They store partial sums whose images can depend on many marker choices.

## 5. Realizing the projected permutations

There is a version for a single fixed structure with designated pairs. Replace all the $h$-only slices in (1) by

$$
 h\sum_{i,b} z_{ib}y_{ib}.
$$

The result is again concise. Consider the permutations of the second-mode lines that flip pair $i$ by $c_i$ without changing its index. Exactly $c\in C$ extend to automorphisms. Indeed $z_0$ is still distinguished, its comparison forces $MA=M$ and $Mp=c$, and the $z_{ib}$ can simply follow the $y_{ib}$.

**Proposition 4.** Suppose a fixed structure of arity at most $r$ has distinct designated vertices $(i,b)$, and the simultaneous flips extend to automorphisms exactly for $c\in C$. No restriction is imposed on automorphisms that do something else to the designated vertices. If one can select extensions with at most $s$ queries to $c$ per vertex image, then $s\ge\max\{1,\lceil D(C)/r\rceil\}$. This is sharp, including for simple graphs when $r=2$.

**Proof.** Here $s\ge1$ since $C$ has positive dimension and at least one pair can flip. If $rs<D(C)$, apply the proof of Theorem 2 with $d=rs$ and both structures fixed and equal. The proposed permutation at a false input $t$ is an automorphism. At vertex $(i,b)$ we can additionally require the matching true word to agree at $i$, since $s+1\le rs$. Hence its image is $(i,b+t_i)$. This realizes a forbidden flip pattern.

For attainment use the construction of Theorem 3 with both sets $A_L,A_R$ empty, $s=\max\{1,\lceil D(C)/r\rceil\}$ and identical structures. Use the designated pairs as the input wires across all checks, each pair with its own colour. Remove their marks, keeping zero marks on empty sums. Within a check use disjoint sets of input indices. All other wires and gate vertices are private to that check. The terminal relations require even parity. Thus precisely the valid patterns extend, and every image is determined by the bits in one part of one check or by one designated bit. Private copies of the inputs, if needed, can instead be tied to the designated pairs by equality edges. Retain the designated pairs even when there are no checks. The same removal of colours works. $\square$

## 6. Unknown permutations and a positive GI result

We next let the index permutation be unknown. Retain the slice at $z_0$ in (1) and use as the remaining terms

$$
 h\sum_i \left(z_i(y_{i0}+y_{i1})+z'_i y_{i,t_i}\right)
 + h\sum_{\{i,j\}\in E(\Gamma)}
 z_{\{i,j\}}\left(y_{i0}+y_{i1}+y_{j0}+y_{j1}\right),
 \tag{6}
$$

where $\Gamma$ is any simple graph on the $m$ indices. The second sum is optional. These are presentations by $(M,t,\Gamma)$, with the displayed coordinates and no prescribed matching of the indices.

Write $C_j$ for the span of the first $j$ columns of $M$ and $C=C_k$. Compare matching mode formats, rejecting mismatches first. For a second input use primes and marker word $u$. For a permutation $\pi$ write $P_\pi e_i=e_{\pi(i)}$.

**Lemma 5.** The two forms are isomorphic exactly when a graph isomorphism $\pi:\Gamma\to\Gamma'$ satisfies

$$
 P_\pi C_j=C'_j\quad(1\le j\le k),\qquad
 P_\pi t+u\in C'.
 \tag{7}
$$

**Proof.** The control slice is distinguished as before. The other slices have support sizes two, one and four, respectively. They recover the pairs, their marked members and the edges of $\Gamma$. An isomorphism therefore has to send $(i,b)$ to $(\pi(i),b+t_i+u_{\pi(i)})$. Comparison of the control slice gives

$$
 P_\pi M=M'A,\qquad M'p=P_\pi t+u
$$

for the first-mode substitution of Lemma 1. The first equation with upper unitriangular $A$ is equivalent to matching the column flags. Indeed the columns are independent and the only nonzero scalar in the field is one. The second is exactly the last condition of (7). Conversely these equations supply the substitution, and the matching of all remaining slices follows from $\pi$ and the prescribed pair flips. $\square$

For a fixed integer $b\ge2$ put

$$
 B_b=\{x\in\mathbb F_2^m\mid
          \min(\mathrm{wt}(x),m-\mathrm{wt}(x))\le b\}.
$$

**Theorem 6.** The presentations (6) satisfying the following two conditions are GI-equivalent under polynomial-time many-one reductions.

1. At each $j$, at least one of $C_j$ and $C_j^\perp$ is spanned by its intersection with $B_b$.
2. $C^\perp$ is spanned by its intersection with $B_b$.

**Proof.** Keep a vertex of one colour for each index and the edges of $\Gamma$. At each $j$ attach word vertices for **both** intersections in the first condition, distinguishing the level and the choice of space by colour. Join a word to its support indices. For the final dual space include also the bit $x\cdot t$ in the colour of its word $x$.

Every permutation satisfying (7) preserves this structure by invariance of $B_b$ and the dot product. Conversely, a matching of the word vertices transports the two listed sets at every level. If the primal set spans, we recover the required column space by taking its span. If the dual set spans, take the orthogonal complement of its span. The dimensions at corresponding levels agree, so the spanning assertion transfers across the matching. By the second condition the final bit tests say precisely that $P_\pi t+u$ annihilates the full final dual. This proves (7).

There are at most $2\sum_{i=0}^b\binom mi$ candidate words per set. Listing them, testing subspace membership and forming the incidence graph are polynomial operations for fixed $b$. Remove colours as in Theorem 3. For the reverse reduction use $k=1$, the all-ones column and $t=0$. The dual is spanned by the words of weight two and all permutations preserve the single column. Thus (7) asks exactly for isomorphism of the given graphs. The empty graph can be handled separately. $\square$

The same upper proof works with any polynomially listable sets of words transported by coordinate permutations and satisfying the indicated spanning conditions. In particular the even parity family with columns $e_i+e_m$ has sparse generators at every level and one final dual generator of weight $m$. Testing its single bit $x\cdot t$ can use all $m$ inputs. This is how a polynomial graph encoding can satisfy (4) even when small local marker tables fail.
