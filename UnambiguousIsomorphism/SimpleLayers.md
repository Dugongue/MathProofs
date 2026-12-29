# Removing successive nonabelian socles from graph comparisons

Write $D(H)=\operatorname{Soc}(H)'$ for the derived group of the socle of a finite group. It is the product of all nonabelian minimal normal subgroups, and is itself a direct product of nonabelian simple groups. Starting with $H_0=H$ form
$$
 N_j=D(H_j),\qquad H_{j+1}=H_j/N_j
$$
as long as $N_j\ne1$.

**Theorem.** Suppose the full automorphism groups of two graphs are given by generators. There is a deterministic polynomial-time reduction to comparison of two graphs with their full groups given, in which every minimal normal subgroup of each output group is abelian. For inputs reaching the same number of stages the output groups are the corresponding final quotients above. Isomorphisms of the outputs are exactly the isomorphisms of the inputs modulo the removed subgroup. They can be lifted in polynomial time. Different numbers of stages already certify nonisomorphism.

In particular if the input groups have no abelian composition factors, the outputs are rigid. There is no bound on the number of successive nonabelian layers. The result also applies to fixed-arity relational structures. The proofs of the group algorithms and bounds used here rely on the classification of finite simple groups.

We first describe one step for any specified normal product of nonabelian simple groups. Even when the product has very large order, the overhead at a point is governed by the **outer** automorphism groups of just the factors moving that point. The main issue with iteration is that later layers may act on the new data without moving the underlying point orbits. Section 5 controls this effect over the entire sequence.

## 1. Orientations of simple factors

Let $X$ have domain $\Omega$. Take a subgroup of its automorphism group
$$
 N=\prod_{i\in I} S_i
$$
where all $S_i$ are nonabelian simple. The $S_i$ are the minimal normal subgroups of $N$ and so are intrinsic as a family. Use a common group $T$ for each abstract isomorphism type occurring on either side of the comparison, denoted $T_i$ for the type at $i$. Choose generators of $\operatorname{Aut}(T)$ in common for that type. All operations use a consistent convention of left actions. Write $c_g$ for conjugation $h\mapsto ghg^{-1}$.

Define an orientation of $S_i$ to be an isomorphism $\phi_i:S_i\to T_i$ modulo precomposition with inner automorphisms. Its set $B_i$ has size
$$
 w_i=|\operatorname{Out}(S_i)|.
$$
Postcomposition by $\operatorname{Aut}(T_i)$ acts transitively on $B_i$. For a point $x$ write $I(x)$ for its active factors, those not fixing $x$. This set is constant on the $N$-orbit of $x$ by normality of each $S_i$ in $N$.

Use two sorts of vertices in the new structure.

* Take the disjoint union of the $B_i$, with types as colors and a binary relation specifying membership in the same $B_i$. For each named automorphism generator of a type, record its action by postcomposition on the corresponding orientation sets.
* Take the classes
$$
              [x,(\phi_i)_{i\in I(x)}]
$$
under the action of $h=(h_i)\in N$ given by
$$
              x\mapsto hx,\qquad \phi_i\mapsto\phi_i c_{h_i}^{-1}.
$$
Here the $\phi_i$ are actual isomorphisms. Link such a vertex to each of the orientations $[\phi_i]\in B_i$.

Call the second sort decorated points. For a fixed choice of actual representatives of the indicated orientations, a decorated point specifies a unique original point. Indeed representatives can be changed independently using the $h_i$, and each required $h_i$ is unique by centerlessness. Inactive factors fix the point. In particular an $N$-orbit $O$ contributes precisely
$$
                    |O|\prod_{i\in I(O)} w_i \tag{1}
$$
decorated points. Taking representatives for every orientation once, the domain of the second sort can be written as pairs $(x,\beta)$ with $\beta\in\prod_{i\in I(x)} B_i$. This is a storage convention only.

Two further kinds of relations complete the construction.

1. For a named generator $u$ of $\operatorname{Aut}(T_i)$, use a ternary relation on $(b,v,v')$. Here $v$ is a decorated point linked to $b=[\phi_i]\in B_i$ and $v'$ is obtained by postcomposing its $\phi_i$ by $u$ while leaving $x$ and all other maps unchanged. This is well-defined since it commutes with the action defining the classes. The argument $b$ identifies the factor even when many of the same type act. The inverse relation implements $u^{-1}$, with the new orientation obtained by postcomposition. Thus comparisons respect these operations for every automorphism of the model.
2. For each old relation use the same arity on decorated points. Require agreement of the orientations wherever their active sets overlap. With this agreement take common actual representatives on all shared factors and test the old relation on the resulting points. Changing the representatives acts on the tuple by one element of $N$, so the test is well-defined.

Use fresh names to separate the new relations and sorts from inherited relations. Relations have arity at most the larger of three and the initial arity. No incidence vertices are needed between steps.

## 2. Exactness

Isomorphisms of the old structures conjugating the specified $N$ to its counterpart $N'$ induce comparisons of the new structures. An old isomorphism $f$ gives an index correspondence $i\mapsto i'$ and isomorphisms $\alpha_i:S_i\to S'_{i'}$ by conjugation. It sends $x$ to $f(x)$ and $\phi_i$ to $\phi_i\alpha_i^{-1}$.

Conversely let $\psi$ be a comparison of the new structures. It identifies the orientation sets, respecting their types. For the proof and for lifting, choose one orientation per factor and an actual representative $\phi_i$. On the other side take representatives $\phi'_{i'}$ of the images. Consider the decorated points using only these chosen orientations. On each side they correspond bijectively to all old points, including those fixed by $N$. The correspondence $\psi$ thus gives a bijection $f$ of the old domains preserving and reflecting every old relation.

This bijection conjugates the factors according to
$$
                   \alpha_i=(\phi'_{i'})^{-1}\phi_i .
$$
Indeed postcomposition by $c_t$ on the $i$th map of a decorated point with these representatives preserves its orientations and has the effect of acting on its old point by $\phi_i^{-1}(t)$. This is immediate from the defining action on the representatives. The ternary relations transport this action to the same $t\in T_i$ on the target. Inactive factors fix the point on both sides. Thus $f$ induces $\psi$ on the chosen orientations and decorated points and agrees with it everywhere by the postcomposition operations, since each orientation set is transitive and factors can be changed one at a time.

Elements of $N$ act trivially on the new structure. Conversely a self-map inducing the identity on it must fix the factor indices and act by an inner automorphism on each factor, since it fixes the orientations. Compose with one element of $N$ to remove all these inner automorphisms. The map now fixes the actual representatives, and fixing the decorated points forces it to be the identity on the old points. This proves that the kernel is exactly $N$.

Consequently for $H=\operatorname{Aut}(X)$ and $N=D(H)$, the new full group is $H/N$, with generators given by inducing the old generators. All old comparisons conjugate the chosen subgroups because the construction of $D$ is characteristic. The same argument applies to any family of normal products transported by the old comparisons.

## 3. Simple group operations

Here are details on the polynomial cost of the group data. Take $m$ to be the maximum of the two current degrees and $2$. We use standard [permutation group operations](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0), keeping generator images and lifting along specified homomorphisms by joint actions. The socle and derived group are available by [Kantor and Luks, P14–P15](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf#page=4). To extract the individual simple factors one may use [Wilson, Theorem 1.1](https://arxiv.org/pdf/1005.0548#page=2). Normal subgroups of a product of nonabelian simple groups are products of its factors, by taking commutators in each coordinate.

We spell out how to choose identifications to common models.

* For factors of order at most $m^8$, list the elements. A nonabelian finite simple group admits a generating pair, for instance by [Kantor, Lubotzky and Shalev](https://doi.org/10.1016/j.jalgebra.2011.09.022). Trying pairs therefore finds generators and then tests isomorphism and finds an explicit map by propagation from their images. One instance per type suffices as common model.
* For larger factors pass to a nontrivial orbit and a primitive quotient of it. This gives a faithful action by simplicity. A maximal proper invariant partition is obtained by successively adjoining identifications of points and closing under the group whenever the closure remains proper. The order still exceeds the eighth power of the new degree. Use the natural representation of [Kantor, Luks and Mark, Theorem 6.2 and Lemmas 6.3–6.6](https://darkwing.uoregon.edu/~kantor/PAPERS/klmFINAL.pdf#page=35). It gives the alternating action or a classical action on projective points with the underlying space and form when applicable. If a classical representation obtained has dimension at most eight, treat its entire type by the preceding enumeration as well. The order is at most $|V|^8$ on the natural vector space $V$, whose vectors can all be listed in polynomial time by the cited construction. Treat bounded alternating degrees the same way. Use the simple group names of [Kantor and Luks, P12](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf#page=4). In the remaining dimensions matching classical types have the same natural parameters, with the usual identification of odd-dimensional orthogonal and symplectic types in even characteristic. In that case passing to the quotient by the polar radical gives the symplectic representation. For matching types identify the letter sets, or identify the fields and match the forms up to scalar in standard bases. All vectors can be listed in polynomial time by the cited natural representation bounds. Field identifications can be found by matching a field generator to a root of its minimal polynomial. For forms use hyperbolic pairs successively, then match the bounded-dimensional anisotropic parts by trying bases, allowing the possible scalar multipliers. These identifications conjugate the natural groups and give explicit isomorphisms on generators by the faithful actions.

For a common model, generators of its automorphism group, representatives modulo inner automorphisms and constructive inner membership are available by [Luks and Miyazaki, Proposition 3.18 and the discussion preceding Corollary 3.19](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=16). The last operation supplies the conjugating group element. These facts suffice for the action on each $B_i$ and the ternary relations. For example if $u\phi_i=\widetilde\phi_i c_g$ for the selected representative $\widetilde\phi_i$ of the new orientation, the new decorated point is stored with old point $gx$. The same operations induce permutations on the new structure from generators normalizing $N$. Thus the step takes polynomial time in the old and new domain sizes and the explicit relation data. No simultaneous splitting of the outer automorphism sequences is assumed.

## 4. The cost of moving a point

All logarithms are binary. Write $\mu(S)$ for the smallest index of a proper subgroup of a nonabelian simple group $S$, and $w(S)=|\operatorname{Out}(S)|$. By [Guralnick, Maróti and Pyber, Lemma 7.7](https://www.renyi.hu/~maroti/pyber19.pdf#page=18),
$$
                 w(S)\le 3\log\mu(S).
$$

**Index bound.** If a product $N$ as in Section 1 acts on a point with stabilizer $K$, its active set $E$ satisfies
$$
                \prod_{i\in E}\mu(S_i)\ \le\ [N:K]^2. \tag{2}
$$

Discard inactive factors, which are contained in $K$. Partition the rest into $P$ with proper projection of $K$ to $S_i$ and $F$ with full projection. Write $N_P,N_F$ for the corresponding products. The projection of $K$ to $N_P$ has index at least $\prod_{i\in P}\mu(S_i)$. The projection to $N_F$ is a subdirect product of simple groups. It is a product of diagonal copies on disjoint subsets, allowing identifications by isomorphisms of the factors.

For the last assertion, induct by removing one coordinate. The projection kernel is normal in the last simple factor, so either that factor is independent or its coordinate comes from a surjective homomorphism of the preceding product. Such a map uses just one of the simple direct factors by commutation and simplicity.

Now $K\cap N_F$ is normal in the projection to $N_F$ and so is a product of some of its diagonal copies. No singleton copy can occur in this kernel because all indices retained are active. Hence $|K\cap N_F|\le |N_F|^{1/2}$. The identity
$$
 [N:K]=[N_P : \pi_P K]\,[N_F:K\cap N_F]
$$
proves (2). In particular both $|E|$ and $\sum_{i\in E}\log w_i$ are $O(\log[N:K])$. This gives polynomial overhead for a single step by (1).

We will use a group parameter to account for actions on the extra data. For a finite group $L$ put
$$
 a(L)=\sum_S \log w(S),\qquad \nu(L)=\max_{R\le L} a(R)
$$
where the sum runs over nonabelian composition factors with multiplicity. Only bounds on these parameters will be needed, with no need to find maximizing subgroups. The function $a$ is additive in extensions and $a(L)\le C\log|L|$ for an absolute $C$. For $M\triangleleft L$ one has
$$
 a(M)+\nu(L/M)\ \le\ \nu(L)\ \le\ \nu(M)+\nu(L/M). \tag{3}
$$
The lower bound uses the full preimage of a maximizing subgroup in the quotient. The upper bound uses the intersection and image of a maximizing subgroup of $L$. In particular $\nu$ does not increase on taking subgroups or quotients.

Also $\nu(\operatorname{Sym}(d))=O(d)$. For $d\ge1$ bound $a(R)$ by $C'(d-1)$ for all groups of degree $d$, increasing the absolute constant as necessary. In the primitive case groups containing the alternating group in degree at least five contribute at most $\log(3\log d)$. Other primitive groups have order at most $2^{O(d)}$ by [Maróti, Theorem 1.1](https://users.renyi.hu/~maroti/primitive.pdf). Indeed in the product alternative the degree is $\binom{m}{h}^r$ and one can take $1\le h\le m/2$, excluding $r=h=1$ here. Thus $m=O(\sqrt d)$ and $r=O(\log d)$, so $(m!)^r r!$ satisfies the bound. Intransitive groups are handled by one orbit and the kernel on the rest. For $u$ blocks of size $v$ use the group on the blocks and successively the kernel actions on individual blocks, giving $(u-1)+u(v-1)=d-1$ in the induction. Degree one is immediate. In particular for any product of $e$ simple factors as above the outer automorphism group has $\nu=O(e)$, since it acts on their indices with kernel the product of their solvable outer automorphism groups by the Schreier conjecture. The case $e=0$ contributes zero.

## 5. Why repeated removal stays polynomial

We work with a single starting group $H$ on a finite domain. The argument allows any sequence of normal products of nonabelian simple groups in successive quotients, and uses only the induced permutation actions of those quotients on the new structures. Put $U_0=1$ and let $U_{j+1}$ be the preimage of $N_j$ in $H$, so $H_j=H/U_j$.

Every decorated point at step $j+1$ comes from an orbit of old points at step $j$. For counting, regard each new orientation vertex as starting a separate family of descendants along with its orbit under the current group. We first analyze descendants of the initial domain. Exactly the same argument applies to any such family starting later, resetting the group and domain to the acting quotient and the chosen invariant subset. Faithfulness on the subset is unnecessary.

The descendants at step $j$ have a natural equivariant projection to the set of $U_j$-orbits on the starting domain. At step zero use the identity. Passing to an $N_j$-orbit of descendants maps their projections into one $U_{j+1}$-orbit, giving the next projection. The additional orientation choices do not change it. Follow a chain of points $x_j$ in which each $x_{j+1}$ is represented by $x_j$ with some orientations. Write
$$
 B^{(j)}=U_j x_0,\qquad
 F_j=\{\text{all descendants projecting to }B^{(j)}\},\qquad
 P_j=(H_j)_{B^{(j)}} .
$$
Here $P_j$ is the stabilizer of the block in the quotient action. Let $M_j$ be its permutation image on $F_j$. Initially $F_0=\{x_0\}$ and $\nu(M_0)=0$.

At step $j$ write $N=N_j$ and split its simple factors into two sets.

* The **external** set $E$ consists of factors moving the block $B^{(j)}$ in the quotient action.
* The remaining **internal** factors stabilize that block. Of these let $I$ consist of those acting nontrivially somewhere on $F_j$.

Write $N_E$ for the product over $E$, and similarly for other sets. The subgroup $K=N\cap P_j$ is the product of all internal factors and $L=K\cap N_E$. Put
$$
 k=[N:K]=[N_E:L]=|B^{(j+1)}|/|B^{(j)}|.
$$
The equality of the block sizes in the ratio follows from normality of $U_j$ in $U_{j+1}$. By (2) in the block action,
$$
           |E|+\sum_{i\in E}\log w_i=O(\log k).
$$
The set $E$ is preserved by conjugation by $P_j$, as are the internal factors collectively. All factors moving $x_j$ belong to $E\cup I$.

**Claim.** With an absolute constant $C_1$,
$$
        \nu(M_{j+1})+\sum_{i\in I}\log w_i
             \le \nu(M_j)+C_1\log k. \tag{4}
$$

First, $M_{j+1}$ is the image of $P_j$ on $F_{j+1}$. Indeed any element preserving $B^{(j+1)}$ can be adjusted by $N$ to preserve $B^{(j)}$, without changing the action on the next structure. Likewise every element of $F_{j+1}$ has a representative over a point of $F_j$.

Let $P^0=C_{P_j}(N_E)$, the subgroup centralizing the external product. Then
$$
                        \nu(P_j/(P^0L))=O(\log k).
$$
To see this, look at the conjugation image in $\operatorname{Aut}(N_E)$. Its projection to the outer group has parameter $O(|E|)$ by Section 4. Its inner part comes from the normalizer of $L$ in $N_E$, since $P_j$ preserves $L$. The image contains the inner automorphisms by $L$, since $L\le P_j$. Modulo these, the inner part has order at most $[N_E:L]=k$. Now use (3) and the logarithmic order bound for $\nu$.

Write $M^0$ for the image of $P^0$ on $F_j$, and $M^+$ for its image on $F_{j+1}$. The latter is also the image of $P^0L$, since $L\le N$ acts trivially after the step. We show that $M^+$ is a quotient of $M^0$ killing a normal subgroup isomorphic to $N_I$.

Indeed $N_I\le P^0$ and it acts faithfully on $F_j$. The kernel there is normal in the product and contains no single factor, hence is trivial. Also $P_j$ preserves $I$ since it permutes the internal factors and preserves $F_j$. Suppose $g\in P^0$ acts trivially on $F_j$. Then $g$ centralizes $N_I$ by faithfulness of this product on $F_j$, and centralizes $N_E$ by definition. At every $y\in F_j$ it therefore fixes $y$ and all actual isomorphisms on its active factors. So it fixes every decoration over $F_j$. By the representative statement above it fixes all of $F_{j+1}$. This proves the factorization through $M^0$. The image there of $N_I$ is normal and is killed on the next step, since it comes from $N$.

It follows from (3) that
$$
 \nu(M^+)+a(N_I)\le \nu(M^0)\le\nu(M_j).
$$
Finally $M_{j+1}/M^+$ is a quotient of $P_j/(P^0L)$, so (3) gives (4).

Summing (4) and using the external bound, the sum of $\log w_i$ over the active factors of the $x_j$ at all steps is $O(\log d)$, where $d$ is the size of the starting domain of this family. Indeed the block size ratios telescope to at most $d$. Hence the product of the expansion factors in (1) along any such chain is polynomial in $d$.

For the count, fix actual representatives for each orientation on that step. The storage convention now assigns to each decorated point one actual parent, and each parent has precisely $\prod_{i\in I(x_j)} w_i$ children. For a fixed starting point give each child an equal share of the weight of its parent, starting at weight one. At every depth each descendant has weight at least the inverse polynomial just proved, and the total weight is one. Thus the whole family contributes polynomially many points at every step.

New orientation vertices also have polynomial total starting size in the original degree $n$. Each removed simple factor is a composition factor of the initial group, so has a faithful permutation representation of degree at most $n$ by [Kantor and Luks, P10(iii)](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf#page=4). Each $w_i$ is therefore $O(\log(n+1))$. The total number of removed simple factors and the number of steps are at most $\log|H|\le\log(n!)$. At each step all newly created orientations together form an invariant starting subset. Applying the family bound to each such subset proves a polynomial bound on the total degree throughout. Empty domains or empty subsets can simply be omitted in these estimates.

The number of relation names increases additively by polynomially many at each step, and the arity remains bounded. Use fresh consecutive names in a shared alphabet. The explicit relation lists therefore have polynomial size. Generator lists can be shortened by discarding each generator already generated by its predecessors. This proves the polynomial complexity of the entire iteration.

## 6. Consequences and range

Iterate Sections 1–3 on the two structures with the given full groups. Stop when $D=1$. A discrepancy in the number of stages is a certificate of nonisomorphism since the removed groups are characteristic at each step. Use any fixed nonisomorphic rigid pair in that case. Otherwise each step gives all comparisons modulo the removed subgroup. Choosing representatives as in Section 2 recovers a map at the preceding step. Thus the full composite gives all original comparisons modulo $U_j$ at stage $j$.

At the end encode bounded-arity relations by vertices for distinct records with typed incidences at each argument position. Separate the sorts and relation names by colors. The images of the auxiliary vertices are determined by the domain map. For polynomially many colors indexed from zero one can attach three pendant paths of lengths $1,2,3+c$ to each vertex of color $c$. The old vertices are the ones of degree at least three and all extensions are unique. These encodings preserve the exact groups and allow direct extension of generators. This proves the theorem.

If there are no abelian composition factors, then every nontrivial quotient still has a nonabelian minimal normal subgroup. The iteration must therefore reach the trivial group. For example fix a nonabelian simple group $S$ and use as points the words of length $d$ over $S$. Label an ordered pair of distinct words by
$$
                  (i,x_i^{-1}y_i)
$$
at their first differing position $i$, with a separate diagonal label. The group acts on the first letter by a left translation and on every suffix set independently by a copy of the shorter-word group. This follows by preserving the equal-first-letter partition and then the first-difference labels. The group is an iterated imprimitive wreath product of regular copies of $S$.

The bottom product of copies acting independently on the final letters is minimal normal by transitivity on prefixes and the description of normal subgroups of a direct product of nonabelian simple groups. Its centralizer in the whole group is trivial, since centralizing it fixes all the prefixes and each bottom action is centerless. Hence it is the unique minimal normal subgroup. Factoring it out leaves the shorter-word group. Exactly $d$ steps are needed, and a base needs at least $|S|^{d-1}$ points because each last-letter fiber must be met.

Finally, let **Given** ask for nonisomorphism under the promise that both supplied groups are the full automorphism groups. Let **Restricted Given** additionally promise that every minimal normal subgroup of each given group is abelian. For each $\mathcal C\in\{\mathsf P,\mathsf{NP},\mathsf{UP}\}$,
$$
 \mathrm{GNI}\in\mathcal C
 \quad\Longleftrightarrow\quad
 \text{Restricted Given belongs to promise-}\mathcal C .
$$
Indeed Given reduces to Restricted Given by the theorem, and the [maximum-orbit equivalence](MaximumOrbits.md) applies to Given. The reverse reduction to ordinary graph nonisomorphism forgets the group data. With a UP verifier the reduction uses no guesses for group or model identifications. All arbitrary choices in the construction can be made deterministically.

The restriction on the remaining groups is weaker than solvability. For instance the affine group on $\mathbb F_2^r$ has the translations as its unique minimal normal subgroup, since they form an irreducible module and their centralizer is the translation group itself. It has a nonsolvable quotient for $r\ge3$. The reduction leaves these groups, as well as rigid inputs, and does not establish GNI or GI in UP.
