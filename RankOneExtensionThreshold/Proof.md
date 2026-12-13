# The exact support threshold under scalar extension

## Statement

Let $k=\mathbb F_q$, $q>2$, let $K=\mathbb F_{q^h}$ with $h\ge1$, and put
$$
 t=1+q+\cdots+q^h .
$$
Suppose a $k$-linear map between matrix codes in $k^{m\times n}$ is an isomorphism of vector spaces, the source has a rank-one basis of size $N$, and after extending to $K$ the map has [Gorla and Salizzoni's Property 1](https://arxiv.org/pdf/2304.13341#page=4). This means there are fixed invertible transformations over $K$ carrying the individual column and row spaces of every word over $K$ to those of its image.

**Theorem.** Unless the map extends over $k$ to an ambient linear rank isometry, one has
$$
 N\ge2t,\qquad m,n\ge t+h.
$$
All three bounds are sharp together. At $N=2t$ there is just one source up to left and right multiplication on its supports. Its two support dimensions are $t+h$. In particular, testing the stronger support condition over a single extension with $2t>N$ guarantees extension over the original field. The extremal examples pass the support test in every degree up to $h$.

The larger extension is important here. Applying just the degree-one bound over $K$ would give the smaller numbers $2(q^h+1)$ and $q^h+2$.

## The construction

Use two spaces of dimension $t+h$ with bases $e_i$ and $f_i$. In the first space choose one representative $p_i$ of each of the $t$ projective points of
$$
 P=\langle e_1+\cdots+e_t,e_{t+1},\ldots,e_{t+h}\rangle.
$$
Choose $z_i$ similarly in the corresponding space $Q$ on the other side. Take the $2t$ generators
$$
 e_i z_i^{\mathsf T},\qquad p_i f_i^{\mathsf T},\qquad 1\le i\le t .
$$
They are independent by the same intersection argument as in the degree-one construction. Namely, the two spans can meet only in multiples of the outer product of the sum vectors, and a nonzero such multiple has its first $t$ rows proportional where the first family requires distinct lines.

Scale the first family by a fixed nonidentity element of $k^\times$, fixing the second. Any functional over an extension of degree at most $h$ restricts on $Q$ to a $k$-linear map from dimension $h+1$ to at most $h$, so kills some $z_i$. Upon right evaluation, the first family's output therefore lies in a proper coordinate subspace on the first $t$ vectors, disjoint from $P$. This preserves the right kernel. The symmetric argument preserves the left kernel. An ambient extension without transpose would preserve every point of $P,Q$ individually, hence act by scalars on these spaces. Preserving the coordinate lines and the sum lines then makes both transformations scalar everywhere, impossible. Transposition would send a space of dimension $h+1$ onto one of dimension $t$, again impossible. These are all possible ambient linear isometries by the standard classification in Gorla and Salizzoni, Theorem 1.3.

## Descent and circuits

If an extension by left and right multiplication exists over $K$, one exists over $k$. Write the indicated images of the rank-one basis as $u_iv_i^{\mathsf T}\mapsto u'_i(v'_i)^{\mathsf T}$ with all factors rational over $k$. An extension has $L u_i=a_i u'_i$ and $R v_i=a_i^{-1}v'_i$. For a $k$-basis selected from the left list express each remaining vector in that basis and its image factor in the corresponding target basis. The equations on $a_i$ require matching coefficient supports and prescribe ratios $a_i/a_j$ in $k^\times$ on nonzero entries. The right list does the same. A consistent solution over $K$ yields one over $k$ by setting one vertex value per connected component of the ratio constraints to one and propagating. This gives isomorphisms on the spans, extended freely on complements. The argument works also after transposition.

Undo the given support transformations over $K$. The resulting map scales each generator by some $c_i\in K^\times$. Group the indices by equal $c_i$. The left and right factors themselves still lie over $k$. Call a circuit mixed if it meets different groups. Say a list over $k$ is blocking if every $K$-linear functional on the extended space kills at least one entry.

We recall the circuit argument explicitly.

* Each mixed left circuit has blocking right factors. Otherwise divide its relation coefficients by the nonzero right evaluations. Scaling by $c_i$ then destroys a right kernel vector since the circuit relation is unique up to scalar.
* In such a circuit every contained right circuit is monochromatic. Indeed a mixed one would require blocking left factors, impossible on an independent list or a circuit by the nullity bound below. Hence the right spans of the groups in a mixed left circuit are in direct sum. Some one group within the circuit must already block, since otherwise nowhere-zero functionals on the separate lists could be combined.
* There are mixed circuits on both sides. If one side had none, its group spans would be in direct sum, giving an ambient extension over $K$ and hence over $k$ by descent.
* Some group $A$ has blocking right factors on **every** left basis chosen in that group. Otherwise take a left basis per group failing this condition. Their union contains a mixed left circuit, contradicting the second point. There is likewise a group $B$ with sides reversed.

## Small blocking sets

A blocking list of length $b$ and rank $r$ satisfies $r\ge h+1$ and
$$
 b-r\ge q^h-1.
$$
Indeed the first bound follows by mapping a basis to $k$-independent elements of $K$. For the second, prescribe nonzero evaluations on a basis in $(q^h-1)^r$ ways. Each extra vector excludes at most $(q^h-1)^{r-1}$ such choices.

Equivalently the projective points of a blocking list meet all codimension-$h$ projective flats over $k$, by identifying evaluation in $K$ with $h$ scalar equations. The Bose–Burton theorem gives $b\ge t$. We will also use the following consequence of the Beutelspacher–Heim theorem:
$$
 b\le t+w,\qquad w=1+q+\cdots+q^{h-1}
 \quad\Longrightarrow\quad
 \text{the list contains every point of a projective }h\text{-flat}.
$$
Here and below, containing a point allows any nonzero representative. Indeed a set containing no such flat has size at least $t+r(q)q^{h-1}$, where $q+1+r(q)$ is the smallest size of a nontrivial planar blocking set. See [Aggarwal, Klein and Storme, Theorems 1 and 2](https://backoffice.biblio.ugent.be/download/2140226/2140246#page=1). In dimension $h$ itself the assertion is immediate. The elementary inequality $r(q)\ge2$ suffices since $w<2q^{h-1}$. To see the inequality, a planar blocking set of size at most $q+2$ without a line would meet every line in at most two points. Through a missing point on a line, the other $q$ lines each need an outside point. But from a point in the blocking set the remaining at most $q+1$ points then give at most $q+1$ secants, and a set of size $q+2$ with no three collinear has no tangent at any point. Counting its secants gives $(q+2)(q+1)/2<q^2+q+1$ lines met. Smaller sets are excluded by Bose–Burton.

Two different $h$-flats have at most $w$ common points. Since $t+w+1<2t-w$ for $q>2$, even a list of length $t+w+1$ cannot contain two. Consequently if the left rank of $A$ is at most $t+w$, there is a **fixed** right $h$-flat $F$ fully represented on every left basis of $A$. Each basis contains one by the preceding bound. A single basis exchange cannot change it because the union is too small. All bases are connected by exchanges, as one sees by adding an element of the desired basis and removing an element outside it from the resulting circuit.

## Counting indices

If $A\ne B$ they each have at least $t$ indices. Suppose $A=B$ and $N\le2t$. Another group exists, so $|A|\le2t-1$. A right basis of $A$ supports a blocking left list, giving left nullity at least $q^h-1$ in $A$. Its left rank is at most $2t-q^h=t+w$. Hence every left basis must represent the fixed right flat $F$.

Take an inclusion-minimal blocking left sublist $T$ of a right basis of $A$. It has at least $t$ indices. No element is indispensable to its left span, since otherwise a functional avoiding the others could be extended to avoid that element as well. For each point $p\in F$ there is a right representative outside $T$ in $A$. If all were in $T$, right independence would leave just one. That index would belong to every left basis of $A$ despite being dispensable already in $T$. This is impossible. Thus $|A|\ge |T|+t\ge2t$, a contradiction.

## Counting support dimensions

Suppose the total left rank were less than $t+h$. Once more every left basis of $A$ must represent the same flat $F$, since $h-1\le w$.

If $A=B$ use $T$ as above. For each $p\in F$ the left span of the indices of $A$ whose right point differs from $p$ is proper in the full left span of $A$, since it cannot supply a basis. Choose a nonzero functional on the latter span vanishing on the former. The $t$ resulting functionals are independent by disjoint nonempty supports on the generating list. Each vanishes on the left span of $T$ because it can be nonzero on at most one entry there and that entry is dispensable. This forces left rank at least $t+h+1$ since $T$ blocks.

If $A\ne B$ take any left basis $S$ of $A$ and any right basis $T$ of $B$. The left span on $T$ has dimension at least $h+1$ since it blocks. Thus it intersects the left span on $S$ in dimension at least two. Some point of $F$ occurs exactly once on $S$ since $|S|<t+h<2t$. Delete that index from $S$ to get $S'$. Its right list cannot block, since any blocking list of this size contains a full $h$-flat and the only possible one has lost a point. The left spans on $S'$ and $T$ still intersect nontrivially, so there is a mixed left circuit in their union, by choosing bases on both sides of the intersection. Neither group there has a blocking right list. This is impossible. The right support bound follows by symmetry.

## Equality

At $N=2t$ the two groups are distinct of size $t$. The left list on $A$ is independent and the right list represents all points of an $h$-flat once. The roles reverse for $B$. A mixed left circuit forces the left spans of $A,B$ to meet. Every nonzero vector of the intersection represents one of the points on $B$. Expressing it in the basis on $A$ gives a mixed circuit which must use all $t$ indices of $A$. Thus every coordinate is nonzero and the intersection has dimension one. The same holds on the right. The two configurations can now be identified with the stated model by mapping the flats first and then matching the opposite bases in the induced orders. Rescale each basis so its sum is the chosen generator on the intersection line, so the chosen maps on the flats and the spans of the independent lists agree on their intersection lines. All source configurations and these identifications are over $k$.
