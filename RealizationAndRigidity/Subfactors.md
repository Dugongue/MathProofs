# Three levels of variation for irreducible subfactors of index six

For an inclusion $N\subset M$ write $M_0=M$ and $M_1,M_2,\ldots$ for its Jones tower. Let $d_m=\dim_{\mathbb C}(N'\cap M_{m-1})$ for $m\ge 1$. Write $\gamma$ for the operator norm of the adjacency matrix of the principal graph.

**Theorem.** Fix any positive integer $D$. There is a family of irreducible infinite-depth inclusions of hyperfinite $\mathrm{II}_1$ factors, all of Jones index $6$, parametrized by

$$
 0<x<1,\qquad A\subseteq\{1,2,\ldots\},\qquad
 \Lambda\text{ a countably infinite torsion-free amenable group}.
$$

They have the following properties.

1. All the sequences $(d_m)$ agree through $D$. The principal graph norm depends only on $x$ and is a strictly increasing function of $x$, with values strictly between $1+\sqrt 2$ and $\sqrt 6$.
2. For fixed $x$, the dimensions are independent of $\Lambda$ and nondecreasing under inclusion of $A$. There is one arithmetic progression $m_1,m_2,\ldots$ above $D$, independent of all three parameters, such that if $A,B$ first differ at $j$ with $j\in B$, then

$$
 d_m(x,B)=d_m(x,A)\quad(m<m_j),\qquad
 d_{m_j}(x,B)-d_{m_j}(x,A)=2m_j .
$$

3. For fixed $x,A$, the entire standard invariant is independent of $\Lambda$. Two inclusions in the family are isomorphic exactly when $x,A$ agree and the two groups $\Lambda$ are isomorphic.

Thus continuum many norms each occur with continuum many different sequences of higher relative commutant dimensions. For each of the corresponding standard invariants there are continuum many nonisomorphic inclusions. For the last count alone one can take the additive groups $\mathbb Z[S^{-1}]$ for sets $S$ of primes. The primes for which multiplication is surjective recover $S$. Also, all but countably many of the displayed norms are transcendental.

The first two variations will come from two types of relations in quotients of the modular group. One type changes a random walk norm strictly. The other changes the exact return counts while leaving that norm fixed. The latter uses independent central elements whose effects first appear at precisely controlled lengths. For context on continuum families of spectral radii see [Kassabov and Pak, *Monotone parameters on Cayley graphs of finitely generated groups*](https://arxiv.org/abs/2404.10870). The last variation uses the actions of Brothier and Vaes and the recovery theorem of Bisch, Nicoara and Popa.

## 1. The subfactor inputs

Write

$$
 \Gamma=H*K,\qquad H=\langle a\mid a^2=1\rangle,\qquad
 K=\langle b\mid b^3=1\rangle .
$$

All quotients $G$ used below still map to $H\times K$ by the indicated generators. We retain the letters $H,K$ for their images. For a genuine outer action of $G$ on the hyperfinite $\mathrm{II}_1$ factor $R$, take the group-type inclusion

$$
 R^H\ \subset\ R\rtimes K .
$$

We use the following results.

* [Bisch and Haagerup, *Composition of subfactors*, Sections 3–4](https://www.numdam.org/item/10.24033/asens.1742.pdf) give irreducibility when $H\cap K=1$, infinite depth for infinite $G$, and the principal graph norm formula. The index is $|H||K|=6$. In the notation of convolution by the uniform probabilities $p,q$ on $H,K$ the formula is

$$
 \gamma^2=6\|pqp\|_{\ell^2(G)} .
$$

Indeed the spectral radius of $pq$ equals the norm of $pqp$ since $p,q$ are orthogonal projections and $pq,pqp$ have the same nonzero spectrum. For $\Gamma$ the free product formula gives $\gamma=\sqrt{|H|-1}+\sqrt{|K|-1}=1+\sqrt 2$.

* [Bisch, Das and Ghosh, *The planar algebra of group-type subfactors*, Section 3, Remark 4.10(i) and Theorem 5.1](https://arxiv.org/pdf/0807.4134) identify the standard invariant for these genuine actions in terms of the marked group alone. The alternating-word basis gives

$$
 d_m(G)=\#\{(h_1,k_1,\ldots,h_m,k_m)\in(H\times K)^m:
 h_1 k_1\cdots h_m k_m=1\text{ in }G\}.
$$

Cyclically shifting a word interchanges the two starting conventions. In particular marked quotients can only increase these dimensions.

For clarity we prove the two random walk comparisons needed here. For a quotient $G\to G'$ the norm of convolution by a finitely supported symmetric nonnegative measure $\mu$ can only increase on passing to its pushforward $\bar\mu$. In the quadratic form take absolute values and replace the vector on each fiber by its $\ell^2$ norm. Each translation pairs fibers isometrically, so Cauchy–Schwarz gives the assertion. Nonnegative entries ensure the operator norm is the supremum of the quadratic form on nonnegative unit vectors.

For a central free abelian kernel there is equality. Given a finitely supported unit vector on $G'$, choose representatives of its support and lift each value to that value times a translated normalized indicator of the same finite box in the kernel. For the finitely many translations involved, the corrections between representatives lie in a finitely generated coordinate subgroup. Use increasing boxes there. The normalized indicator has inner product tending to one with each of these translates, so the quadratic forms converge to the one downstairs.

If the kernel contains a free group on two generators and $\mu=pqp$, the inequality is strict. The support generates $G$ and contains the identity. For some $l$ and $c>0$ we can write

$$
 \mu^{*l}=c\nu+\eta
$$

with $\nu$ uniform on the two free generators and their inverses and $\eta$ symmetric nonnegative. On $G$ one has $\|\nu\|<1$. Indeed on each orbit the graph is a four-regular tree. Orient it toward an end, so every vertex has one parent and three children. The sum of a function over the children has operator norm at most $\sqrt 3$ by Cauchy–Schwarz. Adding its adjoint and dividing by four gives the bound $\sqrt 3/2$. Thus

$$
 \|\mu\|^l\le c\|\nu\|+\|\bar\eta\|
 <c+\|\bar\eta\|=\|\bar\mu\|^l ,
$$

since $\bar\nu$ is the point mass at the identity. This is the special case of Kesten's quotient comparison needed here.

## 2. Independent long relations in an index-six free subgroup

Put $F=\ker(\Gamma\to H\times K)$. We describe its graph to keep the small cancellation argument within ordinary graph theory. The tree for the free product, with the bivalent vertices suppressed, has vertices $gK$ and edges $gH$ joining $gK$ to $gaK$. It is a tree by the alternating normal form. The action of $F$ is free and its quotient $Y$ consists of two vertices joined by three edges. In fact vertex labels are the $H$ coordinates and edge labels are the $K$ coordinates in $H\times K$. The residual action of $H\times K$ swaps vertices and cyclically permutes edges independently. In particular it acts freely on directed edges. We identify $F=\pi_1(Y)$ using the vertex of parity zero.

Number edges by $\mathbb Z/3$. Each turn of a reduced walk changes the edge number by $+1$ or $-1$. For

$$
 u(\epsilon)=a b^{\epsilon_1}\cdots a b^{\epsilon_m}
$$

with each $\epsilon_i=\pm1$, even $m$ and $\sum_i\epsilon_i=0\bmod 3$, the based path starts with edge $0$ and has cyclic turns $\epsilon_1,\ldots,\epsilon_m$. Indeed the edge before the next crossing by $a$ is labeled by the preceding partial sum of exponents. The conditions close the path with the indicated final turn. Conjugation by $\Gamma$ on free homotopy classes of $F$ gives the action of $H\times K$ on $Y$. This follows by translating the lifted path in the tree and changing its basepoint.

Take $B_i=120(L+i)$ for $i=1,2,\ldots$, with $L\ge 1$ large enough that the first length below exceeds $D$. The turn word for $u_i$ is

$$
  +^{B_i+1} -\ \ +^{B_i+2} -\ \cdots\ +^{B_i+60} - .
$$

Its length $l_i=60B_i+1890$ is even and its exponent sum $60B_i+1770$ is divisible by three. The lengths form an arithmetic progression.

For any subset $I$ of indices attach polygons to $Y$ along all six translates of each selected loop, obtaining $X_I$. Use the indicated positive orientation on every translate. The resulting fundamental group is $F/N_I$, where $N_I$ is the normal closure of the selected $u_i$ in $\Gamma$. Indeed the translates account for all cosets of $F$ in $\Gamma$.

The full family of attaching loops, including even those not selected, satisfies the following strong overlap bound. A shared edge path in two distinct boundary occurrences, read in either direction, has length less than one twelfth of each perimeter. To see this, take the shorter perimeter, with parameter $B$. A path of at least one twelfth of it has enough internal turns to contain two consecutive minus signs in the cyclic list of minus positions, with the entire intervening plus run. Indeed the gaps between those positions are at most $B+61$ and the number of internal turns is at least $(60B+1890)/12-1>2(B+61)$. Here we have oriented the shorter occurrence positively, reversing both paths together if needed. A reversed word has isolated plus signs, so cannot match. In a positive word the length of the intervening run determines both the index and the exact position because all run lengths are distinct throughout the family. Agreement on one directed edge then determines the translate. This proves the bound, including for different starting positions on the same polygon. It also shows that no loop is a proper power and that the six translates are distinct as unoriented cycles.

We spell out three consequences.

**Length of a filling.** A nonempty cyclically reduced closed edge path of length $m$ trivial in $X_I$ can be expressed using only conjugates of attaching loops of perimeter strictly less than $m$, unless the path itself reads around a single perimeter-$m$ polygon. Use a reduced disc diagram. We use the classical diagram form of [Greendlinger's lemma, Martínez-Pedroza and Wise, Theorem 2.10](https://arxiv.org/pdf/1009.3407#page=6). In a reduced diagram each common internal arc is a piece by the overlap bound. There are no spurs on a cyclically reduced boundary. Unless there is a single face, there are at least two distinct exposed faces each having an outer arc with complement of at most three pieces. The same statement holds for a ladder by its two ends. Each such outer arc has more than three quarters of its face perimeter. Their boundary edge occurrences are disjoint, so at least one face has perimeter less than $m$. Replace its outer arc by the complementary path, strictly shortening the loop. Cyclically reduce and induct on length, retaining the removed face in the expression. Free reduction and changes of basepoint merely introduce conjugations. The overlap bound is uniform, and every diagram used here is finite.

**Signed counts.** For $i\in I$ there is a homomorphism

$$
 c_i:N_I\longrightarrow\mathbb Z,\qquad
 c_i(g u_j g^{-1})=\delta_{ij}\quad(g\in\Gamma,\ j\in I).
$$

Indeed count the faces of type $i$ in a filling with sign, adding over the six translates. For independence of the filling, every spherical diagram has signed count zero. Recall the argument. Cancel any two adjacent faces mapping to the same polygon with opposite orientations at corresponding edge positions. This deletes opposite contributions and leaves a sphere or a collection of spheres after separating pinches. A nonempty reduced sphere is impossible. Suppress vertices of degree two. There are no leaves since attaching paths are immersed, and a component consisting of a single circle with two faces would cancel by the overlap bound. Otherwise every vertex has degree at least three and each face has more than twelve arcs, since its arcs between branching vertices are pieces. Euler's formula rules this out. The argument also applies to arcs incident twice to a face, since the two positions are distinct. Tree segments joining spherical components carry no faces and can be collapsed. This is the usual spherical diagram proof of small cancellation asphericity. For the disc and spherical forms of van Kampen's lemma see [Arenas, Theorems 2.28 and 2.29](https://api.repository.cam.ac.uk/server/api/core/bitstreams/f1efe0cd-8415-442b-9194-8c034b69de53/content#page=11).

Equivalently the cellular cochain counting the oriented $i$-faces evaluates to zero on every spherical map, so gluing two fillings of the same loop with opposite orientations gives equal counts. Concatenation adds counts. A translated relator with a path to its basepoint has just the single face, proving the formula. Thus these homomorphisms are invariant under $\Gamma$-conjugation, and together they map onto $\bigoplus_{i\in I}\mathbb Z$.

**Free pairs.** Any two distinct omitted loops freely generate a free group in $F/N_I$. Consider a nonempty cyclically reduced product in the two proposed generators and their inverses, read as a cyclic concatenation of based loops. At every joint less than one twelfth of either adjacent length cancels. A longer cancellation would identify two occurrences by the bound, forcing adjacent inverse letters. Each block therefore retains more than five sixths of its edges. Performing the maximal cancellations at all joints is consistent because these portions are disjoint, and leaves a nonempty cyclically reduced path.

If it were trivial, the disc lemma would give an arc longer than half the perimeter of a selected face along this path, including the one-face case. Such an arc cannot contain a whole surviving block, since that would contradict the overlap bound on the omitted loop. It therefore meets at most two successive blocks, counting occurrences cyclically. Each intersection has length less than one twelfth of the selected perimeter, again impossible. This proves freeness.

## 3. Separating the norm from the dimensions

Leave indices $1,2$ permanently omitted. List the rationals in $(0,1)$ without repetitions as $q_1,q_2,\ldots$. Use indices $3j,3j+1$ for $q_j$ and put $s_j=3j+2$ for $j\ge1$. Set

$$
 I_x=\{3j,3j+1:q_j<x\}\cup\{s_j:j\ge 1\},\qquad
 G_x=\Gamma/N_{I_x}.
$$

The permanently omitted pair gives a free subgroup of $G_x$. For $x<y$ the kernel of $G_x\to G_y$ also contains a free pair, using any rational strictly between them. Likewise the kernel of $\Gamma\to G_x$ contains a free pair. Applying the strict comparison of Section 1 to these maps and to $G_x\to 1$ shows that the principal graph norms associated with $G_x$ increase strictly and lie strictly between the asserted endpoints.

For $A\subseteq\{1,2,\ldots\}$ put

$$
 L_{x,A}=\{v\in N_{I_x}: c_{s_j}(v)=0\text{ for all }j\notin A\},
 \qquad G_{x,A}=\Gamma/L_{x,A}.
$$

These are normal subgroups and marked quotients by the conjugation invariance in Section 2. In $G_{x,A}$ the kernel of the map onto $G_x$ is central free abelian, isomorphic to the direct sum of one $\mathbb Z$ for each $j\notin A$. Thus the norm remains exactly that of $G_x$. Inclusion of sets $A$ yields further quotients for fixed $x$. All groups $G_{x,A}$ are nonamenable since they map onto groups containing a free pair.

It remains to determine the first dimensions that see the central relations. Put $m_j=l_{s_j}$. Take any tuple counted in Section 1 at level $m$ and read its product in $\Gamma$. Cyclic reduction in the free product either makes it trivial, gives an element conjugate into a factor, or gives up to conjugacy a word $u(\epsilon)$ of length $l\le m$ in pairs. A nonidentity element of a factor survives by the map to $H\times K$. In the last case membership in $N_{I_x}$ requires even $l$ and zero exponent sum modulo three. Only then do we need to use the associated closed path of length $l$. Equality $l=m$ requires every original slot to be nonidentity, since otherwise syllable length is less than $2m$.

When the product belongs to $N_{I_x}$ the path is trivial in $X_{I_x}$. By the filling result, its signed counts in all coordinates of length at least $l$ vanish unless it reads a single polygon of length $l$. In that case its only nonzero count is $+1$ or $-1$ on that index. These statements are invariant under the conjugations just used. Hence all dimensions through $D$ agree with those for $\Gamma$.

Now suppose $A,B$ first differ at $j$ with $j\in B$. When $m<m_j$ every count on which the two tests can differ vanishes. At $m=m_j$ the only possible differences are the tuples reading a single polygon of type $s_j$ in either direction. They all succeed for $B$ and fail for $A$. Every such tuple is fixed by its cyclic turn word with a specified starting position, because all $H$ slots must equal $a$ and the $K$ slots are the indicated powers of $b$. Conversely every rotation of the turn word or of its reversed, sign-changed word occurs. One can translate the initial directed edge to the one starting at vertex zero along edge zero. The rotations are distinct by the distinct run lengths, and the two directions cannot agree by the isolated plus signs in the reverse. This gives exactly $2m_j$ tuples. Since $l_i$ is affine in $i$, the specified levels form an arithmetic progression.

## 4. Keeping the whole standard invariant fixed

Fix $x,A$ and write $G=G_{x,A}$. Use [Brothier and Vaes, *Families of hyperfinite subfactors with the same standard invariant and prescribed fundamental group*, Theorem B](https://arxiv.org/pdf/1309.5354#page=3). Their hypothesis on $G$ is nonamenability. The auxiliary group $\Lambda$ must be amenable with torsion-free FC-radical, satisfied here since $\Lambda$ is torsion free. In their construction the factor is

$$
 R_\Lambda=
 \left(M_2(\mathbb C)^{\overline\otimes (G\times\Lambda)}
 \ \overline\otimes\ M_2(\mathbb C)^{\overline\otimes\Lambda}\right)
 \rtimes\Lambda ,
$$

with product traces and diagonal Bernoulli shift by $\Lambda$. The $G$ shift in the first component gives a genuine outer action on this hyperfinite factor, and outer conjugacy of the actions implies isomorphism of the auxiliary groups. Even if an automorphism of $G$ is allowed in the conjugacy, reindexing the $G$ coordinate by that automorphism absorbs it.

Take the inclusion of Section 1 for each of these actions. They have the same standard invariant. By [Bisch, Nicoara and Popa, *Continuous families of hyperfinite subfactors with the same standard invariant*, Proposition 2.5](https://arxiv.org/pdf/math/0604460#page=11), isomorphism of the inclusions forces outer conjugacy of the actions. Here $H$ is finite abelian, $K$ cyclic of prime order, and together they generate the infinite group $G$, as required. Thus $\Lambda$ is recovered up to isomorphism. Conversely an isomorphism of the auxiliary groups reindexes the tensor factors and crossed product, giving a $G$-equivariant isomorphism and hence an isomorphism of inclusions.

Across different $x$ the norm already distinguishes inclusions, and for the same $x$ different $A$ give different dimensions. This proves the theorem.
