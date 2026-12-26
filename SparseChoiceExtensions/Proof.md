# A one-dimensional change in the choice of optimal vector colourings

A rank-$q$ colouring of a real matrix $M$ assigns a unit vector $u_j\in\mathbb R^q$ to each column. The discrepancy is

$$
D(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|_2.
$$

All rows below have at most two entries. The same results hold if we also test every partial sum in an arbitrary enumeration, or even sums over all subsets of each row.

**Theorem 1.** Fix $r\ge2$. There are positive constants $t_r,\epsilon_r$ with the following property. For each closed subset $P$ of Cantor space there is a countable nonnegative rational matrix, with Euclidean unit columns of support at most $16\lceil\sqrt{10r+32}\rceil^2$, satisfying the following statements.

1. Every colouring in any rank has discrepancy at least $t_r$. At rank $r$ the space of colourings attaining $t_r$ is homeomorphic to $O(r)\times P$. Rotations and reflections act by left multiplication on the first factor alone.
2. Already from **any** rank-$r$ colouring of discrepancy at most $(1+\epsilon_r)t_r$ one can continuously recover a point of $P$. On exact colourings this is the displayed projection.
3. Rank $r+1$ always attains $t_r$, including when $P$ is empty. From a listing of the complementary cylinders of $P$, one can uniformly compute the matrix, a rank-$(r+1)$ optimum and the transformations in the preceding statements. Colourings use the product topology and real coordinates given by arbitrarily precise approximations.

In particular, the matrix can be computable and have exact optima in rank $r$, with **no computable rank-$r$ colouring within the stated factor**, yet have a computable exact optimum in rank $r+1$.

**Theorem 2.** Over $\mathbb Z^d$, $d\ge1$, one can replace $P$ by any shift of finite type $X$ and take a translation invariant matrix with finitely many row and column types per site and the same constants. The rank-$r$ description is a conjugacy with $O(r)\times X$, with trivial shift action on the first factor. The recovery from near optima is local and commutes with translations. The rank-$(r+1)$ optimum is translation invariant. These assertions also hold on every finite periodic quotient, using the corresponding periodic points of $X$.

The background is [rank-constrained vector discrepancy](https://arxiv.org/pdf/2109.08280) and [rigidity of vector colourings](https://doi.org/10.1007/s00454-017-9899-2). The construction below uses two edge weights. The larger weight forces a regular simplex, while the smaller weight transmits a binary value exactly in dimension $r$ and permits a half-turn in dimension $r+1$.

## 1. Geometry at the threshold

Set

$$
L=\sqrt{2-2/r},\qquad m=\lceil\sqrt{10r+32}\rceil,\qquad t_r=L/m.
$$

We first give an edge description. Vertices are columns. Ordinary edges are rows with the entry $1/m$ at their two ends. Light edges have $3/(4m)$ instead. At threshold $t_r$, an ordinary edge between unit vectors $u,v$ means

$$
\langle u,v\rangle\le-1/r .
$$

The $r+1$ vertices of an ordinary clique must form a regular simplex in any ambient dimension. Indeed the squared norm of their sum is at most $(r+1)-2\binom{r+1}{2}/r=0$, so all inequalities are equalities. In particular the threshold cannot be lowered. The Gram matrix has rank $r$. We call a labelled such clique a frame, with labels $A,B,C$ and $r-2$ further labels. The same letters will denote its vectors.

A vertex adjacent by ordinary edges to every frame vertex but one equals the missing vector. Its inner product with the missing vector is at least one since all frame vectors sum to zero. Consequently two frames can be synchronized by joining each label of one to every different label of the other. A connected graph of these links fixes the entire frame family up to a single orthogonal transformation in rank $r$.

A pair $(p,n)$ is placed in an ordinary clique with the $r-1$ frame vertices other than $A,B$. In rank $r$ it must be $(A,B)$ or $(B,A)$. Both vectors have the same specified projection onto the span of the $r-1$ anchors, which are independent. The perpendicular space is a line and the vectors are distinct. Interpret $p=A$ as true. Interchanging the pair negates its value.

### A nonconstant triple

Use three such pairs for three occurrences of variables in one frame, even when variables repeat. To take a positive literal use $x=p$, and to take a negative literal use $x=n$. For each literal create two further vertices $y,z$ so that $x,y,z$ and the $r-2$ further frame vertices form an ordinary clique. Join $y$ to $A$ and $z$ to $B$ by ordinary edges. In rank $r$ the possibilities for $(x,y,z)$ are precisely

$$
(A,B,C)\quad\text{and}\quad (B,C,A).
$$

Indeed, fixing $x$ leaves a clique completion on two vertices as above. The two extra edges determine their order.

Introduce one last vertex joined by ordinary edges to $x$ from the first literal, $y$ from the second, $z$ from the third, and all $r-2$ further frame vertices. If the literals all agree, this asks for a vector adjacent to the whole frame, which is impossible. Otherwise the first three neighbours use exactly two of $A,B,C$. The last vertex is uniquely the missing vector. Thus in rank $r$ this configuration realizes the nonconstant relation with a unique extension of each permitted triple. The specified permitted extensions also work in rank $r+1$.

### Transmitting a value

To equate two occurrences in synchronized frames, insert two intermediate pairs in the starting frame. For each of the three consecutive steps join the positive vertex of the current pair to the negative vertex of the next by a light edge. In rank $r$ equal values pass, while unequal values give $m$ times the row norm equal to $3/2>L$. Thus transmission is exact and the intermediate pairs are unique. To prescribe true use the frame pair $(A,B)$ as the endpoint.

In rank $r+1$ keep all frames identical and let $e$ be a unit vector perpendicular to their span. Put

$$
h=(A+B)/2,\quad v=(A-B)/2,\quad
v_\theta=v\cos\theta+\|v\|e\sin\theta .
$$

Then $(h+v_\theta,h-v_\theta)$ satisfies all the ordinary pair constraints, since $v$ is orthogonal to $h$ and to the common anchors. At angles $0$ and $\pi$ the pair gives the two Boolean orders. Interpolate between the desired endpoint angles in three equal steps, each of magnitude at most $\pi/3$. For successive angles $\theta,\phi$ the squared norm on a light edge, multiplied by $m^2$, is

$$
\frac9{16}\|2h+v_\theta-v_\phi\|^2
=\frac9{16}\left(L^2+\frac{r+1}{r}(1-\cos(\theta-\phi))\right)
\le L^2 .
$$

The last inequality follows from $9(r+1)\le28(r-1)$ for $r\ge2$. This works for **any** Boolean endpoints, including a prescribed true endpoint.

## 2. A matrix for a list of constraints

Use any finite or countable nonempty list of nonconstant triples on signed occurrences of Boolean variables and constants. A negative occurrence negates the underlying variable. Constants are signed occurrences of true. Make one frame and triple configuration per triple. List the occurrences of each variable in a finite or one-sided infinite chain. Transmit its underlying value between successive occurrences. Each constant occurrence transmits to the prescribed true endpoint in its own frame.

Synchronize the frames at the ends of every transmission that changes frames. Add links to make the synchronization graph connected, using at most three extra neighbours per frame. For an ordinary list, a path through the frames suffices. In each frame there are at most three incoming and three outgoing occurrence links. Suppress loops and duplicate synchronization links.

Here is a degree check. Each frame vertex meets at most $r$ edges inside its frame and $9r$ across links. The three occurrence pairs add at most six, their $y,z$ vertices at most six, the final triple vertex at most one, the at most six intermediate pairs at most twelve, and prescribed endpoints at most three. Other vertices meet at most two ordinary cliques, two further ordinary edges and two light edges. Thus at most $10r+32$ edges touch any vertex. Repeated ordinary edges within the same clique descriptions need only be included once.

If a column has $u$ ordinary and $w$ light incidences, append $16m^2-16u-9w$ private singleton rows of weight $1/(4m)$ to it. This nonnegative integer restores squared norm one. No singleton changes the bound. Neither do partial rows since $L\ge1$. The column support is at most $16m^2$.

At threshold, rank-$r$ colourings are precisely one common frame together with a solution of the list, all remaining values being forced. Conversely each such solution extends. In rank $r+1$, choose a fixed frame and assign a fixed permitted pattern such as true, true, false to the three **literal** values of each triple independently. Choose the underlying pairs according to their literal signs. All transmissions, including from constant occurrences, can now be completed by the rotations of Section 1. This is a pointwise construction with no need for a solution of the original list.

## 3. A uniform error margin

For a pair in its own frame read true if $\langle p,A-B\rangle>0$ and false otherwise. At threshold in rank $r$ this score is $\pm(1+1/r)$. We claim there is $\epsilon_r>0$ such that at the larger bound $(1+\epsilon_r)t_r$ all scores still have absolute value greater than $1/2$ and all the decoded requirements hold.

Consider one triple with its frame, or one transmission including its endpoints, their frame or two linked frames, and its two intermediate pairs. Include the ordinary cliques for the endpoint pairs in the latter test. There are just finitely many descriptions for fixed $r$, including signs and prescribed endpoints. At the exact bound the assertions hold on each such finite configuration in isolation, by Section 1. Otherwise, for some fixed description there would be colourings with excess tending to zero on which a score is too small or a decoded condition fails. A convergent subsequence exists by compactness of the finite product of spheres. The limit meets the exact bound. Its scores are bounded away from zero, so all decoded bits eventually agree with the limit, a contradiction.

Take the minimum of the finitely many positive margins. This proves the claim without any estimate accumulating along an infinite path. The score test works with fixed precision. In particular, if a list has no solution then rank $r$ cannot even attain this enlarged bound. The same margin works for every list and every choice of links meeting the stated conditions.

## 4. Closed sets

Write $N(x,y,z)$ for the nonconstant relation on bits. To exclude a forbidden finite pattern, make each observed bit into a literal that is true on a match. Combine two matches $x,y$ into $z$ by the three requirements

$$
N(x,\neg z,0),\qquad N(y,\neg z,0),\qquad N(\neg x,\neg y,z).
$$

If either input is false the corresponding first or second requirement forces $z=0$. Otherwise the third forces $z=1$. These choices satisfy the three requirements. Iterate and force the final literal $w$ to be false by $N(w,1,1)$. An empty forbidden pattern gives $N(1,1,1)$. Thus auxiliary bits are uniquely determined.

For a closed $P$ list cylinders covering precisely its complement. Exclude those patterns as above. Introduce all bit variables in sequence, even when the listing pauses, and at each stage put in one tautology $N(x,x,\neg x)$ for each variable so far introduced, including auxiliaries. Every variable now has infinitely many occurrences. The construction in Section 2 gives a matrix with computable incidence lists relative to the listing. Finding the next occurrence always terminates, and each frame has only finitely many explicitly determined links. Rows and columns can be indexed by enumerating their labels without repetition.

Fix a model regular simplex, for example by normalizing the projections of the standard basis of $\mathbb R^{r+1}$ onto the sum-zero subspace and using an orthonormal basis there. Each exact rank-$r$ colouring determines the orthogonal transformation carrying this model to the first frame, since the frame spans. The occurrence scores recover the original bits. Conversely each bit sequence in $P$ determines all auxiliaries coordinate by coordinate from finite data. Together with a frame this reconstructs every vector. Both maps are continuous and effective relative to the listing. Near the exact bound, simply use the decoded bits, which satisfy the entire list by Section 3. This proves Theorem 1.

For the claimed noncomputable choice, enumerate the partial computable functions $\varphi_j$. Require bit $j$ to disagree with $\varphi_j(j)$ whenever that computation returns a bit. The requirements are consistent and their violations enumerate open cylinders. A computable member would disagree with itself at its own index. This gives a nonempty effectively closed $P$ without computable members.

## 5. Translation invariance

A shift of finite type consists of labelings of the lattice over a finite alphabet excluding the translates of finitely many forbidden patterns. Use a fixed binary encoding, excluding unused local codes too. At each site write the finite lists of triples from Section 4 for patterns based there. Introduce separate auxiliary variables for each site and pattern. Include local tautologies so all variables occur. Each variable now has a finite list of occurrence roles, with a fixed order translated from site to site. These roles distinguish occurrences even when their relative positions agree. Link occurrences in this order.

For the extra synchronization links, add $2d$ dummy triples per site of fixed true, true, false literals. Join all frames at a site in a path. For each positive coordinate direction, link its designated outgoing dummy frame at each site to the designated incoming dummy frame at the next site. Thus connectivity costs at most three extra neighbours per frame. One may retain parallel links or loops arising from periodic identification by keeping the edges between different labels as separate rows. The same incidence bound holds since each edge end retains its original role.

The resulting matrix has finite range and finitely many types per site. Decoding a symbol requires just one chosen occurrence of each of finitely many bits and its local frame. All these positions have bounded relative offsets. Encoding uses only a fixed finite neighbourhood and a constant frame. This proves the conjugacy and the local recovery assertion. The independent literal choices and the rotations in the extra dimension use only the roles, hence give a translation invariant optimum. The maps commute with translations and therefore restrict to every periodic fixed set. Distinct literal and frame roles within a site survive every periodic identification. This proves Theorem 2.
