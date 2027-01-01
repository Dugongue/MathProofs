# One observation, finite canonical forms and the fundamental group of a fiber

Fix a sequence of orthogonal horizontal initial velocities for unforced incompressible Navier–Stokes in $\mathbb R^3$ at viscosity one. Use unit real coefficient vectors and identify antipodes. Write $v_x(t)=u_{x,3}(t,0)$ for the vertical component at the origin. Use **one equivalence relation** throughout,

$$
x\sim y\quad\Longleftrightarrow\quad v_x(t)-v_y(t)=o(t^{-13/10})\qquad(t\to\infty).
\tag{1}
$$

A finite name is a nonempty finite set $S$ of field labels. It denotes $|S|^{-1/2}\mathbf1_S$. A fiber is the entire set of equivalent real directions in the norm quotient topology. A finite class consists of the finite names in that fiber.

**Theorem.** There is one such sequence with pairs of fields marked by binary strings. For **every** decision oracle $A$, keep the member specified by its bit in each pair and all unpaired fields. The following hold simultaneously, with complexity relative to $A$.

1. Finite names have a polynomial-time complete invariant and finite classes. A polynomial-time canonical form exists exactly when $\mathsf P^A=\mathsf{NP}^A$. Even returning any equivalent name within a factor $|S|^{1-\epsilon}$ of minimum cardinality, for some fixed $0<\epsilon<1$, is equivalent to this equality.
2. The reverse implications already hold on specified **compact, connected, path-connected, one-dimensional fibers**. Within each such fiber the only finitely supported real directions are precisely its finite names. Every other direction has infinite support.
3. On another uniform list of compact connected one-dimensional fibers, there are just **two** finitely supported directions, both explicitly given singleton names. Whether one can join them continuously inside the fiber is $\Sigma^1_1(A)$-complete. The same is true of nontriviality of the fundamental group at the first name, or of nonvanishing of first singular homology. Yet all these continua have the same Čech cohomology, even with the same comparison space and interval or point fibers of the comparison map.
4. More precisely, for any uniform sequence of effectively closed sets $B_e\subseteq\mathbb N^{\mathbb N}$ relative to $A$, the two names in a corresponding sequence of fibers are joined exactly when $B_e$ is nonempty. When they are joined, the fundamental group is free of rank $2|B_e|-1$ for finite $B_e$, and of rank $|B_e|$ for infinite $B_e$. Higher homotopy groups vanish. If $B_e$ is empty every path component has trivial homotopy groups.

In particular, the fundamental group can count infinite chains on a **single smooth rational affine cubic**, including instances with chains of every finite length and with no infinite chain. Section 6 gives the precise relation. The difference between arbitrary finite names and singleton names in 2 and 3 is intentional. The canonical form must return a member of the finite class and agree across that class. A continuous path may use all real directions.

The fields are smooth, band limited and arbitrarily small in $H^4$ uniformly on the unit coefficient sphere. The solutions are global and regular. All unit inputs have identical radial initial energy spectrum and the free heat reading vanishes identically. One may replace the right side of (1) by $O(t^{-2})$ without changing any class.

[The exact cost of approximate agreement](Approximate.md) gives a sharp tradeoff even for answers that need neither be equivalent nor agree exactly.

## 1. The observation and the blocks

By [the velocity realization theorem, §§1–4 and 8](../OneCubicAndOneSensor/Sensor.md), given an effective countable list of homogeneous rational quadratic forms $Q_j$, each on finitely many coordinates, one may arrange

$$
v_x(t)=t^{-13/10}\sum_j c_j Q_j(x)\cos(j\omega\log t)+O(t^{-2}),
\tag{2}
$$

with $c_j,\omega>0$, absolute uniform convergence on the unit ball and all the stated analytic properties. Thus (1) means exactly equality of every $Q_j$, by periodicity and uniqueness of Fourier coefficients. In particular the sign quotient is legitimate. The argument below builds one list of forms before knowing $A$. The realization is a scaled isometry in $L^2$, so the topology used here is also the topology of the corresponding initial data modulo sign.

Each finite block label $b$ specifies a finite ordered vertex set $V_b$ before permissions, with at least two vertices always kept. A vertex $v$ has $m_v\ge1$ primary fields. Its name as a vertex consists of **all** those fields. Write $X_{v,i}$ for their real coefficients and $X_v=X_{v,1}$. Some positions require specified answers to specified oracle queries. For each such position provide a pair, with one genuine field for the required answer and a decoy for the other. Include the square of every decoy coefficient as an individual form. A missing coefficient means zero. A vertex is retained if all its genuine fields are available. All blocks have disjoint coordinates, including the auxiliary coordinates below.

For the blocks with a branch test, for each unordered pair $v<w$ prescribe a uniform program enumerating forbidden prefixes of sequences of natural numbers with access to the oracle. The sequences avoiding them form $B_{b,vw}(A)$. This program may take unlimited time. It will play no role in finite comparison. Our goal is a fiber whose finite names are exactly the retained vertices of this block, and whose paths between them are governed by the graph having two edges per member of $B_{b,vw}(A)$.

## 2. A compact family of curves

Let $p$ be an arbitrary infinite binary string and $O$ a further infinite binary string representing an oracle in length-lexicographic order. A good $p$ has infinitely many zeros and the lengths of the successive runs of ones before those zeros avoid the forbidden prefixes for the chosen edge with oracle $O$. Good strings correspond bijectively to the required sequences of natural numbers.

The bad pairs $(p,O)$ are a uniform countable union of closed sets $F_j$, $j\ge1$, of two simple kinds. Include the condition that all bits of $p$ beyond a given position are one. Also include each cylinder witnessing a completed forbidden prefix and the finite oracle replies used in listing it. To have a total list, at each stage include the finitely many new cylinders and a padding empty set. There are continuous nonnegative functions $d_j\le1$ vanishing precisely on $F_j$ with effective uniform approximations. Use the indicator of the complement of a cylinder or a geometrically weighted sum of the missing ones on a tail. Use one on an empty set.

Let $W$ be the continuous triangular wave of period two, equal to $r$ on $[0,1]$ and $2-r$ on $[1,2]$. For $0\le t\le1$, put $\delta=|t-1/2|$. Use the closed graph with one scalar coordinate $s\in[0,1]$ given by

$$
s=\sum_{j\ge1}2^{-j}W\left(\frac1{\delta+d_j(p,O)}\right).
\tag{3}
$$

When a denominator is zero allow the corresponding wave value to range over $[0,1]$. Thus a section over a point is a closed interval, possibly a singleton. This is effectively closed. For a violation it suffices to enclose finitely many terms with provably positive denominators and allow the full ranges for all others. Indeed the strict gap from the allowed interval eventually exceeds the unexamined tail. Such enclosures persist on open boxes.

For fixed $p,O$ the graph is a continuous arc for good $p$. For bad $p$ the two half graphs accumulate at the **entire same vertical interval** at $t=1/2$. In fact the terms with $d_j>0$ have a common continuous sum up to the midpoint by uniform convergence. All remaining terms together equal a positive constant times $W(1/\delta)$ off the midpoint. Their allowed sum at the midpoint is exactly the interval of cluster values. Neither half can reach this interval by a path with $p,O$ fixed. At a first hit from a half, continuity of $t$ forces passage through values with wave zero and one arbitrarily close to the hitting time, contradicting continuity of $s$.

Use as compact parameter set $K_b$ the disjoint union over $v<w$ of these graphs, also recording $p,O,t,s$. Include as extra cube coordinates the indicator $I_{vw}$ of each edge choice and the numbers

$$
z_i=(1-t)\mathbf1_{i=v}+t\mathbf1_{i=w}\qquad (i\in V_b).
$$

These extra coordinates are continuous and uniquely determined. The construction of $K_b$ has so far imposed no oracle permissions.

## 3. Realizing the compact family by equal observations

We first describe auxiliary coordinates for a single block, omitting its label. Use the expression construction of [the decay theorem, §2](../CubicChainsAndFluidTraces/Signal.md) on a cube containing $K_b$. It uses one logical variable $y_f$ per formal expression in rational constants in $[0,1]$, coordinate functions, products, square roots and truncated differences. Write $h=y_1$. The equations force either all variables zero or

$$
y_f=h f(k),\qquad k\in K_b .
$$

For clarity, after division by $h$, products are multiplicative and a square root squares to its argument. Every value is nonnegative because every expression has a square root. The two opposite truncated differences have product zero and difference equal to the difference of the arguments. Require $f+(1\dotminus f)=1$ on coordinate functions. These rules and the rational constant rules are homogeneous quadrics after homogenizing by $h$. At $h=0$ the product equations for $f f$ force every $y_f=0$. For every rational box enumerated in the open complement of $K_b$, force the square of the variable for the product of positive parts of the defining differences to vanish. This gives precisely the required closed set. Unused cube coordinates are fixed to zero.

Use the following norm and finite-support convention.

* For each expression $f$ put its variable in a pair with a fresh copy of the variable for $\sqrt{1-f^2}$. Impose copy equality by a squared difference. Each pair has logical squared norm $h^2$.
* Add a separate pair for each oracle bit, copying $y_{O_i}$ and $h-y_{O_i}$ by squared differences. Mark this pair for the corresponding query, keeping the first member for answer one and the second for zero. The two logical values again have squared sum $h^2$. Thus $h\ne0$ forces precisely $O=A$.
* Number these pairs by $j\ge1$, and use actual coefficients $2^{-j}$ times the logical variables. For **each** actual slot $a_0$ include new unpaired slots $a_l$, $l\ge1$, and include as individual forms $a_l^2-4a_{l+1}^2$ for $l\ge0$. Also impose $(a_l-2a_{l+1})^2=0$ as individual zero tests. Only the slots at level zero in the special oracle pairs are subject to deletion.

At a common zero all auxiliary coordinates are thus determined, and their total squared norm is

$$
C h^2,\qquad C=\sum_{j\ge1}4^{-j}\sum_{l\ge0}4^{-l}=4/9.
$$

Conversely on two finite inputs, equality of the first tail forms forces identical **squares** of all actual auxiliary entries by downward induction from beyond both supports. The normalized finite inputs are nonnegative, hence identical on these entries. This observation will make comparison independent of the complexity of $K_b$.

Include every zero test as a form, and also include the following forms for each block. Write $R=\sum_{i\in V_b}X_i$, where the indices in this sum denote vertices.

$$
\begin{aligned}
&(X_{v,i}-X_v)^2 &&(1\le i\le m_v),\\
&X_vX_w-h y_{I_{vw}} &&(v<w),\\
&h X_i-R y_{z_i} &&(i\in V_b),\\
&T_b=\sum_{v,i}X_{v,i}^2+C h^2 .
\end{aligned}
\tag{4}
$$

In the first line $X_{v,i}$ denotes the actual primary slot. All expressions are homogeneous rational quadrics in actual coordinates. All sums in (4) are finite. Each retained vertex has observations zero except for $T_b=1$ in its own block. Conversely these prescribed observations force all other blocks zero by the norm identity and the decoy tests.

**The fiber.** With $h=0$, (4) gives precisely one retained vertex up to sign and normalization. With $h\ne0$ it forces the indicated pair $v,w$ to have nonzero product $h^2$, all other primary groups to vanish and the two groups to have respective values $R(1-t),Rt$. Hence both vertices must be retained, $0<t<1$, and

$$
h=\pm R\sqrt{t(1-t)}.
$$

Choose $R>0$ modulo sign. Its value is fixed by normalization,

$$
R^{-2}=m_v(1-t)^2+m_wt^2+C t(1-t).
$$

Every such choice works. Consequently for each pair of retained vertices there are two copies of the graphs of §2 with $O=A$, one for each sign, with the entire ends identified at the corresponding vertices. There are no other identifications. Indeed all the logical ratios are recovered in the interior. This parametrization is continuous in norm, including at the ends by the uniform norm formula and the geometric tails. The resulting continuous bijection from a compact quotient to a Hausdorff space is a homeomorphism. Nonzero $h$ requires infinitely many nonzero coordinates. This proves the claim about all finitely supported directions.

## 4. Topology of the fiber

Denote this compactum by $M$. For a fixed edge, sign and string the two halves have intersecting closures filling the graph, even at a bad string. Thus $M$ is connected. Each path in the complement of the vertices stays in a fixed edge, sign and string, since the string space is totally disconnected. The midpoint obstruction of §2 now shows that crossing from one vertex to another requires a good string. More explicitly, between a first arrival at a different vertex and the last previous visit to the initial vertex the path has no vertex in its interior. Conversely every good string gives two arcs.

The covering dimension is one. Outside the midpoint slices and the vertices use countably many compact strips bounded away from the ends and midpoint. Each is a graph over a product of a zero-dimensional compactum with a closed interval. The midpoint slices are closed subspaces of such products, in the coordinates $(p,s)$. The products have dimension at most one by finite clopen partitions and interval covers of order two. Apply the countable closed sum theorem for covering dimension in metric spaces (Hurewicz and Wallman, *Dimension Theory*). Nontrivial connectedness supplies the lower bound.

We give details about homotopy because approximation by arbitrarily fine connected graphs alone does not prove the assertion. Consider any map from a compact locally path-connected metric space into $M$. The points mapping to the closed middle bands $1/4\le t\le3/4$ are covered by finitely many path-connected open neighborhoods mapping off the vertices. Thus only finitely many labels (edge, sign, string) occur in these bands. For a path-connected domain whose image meets a vertex, no bad central interval can occur. For the finitely many bad labels seen in the bands the image stays a positive distance in $t$ from the midpoint by compactness.

Collapse small end portions toward their incident vertices as follows. In each half replace the distance $r=\min(t,1-t)$ by $\max(0,2r-1/2)$, interpolating linearly from $r$ during the homotopy. Follow the graph at the new parameter. On the image just considered this is continuous. Near the vertices the new distance is at most the old one. Away from the midpoint the wave sum is jointly continuous. Near the midpoint only finitely many good labels occur and their individual graphs are continuous. The homotopy fixes every vertex. Its final image lies in finitely many full good arcs and possibly finitely many truncated bad half arcs attached at a vertex. Contract the latter into that vertex. If a path component does not meet a vertex it is a single bad central interval or point, since each open half joins a vertex.

It follows that in a vertex component every based sphere map is homotopic into a finite graph. Moreover all relations among finite edge loops already hold in finite graphs of good arcs. Apply the same argument to a disk filling a loop, retaining the finitely many original boundary arcs in the graph. The boundary homotopy stays in those arcs. Thus the based fundamental group is that of the abstract graph of good edges with its ordinary CW topology. Equivalently, choose a spanning tree on the finitely many vertices of the component. Every remaining edge gives one free generator, since any word and any null homotopy reduce to a finite graph containing that tree. All higher homotopy groups vanish. First singular homology is the direct sum of the abelianizations over path components.

In the two-vertex case, forgetting $s$ maps $M$ onto the unreduced suspension of two disjoint copies of Cantor space. This target is fixed independently of the oracle and the programs. The point preimages are intervals or points. By the [Vietoris–Begle mapping theorem](https://www.mathnet.ru/links/d8c022a82a7b599ea8a7a1045e0803e6/rm6268_eng.pdf#page=2) the map induces isomorphisms on Čech cohomology with integer coefficients in every degree. In particular this comparison does not determine whether any nontrivial singular loop exists.

## 5. The finite problem

We use two kinds of blocks.

* In the first kind the block specifies a program and an integer input for §2. There are just two unconditional vertices of one field each.
* In the second kind take **all binary strings good**, omitting even the tail conditions of §2. Equivalently take every $d_j=1$. The fiber is path-connected, including every interior point. These blocks will carry the hardness of canonization.

Here are the second blocks explicitly. Take the universal language of acceptance of a nondeterministic oracle machine with a unary clock. It is $\mathsf{NP}^A$-complete by inserting any fixed machine and its polynomial time bound. For input $x$ of length $n\ge1$, a deterministic verifier can read a polynomial-length purported accepting history including oracle questions and reported answers, checking everything except the truth of those reports in polynomial time. One may use a fixed polynomial number of slots for a history, padding as needed. The block label is $(x,d)$ with $1\le d\le n$ in unary for $d$. It contains two unconditional vertices of size

$$
D=(n+2)^d
$$

and one short vertex per syntactically accepting history. Each short vertex has $n$ unconditional positions and one position for every query in the history, marked as in §1. Thus a short vertex survives precisely for a true accepting history. Its size and the total encoding length of its entire name are bounded by $(n+2)^c$ for a fixed $c$ independent of $d$.

For clarity, encode each label by its block, type and local indices. A primary field specifies the history in full or the dummy vertex number, and its position in binary. A decoy label specifies the same information. Auxiliary fields specify a pair number $j$ and tail level $l$ in unary and a side. Use a fixed universal cube and expression syntax in every block. Assign the constant $h$ and the variables $y_{z_i}$ recognizable indices, with the latter indexed by binary vertex codes. For example reserve $j=1$ for $h$, indices $4k+2$ for the coordinate functions indexed by possible vertex codes $k$, and $4k+3$ for the special oracle pairs indexed by query codes $k$. Unused vertex codes give cube coordinates fixed at zero. Enumerate remaining expressions on the remaining indices. This only requires an effective enumeration. For finite comparison it is enough to recognize the reserved slots, decode their binary indices, and test whether a proposed vertex code is valid. All label tests and permissions take polynomial time relative to $A$. Use self-delimited strings, for instance $1^{|v|}0v$ for a field label $v$, and sorted distinct lists for sets.

**Complete invariant on all finite inputs.** First record every nonzero normalized auxiliary and decoy entry by label and square. The tail equations and decoy forms show this is forced by equivalence. Once these entries agree, all auxiliary-only forms agree. Thus record the remaining forms in (4) after dropping pure auxiliary summands. For the second line record just $X_vX_w$. The third line uses only $h$, the indicated single logical coordinate, and primary values. Its nonzero indices belong to the union of selected representative positions and selected $z_i$ slots. The first line appears to require writing an enormous list when $X_v\ne0$. For each incomplete nonempty vertex group record the index set of positions where selection differs from position one, together with the common squared difference $1/|S|$. Encode this index set by maximal consecutive runs. Its endpoints are obtained from the selected positions by sorting and taking gaps if necessary. Empty and full groups contribute nothing to this line. The last line only requires counts by block after dropping $Ch^2$.

Use reduced rational entries, omitting zeros. Every product of two selected actual coordinates is $1/|S|$. The only large weights needed for the mixed terms are $2^j$ on present auxiliary slots with unary $j$. This gives a polynomial-time complete invariant, even on partial groups and mixtures of blocks. Neither the tree programs nor a velocity evaluation procedure are invoked.

**Size control.** Equivalent finite inputs meet exactly the same blocks by the auxiliary and decoy records and the primary counts divided by cardinality. All selected auxiliary and decoy positions themselves are fixed. Every primary name in these blocks has length polynomial in the original input length, and each block has only finitely many primary positions. Thus every finite class is finite. Even a search for minimum cardinality needs to consider only polynomial total encoding length, since the original cardinality is an upper bound. Under $\mathsf P^A=\mathsf{NP}^A$ one can find the least cardinality, then the least encoding length there, then the first encoding of that length, by nondeterministic existence tests with unary bounds and prescribed prefixes. These choices depend only on the class.

As in [the three-color construction, §§6–7](../CubicChainsAndFluidTraces/Canonization.md), one can impose the eventual relative bit-length bound $(m+2)^{g(m+2)}$ for input length $m$, for any prescribed nondecreasing unbounded $g\ge1$ evaluable in polynomial time on unary input. Restrict the second blocks also by $4d\le g(n)$. To see the bound, any selected auxiliary or decoy, incomplete group, or pair of full groups in one block fixes the cardinality by a nonzero normalized square or product. Otherwise each active block has a single full group, and so must every equivalent input. Its size per block is at most $\max((m+2)^c,(m+2)^{g(m+2)/4})$, up to a fixed polynomial encoding overhead. There are at most $m$ active blocks. This suffices as $g$ tends to infinity.

**Reverse implications.** Suppose a canonical form has time bound $C(m+1)^k$. Take a fixed $d>ck+1$, available for all sufficiently large $n$. The unconditional vertex can be written down in polynomial time for fixed $d$. On accepted inputs its canonical form must agree with that of a short vertex and therefore have length less than $D$ eventually. On rejected inputs every finite representative has at least $D$ positions. This decides the complete language, with finitely many exceptions handled by exhaustive history tests. For approximation choose a fixed $d$ with $d\epsilon>c$. On an accepted input of cardinality $D$ the returned size is at most $D^{1-\epsilon}(n+2)^c<D$ eventually. On a rejected input that is impossible. This proves both reverse implications even when the procedure is required to work only on the indicated path-connected fibers.

## 6. Branches, chains and homology

Return to the first kind of block. Take the effective closed projection definition of $\Sigma^1_1(A)$ on integers. A universal program listing forbidden cylinders relative to $A$ realizes all such projections by specializing a program and input. Conversely the statement that a sequence avoids every listed prefix is effectively closed relative to $A$. Thus nonemptiness on this uniform list is $\Sigma^1_1(A)$-complete. By §4 it is exactly the path question between the two names. There are two edges for each successful string. With any edges present one joins the two vertices in a spanning tree, leaving every other edge free. This proves the stated ranks and the two further completeness assertions.

In particular, already for a fixed computable sequence of inputs independent of $A$, take the closed sets of infinite chains in [the cubic pairing theorem, §§1–3](../CubicChainsAndFluidTraces/Lifts.md). The cubic is smooth, rational and affine over $\mathbb Q$. Enumerate the rational mixed Hodge subobjects of the indicated graded dimensions by their primitive Veronese parameters. For each, take the nonnegative generators $a(P),b(P)$ of the images of its bottom lattice line under one covector before and after one elementary transvection. At index $e$ forbid precisely finite violations of

$$
a(P_0)=p_e,\qquad b(P_i)=a(P_{i+1}).
$$

These are decidable on the corresponding finite prefixes. Every starting prime in that construction has chains of every finite length. Every sequence of proposed ideals can even be matched after inverting any one prime. The integral infinite chains are exactly the edge labels before the two sign choices. The topology can therefore retain the number of global solutions even when the finite tests always succeed.

For another consequence, every nonempty branch set can be replaced by its product with binary sequence space by interleaving entries. Thus even distinguishing **trivial** first singular homology from free abelian first homology of rank continuum on this promise is $\Sigma^1_1(A)$-hard. In each positive case two different labels can be separated by a finite bit prefix. The proof uses the topology of exact equality classes of a single limiting observation. It requires no access to a finite-time measurement of that limit.

## 7. Two fixed names join everywhere with no Borel choice of paths

Vary only the permission bits. In one block of the first kind keep the **same two unconditional singleton names** for every oracle. Its program reads the oracle in length-lexicographic order as the stream $\omega$ of [Isomorphic local towers, §§1–3](Towers.md). Take as natural entries the indices of the successive primitive representatives of rational subobjects there. Forbid exactly the finite violations of the pairing and residue conditions in (1) of that proof. This is one program, since each test uses only finitely many bits.

On the closed Cantor slice in that theorem every stream has a chain space homeomorphic to Baire space. All these fibers are therefore compact connected curves with the same Čech cohomology and fundamental group at the first vertex free of rank continuum. The two vertices always admit an arc between them. Nevertheless **there is no Borel choice even of a continuous path** between them in the fixed ambient space of directions. Here paths have the uniform topology, and all permitted subspaces sit in the original Hilbert space by setting missing coordinates to zero.

Indeed, on a proposed path let $b$ be its first visit to the second vertex and $a$ its last visit to the first before $b$. These are Borel functions of the path. First hitting by time $r$ is detected by zero minimum distance on $[0,r]$. After rescaling the segment ending at $b$ to the unit interval, the reversed version gives the last first-vertex visit. On $(a,b)$ the label and sign are constant, and the string must be good by §4. Evaluation at $(a+b)/2$ recovers the binary string via the nonzero logical coordinate $h$, with ratios independent of sign. Decoding the successive finite runs is continuous on good strings. Thus a Borel path choice would give a Borel chain choice and even a Borel choice of its third destination prime, contrary to the diagonal argument in §2 of the tower theorem.

The finite comparison of the two names never changes. The obstruction concerns choosing a deformation through real representatives of exactly that finite class.
