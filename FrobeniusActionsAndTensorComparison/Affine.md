# Graph isomorphism with affine conditions at several primes

## 1. A transporter theorem

Let $X$ be a colored graph and $G=\operatorname{Aut}(X)$. A comparison between two graphs can start with one ordinary graph match and use it to put both data sets on $X$. We seek the whole coset in $G$ satisfying, at each of a list of distinct primes $s$,

$$
                   c_s(g)=v_s\quad\text{in }E_s,\qquad
             c_s(gu)=c_s(g)+g c_s(u).                         \tag{1}
$$

Here $E_s$ is a finite abelian $s$-group. Use additive notation. The linear part and $c_s$ specify an affine action taking zero to $c_s(g)$. Groups and modules have polynomial-length presentations by permutations and abelian invariant factors, respectively. Assume polynomial-time evaluation on group elements and polynomial bounds on the primes, total description lengths and degrees of all actions. The affine translations may be nonzero even on the kernel of the linear action.

For each prime let $\Omega_s$ be a polynomial-size set on which $G$ acts, available as vertices of $X$ or by a polynomial-size graph expansion which lifts each element of $G$ uniquely. This includes explicitly attached ordered tuples and invariant partitions. Put $P_s=G^{\Omega_s}$. Assume the linear module $E_s$ is a subquotient of a direct sum of copies of $(\mathbb Z/s^a)[\Omega_s]$ for some $a$, allowing different exponents. Only the action on $E_s$ and this mathematical guarantee are needed. Write $R_s$ for a specified normal abelian subgroup of $P_s$ of order prime to $s$. It can be trivial. Use polynomial-time available permutation actions of $P_s/R_s$ when testing group hypotheses, for example its faithful action on a given system of blocks. The proof explains how to dispense with this extra representation.

**Theorem 1.** Suppose $P_s/R_s$ has a normal Sylow $s$-subgroup for each $s$. Then the transporter (1), with a representative and generators of its source stabilizer or a report of emptiness, is computable in deterministic polynomial time with an ordinary GI oracle. The groups $P_s$ may have arbitrarily large nonabelian factors, their Sylow $s$-subgroups may have superpolynomial order, and the kernel on $\Omega_s$ is unrestricted. Different primes can use entirely different actions and subgroups.

The following is an immediate cycle application. Suppose $\Omega_s$ is a collection of directed cycles and their positions, or additionally contains ordered tuples of these positions, with the cycles preserved as a family. Suppose all maps on this domain are determined by the maps on the positions. If the induced group permuting the cycles has a normal Sylow $s$-subgroup, the theorem applies. Indeed the kernel on the cycles is a subgroup $B$ of the direct product of their rotation groups. Take $R_s$ to be its prime-to-$s$ part. After factoring out $R_s$, the preimage of the normal Sylow subgroup is a normal $s$-group of index prime to $s$. Thus the theorem requires no restriction on rotations, including at the prime two.

The graph oracle is used for ordinary colored graph matches with generators by successive point individualizations. All group manipulations below use [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0), and for computing a Sylow subgroup we may use [Kantor, Luks and Mark, Theorem 1.1](https://darkwing.uoregon.edu/~kantor/PAPERS/klmFINAL.pdf#page=2). For example, one finds the Sylow subgroup in $P_s$ and tests normality of its product with $R_s$ directly on generators. We represent images and kernels of explicit permutation actions by keeping both domains and placing the image points first in a stabilizer chain. Arithmetic in abelian groups, including module maps specified by linear equations, uses [integer normal forms](https://doi.org/10.1137/0208040).

## 2. Replacing the action inside a normal Sylow subgroup

Fix one prime and temporarily let $P$ act faithfully on a finite set $\Omega$ with normal Sylow $s$-subgroup $S$. Write $k=\mathbb F_s$. We need a permutation set on which $S$ acts trivially and which retains **all simple constituents** of $k[\Omega]$, including those lost by simply taking $S$-orbits.

**Lemma 2.** There is a set $\Lambda$ of size $|\Omega|$ constructed by a polynomial-size graph expansion with unique lifts such that the kernel of $P$ on $\Lambda$ is $S$ and $k[\Lambda]$ has the same simple constituents with multiplicities as $k[\Omega]$.

**Proof.** Process each $S$-orbit $\Delta$, allowing them to permute under $P$. If it is a singleton keep it. Otherwise let $U$ be the image of $S$ on $\Delta$ and $Z=Z(U)$. This is a nontrivial abelian $s$-group acting freely, since a central element fixing a point fixes its whole orbit. The group $Z$ is accessible as a list of size at most $|\Delta|$. Enumerate the centralizer of the transitive group $U$ by trying the image of one point and propagating along generators, retaining the elements belonging to $U$.

Use $Z$ itself as a set with maps given by conjugation. Recursively replace the transitive $s$-set $\Delta/Z$ using the image of $S$ there, and take the Cartesian product of its replacement with $Z$. The recursion is natural for every bijection intertwining the corresponding group images. The product has size $|\Delta|$. The union over $\Delta$ gives $\Lambda$. Its construction uses only the normal $s$-subgroup and the set, and works for any normal $s$-subgroup for the constituent assertion.

Elements of $S$ act trivially by centrality at every step. The kernel on the replacement is an $s$-group. Indeed it fixes every orbit, and on each it acts trivially on $Z$ by conjugation and has $s$-group image on the set of $Z$-orbits by induction. The remaining kernel acts by independent translations by $Z$ within those orbits. This proves the kernel assertion by the Sylow hypothesis.

Here is a module proof of preservation of the constituents. Fix $\Delta$ and work under its set stabilizer. On each $Z$-orbit use the filtration of its permutation module obtained by multiplying by powers of the augmentation ideal of $k[Z]$. This ideal is nilpotent, since it is generated by commuting elements $z-1$ with $(z-1)^{|z|}=0$. Any choice of origin identifies the module of that orbit with $k[Z]$. Changes of origin are translations and induce the identity on each successive quotient. Therefore the successive quotients on $\Delta$ are

$$
                  k[\Delta/Z]\otimes_k (I^j/I^{j+1})
$$

with conjugation on the second factor, where $I$ is that ideal. Their combined constituents are the same as for $k[\Delta/Z]\otimes_k k[Z]$ with conjugation. Replace the first factor recursively. Tensoring over the field preserves exact sequences, and summing over an orbit of the sets $\Delta$ is induction from a set stabilizer, which also preserves exact sequences. This proves the assertion on $\Omega$.

For the graph construction attach a vertex for each orbit and its members, and represent each element of a center by its ordered permutation graph on that orbit, attached to the orbit. Attach the quotient blocks by incidence and iterate. Products use ordered slots. These data uniquely force every induced map and are transported by every original map. Mark all roles and levels. The depth is logarithmic because each nontrivial step at least halves the set. The sum of the product sizes at any level is at most $|\Omega|$ and writing all permutation graphs still costs polynomial size. As usual ordered relations of fixed arity use tuple vertices and typed slot vertices. $\square$

In particular $k[\Lambda]$ is semisimple because the acting group has order prime to $s$. For this fact, any linear projection onto an invariant subspace can be averaged over the group to give an invariant projection. The algorithm never enumerates that group.

## 3. Allowing an abelian normal subgroup of order prime to the characteristic

Now let $R\triangleleft P$ be abelian of order prime to $s$ and let $P/R$ have a normal Sylow $s$-subgroup. We need two different sets.

**Lemma 3.** There are polynomial-size graph expansions as in Lemma 2 giving the following permutation sets.

* On $\Lambda_0$ the action has order prime to $s$. Every simple constituent of $k[\Omega]$ on which $R$ acts trivially embeds in $k[\Lambda_0]$. The kernel on $\Lambda_0$ contains $R$ and acts through an $s$-group on every $R$-trivial subquotient of the ambient modules in Section 1.
* On $\Lambda_1$ every simple constituent of $k[\Omega]$ on which $R$ acts nontrivially embeds in $k[\Lambda_1]$.

**Proof.** For the first assertion start with $\Omega/R$. The averaging operator of $R$ is a central idempotent projecting onto the fixed part, so taking this part is exact. The invariant module of $k[\Omega]$ is the permutation module on the orbits, using orbit sums. The kernel on $\Omega/R$ may itself contain a part of order prime to $s$ beyond $R$. We address this kernel below. Apply Lemma 2 to the image on $\Omega/R$, whose Sylow subgroup is normal as it is an image of the one in $P/R$. The constituent and prime-to-$s$ assertions follow.

For the second assertion work temporarily over an algebraic closure of $k$. For each character $\chi$ of $R$ occurring in the permutation module let $P_\chi$ be the stabilizer of the character and $B_\chi=\ker\chi$. The group $P_\chi/B_\chi$ has a normal Sylow $s$-subgroup. Indeed $R/B_\chi$ is central there, and $P_\chi/R$ is a subgroup of $P/R$ so has a normal Sylow $s$-subgroup. The preimage of this subgroup in $P_\chi/B_\chi$ is the product of the central $s'$-group and any Sylow $s$-subgroup of the preimage, by orders. Its Sylow subgroup is unique, hence normal in the full group in question.

For each nontrivial $\chi$ use the action on $\Omega/B_\chi$ of the stabilizer $P_\chi$ and apply Lemma 2 to the image. Denote the replacement by $L_\chi$. Use as $\Lambda_1$ the disjoint union of these sets, tagged by $\chi$, with maps between them induced by $P$.

Let $U$ be an absolutely simple constituent of the original permutation module with nontrivial $R$-action. Its nonzero weight spaces under $R$ form one orbit, since $R$ is abelian of order prime to $s$ and $U$ is simple. Each weight space $U_\chi$ is simple for $P_\chi$. Otherwise translate a proper nonzero invariant subspace to the distinct weights and sum, obtaining a proper submodule. Moreover $U_\chi$ is a constituent of the permutation module on $\Omega/B_\chi$ by exactness of taking $B_\chi$-invariants upon restriction to $P_\chi$. By Lemma 2 and semisimplicity it embeds into the permutation module on $L_\chi$. Translating that embedding to the other tags gives an embedding of $U$ on $\Lambda_1$.

For a simple module over $k$ with no $R$-fixed vectors, take any simple quotient after scalar extension. The averaging idempotent still vanishes, so the quotient has a nontrivial weight. The preceding embedding gives a nonzero map from the extended module to the extended permutation module. The equations for intertwiners are linear over $k$. Hence there is a nonzero map over $k$, necessarily injective for a simple source. This argument also applies to a simple constituent of any subquotient of the specified abelian modules after taking an elementary abelian section. Indeed the filtration by powers of $s$ on the ambient summands has only permutation layers, and one may intersect it with a submodule and pass to a quotient.

Here are explicit graph details. The occurring characters are exactly those trivial on a point stabilizer in $R$. An $R$-orbit is regular under the quotient by that stabilizer. For each orbit list the characters of its regular abelian quotient as homomorphisms to $\mathbb Q/\mathbb Z$, pulling them back and removing duplicates by values on generators of $R$. This description agrees with the weights over the algebraic closure after one abstract identification of the relevant roots of unity. The number of characters before removing duplicates is $|\Omega|$. To list them from a table, extend them along a chain adjoining elements one at a time. For a new element of order $t$ modulo the preceding subgroup choose any of the $t$ possible values whose $t$-fold multiple is the old value on its $t$-fold multiple. This gives all extensions without duplication.

A character tag is represented by recording on every $R$-orbit on which it is defined through the regular quotient the ordered pairs $(x,rx)$ with label $\chi(r)$. This is well-defined and equivariant. Distinct tags have different records, since the values on just one such orbit specify the character on $R$. The $B_\chi$-orbits on all of $\Omega$ are attached to the tag. Generators of $B_\chi$ follow by the action on the cyclic image, or by a point stabilizer on an orbit through whose quotient the character factors, together with lifts of the kernel in that quotient. Character stabilizers are obtained by the permutation action on the tags. The unique normal Sylow subgroup of the image at each tag is carried to the corresponding one, so all the expansions in Lemma 2 are transported uniquely.

To finish the first assertion, the kernel on $\Omega/R$ acts trivially on the entire $R$-fixed part of any subquotient, by averaging over $R$ and lifting from the invariant orbit sums on the ambient modules. The further kernel after replacement acts through an $s$-group on $\Omega/R$ by Lemma 2. This is the kernel assertion needed below. $\square$

## 4. The two outcomes of a one-prime step

Work with the **current** group $G$ of a colored graph, starting with any restrictions already expressed by graph colors. The group on $\Omega$ is now a subgroup of the original image. Use as $R$ its intersection with the original $R$. This still gives the hypothesis, since any subgroup of a group with normal Sylow $s$-subgroup has one. To compute this intersection, first take the kernel on the orbits of the original $R$ on **ordered pairs** of $\Omega$. This kernel contains the intersection. Each element in it is an independent translation on each point orbit of the abelian group. Indeed diagonal pairs force preservation of each orbit, and ordered pairs within that orbit fix every difference in its regular quotient. The intersection is now an intersection of two subgroups of a product of explicit abelian translation groups and follows by linear congruences. This avoids assuming arbitrary permutation group intersection.

For a single prime we either reject, find a graph color restriction to a coset of a **proper** subgroup containing all solutions, or establish that the target belongs to the orbit of zero and that this orbit has $s$-power size. We will also obtain a way to recover transporters in the last case after earlier primes have been imposed.

### Removing translations invisible on the given positions

Let $K$ be the kernel on $\Omega$. For brevity write $E,c,v$ for this prime's data. The image $U=c(K)$ is a subgroup, since $K$ acts linearly as the identity. It is invariant by $c(gkg^{-1})=g c(k)$ for $k\in K$. Compute it on generators. Pass to $E/U$. The affine action now factors through $P=G^\Omega$. A match modulo $U$ can always be corrected by left multiplication from $K$. The orbit upstairs consists of entire fibers of size $|U|$ above the orbit downstairs.

In this quotient take the subgroup $W$ generated by $v$ and all $c(g)$, reusing symbols for their images. It is invariant after taking the span of all translates of $v$ as well. Equivalently take the invariant span of $v$ and the generator displacements, using $c(gu)=c(g)+g c(u)$. It contains the whole orbit. Such spans can be computed by adjoining translates and testing equality. Each strict enlargement at least doubles the size. Split $W$ by the averaging idempotent of $R$ into $W_0$ fixed by $R$ and its complementary summand $W_1$. This needs no group sum. Intersect the fixed groups of generators for the first part and take the subgroup spanned by $(r-1)W$ for the generators $r$ of $R$ for the second. The idempotent is legitimate because the exponent of $W$ is a power of $s$ and $|R|$ is prime to $s$.

### When the complementary part is nonzero

If $W_1\ne0$, there is a nonzero equivariant map

$$
                   \phi:W\longrightarrow k[\Lambda_1]
$$

killing $W_0$. Indeed take a simple quotient of $W_1/sW_1$. The averaging idempotent vanishes, so Lemma 3 applies. Find a nonzero map by linear equations on the elementary abelian reduction. Put $d(g)=\phi c(g)$. There is a vector $a$ with

$$
                        d(g)=a-ga .
$$

To see this, average the affine orbit of zero under $R$ inside $\phi W$. This is an affine fixed point for $R$ and is unique there because $(\phi W)^R=0$. Normality of $R$ makes it fixed by the full affine action. Compute $a$ by solving the fixed point equations inside $\phi W$.

The necessary test is $g a=a-\phi v$, an ordinary color transport on $\Lambda_1$. It either rejects or cuts the group properly. Otherwise $a$ would be fixed by $G$ and $\phi v=0$, so $\phi$ would annihilate the generating displacements, the target and all their translates. This contradicts the choice of $\phi$.

### When only the fixed part remains

Suppose $W=W_0$. Write $D$ for the kernel in $G$ on $\Lambda_0$. We use $W$ after factoring out $U$. The index $[G:D]$ is prime to $s$, and $D$ acts linearly on $W$ through an $s$-group by Lemma 3. Its affine image is also an $s$-group by the translation kernel. The linear action of the full group on $W$ factors through $P$.

Filter $W$ by $W_0'=W$ and

$$
               W_{i+1}'=sW_i'+\sum_{d\in D}(d-1)W_i'.
$$

Each term is $G$-invariant by normality, and generators of $D$ suffice for the sum. A nonzero term strictly decreases. On its nonzero quotient modulo $s$, the dual has a nonzero fixed vector under the $s$-group by counting orbits, so the coinvariants are nonzero. The successive layers $L_i=W_i'/W_{i+1}'$ are elementary abelian with trivial linear $D$-action.

We describe the test at successive layers without making any unproved assumption that stabilizers computed by linear algebra can be used as new graph groups. Maintain the subgroup $H$ stabilizing zero modulo $W_i'$ and a match $t\in D$ sending zero to the target modulo $W_i'$. Maintain also $HD=G$. Initially take $H=G$ and $t=1$. Pull the target back by the **affine** action of $t^{-1}$. Its image $v_i$ in $L_i$ and the displacements $\delta(g)$ in $L_i$ for $g\in H$ are defined. Let

$$
               K_i=H\cap D,\qquad U_i=\delta(K_i).
$$

The kernel $K_i$ is computed on the attached set $\Lambda_0$ in the current explicit permutation subgroup $H$. The restriction of $\delta$ to $K_i$ is a homomorphism, and $U_i$ is $H$-invariant. Since $HD=G$ and $D$ acts trivially on $L_i$, this is a $G$-invariant subspace. On $L_i/U_i$ the affine action of $H$ factors through $H/K_i=G/D$. In particular it gives an affine action of the **graph group** $G$, using the same linear part. The images of generators are obtained by lifting their permutations on $\Lambda_0$ to $H$.

This affine action has a fixed point $a$ by averaging over the group of order prime to $s$, computable by linear equations. Its zero-to-target condition is $g a=a-(v_i+U_i)$. By Lemmas 2–3 every simple constituent of $L_i/U_i$ embeds in $k[\Lambda_0]$, and the module is semisimple. Hence the common kernel of all equivariant maps to $k[\Lambda_0]$ is zero. Compute a basis of the space of such maps and use the list of their values as colors at each position. This is an exact graph test for that condition. It is necessary for a full match because the previously chosen $t$ belongs to $D$ and so has trivial image on $\Lambda_0$. If it excludes every element or gives a proper coset, report that outcome immediately.

Otherwise every graph automorphism passes the color test. In particular $v_i\in U_i$ and $\delta(H)\subseteq U_i$. Choose $k_i\in K_i$ with $\delta(k_i)=v_i$ and replace $t$ by $t k_i$. Replace $H$ by the kernel of displacement on this layer within $H$, that is, the stabilizer of zero there. It still maps onto $G/D$. To compute generators, correct each old generator $g$ by left multiplication from $K_i$ of displacement $-\delta(g)$, and include the kernel of the homomorphism on $K_i$. To generate the latter take the normal closure in $K_i$ of commutators of its generators, their $s$-th powers and products for a basis of the linear relations among their images. Modulo the first two types the quotient is elementary abelian, proving sufficiency. Compute the normal closure by adjoining missing conjugates under generators and their inverses, compressing by membership at each step. The order at least doubles at each strict increase. These corrections prove both the induction and its polynomial time bound.

If all layers pass without a proper cut, $D$ is transitive on the affine orbit of zero in $W$ because $HD=G$ at the end. Its order in this action is an $s$-power, so the orbit size is an $s$-power. We have also found $t\in D$ attaining the target in $W$. Restoring the translations in $U$ multiplies the orbit size by $|U|$, also an $s$-power. This proves the promised outcome.

## 5. Combining primes and recovering the exact group

At any proper graph cut, retain the source expansion with the source colors. Its automorphism group is exactly the new subgroup on the original graph, with unique lifts. Pull back **all** target vectors by the affine inverse of the representative of the cut. Compose representatives in the same order as these restrictions. Recompute the one-prime tests from the beginning. Every proper cut at least halves the order of the original graph group still allowed, so the number of restarts is polynomial. Attach each new expansion directly on the original position sets. Its size is polynomial in the original data, irrespective of the sizes of earlier expansions. The certificates for induced actions are ordinary graph vertices with their defining relations. No arbitrary subgroup obtained just by linear algebra was substituted into a GI query.

Now suppose every prime has reached the last outcome in Section 4 for the same graph group $G$ and current targets. Process these primes in any order, keeping an explicit coset for those already imposed. After pulling back by its representative write $J\le G$ for the current subgroup. The index $[G:J]$ is prime to the next prime $s$ because all preceding orbit sizes were powers of other primes. The new target is still on the $G$-orbit of zero.

Use the one-prime data $K,U,D,W$ computed at stability. For the target in $W$, the group $J\cap D$ has the **same affine image** as $D$. Indeed $[D:J\cap D]=[DJ:J]$ divides $[G:J]$ by normality, and the image is an $s$-group. Thus this subgroup is transitive on the whole orbit in $W$. It is computed as a kernel on $\Lambda_0$. Find a match in $J\cap D$ and its zero stabilizer using the same filtration of $W$ as before. Now all linear actions on the layers are trivial, so at each layer use just the displacement homomorphism and its kernel. A match is guaranteed by transitivity. To get the full stabilizer in $J$ include corrections of generators of $J$ by left multiplication in $J\cap D$. Specifically one can send $g\cdot 0$ back to zero by inverting a transporter from zero to $g\cdot 0$ found by the same procedure. Together with the kernel stabilizer these generate the full stabilizer by projection to $J/(J\cap D)$.

Finally $K\le D$ by the construction of all attached sets. The image of $J\cap K$ under $c$ is all of $U$ by the same index argument, and $J\cap K$ is the kernel on $\Omega$ inside $J$. Correct the representative in $W$ on the left by its missing translation and likewise correct each generator of the stabilizer in $W$ to have zero displacement upstairs. Include the kernel on $J\cap K$ of the translation homomorphism to $U$. For an abelian group of arbitrary exponent its generators are obtained by normal closure of generator commutators and products from a lattice basis of relations on the generator images, by abelianizing the free group. This recovers exactly the required coset in $J$. If $U=E$ only this last step is needed.

The orbit in the original module under $J$ is therefore the whole $G$-orbit, so the update multiplies the old index by a power of $s$. This proves the induction, including generator recovery. At no stage are the different prime orbits enumerated or their sizes multiplied into the graph size. This proves Theorem 1. $\square$

### Further usable form

One may omit the abelian $R$ assumption if the following explicit tests work, using any polynomial set of available graph vertices for the first test and a specified set $\Lambda_0$ for the second.

1. At the start of Section 4 after taking the invariant span in $E/U$, seek an equivariant map $\phi$ to a permutation module over $k$ with $\phi c(g)=a-ga$ for all generators, and with $\phi$ nonzero on that span. This is a homogeneous linear system in $\phi,a$. If found, the same color test rejects or cuts properly.
2. If that fails, require that the kernel on $\Lambda_0$ act through an $s$-group on $W$ and that the action on $\Lambda_0$ have order prime to $s$. At each layer test directly that the common kernel of the equivariant maps into $k[\Lambda_0]$ is zero on $L_i/U_i$. The kernel condition on $W$ can be checked by strict descent of the displayed filtration to zero, since a group acting trivially on each elementary abelian factor of an invariant series has $s$-group image. For the latter assertion induct on the length of the series. A kernel acting trivially on an invariant subgroup and the quotient acts by homomorphisms from the quotient to that subgroup.

The layer procedure and the final combination are then unchanged. The point of the structural hypotheses of Theorem 1 is that the needed graph positions and the success of all these tests are proved in advance.

## 6. Consequences for tensors

**Corollary 4.** Use the geometric comparison domain of [Compression, Sections 1–2](../TensorComparisonBeyondBoundedIncidence/Compression.md). For each residual prime $s$ take the active cycles of [Frobenius phases, Section 1](Prime.md). Assume that on these cycles, as a set of cycles, the ordinary colored support group induces a group having a normal Sylow $s$-subgroup. There is no condition on the kernel of this cycle action. Then ordinary and special-linear comparison and their exact counts, including simultaneous determinant prescriptions, reduce in polynomial time to GI and complete finite-field polynomial factorization. At polynomially bounded characteristic GI alone suffices.

The assumption may instead be made on the image on active cycles of the graph group of the phase construction. One may use different tests for different primes, including the tuple test of [Frobenius phases, Theorem 1](Prime.md) and the local difference test of [Moving sets, Section 6](Fibers.md).

**Proof.** Form the graph of [Frobenius phases, Lemma 2](Prime.md). Take $\Omega_s$ to be its phase positions and distinct row vectors. The action on the latter is forced by that on the phases. The cycles of phases are the original active cycles with a possibly shorter rotation period. In the kernel of the action on the set of these cycles we have only rotations on the phases, even if the graph group has an unrestricted kernel on the terminal positions. A subgroup of the ordinary cycle action still has normal Sylow $s$-subgroup under the stated hypothesis. Use the rotation argument of Section 1.

The offsets of any graph map, read at their destination coordinates, give (1) in the quotient of the permutation module modulo $hw$ by the invariant subgroup $K_s$ of the phase lemma. A first graph identification $f$ gives target $-f^{-1}c_s(f)$, with the inverse acting linearly. Thus Theorem 1 applies exactly, including to displacements not determined by the permutation of the positions.

For the mixed version, first attach all local difference constraints at primes using that test. They preserve all genuine solutions. The other hypotheses persist under restriction of the graph group. On this enlarged graph perform the color refinements of Section 4 here and those of [Frobenius phases, Lemma 3](Prime.md), restarting both sets of tests after any proper color cut. At stability impose first the primes of Theorem 1 here by Section 5. This leaves a subgroup of index divisible only by these primes. The tuple proof at stability uses only that the index is prime to the next prime, so it applies in turn to all the tuple primes. Finally impose the bounded-factor affine corrections of [Moving sets, Section 4](Fibers.md) on the retained coset. Their linear images are subgroups of the images proved there to have bounded nonabelian composition factors. Up to this point retain the entire graph domain. Only now project to the original support. The phase lemma proves exactness, and [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md) restores determinants and converts the projected order to the rational count. $\square$

For example, the cycle action can be any subgroup of a product of groups with normal Sylow $s$-subgroup, with no uniform bound on their degrees. This includes an $s$-group extended by an arbitrary group of order prime to $s$ acting on it. No bounds on cycle lengths, their multiplicities or the number of incidences are part of this theorem.

Over any fixed field take the cutoffs at least $q-1$. Split examples have no active cycles, so the hardness construction of [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md) is retained. On the resulting GI-hard domains, either GL or SL membership in $\mathsf{UP}\cap\mathsf{coUP}$ is equivalent to that membership for GI. The forward reduction uses only the hard examples. In the other direction use the unique transcripts for field operations, guess and verify each oracle bit on the appropriate side, and test whether the resulting count is zero. This gives a total $\mathsf{FUP}$ computation with a zero default on failed tests when the domain uses explicit tests, and gives the same equivalence of promise placements when using the sufficient geometric hypotheses. No unambiguous algorithm for unrestricted GI is assumed in the reduction itself.
