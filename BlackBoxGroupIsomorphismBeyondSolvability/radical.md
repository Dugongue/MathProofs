# Arbitrary solvable radicals and intrinsic permutation quotients

## Statement

Let $G$ be a finite group given by an ordered generating list, unique element encodings, polynomial-time validity tests and efficient group operations. Equivalently the bounds can be taken relative to black-box operations. Write $S=\operatorname{Rad}(G)$ for the largest solvable normal subgroup and $F=G/S$. For a nonabelian simple group $A$ write $\mu(A)$ for the smallest index of a proper subgroup. The components below are the individual simple direct factors of $\operatorname{Soc}(F)$, including when several are permuted transitively by $F$.

**Theorem.** Given two such groups and a unary integer $B\ge 2$, the conjunction of the following conditions has a signed polynomial witness sum equal to its decision bit.

1. Every component on either side has $\mu(A)\le B$.
2. The two groups are abstractly isomorphic.

Neither a radical, a quotient action nor an order is supplied. The only black-box promises are the group and encoding conventions above. In particular abstract isomorphism belongs to promise $\mathrm{SPP}$ when the quotients by the solvable radicals admit faithful permutation actions of polynomial degree. This includes polynomial-order quotients and allows exponential-order quotients. There are no prime, exponent or derived length restrictions on the solvable radical.

The proof uses the signed coordinate and permutation procedures of *Group-structured witnesses and canonical coset representatives*, the small-index subgroup construction of Lemma 1 of *Abstract comparisons of permutation group sections and their solvable extensions*, and the joint-layer and large-prime arguments of *Isomorphism of solvable groups with unique encodings*. We give the adaptations needed when the external quotient is nonsolvable. The use of the action on the socle is related to the semisimple reduction in [Code Equivalence and Group Isomorphism](https://doi.org/10.1137/1.9781611973082.107). Here the quotient action itself has to be recovered from the original generating list.

Call a bit *available* when it has an integer sum of polynomial-time signs over polynomial-length witnesses equal to that bit. A polynomial-length output is available bitwise. A polynomial transcript using available bits can be checked by multiplying independent copies of each bit or its complement. A first false answer after a truthful prefix kills the transcript after summation, even if later calls are off promise. Use fixed polynomial caps and canonical padding. The proof uses a bounded number of nested constructions.

## 1. The intrinsic degree bound

The socle of a finite radical-free group $F$ is a product of nonabelian simple groups. Indeed each minimal normal subgroup is characteristically simple, and the abelian possibility is excluded. To see the direct product assertion take a minimal nontrivial normal subgroup of such a characteristically simple group and its automorphic images. Distinct images commute and intersect trivially, and their product is the whole group. In the nonabelian case each image is centerless and the product is direct, so each image must be simple by minimality. Distinct minimal normal subgroups of $F$ likewise commute. The centralizer of the socle is trivial, since any nontrivial normal subgroup contains a minimal normal subgroup and the socle is centerless.

For each simple factor $A$ take the set $\mathcal M(A)$ of all subgroups of minimum proper index. This is an intrinsic set of subgroups, including the individual conjugates. A uniform bound
$$
                 |\mathcal M(A)|\le C\mu(A)^2
$$
follows by taking $s=2$ in [the maximal-subgroup zeta theorem, Theorem 1.1](https://www.ma.imperial.ac.uk/~mwl/zeta3.pdf#page=2). Indeed the sum over all maximal subgroups of the inverse squared index is bounded by an absolute constant, and every subgroup of minimum proper index is maximal. A fixed polynomial bound suffices throughout.

Take the disjoint union $\Omega(F)=\coprod_A\mathcal M(A)$. Conjugation on this union is faithful. On each component the inner action is nontrivial, since a minimum-index subgroup is nontrivial and cannot be normal, and hence is faithful by simplicity. An element in the kernel preserves every component and centralizes its inner action on this set. It therefore centralizes each component in $F$ and is trivial. An abstract isomorphism induces a bijection of the unions intertwining the actions. If group orders have logarithms at most $b$ and $\mu(A)\le B$, the degree is at most $CbB^2$. Conversely a faithful action of degree $m$ restricts nontrivially to each component, so a point moved by that component gives $\mu(A)\le m$.

For use on explicit permutation components, recall the signed list construction. With fixed ordered generators of $A$, a subgroup of index $j$ has a unique rooted coset action on $j$ letters after numbering from the base point by breadth-first traversal in generator order. Conversely verify transitivity, the numbering and the defining relations of a short permutation presentation. The root stabilizer preimage is obtained by Schreier generators. For $2\le j\le B$ restrict to primitive actions, equivalently maximal subgroups. Primitivity can be tested by closing each pair of letters under invariant equivalence. The total number of such action codes is at most $CB^2$. Guess a sorted list of valid codes and check completeness by summing $(-1)^{|J|}$ over sorted subsets $J$ of the omitted valid codes. This gives one for the complete list and zero otherwise. Its length bound holds for every verified simple group, even before knowing whether the list is empty. Select the least occurring index, rejecting an empty list. Conjugation on the resulting subgroups uses permutation subgroup equality. This is the bounded-list procedure of the cited Lemma 1.

## 2. Recovering the quotient without an action as input

We first describe certificates for an explicit permutation group $D$ on at most $CbB^2$ letters, generated by a proposed ordered tuple $(d_i)$ matching the ordered generators $(g_i)$ of $G$. Include degree zero for the trivial quotient. Take $b$ to be at least two and at least both padded encoding lengths.

### A unique certificate for the simple components

Guess a sorted list of at most $b$ distinct permutation subgroups $A_i\le D$ using canonical subgroup tables in the fixed natural base. Such a table records, for each possible next image under a pointwise prefix stabilizer, the lexicographically least transporter. It can be verified by recomputing the table from its rows by permutation sifting and successive minimization. No arbitrary generating lists are counted. Require all the following conditions.

* The listed groups are nonabelian simple. This is tested by the polynomial-time [permutation simplicity test, Section 5](https://ix.cs.uoregon.edu/~luks/compfac.pdf).
* Distinct listed groups commute and conjugation by every $d_i$ permutes the list.
* The common centralizer inside $D$ is trivial. This is a signed test by the permutation subgroup selector applied to commuting with the listed generators.

These checks characterize a radical-free group and its full list of simple socle factors within the size bound. To see this, the product $A$ of the listed groups is normal and direct by centerlessness. Any normal subgroup of $A$ is the product of the factors it meets nontrivially. Indeed a nontrivial projection to one factor yields a nontrivial commutator supported on that factor and hence the whole factor by simplicity. The products along the $D$-orbits of factors are consequently minimal normal subgroups of $D$. Any other minimal normal subgroup would centralize $A$. A solvable normal subgroup intersects $A$ trivially and would likewise centralize $A$. These facts prove the characterization and uniqueness, including for an empty list.

### Fixing the permutation labelling

Construct the action of the tuple $(d_i)$ on $\Omega(D)$ as in Section 1. Reject when a component exceeds the bound. Canonically number an ordered permutation tuple up to simultaneous conjugacy as follows. On each orbit try each possible root and use breadth-first numbering with a fixed order of generators and inverses. Retain the least resulting tuple. Sort these orbit descriptions, concatenate them on successive intervals and use the resulting tuple itself, never the number of root choices or a sorting permutation. This is a complete invariant for simultaneous conjugacy of ordered tuples, since a matching rooted description is an isomorphism of labelled actions.

Require literal equality of $(d_i)$ with this canonical tuple for its action on $\Omega(D)$. This includes equality of the degrees. In particular the abstract isomorphisms of two such accepted images are precisely the maps induced by permutation conjugators between them.

### Certifying the quotient map

An arbitrary assignment $g_i\mapsto d_i$ need not respect the relations of $G$. We give a test which avoids assuming that it does. Take a short presentation of $D$ on the $d_i$ from permutation stabilizer tables with straight-line words. More explicitly, use one lifted word for every transversal entry at every level and relations expressing each generator by its table sift. Include all Schreier edge rewrites of a transversal followed by a level generator into a deeper word and a transversal, with consistent coset convention. Include inverse edges and the identity entries. These relations hold in $D$, and rewriting successively bounds the presented order by the product of the orbit lengths, attained in $D$. The table entries themselves are words in the original letters. This is the short presentation construction in the permutation-quotient argument of *Group-structured witnesses and canonical coset representatives*.

Evaluate the relators at the $g_i$ and let $K$ be their normal closure in $G$. There is always a surjection
$$
                        D\longrightarrow G/K
$$
by the presentation, in this direction. We first require $K$ solvable, then test injectivity.

The signed computation of $K$ must work even on guesses where $K$ is nonsolvable. Guess a prime cyclic series with representatives for a candidate solvable subgroup $K_0$. Supply a shared straight-line program for the representatives from the $g_i$, checking its instructions before using the values. Verify the tail tests of the signed coordinate argument. For a valid lower tail the ordered words in its prime digits are unique, so the number representing a given element is its exact membership bit. Check the next prime power relation, nonmembership of its generator in the lower tail, and normalization of the lower tail generators. The first invalid step from the bottom has weight zero by these tests. A valid series defines a solvable subgroup with word coordinates.

Require that $K_0$ contain all relator values and be invariant under conjugation by the original generators and inverses. Within its coordinates replay the deterministic normal closure of the relator values by these conjugations. Process the initial values and then retained conjugates in a fixed queue order, adding one only when it enlarges the generated subgroup. Sifting in the candidate series tests this membership, and at most $b$ insertions are possible. The result generates exactly $K$, since all inserted elements are original words and the final subgroup is normal in $G$. Rebuild the prescribed prime series of this resulting ordered list by the solvable coordinate algorithm and require literal agreement with the guessed series and construction program. Record only construction words with fixed order and operand conventions, omitting all operations internal to membership tests. Membership answers in every valid containing candidate are the same, so exactly one series survives when $K$ is solvable and none otherwise.

For each listed simple factor choose one nonidentity element by its first nonidentity table row and express it in the $d_i$ by permutation sifting. Require that the corresponding word in the $g_i$ lie outside $K$. A nontrivial kernel of $D\to G/K$ would contain a minimal normal subgroup and hence a whole listed factor. Thus these checks give injectivity. We have proved $D\simeq G/K$ with the prescribed generator images. Since $K$ is solvable and $D$ radical-free, $K=S$.

If the component bound holds, the actual action of $G/S$ on $\Omega(G/S)$ canonically numbered as above gives an accepted tuple. Its relator closure equals $S$ since the induced map in the other direction is onto the true quotient and its composite on the generators is the identity. Conversely every accepted tuple comes from that quotient with precisely those generator images up to the same intrinsic relabelling. It is therefore identical. This proves a zero-one signed test for the degree condition and supplies bits of the quotient, projection and radical generators by filtering that unique answer. On false trials impose the series and simplicity checks before using procedures that assume them. Polynomial bounds on the encoded tuple and tables follow from $CbB^2$.

## 3. Coordinate operations with the external quotient

Write $\rho:G\to F$ for the recovered map. A permutation word for an element of $F$ gives a section by evaluating it upstairs. Every element of $G$ is a unique product of a chosen lift and an element of $S$, so its coordinates are obtained by guessing the permutation element and the prime digits and checking equality. For a subgroup $Y\le G$ specified by a membership test, the solvable selector on each fibre and the permutation selector on its projection recover its generators, order and preferred lifts. This is a single application of the solvable-kernel permutation-quotient construction. For a generated solvable subgroup such as a Hall subgroup of $S$, membership is available directly by its coordinates.

We use short presentations for groups $Y$ with known solvable kernel $J$ and explicit permutation quotient $D$. Adjoin to the power and conjugation presentation of $J$ the lifts of generators of $D$, their conjugations of kernel generators and the lifted quotient relators with their actual values in $J$. This presents $Y$ by the bound $|J||D|$ and the map onto $Y$. All relations and evaluations use shared words. In the applications to subgroups of $G$ the kernel is the intersection with $S$, obtainable by the solvable selector once the subgroup test is known. For a quotient by a known normal subgroup inside this kernel use its cleared coset coordinates in $J$. Thus the same operations apply to the sections below with a bounded number of coordinate constructions.

We also need complements to a solvable normal Hall subgroup $J$ in such a group $Y$, even when $Y/J$ is nonsolvable. Use a fixed short presentation of $Y/J$. Lift the identity section modulo $J$ successively through the derived factors of $J$. In an abelian step write the corrections to generator lifts on the left. The change in a product is the first correction plus the translate of the second by the first constant word, and inversion negates and translates by the inverse. Relators therefore give an affine additive system in cyclic coordinates. Each step is consistent by coprime splitting in the inverse image of the current section. In detail, an additive factor set $z(g,h)$ for a coprime extension by $A$ gives
$$
 z(g,h)=u(g)+g u(h)-u(gh),\qquad
 u(g)=|Y/J|^{-1}\sum_t z(g,t).
$$
This is the cocycle identity averaged over $t$. The same averaging on crossed homomorphisms makes any two sections conjugate by $A$. Induction gives complement conjugacy by $J$. The sums prove existence only. Use Smith reduction for actual lifts. Store new generator images as elements of $Y$, always using the original section coordinates. There is no nesting of selectors once per derived term.

## 4. Small solvable radical, arbitrary comparison predicate

Suppose $Y,Y'$ have solvable radicals $J,J'$ supported on polynomially bounded primes and quotient images $F,F'$ as in Section 2. Suppose the projections, section operations and kernel generators are available. Then nonemptiness of an arbitrary tested comparison coset between $Y,Y'$ is available. The membership test need only be available on genuine comparisons.

Indeed fix a quotient comparison $\gamma:F\to F'$ and all abelian layer maps on $J^{(i)}/J^{(i+1)}$. Use the simultaneous lifting argument starting at $Y/J=F$ with the single map $\gamma$ and trivial ambiguity group. At level $i$ store one lift $f_i$ and generators of the ambiguity group $R_i$ of automorphisms acting trivially on the quotient and all earlier layers. For $r\in R_i$ test liftability of $f_i r$ with the next prescribed layer map by the affine relator system from Section 3, using the short presentations of $Y/J^{(i+1)}$ and its target. Lifts are isomorphisms by their endpoint maps. The liftable parameters form an empty set or a coset of the subgroup admitting lifts with the identity layer map on the source. The kernel on both endpoints is a group of crossed homomorphisms to the abelian layer and is abelian, irrespective of the quotient. Thus all the $R_i$ are solvable.

Apply the generated solvable selector to the parameters, lift its preferred point and subgroup generators by the affine systems, and append generators of the homogeneous shift kernel. This supplies the next lift and the full ambiguity group. Encode all maps by images and inverse images of the fixed generators, checking the relations and composites. All map operations use the fixed quotient and kernel word procedures. The selector for $R_i$ uses generated-subgroup provenance in the larger map domain. It never calls a previous lift selector. At the end impose the external predicate inside the final solvable fibre.

For fixed $\gamma$ the accepted layer tuples are empty or a coset in the product of abelian comparison spaces. Use the joint small-characteristic abelian automorphism procedure on that product. The resulting predicate on $\gamma$ is also empty or a coset by projection. If the permutation degrees differ reject, since the action domains are intrinsic. Otherwise test on permutations carrying $F$ to $F'$ by conjugation and apply the permutation coset selector. Surjectivity onto abstract quotient comparisons follows from Section 2. The preimage of a comparison coset is a single coset when nonempty, including the kernel of the conjugator action. Thus no division by a centralizer order is needed.

## 5. Separating the unrestricted radical primes

Put $c=\max(2,b^2+1,\deg F,\deg F')$ with $b$ a common padded encoding bound. Every prime in either quotient is at most $c$. In $S$ put $N=O_{\le c}(S)$ and choose a Hall subgroup $L$ on the primes above $c$. The solvable cutoff lemma, valid also for an increased cutoff by the same proof, gives $NL/N$ normal Hall in $S/N$. It is unique there. Hence $N$ and $NL$ are intrinsic in $G$ and $L$ is a large Hall subgroup of $G$. We use the signed Hall construction only in the solvable radical at this step.

Put $E=N_G(L)$. Conjugacy of complements to $N$ in $NL$ gives $G=NE$. The subgroup $L$ is normal Hall in $E$, with solvable kernel $L$. Choose a complement $T$ to $L$ in $E$ and put $U=NT$. We have
$$
 E=L\rtimes T,\qquad G=UL,\qquad U\cap L=1,\qquad
 \operatorname{Rad}(U)=U\cap S,\quad U/(U\cap S)\simeq F .
$$
Indeed $U$ has only small primes, $L\le S$, and the quotient by $U\cap S$ is radical-free. The same assertions about the radical and quotient hold for $T$, since $G=NLT$. No solvability of $T$ is used.

Here $E$ has the membership test of normalizing the generated solvable subgroup $L$. Recover $E$ and the projection lifts by Section 3. The kernel of $E/L\to F$ is $(E\cap S)/L$, solvable with explicit coordinates. Thus the short presentation and complement construction apply, supplying $T$ by generators. To obtain $T\cap S$ lift the subgroup $(E\cap S)/L$ through the chosen section. Then $U\cap S=N(T\cap S)$. This gives the required coordinates for $T,U$ without assuming an arbitrary generated-subgroup membership procedure in $G$.

Any abstract comparison can be adjusted by inner conjugation to preserve $L$ using $N'$ and then $T$ using $L'$. These adjustments induce the identity on $F'$. It now preserves $U$. Conversely it suffices to have comparisons $f:U\to U'$ carrying $N,T$ onto $N',T'$ and $h:L\to L'$ satisfying
$$
 f(lnl^{-1})=h(l)f(n)h(l)^{-1},\qquad
 h(tlt^{-1})=f(t)h(l)f(t)^{-1}                         \tag{1}
$$
for $l\in L,n\in N,t\in T$. For $u=nt$, rewriting $lu=(lnl^{-1})t(t^{-1}lt)$ verifies that $ul\mapsto f(u)h(l)$ preserves multiplication. The set factorization $UL$ is unique even if $N\cap T$ is nontrivial.

## 6. External equivariance with nonsolvable $T$

We specify why the large Hall comparison for fixed $f$ in *Isomorphism of solvable groups with unique encodings* still applies. First test the images of $N,T$ on generators and by orders. For membership of $y\in U'$ in $T'$ select a lift $t\in T'$ of its projection into $F'$ and test $t^{-1}y\in T'\cap S'$ using the coordinates of Section 5.

The action of $L$ on $N$ has abelian image. On the elementary sections obtained from primary reductions of the derived factors of $N$ the absolute irreducibles have dimension at most $b$. In an irreducible image each normal primary subgroup has only linear constituents since its prime is greater than $b$. Indeed a nonlinear simple summand of a prime-power group would have a nonscalar central element modulo scalars whose eigenspaces are permuted transitively in number at least that prime. The full image fixes the individual weight spaces by its prime divisors, so every normal primary subgroup acts by scalars. A solvable group with central Fitting subgroup is abelian by Fitting self-centralization. Complete reducibility applies by coprimality. The common kernel in $\operatorname{Aut}(N)$ on the elementary sections is small by the primary reduction kernels and the successive crossed-homomorphism kernels in Section 4. Its intersection with the large image is trivial.

Transport the action by $f$ and require equality with the target action image by mutual membership of the generating sets. In case of equality write both maps into their common abelian image $W$ as $j:A\to W$, $j':A'\to W$ for $A=L/[L,L]$. This uses signed generated abelian coordinates. The first equation of (1) becomes $j'\bar h=j$ for the induced abelian comparison.

Put $M=[L,L]$. This is nilpotent by the large-prime chief-factor lemma of *A nilpotent commutator subgroup and unbounded large primes*. For each prime $p\mid |L|$ use
$$
 E_p=L/M_{p'},\quad R=M_p,\quad P=A_p,\quad D=A_{p'},\quad
 K=\pi^{-1}(P)\quad(\pi:E_p\to A).
$$
Then $K$ is normal Sylow and all the data are $T$-invariant. To choose a $T$-invariant complement over $D$ form $\pi^{-1}(D)\rtimes T$. Its normal Sylow group $R$ has quotient $D\rtimes T$, which has a solvable kernel $D\rtimes(T\cap S)$ over the known permutation group $F$. The same holds upstairs with kernel $\pi^{-1}(D)\rtimes(T\cap S)$. Thus Section 3 applies to these explicit pairs. Find any complement over $D\rtimes T$, then conjugate its lifts of the generators of $T$ to the specified generators by an element of $R$. Such conjugacy follows from complement conjugacy in $R\rtimes T$, and a simultaneous conjugator is obtained by the coset selector inside the solvable group $R$. Intersect the aligned complement with $\pi^{-1}(D)$ by taking the lifts of the generators of $D$. This gives $E_p=K\rtimes D$ in $T$-equivariant coordinates. Any two aligned complements are conjugate by $C_R(T)$, since a conjugator in $R$ must match the unique lifts of each $t\in T$. An equivariant comparison may consequently be adjusted to respect the chosen complements without changing its quotient map or equivariance.

On $R/\Phi(R)$ take the distinct geometric characters of the abelian $p'$-group $D$, tagged by $p$ and field degree and inflated to $A$ trivially on $P$. These come from the embeddings of the finite field factors of the span algebra of the action. There are polynomially many since the dimensions are at most $b$. For a proposed tag-preserving bijection of characters across all primes, join the paired evaluations with $j,j'$ into homomorphisms $k,k'$ on $A,A'$. Check equality of their images by generated abelian coordinates, using the signed coordinate theorem in the product of the value groups. Write $V$ for the common image.

For generators of $D$ take any preimages of the corresponding $k$-values under $k'$ in $D'$, possible by primary decomposition. Any two choices give the same action on $K'$. Their difference acts trivially on $R'/\Phi(R')$ by the character list and on $K'/R'$ by commutativity of $A'$. The simultaneous kernel in the automorphism group stabilizing $R'$ is a $p$-group, since its image on $K'/\Phi(K')$ consists of shears and the kernel there is a $p$-group. This proves the assertion by coprimality.

Use the shared Lie words on $K,K'$ since their classes are less than $p$. Apply finite abelian diagram comparison to the Lie rings with bracket, quotient arrows to $P,P'$, paired action operators of the generators of $D$, action operators of the generators of $T$ paired by $f$, and the maps $k_p:P\to V_p$, $k'_p:P'\to V_p$ with $V_p$ fixed pointwise by a marked generating list. Each local comparison induces a $T$-equivariant comparison $a_p:P\to P'$ by surjectivity of the quotient arrow. Include primes missing from $M$, with $R=1$. Check corresponding types and orders first and handle trivial $L$ directly.

The product $a$ of the $a_p$ satisfies $k'a=k$. On every $D$ its actual restriction therefore gives exactly the precomputed operators. Thus the local comparisons extend equivariantly to $K\rtimes D$ over this common $a$. Their fibre product over $A$ gives $h$, since $M$ is the direct product of its primary groups. Conversely every $h$ satisfying (1) induces a matching of the characters by inverse pullback and gives these local comparisons after the allowed complement adjustments.

For fixed $f$ the accepted matchings consequently form an empty set or a permutation coset on polynomially many letters. Apply the signed permutation procedure. The successful $f$ are precisely the projection of the comparisons preserving the Hall configuration, again empty or a comparison coset. Apply Section 4 to $U,U'$ since their radicals are small and the quotient actions are the recovered intrinsic ones. By the inner adjustments in Section 5 the resulting bit is abstract isomorphism.

## 7. Size and scope

Both the subgroup action lists and the proposed quotient tuple have polynomial size in $B$ and the original encoding bounds. Every kernel replay uses polynomially many generator insertions, and all temporary semidirect products have explicit pairs of polynomial length. The complement and layer iterations work on stored maps using fixed-coordinate operations. The only use of the large Hall comparison as a membership predicate is in the final fibre of Section 4. All primary diagrams combine by independent products of their signed bits. The number of nested transcript constructions is bounded independently of the number of factors, primes and derived layers. This proves the theorem. $\square$

The hypothesis involves only the simple factors of the quotient socle. For instance it allows $A_5^m\rtimes D$ with $D$ an arbitrary permutation group on the $m$ factors. The proof leaves open groups whose radical-free quotient requires permutation degree beyond every polynomial in the encoding length.
