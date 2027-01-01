# Covering unknown overgroups of primitive actions

Fix $d\ge5$. Let $\Gamma_d$ be the class of groups whose nonabelian composition factors embed in the symmetric group $S_d$. Cyclic factors are unrestricted. The class is closed under subquotients, direct products and extensions. For the subgroup assertion, a simple quotient of a subgroup of $S_d$ embeds in $S_d$. Indeed, restrict the quotient map to a minimal subgroup still surjecting. In this subgroup the stabilizer of a moved point has proper image of index at most $d$, giving a faithful coset action of the simple quotient.

A list of overgroups **covers** a family when each group in the family is contained in some entry. The entries may be larger.

## 1. Position sets

**Lemma 1.** Fix $b\ge1$. Given a permutation group $P$ with at most $b$ orbits on $t\ge1$ points, a list of overgroups of $P$ in $\Gamma_d$ covering **all** $J\ge P$ in $\Gamma_d$ can be constructed deterministically in
$$
                 2^{O_{b,d}(\log^3(t+2))}
$$
time times a polynomial in the input length. Each list member has order $2^{O_d(t)}$. In particular this is polynomial work in a parameter $m$ when $t=O(\log m)$ and the given data have polynomial size in $m$.

**Proof.** Use the [Babai–Cameron–Pálfy primitive order bound](https://doi.org/10.1016/0021-8693(82)90323-4). There is a constant $c=c(d)$ such that a primitive member of $\Gamma_d$ of degree $h$ has order at most $h^c$. For standard polynomial-time permutation group operations see [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf).

### Primitive models

List, up to permutation isomorphism with repetitions, the primitive actions of members of $\Gamma_d$ of degree $h\ge2$. This costs $2^{O_d(\log^3(h+2))}$.

Build tables up to order $M=h^c$ by successive extensions along composition series. The possible nonabelian simple quotients form a fixed finite list obtained from subgroups of $S_d$. At each step a current group $L$ has a generating set of size at most $\log_2 M$, found by adjoining elements outside the generated subgroup. List its automorphisms by trying generator images and propagating in the table, at cost $M^{O(\log M)}$.

* For a nonabelian simple quotient choose lifts $x_i$, one for each quotient element $i$, with $x_1=1$. Try their conjugations on $L$ and all offsets $x_i x_j x_{ij}^{-1}\in L$. These determine products in coordinates $u x_i$, $u\in L$.
* For a quotient of prime order $p\le M$ use one lift $x$ of a generator. Its conjugation on $L$ and the choice $x^p\in L$ determine products in coordinates $u x^j$, $0\le j<p$.

Check the group axioms, the embedded copy of $L$ and the quotient in the resulting table. Each step costs $M^{O_d(\log M)}$ per current table. There are at most $\log_2 M$ steps on a path. All groups needed occur by using their actual lifts. Try all subgroups of index $h$ by at most $\log_2 M$ generators, keeping the faithful primitive coset actions. This proves the bound.

### Placing the models

Suppose a prescribed group $R$ on $h$ points has at most $b$ orbits. For a fixed model $L$ as above we can list **all** bijections $\phi$ from these points to the model with $\phi R\phi^{-1}\le L$ in $2^{O_{b,d}(\log^2(h+2))}$ times polynomial input cost.

First find $O_b(\log(h+2))$ elements of $R$ generating a subgroup with the same orbits. For one orbit of size $u$, let $S$ be the current generated orbit of a chosen point, of size $v$. The average of $|S\cap gS|$ over $R$ is $v^2/u$. Fix point images successively inside the current coset, each time choosing a next image with conditional mean at most the present one. The mean is a sum over $S$ of probabilities of membership in $S$, obtained from translated point orbits of the remaining subgroup. Adjoining the selected $g$ increases $v$ to at least $2v-v^2/u$. This gives growth by a factor at least $3/2$ up to half the orbit, then at least halves the deficit. Repeat for the boundedly many orbits.

Try the images by conjugation of these elements in $L$, and one point image per orbit. Propagation forces the bijection. Test bijectivity and the full containment. The number of trials is at most $|L|^{O_b(\log(h+2))} h^b$, as claimed.

### The hierarchy

Try all groupings of the at most $b$ orbits of $P$ into the orbits of a prospective $J$. We allow independence on these larger orbits, taking the direct product of the resulting groups. Work on one such orbit $Y$ of size $u\ge2$, treating singleton orbits trivially. In the proof, choose a saturated chain of $J$-invariant partitions of $Y$ from the universal to the discrete partition. Each step gives a common number $h\ge2$ of children per parent. Each setwise parent stabilizer induces a primitive group on its children. Transitivity there follows from transitivity on $Y$. A proper nontrivial invariant partition of the children would transport to all parents, contradicting saturation. The product of the successive $h$ is $u$.

All partitions in the chain are invariant under $P$. List all $P$-invariant partitions of $Y$ as follows. On each individual $P$-orbit a partition is determined by a subgroup between a point stabilizer and the acting group. At most $\log_2 t$ cosets of the point stabilizer suffice to generate that subgroup together with the stabilizer, since successive adjunctions at least double the order. Enumerate those cosets and take the resulting block systems. Across two orbits, an invariant equivalence either identifies no classes or pairs their restricted classes by an equivariant bijection. Such a bijection is determined by one class image by transitivity. Try these choices for each orbit pair and check consistency. This costs $2^{O_b(\log^2(t+2))}$. Thus trying all chains of length at most $\log_2 t$ costs $2^{O_b(\log^3(t+2))}$. Retain only strict chains with uniform branching at each level.

At any level there are at most $b$ orbits of $P$ on the parents. At each representative parent $B$ the group $P_B$ induces at most $b$ orbits on its children. Indeed two children meeting the same $P$-orbit of leaves are carried to one another by a permutation fixing $B$ setwise. Try a common primitive model of degree $h$ for this level, then the placements just proved for each representative. Transport the placements to the other parents by fixed elements of $P$. In the required trial the common model is the action of the stabilizer in $J$ of one reference parent. Its identifications at the representative parents exist by transports in $J$. Transporting further by $P\le J$ has the effect that the local map of **every** $g\in J$ from a parent to its image is in this common model. Composing with the transports closes that map up at the reference parent.

Allow every tree permutation whose local maps lie in the chosen models. This is an iterated wreath product on the leaves, generated by the local generators at each parent acting with the remaining path labels unchanged. It is in $\Gamma_d$. Check containment of the given group. The preceding argument proves coverage. If level $i$ branches by $h_i$, the logarithm of the number of trials across the levels is
$$
        O_{b,d}\left(\sum_i \log^3 h_i\right)=O_{b,d}(\log^3 u).
$$
For the **order** of the resulting group let $a_i$ denote the number of parents at that level. Its base-two logarithm is at most
$$
          c\sum_i a_i\log_2 h_i\ \le\ c\sum_i a_i(h_i-1)=c(u-1).
$$
The sum telescopes. Combining the at most $b$ orbits gives all claims. $\square$

## 2. Nonaffine primitive input

**Theorem 2.** Given a nonaffine primitive permutation group $H\in\Gamma_d$ of degree $m$, one can deterministically list in polynomial time overgroups of $H$ in $\Gamma_D$, where $D=d!$, covering every overgroup $J\ge H$ in $\Gamma_d$.

**Proof.** All such $J$ are primitive. For $m\le D$ take the full symmetric group. Otherwise $J$ cannot contain the natural alternating group, by its simple factor order. Include $H$ itself. Use [Aschbacher, Lemma 2.2, Definition 2.3 and Propositions 3, 6, 8 and 10](https://doi.org/10.1017/S1446788708000785), with ambient group the symmetric group. The generalized Fitting group of a primitive permutation group is its socle. Compute the socle $B$ of $H$ and its factors as in [Primitive actions, Section 2](../GraphPrimitiveActions/README.md). In particular, $B$ is a product of nonabelian simple groups of orders at most $D$, forming at most two orbits under $H$. By the primitive order bound $|H|\le m^{c(d)}$, so there are $O_d(\log m)$ factors. At every step keep only overgroups of $H$.

### Recovering small alphabets

Take one minimal normal subgroup $E$ of $H$. It is transitive. For fixed $a\ge2$ and $m=a^k$ we can list all Cartesian structures of $k$ alphabets of size $a$ preserved by $H$, with positions allowed to move. The structures are specified as families of partitions, one per coordinate, whose classes specify the letters.

Indeed $H$ is transitive on the positions, since a nonempty proper invariant subfamily would define a nontrivial invariant partition by equality on its coordinates. The action of $E$ on positions is trivial. Otherwise the kernel in $E$ would be trivial by minimal normality, so $a^k$ would divide $|E|$ by transitivity and $|E|$ would divide $k!$. For a prime $p\mid a$ this contradicts
$$
             v_p(k!)=\sum_{i\ge1}\lfloor k/p^i\rfloor < k.
$$

List the $E$-invariant partitions into $a$ classes. Take $O_d(\log m)$ generators of $E$ by successive strict enlargement. Try their images in $S_a$ and one point's letter. Propagate along the transitive action and check all generator equations and surjectivity. This includes every partition after labeling its classes. It costs a polynomial since $a$ is fixed. Take the $H$-orbit of each candidate partition, stopping at size greater than $k$. Keep exactly the families of size $k$ whose map from points to tuples of classes is bijective. This proves the listing claim.

### Semisimple or affine overgroup

For semisimple $J$ in Aschbacher's terminology, including almost simple actions, the product description has one transitive simple factor per alphabet. Hence the alphabet size is at most $D$. Try the families just constructed for each $2\le a\le D$. Apply Lemma 1 to the induced transitive position action of $H$. For each output group take its product-action wreath product with independent copies of $S_a$ on the letters. This is in $\Gamma_D$. It covers $J$ in the true structure when the position group covers the image of $J$.

For affine $J$, Proposition 3 gives the octal exception. As explained in [Tuple tables, Section 2](../GraphPrimitiveActions/Tuples.md), its translation group $V$ is the direct product of regular elementary abelian groups on the eight-letter alphabets of an $H$-invariant Cartesian structure. Use the listing for $a=8$. Try the choices of these groups independently, with cost at most a constant to the power $k$, polynomial in $m$. Check $H$ normalizes the proposed $V$. Then $VH$ is primitive affine with translation group $V$ since it contains $H$ and normalizes $V$. It lies in $\Gamma_d$ by extension from $V$ and a quotient of $H$. Apply [Affine, Theorem 1](Affine.md) to $VH$. For the true choice $VH\le J$ and the translations agree, so that theorem gives the required cover.

### Diagonal, doubled or complemented overgroup

By Propositions 6, 8 and 10 the socle $A$ of $J$ is either $B$ or, when $B$ is a single regular minimal normal subgroup of $H$, the direct product
$$
                       B\times C_{\operatorname{Sym}(m)}(B).
$$
Try these candidates. In the second case the centralizer is the opposite regular copy, available by identifying the points with $B$ via one origin. On fixing that origin the point stabilizer in $H$ permutes the factors of both copies in the same way, and $B$ fixes the factors. Thus the $H$-action on the $r=O_d(\log m)$ factors of $A$ has at most two orbits in either trial.

Apply Lemma 1 to this factor action with $b=2$. For each output group $U$ take the full normalizer of $A$ restricted to permutations inducing an element of $U$ on the factors. This covers $J$ in the trial where $U$ covers its induced action. The normalizer restriction belongs to $\Gamma_D$. Its kernel on factors maps by conjugation into the product of the automorphism groups of the individual factors, each embedding in $S_D$. The kernel of this latter map is the centralizer of $A$, also in $\Gamma_D$. Indeed $A$ is transitive, so after identification with the coset action on $A/A_\omega$ its centralizer consists of the right actions of $N_A(A_\omega)/A_\omega$.

To construct this group, list $U$ in full, of order $2^{O_d(r)}$ by Lemma 1. For each factor permutation try all abstract isomorphisms on each factor to the prescribed factor, at most a constant to the power $r$ trials using bounded tables. Try also every image of one point. Propagation of equivariance by the transitive $A$ forces the permutation. Check bijectivity and conjugation on generators. This lists every required element in polynomial time. All primitive types have now been covered. $\square$
