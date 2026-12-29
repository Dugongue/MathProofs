# A forced central direct factor near the binary alternating quotient minimum

Let $A=A_n$ on a letter set $L$, $s=\lfloor n/2\rfloor$ and $B=\binom ns$. A binary structure consists of any family of named unary and binary relations, with ordered pairs allowed. Write $H$ for its full automorphism group on $M$ points and suppose $\pi:H\to A$ is onto. Write $N=\ker\pi$.

**Theorem.** For all sufficiently large $n$, assume
$$
M<\begin{cases}
3B& n\text{ odd},\\
5B/2& n\text{ even}.
\end{cases}
$$
There is an $H$-invariant set $X$ of $2B$ points on which the induced group acts as $A\times C_2$ with the given quotient. The second generator $F$ extends by the identity outside $X$ to a central involution of $H$. Indeed
$$
H=\langle F\rangle\times H_0,\qquad N=\langle F\rangle\times(N\cap H_0),\qquad \pi(H_0)=A.
$$

The possibilities on $X$ are

* the two orientations of every $s$-set, with $F$ reversing all orientations,
* only when $4\mid n$, two orbits obtained by identifying complementary orientations with the two opposite sign conventions described below, with $F$ reversing both.

Both alternatives occur. Thus this classifies the full actions at binary equality $M=2B$, including arbitrary directed relations. The direct factor condition excludes even a kernel such as $C_4$ throughout the indicated range.

The support and consistency inputs are from [Alternating quotients of graph automorphism groups](https://hexagonmath.org/pdf/2612.09928v1), denoted [G]. We give the reduction because the order range and the use of the original quotient both matter. A permutation admitting some group witness on each ordered pair, with witnesses allowed to vary, belongs to $H$. Repeated points cover unary relations. For related distinctions between ordered and unordered closures see [Grech and Kisielewicz](https://arxiv.org/abs/1910.11816).

## 1. Labels and the original quotient

For any subgroup mapping onto $A$ call its kernel orbits fibres. A fibre stabilizer $D$ in $A$ has index at most $M<2^{n-2}$ eventually. It has a unique label of one of these kinds:

* an ordinary support $S$, $|S|<n/2$, with $\operatorname{Alt}(S^c)\le D\le A_{\{S\}}$,
* for even $n$, a division $J=\{U,U^c\}$ into halves with $P_J=\operatorname{Alt}(U)\times\operatorname{Alt}(U^c)\le D\le W_J=\operatorname{Stab}_A(J)$.

Here is the index check. A transitive subgroup on $h$ letters missing $A_h$ has index in $S_h$ at least $\binom h{\lfloor h/2\rfloor}/2$ eventually, and the ratio of the index to $2^h$ tends to infinity unless it preserves two equal blocks. In the primitive case use [Bochert's base bound, recalled here](https://arxiv.org/pdf/1802.06972), giving index at least $\lfloor h/2\rfloor!$. For $\ell$ blocks of size $t\ge2$ the lower bound $h!/(t!^\ell\ell!)$ has $h$th root at least $\sqrt\ell/e$ and tends in $h$th root to $\ell$ for fixed $\ell$. Two blocks give the central count above.

For a majority orbit of size $h=n-a$ with $a>0$ a projection missing $A_h$ costs index at least $\binom na\binom h{\lfloor h/2\rfloor}/4>3B$ by log concavity of $2^{-a}\binom na$, whose minimum on $1\le a\le s$ is eventually $n/2$. If the projection contains $A_h$, the kernel on the remaining letters contains this whole factor. Otherwise its normal image on the majority centralizes $A_h$ and is trivial, forcing $h!/2\le a!$. Without a majority the intransitive bound on the product of the orbit factorials is $s!^2$ in odd degree and $s!(s-1)!$ in even degree except for two equal orbits, by moving letters to the larger parts up to size $s$. These bounds cost more than $3B$. In the equipartition case $[W_J:D]<6$ since $[A:W_J]=B/2$, so both alternating factors act trivially on the cosets. Uniqueness follows from the majority orbit or the fact that $P_J$ preserves no other division into halves. The labels are equivariant.

Over an ordinary support $S$, each element of $\operatorname{Alt}(S^c)$ lifts fixing an individual fibre pointwise. Indeed its size is at most $M/\binom n{|S|}<2^{n-|S|-2}$ since $\binom na\ge2^a$ for $a\le s$. The pointwise kernel in that preimage has normal projection, and trivial projection would give a faithful group on the fibre with transitive kernel mapping onto $\operatorname{Alt}(S^c)$, contrary to [Babai, Theorem 8.3.5](https://arxiv.org/pdf/1512.03547). Normal subgroups mapping onto a common perfect quotient have intersection still mapping onto it by commutators.

Apply this first to the original fibres of $N$. The subgroup fixing all empty-support fibres pointwise still surjects. **Inside it** choose $G$ inclusion-minimal surjecting, and put $K=G\cap N$. Call $K$-orbits refined fibres. A nonempty refined label cannot refine an empty original support, by construction. There is a nonempty original label by faithfulness. The symmetric action on its orbit is faithful by simplicity of $A$ and triviality of its centralizer in $S_n$. No member of $H$ can therefore act on all original labels by an odd permutation.

The original fibre containing a refined fibre is stabilized by its refined stabilizer in $A$. A refined ordinary support $S$ contains the original support, which cannot be a partition since $S^c$ is a majority. A refined partition refines the same partition, by the two alternating factors. For ordinary $S$ write $P_S=\operatorname{Alt}(S)\times\operatorname{Alt}(S^c)$. If $P_S$ fixes a refined fibre with both blocks large, its original label must be $S$, by transitivity and exclusion of the empty label.

## 2. Pair corrections

Call ordinary supports of size at most $d=\lfloor(n-5)/2\rfloor$ small and all other labels large. Above any large refined label there are at most four points. Each ordinary large size costs $(1+o(1))B$ points per point over one support, and each partition costs $B/2$. For each large label $D$ the two alternating factors of $P_D$ lift fixing all points over $D$ pointwise. For each factor use normality of the pointwise kernel in its preimage, since trivial projection would force an induced group on at most four points to have a quotient larger than $4!$.

For refined fibres with different labels, at least one large, the joint image of $K$ is the product of the two images. Otherwise [Goursat's lemma](https://arxiv.org/abs/1109.0024) gives a common nontrivial quotient with the maps from $K$ agreeing. The group $K$ is nilpotent. For a Sylow subgroup $P$ of $K$, Sylow conjugacy gives $G=K N_G(P)$ so minimality forces $P$ normal in $G$. Thus a further quotient of prime order gives a common nonzero character $\chi:K\to C_p$ factoring through both actions.

Conjugation on characters factors through $A$. Both alternating factors of a large label fix $\chi$ by pointwise lifting, and for an ordinary support $T$ the complementary alternating group does likewise. These groups generate $A$. For two ordinary supports use the larger as the two blocks and observe that the complement of the smaller meets both. The same holds for an ordinary support against a partition, and two different divisions into halves cross. Alternating groups on intersecting sets of size at least three generate the alternating group of their union. With one shared letter, conjugating a three-cycle through it by the other side introduces a second shared letter. With two shared letters one adjoins letters successively by three-cycles.

Thus $G/\ker\chi$ is a central extension by $C_p$. Invariance gives factorization through every translate of the large fibre. Move a large block to contain any specified eight letters. Inside the inverse image of their alternating group the pointwise stabilizer of the translated fibre surjects and intersects $K$ inside $\ker\chi$, giving a section. These splittings imply a global section. With $t_i=(i\,\,i+1)$ the elements $x_i=t_1t_i$ present $A$ by $x_1=1$ and
$$
(x_i^{-1}x_j)^{m_{ij}}=(x_i x_j^{-1})^{m_{ij}}=1\quad(i\ne j),
$$
where $m_{ij}=3$ for adjacent indices and $2$ otherwise. Indeed simultaneous inversion of generators acts by an automorphism. Adjoining an involution $z$ acting so makes $zx_i$ satisfy the symmetric Coxeter relations and generate the extension, proving the order bound. Lift each generator via a section over six letters containing $1,2,i,i+1$. Sections are unique there by centrality and perfectness. Changing one optional letter at a time gives the same lift by restriction from the union. Each relation fits in one such six-set. The resulting global section contradicts minimality of $G$ by taking its preimage. This proves independence.

In particular a specified transport of two fibre indices over distinct labels including a large one, achieved by an even permutation, suffices to send two points to arbitrary specified targets there by independent kernel adjustments. Within one large label we will always use one lift.

Fix an odd $\sigma$. Transport ordinary fibre indices by any even completion on their supports, well defined by the stabilizer description. On small supports one can choose bijections on the points with common witnesses on every pair of fibres by [G, Theorem 3.2]. To verify the hypotheses, for $|T|\le2d$ take the preimage of $\operatorname{Alt}(T^c)$. Its normal pointwise stabilizers of individual fibres supported in $T$ all surject, so every element lifts fixing them simultaneously by perfectness. Choose a reference lift on each support. Relative to these maps the allowed bijections for a singleton or pair coming from completions on the union form a left coset of the joint image of $K$, by removing changes fixing the union via the simultaneous lift. Conjugation by the pointwise lifts supplies the homogeneous symmetries trivial on variables supported in $T$. Every restriction to $2d+2$ or fewer letters is solved by one even completion and lift.

## 3. The unavoidable top layer

Use those maps on small fibres. On large ordinary supports use one lift per support agreeing with $\sigma$ there. Two ordinary supports leaving two unused letters permit a joint even completion and the pair corrections just proved. This covers all pairs of ordinary supports except disjoint $s$-sets in odd degree. Throughout we seek a permutation acting on every original label as $\sigma$. If pair witnesses exist, the resulting element of $H$ contradicts Section 1. Its original-label action follows from containment on ordinary supports and equality of labels on refined partitions.

For odd $n$, the action over an $s$-set $S$ on refined fibres factors through the order-two group $A_{\{S\}}/P_S$ recording sign on $S$. Unless an orbit of size two occurs there, correct parity on disjoint supports by transposing two letters of one support, then use independence. Hence a pair occurs. Its cost is $2B$ and the budget forces singleton fibres and no other points over those supports. By transport the points are the orientations of $s$-sets. Here an orientation is an ordering modulo even permutations.

For even $n$, a partition must occur since otherwise the ordinary witnesses suffice. Over $J=\{U,U^c\}$ the acting group on fibre indices factors through $Q=W_J/P_J$ of order four. Let $F$ be the class of a transposition in each half. The half-exchange character $\eta$ has kernel $\{1,F\}$. If $s$ is odd, interchanging the halves by inverse bijections followed by a transposition in one half is even and has square $F$ modulo $P_J$. Thus $Q=C_4$. For even $s$ the block swap itself is even and $Q=C_2^2$.

Represent the regular four-point action by the orientations of the two halves. Fix an orientation $\lambda$ of $L$ and define $Cv$ by $v\wedge Cv=\lambda$, where the wedge concatenates oriented orders. Then
$$
C^2v=(-1)^s v,\qquad \sigma Cv=(\operatorname{sgn}\sigma)C\sigma v.
$$
The class $F$ reverses orientations. The four translations are $1,F,C,FC$, since these commute with even transport and the action is transitive. An odd relabelling conjugates translations by
$$
\phi(F)=F,\qquad \phi(C)=FC.
$$
In the Klein case the other two nontrivial characters $\chi_+,\chi_-$ have two-point models $Z_\epsilon$ identifying $v$ with $\epsilon Cv$ for $\epsilon=\pm1$, respectively. They distinguish $F$ and are interchanged under $\phi$. The identification of any local action with one of these models extends equivariantly by even transport, since two choices differ by the stabilizer.

Here are the joint possibilities over different partitions. Call two partitions adjacent if represented by halves differing by one exchanged letter. The folded Johnson graph so obtained is connected by successive exchanges. For nonadjacent partitions all four intersection cells have size at least two. Transpositions in two cells of one row or column give independent reversals, and an even map can swap both pairs of halves by interchanging opposite cells and correcting parity within a cell. For adjacent partitions let $\tau$ be the unique exchange transposition. Every element preserving both partitions commutes with $\tau$, since the two singleton cells together are intrinsic. Its translations are exactly
$$
(v,\phi(v))\quad (v\in Q)
$$
in the two blocks. Indeed simultaneous reversal uses the two large cells, and simultaneous half exchange is possible as above, giving every first coordinate. All ordered adjacent pairs of partitions lie in one $A$-orbit by matching cells.

We rule out the cases with no regular orbit and at most one distinct character nontrivial on $F$. Send each partition to its image under $\sigma$. Transport fixed fibre families automatically, $\eta$ families by the natural half action, and any $\chi_\epsilon$ families by arbitrary bijections on the two signs over each partition, using the same choice on all copies. Over one partition these actions have a common even witness since $\eta,\chi_\epsilon$ are independent when both occur. Take one lift there. On distinct partitions natural transport of the halves admits a common even witness by correcting parity in one cell. The $\chi_\epsilon$ action on two different partitions admits arbitrary independent signs by the joint descriptions above, since $\chi_\epsilon$ and $\chi_\epsilon\circ\phi$ differ. The same independence holds for $\eta$ against $\chi_\epsilon$. Only one pair of points needs a witness at a time.

For a partition against an ordinary support $T$ we can correct parity inside a half off $T$. If a $\chi_\epsilon$ sign is needed and $|T|\le s-2$, we may also use one transposition in each half off $T$. When $|T|=s-1$ and a $\chi_\epsilon$ family occurs, the latter costs at least $B$, leaving less than $3B/2$. Thus at most one point lies over $T$, since $2\binom{2s}{s-1}>3B/2$. Correct parity and sign with transpositions in each half whose letters have the same membership in $T$. Preserving $T$ setwise suffices. Independent corrections complete all pair witnesses, giving the contradiction.

Hence the regular action or the two actions $\chi_+,\chi_-$ together are necessary. Each requires four fibres per partition. They exhaust the four-point allowance, so all are singletons. This proves the claimed list for the action of $G$ on the top set $X$.

## 4. The rest cannot detect the reversal

In each parity the refined top labels form whole original label classes. Indeed their original labels are the same by Section 1. No other refined label can refine one of these by the containment and partition rules. Thus $H$ preserves $X$ and acts there on the blocks according to $\pi$.

In odd degree all remaining supports have size at most $s-1$ and those of size $s-1$ have at most one point each since $M-2B<B$. In even degree all remaining supports have size at most $s-2$, by $M-2B<B/2$. On pairs within $X$, simultaneous reversal is always witnessed by $A$. For odd $n$, if two supports intersect in at least two letters use transpositions in the intersection and outside the union, otherwise one in each exclusive part. In even degree use the joint descriptions above and the single action over one partition. Against a remaining support $T$, reverse the top orientation by one transposition in each block outside $T$ if $|T|\le s-2$, and otherwise preserve the singleton support setwise as in Section 3. Use independent corrections. Thus the common reversal extended by the identity outside $X$ belongs to $N$.

For odd $n$ some relation on disjoint top supports distinguishes the two concatenation signs $v\wedge w\wedge p=\pm\lambda$, with $p$ the leftover letter. Indeed these signs distinguish exactly the two $A$-orbits by mapping representatives. If no relation distinguished them the original odd transport would work also on these remaining pairs. Since $N$ preserves each support, its flips there agree across all disjoint pairs. Disjointness is connected, since adjacent $s$-sets in the Johnson graph have the complement of their union as a common disjoint $s$-set. Hence $N|_X=\langle F\rangle$.

## 5. Ordered neighbourhoods in even degree

Only partitions need be considered here. In the regular case take adjacent blocks and compatible bases $u,\tau u$. For $a,b\in Q$ the ordered pair $au,b\tau u$ has orbit parameter
$$
d=b\phi(a)^{-1}.
$$
This follows from the joint image in Section 3 and is independent of the compatible bases. Reversing the order changes $d$ to $\phi(d)^{-1}$. Include each binary relation and its transpose, and write $f(d)$ for the vector of memberships on these ordered pairs. Some value must satisfy $f(d)\ne f(Fd)$. Otherwise on distinct blocks adjacency in every relation would depend only on the two underlying halves, by the independent flips on nonadjacent blocks. Then realize an odd relabelling by separate even transports on each partition preserving the required individual half images. Pairwise, one may correct parity in a common cell. Against ordinary supports use the available transpositions outside the support to correct parity and reversal. All other witnesses were already supplied in Section 3. This would give the forbidden automorphism.

The period subgroup $R=\{z\in Q:f(zd)=f(d)\text{ for all }d\}$ is $\phi$-stable because we included the transpose relations. But every nonidentity $\phi$-stable subgroup contains $F$. In the cyclic case this follows from the unique involution, and in the Klein case the other two involutions are interchanged. Hence $R=1$. Thus the four points in a block have distinct lists of ordered incidences into **any one** adjacent block. Equality of two lists would give a period $\phi(a'a^{-1})$ by ranging over $b$.

In the two-orbit case, signs on distinct partitions can be changed independently in the same type, by the joint descriptions. For opposite types they can also be changed independently on one partition or two nonadjacent partitions. On adjacent partitions the natural matching
$$
[u]_+\longmapsto [\tau u]_-
$$
is well defined because $\tau$ is odd, and the matching and its opposite are the two possible orbits, by simultaneous reversal. Some relation or its transpose must select exactly one of them. Otherwise the independent choices of sign bijections over an odd relabelling would give all required incidences, just as in Section 3, since both types over one partition can be prescribed independently. Again the four ordered incidence lists into a single adjacent block are distinct. In each type the two signs are distinguished by the matching towards the opposite type, whereas vertices of the opposite source type have constant incidence in that same target type. This uses both directions if the distinguishing relation is not symmetric.

Write $D=N|_X$. It fixes every block setwise. The pointwise stabilizer in $D$ of one block fixes each adjacent block pointwise by the distinct lists, hence fixes $X$ by connectivity. Therefore $|D|\le 24$. Conjugation by $G$ on $D$ factors through $A$, since all refined top fibres are singletons. It is trivial by simplicity and size. In the regular case $D$ is therefore contained in the uniform translations by $Q$, since the local action is regular abelian and $A$ is transitive on the blocks. A translation by $c=C$ or $FC$ would multiply every orbit parameter $d$ by $c\phi(c)^{-1}=F$, impossible. In the two-orbit case a local permutation commuting with $Q$ preserves the two types since their stabilizers differ. It is a flip on each type, with choices uniform by transport, and the matching forces the two choices to coincide. In either case $D=\langle F\rangle$.

The natural $A$ on $X$ acts faithfully on the labels. Since $H=NG$ we have $H|_X=\langle F\rangle\times A$ with quotient $\pi$. The extension of $F$ by identity is central in $H$, and the projection to its order-two coordinate splits it off, giving the theorem.

## 6. Attainment

Here are binary realizations verifying sharpness without an assumption about simple graph minimizers. Recall the elementary Johnson graph fact that below the middle every automorphism is a letter permutation, and at the middle one may also complement [Ganesan](https://arxiv.org/abs/1412.5055). Indeed the maximal cliques are stars through a common set of size one less and tops contained in a set of size one more, by examining an edge. Below the middle stars are larger. At the middle intersections of size one distinguish the two connected families, since star-top intersections have size zero or two, and complementation interchanges them. A star-preserving action descends to the previous Johnson graph and thence to the letters.

On the oriented layer name equality of underlying sets and the exchange relation (one-letter replacement carrying the orientation by the exchange transposition). These recover the Johnson graph. Complementation cannot lift. A triangle through a common core lifts to two triangles, whereas a triangle in a common top lifts to none, since in the second case the two-step exchange differs from the direct one by a transposition on the set. After fixing the letters the exchange matchings force the same flip everywhere. For odd $n$ add the ordered positive concatenation test above. For even $n$ add the directed operation graph $u\mapsto Cu$. Either forces even letter sign and leaves the common reversal.

For the two-orbit case name the two types, equality of partition and the opposite-type matching between adjacent partitions in Section 5. Automorphisms of the folded Johnson graph are letter permutations. To see this, lift a clique by choosing a starting half and then all adjacent representatives at distance one from it. Mutual distances at most two force distance one because the alternative is $s-1$. Hence the maximal cliques are projections of stars, since tops project to complementary stars, and a projected full star is maximal by the same lifting. Two indexing $(s-1)$-sets give one common partition if adjacent, two if disjoint and none otherwise. Thus intersections of size one recover the Johnson graph below the middle, and each partition is determined by the $(s-1)$-sets contained in its halves.

If the inducing letter permutation $\sigma$ were odd, take a walk from a half to its complement by $s$ disjoint exchanges. Projected to partitions this is closed, and along the matching it returns to positive type since $s$ is even. The composite on the starting sign pair is the action of the product $g$ of exchanges. This swaps halves, so acts oppositely on the two types (identity on one, transposition on the other). The image walk induces $\sigma g\sigma^{-1}$, whose positive action is equivalent to the original negative action since odd transport swaps types. This contradicts conjugacy by the supposed type-preserving automorphism. Even transport works. The kernel consists of common reversal and identity, since the matching ties flips across adjacent blocks and opposite types, and the connected folded graph has triangles. Thus both claimed actions are attained.
