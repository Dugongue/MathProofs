# Isomorphism beyond the derived quotients

## The question and the obstacle

The author-hosted versions of [Arvind and Vinodchandran, Corollary 5.4](https://cse.unl.edu/~vinod/papers/solv.ps) and [Vinodchandran, Theorem 4.8](https://cse.unl.edu/~vinod/papers/SIAMFinal.ps) discuss abstract isomorphism of solvable black-box groups. In the arguments for those results, the implication from isomorphism of corresponding derived factors to isomorphism of the groups fails. Both the dihedral group of order eight and the quaternion group of order eight have commutator subgroup of order two and elementary abelian quotient of order four. The former has five involutions, the latter one. This concerns the indicated implication in those versions. It supplies no lower bound and does not refute either complexity inclusion. The proofs here do not depend on that implication.

Use finite groups supplied by generators with recognized domains, unique polynomial-length element encodings and efficient operations. All statements are on the group promise and use signed sums relative to the operations. The [solvable coordinates](groupy.md) give polynomial-length prime series, words, orders, subgroup membership and a short presentation in this model. In particular a polycyclic presentation uses the power and conjugation relations of the series. The relations bound the order by the product of the relative orders by induction from the last tail, and the given group attains that bound. Quotients by a known normal subgroup can be encoded by cleared representatives from Section 3 of that proof. Abelian sections admit cyclic coordinates by Smith reduction of the resulting relations. All intermediate choices can be made with unique signed outputs and deterministic tie breaking.

**Theorem.** The following isomorphism problems have exact signed decision tests.

1. Finite nilpotent groups of class at most two, including the prime two, and groups of any fixed class bound $c$ with primes greater than $c$.
2. Solvable groups of fixed derived length where every prime dividing the quotient by the last nontrivial derived subgroup is polynomially bounded. No bound is imposed on the abelian last subgroup's primes or exponents.
3. Metabelian groups $G$ for which every prime dividing **both** $|G'|$ and $|G/G'|$ is polynomially bounded. In particular this includes arbitrary coprime orders for $G'$ and $G/G'$, with no bound on the rank of either abelian group.

A prime bound means a fixed polynomial of the input length. These are $\mathrm{SPP}$ bounds with the functional promise convention of the coordinate proof. For part 1 apply the [presentation theorems](rings.md) to the short presentations. Parts 2 and 3 are proved below. We also give the more general hypothesis actually needed for part 3.

## A fixed comparison of the quotient

Let $N\triangleleft G$ and $N'\triangleleft G'$ be corresponding abelian normal subgroups, using primes on letters to denote target objects in this section. Fix a proposed quotient isomorphism $\alpha:B\to B'$. Choose a short presentation of $B$ with $m$ generators and $s$ relations and lifts $x_i,y_i$ of the generators and their proposed images. Both quotient actions on the kernels are now indexed by the same generators. Write $r\in N^s,r'\in (N')^s$ for the relation values. Replacing the $x_i$ by $u_i x_i$ changes the relation tuple by
$$
 D(u),\qquad D:N^m\longrightarrow N^s .
$$
Indeed a product of modified words adds the first correction to the translate of the second correction by the first word. Inversion negates the correction and translates by the inverse. The rules calculate $D$ on a straight-line presentation, and intertwiners of the actions commute with these rules. Define $D'$ likewise.

Form a diagram of finite abelian groups with the kernel, the action operators, its $s$-fold power with named inclusions, the cokernel of $D$ with quotient map, and the marked class of $r$. Use the corresponding diagram on the target. A diagram isomorphism is precisely an invertible intertwiner $\beta$ with
$$
               \beta^s r-r'\in\operatorname{im}D'.
$$
The inclusions force the direct power of $\beta$ and the quotient arrow forces the map on the cokernel. Conversely an intertwiner induces that quotient map by naturality. Thus the [additive diagram theorem](rings.md) tests the condition for all kernel primes.

This condition is equivalent to liftability of $\alpha$. Necessity follows by applying the isomorphism to the chosen words. For sufficiency choose the correcting tuple on the target. Present the extension by adjoining a presentation of $N$, the conjugation relations and the lifted quotient relations with values $r$. The resulting kernel copy is normal, and killing it leaves the presented quotient. The order bound $|N||B|$ and surjection onto $G$ prove that the presentation is exact. The choices just made respect all these relations and give an isomorphism by the endpoint maps.

When $N$ is the last derived subgroup it is characteristic. Require equal derived lengths first, separating the trivial group. The liftable quotient comparisons are empty or a coset in the quotient isomorphisms by composition and inversion. Apply the [bounded derived length coset theorem](solvable.md) on the quotients, substituting the diagram test into the membership predicate. This proves part 2. The construction uses no generation of the whole automorphism group of the kernel.

## Eliminating a large abelian Hall factor in the quotient

More generally suppose the abelian kernel, specified functorially under isomorphisms, gives a quotient
$$
                  B=Q\times C
$$
with $Q$ solvable of bounded derived length and polynomially bounded prime divisors. Here $C$ is abelian of order coprime to $|Q||N|$, and its set of primes specifies the same factors on both sides. Then the result of part 2 still holds. One can take $Q=1$. In part 3 check the two kernel and quotient orders first and take for $C$ all primary factors of the abelian quotient above the cutoff. The factors are recognizable by coprime powers. For the general assertion assume the designated direct factors are given with projections, or use powers when the two orders are known.

For each $p\mid |N|$, the action of $C$ on $N_p/pN_p$ is simultaneously diagonalizable over an algebraic closure, since $p\nmid |C|$. Record each **distinct** geometric character as its tuple of eigenvalues on the ordered generators of $C$. Include its prime tag. This set $\Omega$ has size at most the sum of the dimensions of these residue spaces. To construct it split the commutative algebra generated by the commuting action matrices. It is reduced by simultaneous diagonalization, and each of its field factors contributes its embeddings, all of which occur because the representation of this algebra is faithful. Use common field models for equal degrees on the two sides as in the [field proof](fields.md). A character generates its field by the recorded entries, so matched characters must have equal field degrees. The construction uses no compositum of unbounded degree.

**Faithfulness on the image.** The intersection of these character kernels is the kernel of the action of $C$ on all of $N$. Indeed on $N_p$ the kernel of reduction modulo $p$ is a $p$-group. Its elements have form $1+f$ with $f(N_p)\subseteq pN_p$. This is the unit group $1+J$ for an additive $p$-group $J$ of nilpotent ideal type, since $J^e=0$ if $p^eN_p=0$. The coprime image of $C$ intersects it trivially.

A proposed bijection $\sigma: \Omega\to\Omega'$ respecting the tags specifies constraints
$$
            (\sigma\chi)(a(c_i))=\chi(c_i)
$$
on an isomorphism $a:C\to C'$ at all generators. These can be tested and a compatible map chosen with signed bits. First seek homomorphisms in both directions satisfying the displayed constraints and the inverse constraints. In the additive group of homomorphisms each system is empty or a coset. Cyclic coordinates provide generating lists of the ambient homomorphism groups and allow evaluation of the powers by binary powering. Apply the [solvable coset selector](groupy.md) and require the same cyclic types for $C,C'$.

For completeness, let $a,b$ be the resulting homomorphisms in the two directions. They need not be isomorphisms. Take a common large power index $d$ past stabilization of the kernels and images of $ba,ab$, for example the sum of the order bit lengths. For $ba$ the group is the direct sum of the image and kernel of $(ba)^d$, since $ba$ acts bijectively on the stable image. The same holds for $ab$. The map $a$ identifies the stable images, by the intertwining identity and invertibility of both composites there. Every recorded character is fixed by pullback along its composite, hence vanishes multiplicatively to one on the corresponding stable kernel. The two kernels are isomorphic by cancellation of the common finite abelian summand. Replace $a$ there by a cyclic-coordinate isomorphism. This proves the claim. In particular no search through the units of a large prime field is needed.

Given $\alpha:Q\to Q'$ and $\sigma$, choose such an $a$ and test the lift of $\alpha\times a$ by the preceding diagram. We verify independence of the chosen $a$. Two choices differ on the target by an automorphism $d$ of $C'$ trivial on the action on $N'$, by faithfulness on the image. Every automorphism of this kind extends upstairs acting identically on $Q'$ and $N'$.

To see this, omit primes on the target group and choose a complement $L$ to $N$ in the preimage of $C$ by Schur–Zassenhaus. Every element of $G$ conjugates $L$ to a complement there, conjugate to $L$ by an element of $N$. Hence $N_G(L)$ maps onto $B$ and centralizes $L$ because $C$ is central in $B$ and the projection is injective on $L$. Put $T=N_G(L)\cap\pi^{-1}(Q)$ for the quotient map $\pi$. Then $LT=L\times T$ and $G=NLT$. In the last equality $N\cap LT=N\cap T$. Acting on $L$ by $d$, and fixing $T,N$, preserves the action on $N$ and this intersection. Equivalently it acts on $N\rtimes (L\times T)$ and fixes the kernel of multiplication onto $G$. This gives the required extension.

Consequently the accepting pairs $(\alpha,\sigma)$ form precisely the image of the isomorphisms upstairs, a possibly empty comparison coset. To see the direction of the character action, a quotient isomorphism sends $\chi$ to $\chi\circ a^{-1}$, which composes covariantly. For a fixed $\alpha$ the permutation fibre can be tested for nonemptiness by the permutation coset procedure in [Section 4](groupy.md). The remaining projection to the comparisons of $Q$ is again a coset. The [bounded derived length theorem](solvable.md) finishes the proof. Each invocation uses a fixed preceding signed predicate, so there is no recursion in the number of primes or characters.

The argument keeps the full extension class through the marked cokernel element. It does not assert that the actions or the derived factors alone classify the groups. The fixed derived length bound in the comparison recursion is used in its size analysis.

## Common large primes with trivial primary action

**Strengthening of part 3.** Let $N=[G,G]$ and $B=G/N$. Require only that, for each prime $p$ above the polynomial cutoff, $B_p$ acts trivially on $N_p$. The commutator and power classes at these primes are unrestricted. Equivalently, every Sylow subgroup at these primes centralizes its intersection with $N$. This still gives a signed decision test.

Write $B=Q\times C$ as the product of its small and large primary parts, and $N=N_s\times N_l$ likewise. For each $p$ the image of $C$ on $N_p$ now has order prime to $p$. The construction of $\Omega$, its faithfulness on the image and the two-direction homomorphism test therefore continue to apply. Fix a trial $(\alpha,\sigma)$ and any compatible $a$. Separate lifting over kernel factors. Indeed $G$ is the fibre product over $B$ of its quotients with those individual kernels by injectivity and equality of orders. All kernel comparisons respect primary decomposition.

Over $N_s$ the previous proof applies to $G/N_l$, including independence of $a$. For large $p$ work in the extension with kernel $M=N_p$, and put $B=P\times D$, $P=B_p$. The group $P$ acts trivially on $M$, and $|D|$ is prime to $p$. Averaging gives
$$
                  M=Z\oplus V,\qquad Z=M^D,\quad V=[D,M].
$$
In additive notation $V$ is generated by the differences $dm-m$. On the quotient by these differences the averaging projection acts identically. Thus $Z$ is the image and $V$ the kernel. Use the differences for generators of $D$ and $M$ and find $Z$ by linear equations. No sum over all elements of $D$ is required.

Choose a complement $L$ to $M$ above $D$. The same normalizer argument as before shows its normalizer maps onto $B$. The part $T$ of that normalizer above $P$ is a central extension of $P$ by $Z$. The extension group is
$$
                          V\rtimes(T\times L),
$$
by multiplication, since $V\cap Z=0$ and $M$ and $T\times L$ generate it. Here $T$ acts trivially on $V$ and $L$ acts as $D$. The central extension $T$ is available without choosing $L$. Take the preimage of $P$ and quotient by $V$. It has kernel $Z$ and is isomorphic to $T$ by the splitting just proved.

For fixed $\alpha$ and $\sigma$ test the $V$-module comparisons on generators of $B$ using the additive diagram theorem, with $\alpha\times a$ on the quotient. The result is independent of the compatible $a$ since any two induce the same action on the target kernel. On $Z$ it remains to compare the central extensions using some compatible quotient maps on $P$ for all large $p$. These tests together are sufficient by the displayed decomposition and necessary by taking the intrinsic module summands relative to the prescribed kernel.

Here is how to impose the character constraints inside those central extension comparisons. In the paired field models define maps
$$
             j:C\to W,\qquad j':C'\to W
$$
by listing the source character values and the permuted target values respectively. Use for $W$ the subgroup of the common product of value groups generated by both image lists on generators. It has unique tuple encodings, polynomial encoding length and a supplied generating list. The [solvable coordinates](groupy.md) and Smith reduction give its additive cyclic coordinates and both maps. Use the straight-line provenance variant of Section 2 there. Alternatively, after finding a compatible $a$, the image groups coincide and one may take $W=C/\ker j$, with the kernel recovered by the subgroup selector and the target arrow given by $a^{-1}$ followed by the quotient. There is no need for generators of the full field unit groups. The compatibility constraint is precisely $j'a=j$. Separate these arrows into primary parts and mark a generating list of each $W_p$ pointwise.

Compare the central extensions $T$ with the extra arrows $P\to W_p$ and the marked generators. This is the simultaneous version of [Section 6 of the ring proof](rings.md). The commutator and power data and marked arrows form a direct sum of the indicated actions. At odd primes formula (3) has vanishing correction in the power quotient, so join the pure torus tests on the common variables. At two use the arbitrary membership result of the [lifting proof](bridge.md). Thus one signed test enforces both the extension equation and the prescribed character evaluations without enumeration of candidate quotient maps.

The accepting pairs are again exactly the projected comparisons and can be handled by the two coset tests above. For trivial primary factors use the unique zero maps and trivial extensions. The [metabelian proof](metabelian.md) handles arbitrary large primary actions using a different comparison on the normal Sylow group.
