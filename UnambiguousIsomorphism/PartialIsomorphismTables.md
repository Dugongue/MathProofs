# Unambiguous orbit tables for partially specified isomorphisms

The number of partial isomorphisms can be exponential even after using the symmetries of the target. We give a UP criterion that prunes partial maps and uses both source and target symmetries. We count incidences between successive levels. The parent side gives an exact count. On the child side, guessed subgroups give upper bounds. Coverage makes equality force all stabilizers to be exact and all orbit representatives to be distinct.

## 1. Orbit tables from incidence counts

Let $G$ be a permutation group given by generators. Suppose $Z_0,\dots,Z_d$ are finite $G$-sets, with $Z_0$ a singleton and $d$ polynomial in the input length. Let $E_i\subseteq Z_i\times Z_{i+1}$ be $G$-invariant incidence relations. Assume the following uniform bounds.

* States have polynomial-length encodings, the action is polynomial-time computable, and the root is given.
* For each parent $z$, one can compute its number of children $a(z)$ and a list of actual children meeting every $G_z$-orbit on the children, deterministically in polynomial time. Listing all children suffices.
* For each child $w$, its number $b(w)$ of parents is positive and computable in polynomial time in binary.

**Incidence theorem.** For each fixed polynomial $p$, the condition $|Z_i/G|\le p$ at every level has a UP verifier. The unique successful certificate gives representatives, exact stabilizers, the destination orbit of every listed child of every representative, and a transporter realizing each such transition.

We use the deterministic polynomial-time permutation group operations of [Furst, Hopcroft and Luks](https://doi.org/10.1109/SFCS.1980.34). Encode a subgroup canonically by recording, at level $i$ of the point stabilizer chain, the lexicographically least element fixing all earlier points and taking $i$ to each possible image in increasing order. This table generates the group by successive stripping and can be recomputed from any generators. Indeed to minimize in $uL$ choose the least possible next image using the point orbit in $L$ followed by $u$. Choose a realizing element and pass to the corresponding point stabilizer. Repeat to the last point. The same procedure works after imposing a point image. Require every guessed subgroup table to equal the table recomputed from its entries. Use fixed encodings throughout with no unused choices.

The root has stabilizer $G$. Suppose one level is verified, with representatives $z$ and exact stabilizers $G_z$. Concatenate the child lists of these representatives in table order. Every child orbit occurs since a parent can be moved to its representative and the provided list meets each orbit under its stabilizer.

Guess at most $p$ new representatives $w$, with subgroups $L_w\le G$ whose generators fix $w$. Every child $u$ in the concatenation must be assigned to a row $w$ with a supplied $g\in G$ taking $w$ to $u$. Require that the first appearances of the rows are in table order, that each representative is its first occurring child itself, and that every row occurs. Require $g$ to be the least element of $gL_w$. Finally check
$$
\sum_z [G:G_z]a(z)=\sum_w [G:L_w]b(w).
$$
The left side counts all incidences. The right side is at least that count, since every child orbit is represented and each $L_w$ lies in the true stabilizer. A duplicate row or a proper inclusion would strictly increase the right side, since every $b(w)$ is positive. Equality therefore proves completeness and disjointness and forces $L_w=G_w$. The first-occurrence rule now fixes the rows. The transporters are forced because the maps taking $w$ to $u$ form $gG_w$. Conversely the genuine table passes. Induction proves the theorem, including levels with no states. All integers have polynomial bit length by the bounds on state encodings and permutation degree.

This argument adapts the counting approach for double cosets to changing sets of states. It requires no orbit-membership algorithm on the states themselves. For comparison see [McKay's isomorph-free generation method](https://doi.org/10.1006/jagm.1997.0898).

## 2. A graph criterion with pruning on both sides

Use finite graphs with ordered vertex colors and a label on each ordered pair, allowing a special label for nonedges. For a tuple $u=(u_1,\ldots,u_j)$ of distinct vertices of $X$, define its profile to consist of the vertex colors and induced label table in tuple order together with a multiset. For each vertex $v$ put into this multiset its color and the list
$$
\left(\mathbf 1_{v=u_i},\ X(v,u_i),\ X(u_i,v)\right)_{i=1}^j .
$$
The multiset is a Venn diagram with multiplicities, represented by its occupied rows. It has polynomial size even at full length. Equality of profiles is preserved by simultaneous reordering and deletion. One may use any polynomial-time profile with these properties, invariant under isomorphisms and containing the induced table and colors.

Take $X,Y$ of equal order with matching vertex color sizes. Group consecutive colors into ordered stages. At level $j$ take all supports of size $j$ consisting of all vertices of earlier stages and an arbitrary subset of the current stage. Use the same rule in the target. A state at level $j>0$ is a bijection between such supports preserving the profile, meaning equality for an enumeration and its image. Use the empty map as root. A child adds one matched pair. Each nonempty state has as many parents as the number of selected vertices in its last occupied stage, since color preservation permits deletion of any such pair. Each parent has at most $|X|^2$ children to test. At full size the states are exactly the isomorphisms.

Let $H_X=\operatorname{Aut}(X)$ and $H_Y=\operatorname{Aut}(Y)$. Their product acts on partial maps by $(h,k)f=kfh^{-1}$. Let $w_j(X,Y)$ count the orbits of states and put
$$
w(X)=\max_j w_j(X,X).
$$

**Graph theorem.** For a fixed profile, a polynomial-time stage rule depending only on the colors and their sizes, and fixed polynomial $p$, the following are total languages in UP.

1. $w(X)\le p(|X|)$.
2. $w(X)\le p(|X|)$ and $X\cong Y$.
3. $w(X)\le p(|X|)$, $w(Y)\le p(|Y|)$ and $X\not\cong Y$.

Guess a canonically encoded subgroup $H\le H_X$ and check its generators directly. Apply the incidence theorem to the self-comparison with group $H\times H$. Require just one orbit at full size. The orbit of the identity map there is exactly $H$, forcing $H=H_X$. Conversely the true candidate passes exactly under the width bound. This proves the first assertion. For the second also guess an isomorphism and check that it is the least element of its coset modulo $H_X$ on the right. This selects exactly one on positives.

For the third assertion certify both true groups. Mismatched orders or color sizes decide nonisomorphism after the individual checks. Otherwise for $j>0$ take all orderings of admissible supports in $X$, modulo $H_X$, to obtain a set $U_X$. The group $S_j$ acts by permuting positions and every element of $U_X$ has a profile. Define $U_Y$ similarly. Then $w_j(X,Y)$ counts the orbits under simultaneous position permutations of equal-profile pairs in $U_X\times U_Y$. Such a pair describes a partial map up to the two automorphism actions, and the choice of ordering is precisely the remaining position symmetry.

For $\pi\in S_j$ let $f_X(\pi,c)$ count the fixed elements of $U_X$ of profile $c$. Burnside's lemma and Cauchy-Schwarz give
$$
w_j(X,Y)
=\frac1{j!}\sum_{\pi,c} f_X(\pi,c) f_Y(\pi,c)
\le \sqrt{w_j(X,X)w_j(Y,Y)}.
$$
At the root the same inequality is immediate. Thus a cross table fits the same bound. Certify it by the incidence theorem and require the last level to be empty. The displayed sum is used only in the proof, with no enumeration of position permutations by the verifier.

For the first two assertions one may instead prescribe a fixed source order, using single source prefixes and arbitrary images. Use the trivial group on the source and $H$ on the target. There is one permitted deletion for each nonempty state. More generally one can choose a source filtration from the candidate $H$ by a deterministic polynomial rule and use any efficiently given subgroup of $H$ preserving it, provided the incidence and full-map requirements above hold for every checked candidate. The identity orbit at the endpoint is still $H$. This flexibility allows fixed prefixes where there would be too many support orbits. The cross bound above uses the symmetric choice of support families.

## 3. A separation of counting parameters

For $m\ge 2$ use three sets $A,B,C$ of $m$ centers each, all of one vertex color. Attach a distinct intermediate vertex to each center, with all intermediates of a second color. Add three markers of three further individual colors. Each intermediate is adjacent to its own center and to the marker of that center's set. There are no other edges. Use the stages consisting of the centers, then the three markers in order, then the intermediates.

The group $H_X$ is $S_m^3$ acting simultaneously on the centers and their corresponding intermediates. In the center stage the profile permits every partial bijection of centers, since the intermediate neighbors are distinct and have a common color. Under the two group actions the nine counts of source and target set pairs classify these maps, giving at most $(m+1)^9$ orbits. This bound still holds during the marker stages as the markers have forced images and the profile test is invariant. Once all markers are selected, the common-neighbor counts of centers and markers force preservation of $A,B,C$. The center bijection can then be normalized to the identity. Each added intermediate has a forced image, and simultaneous permutations on both sides leave only the three numbers of chosen intermediates in the respective sets. Hence $w(X)$ is polynomial.

In contrast, take an ordered prefix consisting of all of $A$ and use only target symmetries. The maps sending a chosen $\lfloor m/2\rfloor$ positions to $B$ and the rest to $C$ give at least $\binom m{\lfloor m/2\rfloor}$ surviving orbits. Even with this source support fixed there is an exponential difference.

There is also a difference from a table on all permutations with no pruning. In the full color group $K=S_{3m}\times S_{3m}$ identify the two domains using the center-intermediate matching. For $(a,b)\in K$ the cycle type of $a^{-1}b$ is constant on each $H_X$ double coset and every type occurs. The number of types is superpolynomial. Any subset of $2,3,\ldots,\lfloor\sqrt{3m}\rfloor$ can occur as the nontrivial cycle lengths by using fixed points for the rest. These examples separate the parameters and do not imply computational hardness for this graph family.

## 4. A criterion for groups given by multiplication tables

For a finite group $D$ in Cayley-table form choose a deterministic generating sequence by repeatedly adjoining the first element outside the generated subgroup. Let $D_i$ be the successive subgroups from $1$ to $D$. Define
$$
u(D)=\max_i |\operatorname{Emb}(D_i,D)/\operatorname{Aut}(D)|,
$$
where embeddings are injective homomorphisms and automorphisms act by postcomposition.

The source condition $u(D)\le p(|D|)$ and its conjunction with isomorphism to another input group are in UP. Use the embeddings as states. Restriction gives one parent. The image of the next generator has at most $|D|$ choices, and extending by the multiplication table forces the image of each generated element. One can propagate products and check consistency, injectivity and all multiplication equations in polynomial time. At the last level there is one orbit under the guessed subgroup of automorphisms exactly when that subgroup is full. The same normalization of an isomorphism as above then works. For elementary abelian groups every embedding of a subspace extends by basis completion, so the width is one even for unbounded generator rank.

The graph and group criteria are sufficient conditions. No polynomial bound on their widths for all inputs is asserted. For a different approach to validating a full graph automorphism group, see [Drecun's Nullstellensatz certificates](https://arxiv.org/abs/2610.28928). The distinction relevant to UP here is the uniqueness of the complete accepted record, including every auxiliary subgroup.
