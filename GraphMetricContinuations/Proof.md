# Arbitrary thresholds for simultaneous alignment of equidistant graphs

Take graphs $G_i$ on $N$ vertices, indexed by a finite set $I$. A labeling on $S\subseteq I$ chooses a bijection $\pi_i$ from the same $N$ labels to each vertex set, for $i\in S$. Let $d_{ij}(\pi)$ be the number of unordered pairs on which the two labeled adjacency relations disagree, divided by $N^2$. Write $\delta_{ij}=\min_\pi d_{ij}(\pi)$ and call $e_{ij}(\pi)=d_{ij}(\pi)-\delta_{ij}$ the excess.

Consistency of matches in several graphs is a classical question. See for example [Yan et al. on multigraph matching](https://research.ibm.com/publications/consistency-driven-alternating-optimization-for-multigraph-matching-a-unified-approach). Here we prescribe the entire dependence of the best possible excess on which graphs are present.

**Theorem 1.** Let $|I|=m\ge2$. Suppose $f:2^I\to\mathbb Q_{\ge0}$ is nondecreasing under inclusion and vanishes on sets of size at most two. There are constants $\beta,\lambda>0$ and graphs with the following properties.

* All graphs are connected strongly regular Cayley graphs on the same elementary abelian two-group. Their parameters and their automorphism groups on these vertices are identical.
* Every pair of distinct indices has $\delta_{ij}=\beta$.
* For every $S\subseteq I$ with $|S|\ge2$,

$$
\min_\pi\max_{\{i,j\}\subseteq S} e_{ij}(\pi)
=\min_\pi\frac{1}{\binom{|S|}{2}}\sum_{\{i,j\}\subseteq S}e_{ij}(\pi)
=\lambda f(S).
$$

Moreover **every** optimizer for either objective has excess exactly $\lambda f(S)$ on every pair in $S$. Identify labelings up to a common renaming of labels and separate automorphisms of the graphs. The optimal classes on $S$ are in bijection with the sets $F\supseteq S$ satisfying $f(F)=f(S)$.

The assumptions on $f$ are precisely the necessary ones for a rational worst-excess profile, with zero assigned to sets of size less than two. Enlarging a family cannot improve its best maximum. The equality with the best mean is an additional feature of the construction.

**Theorem 2.** A simplicial complex on a finite vertex set of size $m\ge2$ is the collection of subfamilies that admit simultaneous pairwise optimal labeling if and only if it contains all pairs. The graphs may be equidistant and strongly regular as in Theorem 1, of order $2^{O(m)}$. Some complexes require $2^{\Omega(m)}$ vertices per graph even if arbitrary simple graphs are allowed.

More generally every nested finite sequence of complexes on the same set, each containing all pairs, is realized by increasing the allowed excess. The thresholds work both for maximum and for mean excess.

## 1. From arbitrary pair costs to graphs

The main point is to control labelings that use arbitrary vertex permutations. Let $C$ be a finite binary vector space of size $q$. For every pair choose any function

$$
w_{ij}\colon C\to\{0,\ldots,L\},\qquad \min w_{ij}=0,\qquad L\ge1.
$$

We will construct equidistant graphs for which each assignment $h_i\in C$ gives a labeling with costs

$$
d_{ij}=\beta+\gamma w_{ij}(h_i+h_j)
\tag{1}
$$

for positive constants $\beta,\gamma$. On **any** subfamily, every labeling can be replaced by one of this form without increasing any cost. If no cost strictly decreases, the original labeling is equivalent to the replacement. For a subfamily of size at least two, two assignments give equivalent labelings exactly when they differ by one common translation in $C$.

### A reference graph and local correction

Let $V=\mathbb F_2^r\oplus C$, with $r$ to be chosen, and write $D=\dim V$. Vertices are $x=(u,a)\in W=V^*\oplus V$, so $N=4^D$. Set $Q(u,a)=u(a)$. For a binary function $M$ on $V$ with $M(0)=0$, use the Cayley graph with adjacency bit

$$
Q(x+y)+M(a(x+y)),
$$

where $a$ denotes projection to $V$. This is an instance of the binary Cayley graphs studied by [Bernasconi and Codenotti](https://doi.org/10.1109/12.755000). We give the details needed here.

The degree is $(N-2^D)/2$, by summing first over $u$ for each $a$. Any two distinct adjacency rows differ in $N/2$ places. Indeed the difference of the defining function under a shift $(v,b)\ne0$ has a nonzero linear term in $u$ if $b\ne0$, and is $v(a)$ otherwise. Thus every two distinct vertices have $N/4-2^{D-1}$ common neighbors, positive for $D\ge2$. All translations are automorphisms.

Use $\eta=10^{-5}$. Suppose every $M$ used has support fraction at most $\eta$. For two graphs, an alignment is a bijection from the first to the second, of cost equal to the normalized number of disagreements. We need two observations.

1. An alignment of cost at most $\eta$ agrees on all but $0.004N$ vertices with a map $\tau(x)=Tx+t$ with $T$ invertible linear and $Q(Tx)=Q(x)$.
2. If an alignment differs on at most $0.01N$ vertices from such a $\tau$, replacing it by $\tau$ strictly lowers its cost unless it already equals $\tau$.

To prove the first observation let $\pi$ be the alignment. Its cost counts unordered pairs. Hence $Q(x+y)=Q(\pi x+\pi y)$ fails on at most $4\eta N^2$ ordered pairs, including the two perturbations. Call a row good if it has at most $N/100$ failures, so all but $0.004N$ are good. For each $z$ choose $x,x+z$ both good. Set $Tz=\pi x+\pi(x+z)$. Adding the two row identities shows that

$$
B(z,y)=B(Tz,\pi y)+c
$$

for at least $0.98N$ values of $y$, with a constant $c$, where $B(z,y)=Q(z+y)+Q(z)+Q(y)$ is nondegenerate bilinear. Thus $Tz$ is independent of the choice since a nonzero linear form is never constant on more than half the space. Choosing $x,x+z,x+z+w$ all good proves additivity. Injectivity follows directly. Taking differences with one fixed good point now gives $\pi(x)=Tx+t$ on the good set.

The quadratic function $Q(Tz)+Q(z)$ has support fraction at most $4\eta+0.008$ by testing $z=x+y$ on independent uniform vertices. If nonzero it would have support fraction at least one quarter. Indeed after multilinearization, fixing all variables outside a monomial of highest degree leaves a nonzero function of at most two bits. This proves the first observation.

For the second, let $R$ be the disagreement set of the two permutations. At each $x\in R$ the distinct images have neighborhoods in the unperturbed graph differing in $N/2$ positions. Since $\tau$ preserves that graph, the old alignment makes at least $N/2-|R|-2\eta N$ errors from $x$ to the complement of $R$. The new one makes at most $2\eta N$ there. The possible loss of $\binom{|R|}{2}$ inside $R$ cannot offset the saving if $0<|R|\le0.01N$.

### Restricting the symmetry group

Write $a=(s,c)$ for $s\in\mathbb F_2^r$, $c\in C$. Give $x$ the label

$$
\ell(x)=
\begin{cases}
(0,s,c)&s_1=0,\\
(1,s)&s_1=1 .
\end{cases}
$$

There is a binary function $K(a)$ depending only on this label, zero at the origin and of support fraction at most $2p$ for $p=2^{-20}$, with the following property. For every invertible linear $T$ not preserving all labels, the fraction of $x$ where $K(a(x))\ne K(a(Tx))$ is at least $p/8$.

To prove this, assign independent binary values of mean $p$ to the labels except the prescribed zero. Every offending $T$ changes at least one quarter of the labels by input mass. Indeed if its $s$ component differs, it changes on at least half the space. Otherwise its $c$ component changes on at least half of the subspace $s_1=0$. Expected disagreement is at least $p/4$. Changing the bit of a label of mass $\mu$ affects either statistic by at most $2\mu$. The sum of squares of these bounds is at most $4\cdot 2^{-r}$. A one-sided deviation of $p/8$ thus has probability at most $\exp(-p^2 2^r/512)$. To see this, reveal the bits successively. Each conditional expectation increment has mean zero given the past and absolute value bounded by $2\mu$. By convexity its conditional exponential moment at parameter $t$ is at most $\cosh(2t\mu)\le\exp(2t^2\mu^2)$. Multiply these bounds by conditional expectation and optimize the exponential Markov inequality. The claim follows when $(1+2^{4D^2})\exp(-p^2 2^r/512)<1$, by a union bound.

Let $\mathcal A$ be the group of affine permutations whose linear parts preserve $Q$ and all labels. The $V$ component of such a linear part must have the form

$$
(s,c)\longmapsto (s,c+s_1h)
$$

since its change in $c$ is linear and vanishes when $s_1=0$. Sending a permutation to $h$ defines a surjective homomorphism $\psi\colon\mathcal A\to C$. In fact the displayed map $P$ lifts to $(u,a)\mapsto(u\circ P^{-1},Pa)$ preserving $Q$.

### Encoding all the cost functions

A slot is a distinct value of $s$ with $s_1=1$. For each graph $i$ put $M_i(s,c)=K(s,c)+D_i(s,c)$, with $D_i$ zero off the reserved slots. In each slot we describe its support as a subset of $C$.

Fix an ordering of $I$. For each pair $i<j$ take $L$ slots indexed by $t=1,\ldots,L$. Give graph $i$ support $\{0\}$ and graph $j$ support

$$
\{c\in C\mid w_{ij}(c)<t\}.
$$

All others have empty support in these slots. For each $i$ add private slots, empty in every other graph, until the total support size of $D_i$ over all slots is

$$
A=(mL+1)q.
$$

This can be done with at most $mL+2$ private slots per graph, including one of support $\{0\}$. Indeed the starting size is at most $(m-1)Lq$. After inserting the singleton, use full slots and at most one partial slot.

Set $\tau_0=p/32$. Choose $r$ large enough for the preceding label construction and for the fraction $\sigma$ of the $2^r$ possible values of $s$ reserved as slots to be at most $\tau_0/(10m)$. There are at most $\binom m2 L+m(mL+2)$ required. Now $2p+\sigma<\eta$, so both local correction observations apply.

For a relative alignment in $\mathcal A$ with image $h$ under $\psi$, translations drop out of differences and the $K$ bits cancel. The two supports compared are $D_i(s,c)$ and $D_j(s,c+h)$, each of size $A$. Their intersection has size exactly $L-w_{ij}(h)$, all in slots of this pair. The normalized unordered cost is therefore

$$
\frac{A-L+w_{ij}(h)}{2^r q}.
$$

This proves (1) for labelings chosen in $\mathcal A$ lifting the $h_i$, with $\beta=(A-L)/(2^r q)>0$ and $\gamma=1/(2^r q)$. Every relative alignment in $\mathcal A$ costs at most $\sigma/2$. In contrast, an affine alignment preserving $Q$ in its linear part but violating the label requirement has cost at least $(p/8-2\sigma)/2>\tau_0$.

Any alignment of cost at most $\tau_0$ thus agrees with some element of $\mathcal A$ on all but $0.004N$ vertices. Indeed the first observation supplies an affine map and the second ensures its cost is still at most $\tau_0$. In particular the only automorphisms of any graph are the elements of $\ker\psi$, because the private singleton precludes a nonzero shift. All graph pairs have minimum cost $\beta$, since $w_{ij}$ has minimum zero and any cheaper alignment could be corrected.

### Simultaneous correction

Take arbitrary labelings $\pi_i$ on any subfamily. Join indices temporarily when their current disagreement cost is at most $\tau_0/m$. Within each connected component fix one index $o$. The relative alignment $\pi_i\pi_o^{-1}$ to any member of that component has cost at most $\tau_0$ by the triangle inequality for disagreements on the common labels. Choose $a_i\in\mathcal A$ differing from it on at most $0.004N$ vertices. Use $a_o=\mathrm{id}$.

Use the $a_i$ themselves as the new labelings, with the common labels identified with $W$. Within the same component $a_j a_i^{-1}$ differs from the old relative alignment on at most $0.008N$ vertices, by adding the two disagreement bounds for permutations. The replacement strictly improves the cost unless the relative map was already equal. Across components the new cost is at most $\sigma/2<\tau_0/m$, strictly better than before. This proves simultaneous correction.

If no pair improves, all relative maps are unchanged, so the labelings agree up to a common renaming. For labelings in $\mathcal A$, applying separate graph automorphisms preserves the images $h_i$ under $\psi$, and a common renaming between two such labelings must itself be in $\mathcal A$. It translates all images by a single element of $C$. Conversely any such translation can be lifted, and independent residual elements of $\ker\psi$ are automorphisms. This proves the assertions about (1).

## 2. Encoding a common set by differences

Clear denominators to write $b(F)=d f(F)$ with $d$ a positive integer and $b$ integer valued. Put

$$
L=1+\binom m2 \max_F b(F).
$$

Let $K_0$ be a field with $2^m$ elements and use $C=K_0^2$ as a binary vector space. Index its field elements bijectively by subsets $F\subseteq I$, writing $z_F\in K_0$ for the indexed element. Choose distinct $t_i\in K_0$ and set

$$
v_i=(t_i,t_i^2).
$$

For the pair $i,j$ put $w_{ij}((v_i+v_j)z_F)=b(F)$ for each $F$ containing the pair. Set the cost to $L$ on all remaining elements of $C$. The assignment is unambiguous because $v_i+v_j\ne0$. Taking $F=\{i,j\}$ gives cost zero.

Consider $S$ with at least two members. If every pair of an assignment has cost below $L$ in the tables, each pair reports a unique set $F$ containing that pair. On any triangle $i,j,k$ the three reported field elements must agree. Indeed the differences $h_i+h_j$, $h_j+h_k$, $h_k+h_i$ sum to zero. The two vectors $v_i+v_j$ and $v_j+v_k$ are independent over $K_0$ since their determinant is

$$
(t_i+t_j)(t_j+t_k)(t_i+t_k)\ne0.
$$

Expressing the third vector as their sum forces all three coefficients to coincide. Thus all pairs report one $F\supseteq S$, including the single-pair case. Conversely every such $F$ is realized by $h_i=v_i z_F$, uniquely up to common translation since all pair differences are prescribed.

An assignment reporting $S$ gives cost $b(S)$ on every pair. Even one occurrence of $L$ would make the **mean** table cost strictly larger than $\max_F b(F)$. For all remaining assignments the minimum possible common value is $b(S)$ by monotonicity. The exact minimizers are therefore the reported supersets with $b(F)=b(S)$. Applying (1) proves the value assertions of Theorem 1 with $\lambda=\gamma d$. An arbitrary optimizer for the mean cannot admit any strict improvement by simultaneous correction. For the maximum, the corrected assignment has all excesses equal to the minimum possible maximum, so again no strict improvement was possible. The equivalence statement of Section 1 completes the proof. $\square$

## 3. Complexes of simultaneous optima

If a collection can be labeled optimally on every pair, the same holds for every subcollection. Any pair by itself has an optimal alignment. These are the asserted necessary conditions of Theorem 2.

For sufficiency take $f(S)=0$ on the prescribed complex and $f(S)=1$ outside it. More generally index the nested complexes from zero, append the full simplex, and let $f(S)$ be the first index containing $S$. Applying Theorem 1 at thresholds $\lambda j$ realizes the entire sequence with either objective.

For a single complex $L\le1+\binom m2$, the number of slots is $O(m^4)$ and $\dim C=2m$. We may take $r=O(\log(m+1))$ with sufficiently large absolute constants. Indeed $2^r$ need only dominate a fixed constant times $m^5$ and a fixed constant times $(r+2m)^2$. Thus $N=2^{2(r+2m)}=2^{O(m)}$.

Conversely, for $m\ge6$ choose any subset of the $\binom m{\lfloor m/2\rfloor}$ sets of size $\lfloor m/2\rfloor$ as faces, including every smaller set and no larger set. This gives $2^{\binom m{\lfloor m/2\rfloor}}$ distinct possibilities. An ordered collection of $m$ labeled graphs of common order at most $N$ has at most $N\,2^{m\binom N2}$ possibilities. Comparing and using $\binom m{\lfloor m/2\rfloor}\ge2^m/(m+1)$ gives the required exponential lower bound. $\square$

**Topological consequence.** Every connected finite simplicial complex has the homotopy type of a complex of simultaneous optima. Whenever two vertices at distance two in the one-skeleton are not adjacent, add their edge and one triangle through a common neighbor. This preserves homotopy type since the triangle collapses along the new edge. Repeat until the one-skeleton is complete and apply Theorem 2. A point is realized by a single pair.
