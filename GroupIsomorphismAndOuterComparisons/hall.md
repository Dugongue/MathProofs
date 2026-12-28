# Nonabelian Hall kernels with overlapping primes

## Theorem

Consider a finite group $G$ with solvable radical $R$ and quotient $J=G/R$. Assume unique encodings of charged length and efficient group operations. Suppose signed data give generators of $R$, an explicit model for $J$ with a short presentation, words for its elements, quotient coordinates and lifts in $G$ of its presentation generators. Use primed letters on the target. A signed bit is an integer sum of polynomial-time signs over polynomial-length witnesses equal to the required bit on the promise. Weight-one distributions of models suffice when the final test is independent of the models.

Let $b\ge2$ bound the padded encoding lengths. Choose a common polynomially bounded cutoff $c\ge b^2+1$. Call primes at most $c$ small and all others large. Suppose each quotient $J$ has a normal subgroup which is a direct product of nonabelian simple groups with index supported on small primes. The product may be empty.

**Fixed comparison theorem.** For any given efficient comparison $\gamma:J\to J'$ there is a uniform signed bit for whether $\gamma$ lifts to an isomorphism $G\to G'$. No restriction is placed on the primes, derived length, or Hall subgroups of the solvable radicals. No restriction on splitting or on primes shared by the radicals and quotients is needed.

**The index hypothesis is automatic for arbitrary finite groups** using the classification bound $|\operatorname{Out}(F)|\le\log_2|F|$ for a nonabelian finite simple group $F$. See *A bound on the order of the outer automorphism group of a finite simple group of given order*, Theorem 1, also used in [*Separating subsets from their images*, reference 32 and the accompanying argument](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/separating-subsets-from-their-images/B799E374B3F5C9EFC37CE139D7EF4BDB). In fact $J$ is radical-free, so its socle $S$ is a direct product of nonabelian simple groups and $C_J(S)=1$. Otherwise this centralizer would contain a minimal normal subgroup inside $S\cap C_J(S)=1$. Thus $J/S$ embeds in $\operatorname{Out}(S)$, a product of wreath products of the simple outer groups by permutations of at most $b$ factors. All its primes are at most $b$. No socle generators or classification algorithms are needed for this deduction. The remaining inputs of the fixed comparison theorem, especially the quotient presentation and a specified quotient comparison, are substantive.

**Consequence.** In *Combining large projective factors with arbitrary small-index factors*, Theorem B, the uniform abstract isomorphism bound holds throughout the family of Theorem A. In particular it holds with arbitrary radical when each simple component of the quotient socle either has minimum proper subgroup index at most a supplied unary bound or is $\operatorname{PSL}_n(q)$ for $n\ge3$. Use the same input convention, either a list generating the recognized domain or the correct order of the generated subgroup together with ambient recognition. Indeed the product of large projective factors in that model has quotient of polynomial permutation degree. Increase $c$ to cover that degree.

The proof uses the following earlier inputs.

* The signed solvable coordinates, subgroup and coset selectors, permutation coset selector and Hall constructions of *Group-structured witnesses and canonical coset representatives* and *Hall subgroups, normal cores and compatible complements by signed selection*.
* The prime cutoff for a solvable group and the simultaneous lifting theorem for comparisons above a fixed top when the radical has small primes. In the latter theorem an additional signed predicate selecting an empty set or a coset of the genuine comparisons is allowed. These are the inputs of *Overlapping primes and an abelian Hall subgroup of the radical*, Sections 1 and 4.
* The Lie word construction in *Metabelian groups and growing nilpotency class*, Section 1, the primary kernel lifting lemma in *Lifting tests from finite fields through a primary kernel*, Sections 2–4, and its underlying arbitrary-characteristic matrix theorem with algebra-section tests.

Modifying generator lifts by elements of a nonabelian kernel changes both the conjugations and the relator values. Section 2 treats these changes as an action on choices of lifts. The later sections separate that action across different primes.

## 1. The comparison left by the small-prime tests

Put
$$
 N=O_{\rm small}(R),\qquad L\in\operatorname{Hall}_{\rm large}(R),
 \qquad E=N_G(L),\qquad C=C_N(L),\qquad B=E/L .
$$
By the solvable prime cutoff, $NL$ is normal in $G$. Conjugacy of complements to $N$ in $NL$ gives $G=NE$ and $N\cap E=C$, since commutators of $N\cap E$ with $L$ belong to $N\cap L=1$. The group $B$ has solvable radical $(E\cap R)/L$ supported on small primes and quotient $J$. Identify $C$ also with its image in $B$. The constructions in the overlapping-prime proof apply without commutativity of $L$. In particular $E\cap R$ is obtained by a normalizer test in $R$, and lifts of top generators are moved into $E$ by solving transporter cosets in $N$. This gives the required presentations and section operations over the fixed top.

Adjust a comparison by conjugation from $N'$ to carry $L$ onto $L'$. This does not change $\gamma$. Fix trial isomorphisms
$$
 f:N\to N',\qquad d:B\to B'
$$
with $d$ above $\gamma$. Require that both carry $C$ onto $C'$ with matching restrictions. We seek $h:E\to E'$ over $d$, mapping $L$ onto $L'$, such that
$$
 f(ene^{-1})=h(e)f(n)h(e)^{-1},\qquad e\in E,\ n\in N.       \tag{1}
$$
This suffices. For $u\in C$, the two images $h(u)$ and $f(u)$ agree modulo $L'$, and $f(u)$ centralizes $L'$. Both images have small order, so their difference in $L'$ is trivial by coprimality. Thus $ne\mapsto f(n)h(e)$ is well-defined and gives the desired isomorphism by (1).

The image of $L$ on $N$ is abelian. Take the primary components modulo their prime of the abelian derived layers of $N$. The common automorphism kernel is small by reduction on abelian groups and the successive crossed homomorphism kernels. Each section has dimension at most $b$ and the action of $L$ is coprime. An irreducible constituent over the closure has solvable image with all primes larger than its degree. Such an image is abelian. Indeed each normal primary group restricts with linear constituents by the degree bound for prime groups, and the distinct weights cannot be permuted nontrivially since their number is smaller than every prime divisor. Hence the Fitting subgroup acts by scalars and contains its own centralizer. The image of $L$ meets the small kernel trivially.

After transport by $f$ require equality of the two images by mutual generator membership. Write their common group additively as $W$. Let
$$
 M=[L,L],\qquad A=L/M,\qquad j:A\to W
$$
and similarly on the target. Choose lifts $u_i\in E$ of presentation generators $b_i$ of $B$, with relators $r_l$. Choose target lifts $u_i'$ over $d(b_i)$, adjusting by $L'$ to match their actions on $N'$ using $W$, rejecting if impossible. From now on identify the two copies of $B$ by $d$. Condition (1) requires the comparison on $A$ to preserve $j$, and the corrections of the chosen target lifts to project into $\ker j'$.

## 2. A projection lemma for nonabelian changes of lifts

All abelian vertices in this section are finite $p$-groups in cyclic coordinates. After identifying types let $\mathcal D$ be the product of their additive automorphism groups. Let $K$ be one vertex also carrying a $p$-group law of class less than $p$, written in the additive coordinates of its Lie ring by the [Lazard correspondence](https://www.sciencedirect.com/science/article/pii/S0021869311007009). Let $I\le K$ be given by generators and let $\mathcal U=I^s$ be the set of changes of $s$ chosen lifts. Use primed data on the target.

Suppose comparisons consist of vertex maps $a$ carrying $K$ isomorphically to $K'$ and $I$ to $I'$, and an action on choices of lifts of the form
$$
                 v\longmapsto a(v)x,\qquad x\in\mathcal U',
                                                        \tag{2}
$$
using coordinatewise multiplication in the group law. The notation $a(v)$ uses just the $K$ component. Assume these pairs compose and invert as comparisons, and the self-comparisons with identity vertex maps act by translations in a subgroup $Z\le Z(\mathcal U)$, and likewise on the target. Suppose that for **fixed** choices $v,w$ of source and target lifts, the vertex maps of comparisons sending $v$ to $w$ are exactly the isomorphisms of a polynomial-size additive diagram of named elements, homomorphisms and biadditive maps, constructible for those choices on exactly the named vertices defining $\mathcal D$. Assume the same for self-comparisons.

**Projection lemma.** Existence of a comparison is a uniform signed bit, including in arbitrary binary characteristic.

**Proof.** Denote the projected group of source self-comparisons by $H\le\mathcal D$ and the projected comparison set by $X$, empty or a right $H$-torsor. For given vertex maps and fixed source lift choice, the possible target choices, if any, form one translate of $Z'$. The kernel $Z'$ is available by the signed subgroup selector on $\mathcal U'$ since one can test a translation at the identity choice with identity vertex maps. Use fixed generated solvable coordinates to require a reduced target choice. Thus membership in $X,H$ is available.

We need the additional tests of the primary kernel lifting lemma. For any of its lifted residue tori, including conjugates by additive congruence elements, write $T\le\mathcal D$ for that lifted group. Its order is prime to $p$. We compute
$$
 |H\cap T|,\qquad |H\cap T\cap C_{\mathcal D}(z)|,\qquad
 [H\cap aT\ne\varnothing],\qquad [X\cap aT\ne\varnothing]         \tag{3}
$$
for prescribed additive maps $z$ and $a\in\mathcal D$ as required there. With both lift choices fixed the tests are already available by the pure torus calculation of Section 4 of that lemma. Remove known basis changes, split the residue algebra into fields and use compatible unramified multiplicative lifts. Divide an output coefficient of length $b$ by $p^{b-e}$ with $e$ the minimum of the input and output lengths. After splitting tensor products of the lifted fields, each digit transforms by one residue monomial, using trace duality on inputs. Zero patterns and monomial equations give orders and translated feasibility. A centralizer condition adds a named endomorphism. This uses no arbitrary test on a large field unit group.

Let $S=H\cap T$. For a source choice $v\in\mathcal U$ write $S_v$ for those $t\in T$ with a self-comparison fixing $v$. Its order is given by the pure test. Let
$$
 F_v=\{c\in\mathcal U:t(c)=c\text{ for all }t\in S_v\}.
$$
Compute membership by asking whether additionally fixing the components of $c$ as marked elements leaves $|S_v|$ unchanged. This is another pure order test. The signed solvable selector gives generators of $F_v$.

There exists $v$ with $S_v=S$. In the preimage of $S$ in the comparison group the normal $p$-subgroup $Z$ has a complement by Schur–Zassenhaus. Its action by (2) has a fixed choice. Indeed in the semidirect product of the full right translation group by $S$ its graph is conjugate by a translation to the zero-shift complement, again by Schur–Zassenhaus. This argument applies also when the linear action of $S$ on $\mathcal U$ has a kernel, by retaining the abstract $S$ coordinate.

We have precisely
$$
                 S_v\le S_w\quad\Longleftrightarrow\quad
                 w\in F_v Z v.                         \tag{4}
$$
For inclusion take the unique lifts of $S_v$ fixing $v$ and those fixing $w$. Uniqueness holds since a translation with a fixed point is the identity. The two lift groups are complements in the preimage of $S_v$, hence conjugate by $Z$. After changing $v$ by that translation both choices are fixed by the same lifts. Equation (2) shows their left ratio is then fixed by each $t\in S_v$. Conversely left multiplication by an element of $F_v$ preserves the fixed-point condition for these lifts, and a kernel translation conjugates the lift group without changing its projection. Centrality of $Z$ makes $F_vZ$ a subgroup and gives (4) in the indicated order.

Retain $v$ only if it is the preferred representative of $F_vZ v$ in fixed solvable coordinates. Equal projected subgroups give the same $F_v$ and the same coset, hence at most one retained code. Reducing a choice with $S_v=S$ preserves equality by (4). Thus the retained family has a unique maximum $v_*$. Test inclusion by (4) and strictness by orders. Signed summation over nonempty strict chains, with sign by number of strict steps and any bit filter on the first code, recovers $v_*$ by appending or deleting the maximum. Strict steps at least double orders. The first two tests of (3) now use $v_*$ on both sides, with the extra endomorphism for the second.

Finally consider those $w\in\mathcal U'$ for which a comparison over $aT$ sends $v_*$ to $w$. If two comparisons work their ratio on the source projects into $S$, hence has a lift fixing $v_*$. Composing with this lift makes the projections equal without moving the respective target choices. The two target choices therefore differ by a target kernel translation. Conversely all such translations work. Select the unique reduced $w$ in this orbit and use the pure translated test. The self-comparison case is identical. This proves (3), and the primary kernel lemma followed by the matrix theorem gives the desired bit. The argument never assumes that the full additive ambient group acts by automorphisms of the nonabelian law. Only actual comparisons act on the lift choices. $\square$

## 3. A vanishing observation

Suppose $V$ is a finite abelian large group with an action of $B$ of small image $P$. Then
$$
                         H^1(B,V)=0.                       \tag{5}
$$
Indeed a crossed homomorphism gives a homomorphism to $V\rtimes P$ with image $Y$. The image $Y_0$ of the radical of $B$ is small. Modulo $Y_0$ the image is a quotient of $J$. The normal product of nonabelian simple groups in $J$ maps to another such product of small index. Its intersection with the image of $Y\cap V$ in $Y/Y_0$ is abelian normal in that product, hence trivial. The latter image is large and embeds in a small group, so is trivial. Thus $Y\cap V\le Y_0$ is trivial and $Y$ is small. The cocycle factors through $P$, and averaging over $P$ makes it principal. Explicitly, if $z(ab)=z(a)+az(b)$ then $z(a)=w-aw$ for the average $w$ of the factored values. This uses no coprimality between $|B|$ and $|V|$.

## 4. Common character data and common lift corrections

By Lemma 4 of *A nilpotent commutator subgroup and unbounded large primes*, $M$ is nilpotent. Indeed all primes in $L$ exceed all its chief factor dimensions. Over the algebraic closure every irreducible constituent of a chief factor has abelian image by the small-dimension argument of Section 1, with normal defining-prime subgroups acting trivially by irreducibility. The commutator subgroup thus acts unitriangularly in characteristic $p$ and hence by a normal $p$-group on the original chief factor. It acts trivially by irreducibility there. Intersect the chief series with $M$.

Check matching orders of $L,M$ and additive types of $A$. For every $p\mid |L|$, set
$$
 E_p=E/M_{p'},\quad R_p=M_p,\quad P_p=A_p,\quad D_p=A_{p'},
 \quad K_p=\text{preimage of }P_p\text{ in }L/M_{p'} .
$$
Here $M_{p'}$ denotes the product of the primary groups other than $M_p$. In the preimage of $D_p$ choose a complement to $R_p$ and identify it with $D_p$. Thus $L/M_{p'}=K_p\rtimes D_p$. Such choices and their conjugacy by $R_p$ follow from the Hall constructions. Throughout use every prime of $L$, even when $P_p$ or $R_p$ is trivial.

On $R_p/\Phi(R_p)$ take the distinct geometric characters of $D_p$, inflated to $A$ by killing $P_p$. Inner conjugations from $R_p$ act trivially there, so the choice of complement is immaterial. Since $D_p$ is abelian of order prime to $p$, simultaneous diagonalization applies. Split the reduced commutative algebra of its operators and use the embeddings of its field factors in common field models, as in Section 4 of the nilpotent commutator proof. Every field factor occurs by faithfulness of the algebra action. Tag by $p$ and field degree. The total number of characters over all $p$ is at most $b$. Their sets are permuted by $B$ through its action on $A$ since $E$ preserves the relevant primary subgroups and the action on the Frattini quotient is independent of inner choices.

Try a tag-preserving bijection with the target labels. Require that it respect the permutations from each $b_i$. Couple the paired character evaluations together with $j,j'$ as homomorphisms into the same product of abelian groups. Test equality of their images, rejecting on failure. Use additive coordinates on the common image $Y$ and write
$$
                         k:A\to Y,\qquad k':A'\to Y .
$$
These are generated abelian calculations on the lists of images. There is no need for generators of the ambient field unit groups. Require that both maps induce the same $B$-action on $Y$, by checking on generators and relations. This is necessary for an equivariant comparison with these labels. The image
$$
                  V=k(\ker j)=k'(\ker j')
$$
is the kernel of projection $Y\to W$. It is large and the $B$-action on it has small image since it acts by permutations on the at most $b$ character coordinates and the $W$ coordinate vanishes. In particular (5) applies.

Pass to $\bar E=E/M$ and its target. The generator lifts already chosen in Section 1 give relator vectors $v\in A^m$, $v'\in (A')^m$ for the $m$ relators of $B$. Any genuine comparison gives an equivariant $\alpha:A\to A'$ with $k'\alpha=k$, and corrections to the target lifts by elements of $\ker j'$. Their images $\omega_i\in V$ must satisfy
$$
            k^m v=(k')^m v'+D_Y\omega .                    \tag{6}
$$
Here $D_Y$ is the change of relator values under additive displacements on the left with the given $B$-action. For a product add the first displacement to the second acted upon by the first factor, and for inversion act by the inverse and negate. These rules also apply to shared words. Solve (6) on $V^s$, where $s$ is the generator count, by integer congruences. Reject inconsistency.

Fix any one solution. Two solutions differ by the generator values of a crossed homomorphism $B\to V$, since the displacement vanishes on all relators and hence their normal closure. By (5) their difference has the form $w-b_i w$. Choose a preimage of $w$ in $\ker j'$ and then in $L'$. Conjugating a genuine comparison by this target element adds exactly that difference to its projected corrections. It preserves (1), the $B$ comparison and all character identifications. Therefore we may adjust the target lifts once by elements above $\ker j'$ realizing the chosen solution, after which all remaining corrections must project into $\ker k'$. We keep the notation $u_i'$ for the adjusted lifts.

This last reduction is the only use of (5). A decision for one arbitrary solution of (6) without an adjustment argument would not suffice.

## 5. Independent local data

Fix $p$ and temporarily suppress its subscript on $K,D,P$. Let $\pi:K\to P$ be the quotient. Use the chosen complement $D$ and take lifts $U_i$ in $E_p$ over the images of the $u_i$ in $\bar E$, requiring them to normalize $D$. This is possible since conjugation preserves the preimage of $D$, and the resulting complements are conjugate by $R_p$. The required element of $R_p$ can be selected by a simultaneous conjugator test there. Do the same on the target. A genuine local comparison induced by a global one may be adjusted by an element of $R_p'$ to preserve the complements. This changes neither the comparison on $\bar E$ nor the action on $N'$ since $M'$ acts trivially on $N'$.

Write $T_d$ for conjugation by $d\in D$ on $K$. This action factors through $k(D)=Y_{p'}$. Indeed an element killed by $k$ acts trivially on $R_p/\Phi(R_p)$ by the character list, and on $P$ since $A$ is abelian. On $K/\Phi(K)$ the simultaneous kernel fixes the image of $R_p$ pointwise and acts trivially modulo that image, so is unitriangular. The kernel on the whole Frattini quotient is a $p$-group by free action on the tuples lifting a basis. The simultaneous kernel inside the coprime image of $D$ is therefore trivial. Name the operators on $K,K'$ for one common generating list of $Y_{p'}$, using any preimages in $D,D'$. This names the full action, even when the chosen preimages do not generate $D$.

Record also $T_i$, conjugation by $U_i$ on $K$, and split
$$
                       r_l(U)=v_l d_l,\qquad v_l\in K,\quad d_l\in D .
$$
Because $r_l(U)$ normalizes $D$ and $K\cap D=1$, we have $v_l\in C_K(D)$. Put
$$
                 I=C_K(D)\cap\ker(k\pi).
$$
It is preserved by the $U_i$, since the $B$-action preserves $\ker k$. For a choice $x\in I^s$ replace $U_i$ by $x_iU_i$ and recompute the operators $T_i(x)$ and $K$ parts $v_l(x)$ of the relators. The $D$ parts do not change. All these groups, intersections and choices are obtained by subgroup tests in generated solvable groups. Word evaluations take place in the known extensions over $J$.

For fixed source and target choices $x,x'$ test the following paired additive diagrams.

* The Lie additive groups of $K,K'$ and their brackets, the abelian groups $P,P'$ and the quotient arrows $\pi,\pi'$.
* The arrows $k|_P,k'|_{P'}$ to $Y_p$, with a generating list of $Y_p$ marked pointwise.
* The named operators of $Y_{p'}$, the $T_i(x)$ and their partners, and the marked elements $v_l(x)$ and their partners.

The groups $K$ have class at most $b<p$, and the shared Lie words give the required operations with polynomial-size tables on additive generators. The quotient arrows and conjugations are additive by functoriality. A comparison induces maps $a:K\to K'$, $\alpha_p:P\to P'$ carrying $I$ onto $I'$ since the full action of $D$ was named.

We need the isomorphisms of these diagrams with source choice $1$ and arbitrary target choice $x'$. To justify Section 2 we specify their action on other choices. If a diagram comparison takes the data at $x$ to the data at $x'$, it also takes the data at $y x$ to the data at $a(y)x'$ for every $y\in I^s$. Indeed the new operators are the old ones composed on the left with conjugation by $y_i$. For a word, the left displacement is a product in $I$ computed by moving the corrections past the original letters using their action on $K$. For inversion the displacement is the inverse transported by the inverse letter. Intertwining the operators and preserving the group law therefore matches the full displacement of each relator. Its $K$ part is multiplied on the left by this displacement. Thus comparisons act exactly by (2), and compose and invert. For identity vertex maps a translation preserving the data must centralize $K$ in each coordinate by the operator equations, hence is central in $I^s$. All hypotheses of the projection lemma hold. It follows that each local test has a signed bit, with no assumption that the extension splits.

## 6. Assembly and necessity

Suppose all local tests succeed. Choose witnesses in the proof with source choices $1$, target choices $x_{i,p}'\in I_p'$, and maps $a_p:K_p\to K_p'$, $\alpha_p:P_p\to P_p'$. The product $\alpha:A\to A'$ of the $\alpha_p$ satisfies $k'\alpha=k$. It is $B$-equivariant by the quotient arrows and the operators of the $U_i$, since conjugation by the correcting elements is trivial on $P_p'$. Put
$$
 y_{i,p}=\pi'(x_{i,p}'),\qquad y_i=\sum_p y_{i,p}\in\ker k'.
$$
We first obtain a comparison $\bar E\to\bar E'$ over $B$ by $\alpha$ and the target lifts $y_i\bar u_i'$. Indeed the conjugation conditions follow from equivariance. The relator equations in $A'$ hold componentwise by projecting the matched $K_p$ parts of the local relators to $P_p'$ and discarding the other components. The $B$-action preserves every primary component so the omitted shifts have no effect on this projection. These are sufficient relations since the kernel relations, conjugations and lifted relators present the extension by the order bound.

Now in $E_p$ use $a_p$ on $K_p$ and $\alpha|_{D_p}$ on the chosen complement. They intertwine the semidirect product actions by the operators named through $Y_{p'}$. For $U_i$ use the target element
$$
             x_{i,p}'\, d_{i,p}'\, U_i',
  \qquad d_{i,p}'\in D_p'\ \text{corresponding to }
                    \sum_{r\ne p} y_{i,r}.
$$
The additional $d_{i,p}'$ lie in $\ker k'$ on the complement, hence centralize $K_p'$. The subgroup $D_p'\cap\ker k'$ containing all of them is normalized by all $U_i'$ and centralized by $D_p'$ and $K_p'$. Thus these factors do not change any conjugation equation on $K_p'$ or the $K_p'$ part of a relator. The conjugations on $D_p$ match by $B$-equivariance and the fact that $x_{i,p}'$ centralizes $D_p'$. The $D_p'$ parts of all relators match by the already constructed comparison of $\bar E,\bar E'$. Hence all defining relations hold and the resulting map of extensions is an isomorphism. Its projection to $\bar E'$ is exactly the same comparison for every prime.

The natural map from $E$ to the fibre product of the $E_p$ over $\bar E$ is injective by intersection of the $M_{p'}$. The fibre product has order $|\bar E|\prod_p |M_p|=|E|$, so it is $E$. The local maps therefore assemble. They preserve (1) since $\alpha$ preserves $j$, the adjusted lifts matched the actions on $N'$ and all remaining corrections project into $\ker k'$. The case $L=1$ needs no fibre product and is decided directly by (1).

Conversely start with a genuine comparison. Its induced map on $A$ gives the paired labels by inverse pullback. Adjust as in Section 4 so all remaining lift corrections project into $\ker k'$. Align the complements independently as in Section 5. In $E_p'$ the ratio of the image of $U_i$ to $U_i'$ lies in $K_p'\rtimes D_p'$ and normalizes $D_p'$. Its $K_p'$ component therefore centralizes $D_p'$ and belongs to $I_p'$ by the primary decomposition of the kernel of $k'$. The $D_p'$ component lies in the kernel of $k'$ and has exactly the harmless effect verified above. This gives the required local diagram comparisons. Thus the procedure tests precisely the proposed labels of actual comparisons.

## 7. Quantifiers and complexity

At fixed $f,d$ the label bijections admitted by this procedure are the exact image of the comparison set under inverse pullback of characters. This is empty or a permutation coset since comparisons compose and invert, including the prescribed actions on $N$ and the given top maps. The signed permutation selector therefore decides existence. No summation over unnormalized label choices is used.

Next the pairs $f,d$ admitting a partner are the restriction and projection of the comparison set carrying $L$ onto $L'$ above $\gamma$. This set is empty or a coset, and so are its fibres and projections. For fixed $d$ use the small-prime solvable comparison test on $N$. Then use the small-prime radical comparison test over $\gamma$ on $B$, with the preceding test as terminal predicate. The adjustments of Section 1 lie in the radical and preserve $\gamma$. This proves the fixed comparison theorem.

All group orders in the kernel arguments have polynomial bit length. Splitting the geometric labels, choosing complements, computing fixed spaces by subgroup selection and solving the additive system (6) use polynomially many calls to fixed procedures with explicit inputs. The signed constructions for local primes are independent, with their bits multiplied using fresh witnesses. The projection lemma adds a bounded number of layers of tests, including the fixed-choice diagrams, centralizer order tests, solvable coset reductions and chain maximum. None of these calls the local existence procedure recursively. A signed computation can guess a polynomial sequence of answer bits, multiplying by an independent gap for each claimed one and its complement for each claimed zero. The first wrong guess on a truthful prefix cancels the branch after summation, even if later calls are outside their promises. Fixed polynomial caps apply on every branch. The permutation and small-comparison tests add only bounded further nesting.

Finally in the model of *Combining large projective factors with arbitrary small-index factors* the quotient comparisons are given by an automorphism of the large projective product and a permutation of the intrinsic small domain. Modulo the large inner group these parameters lie in a polynomial-degree permutation group. Every change of lift by a large inner automorphism is induced by conjugation by an actual target element. Thus the fixed comparison test on one prescribed lift tests the whole projected fibre. The accepted parameters are empty or a coset by projection and are decided by the permutation selector. The bit is independent of the two frames and survives multiplication by their two mass-one distributions. This proves the stated consequence. This lifting step presupposes a model. The [generation and recognition argument](raw.md) separately handles proper generated subgroups of unknown order for the indicated types.
