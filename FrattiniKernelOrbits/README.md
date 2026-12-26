# Canonizing finite groups through their Frattini quotients

Let $G$ be a finite group given by its Cayley table and write $\Phi(G)$ for the intersection of the maximal proper subgroups. We reduce the classification of arbitrary Frattini layers to linear subspace orbits. At one elementary abelian layer the coefficient module, its dimension, the action on it and the extension class are all recovered from a **single kernel in a fixed projective presentation of the quotient**.

Here a canonical quotient preparation means a fixed based table for $Q=G/\Phi(G)$, a witnessing identification and a common ordered generating list for the allowed subgroup $H\le\operatorname{Aut}(Q)$. Isomorphisms of prepared groups must induce allowed movements under the identifications. When the quotient preparation is canonical for the groups being compared and $H=\operatorname{Aut}(Q)$ this is unmarked classification. It is also sufficient that the quotient markings be intrinsic to the original groups and that $H$ contain all possible induced comparisons while preserving those markings.

## 1. Results

Let $\mathcal C_k$ consist of groups for which every nonabelian simple composition factor has order at most $k$. Write $N$ for written input size including the group table and quotient data.

**Theorem 1.** Suppose $H\in\mathcal C_k$ and for each prime $p$ dividing $|\Phi(G)|$ a positive integer $m_p$ coprime to $p$ is given which is divisible by the prime-to-$p$ part of every element order of $H$. Put $m=\max(\{1\}\cup\{m_p\})$. After quotient preparation there is deterministic canonization of $G$ under the prescribed comparisons with a witness and full automorphism generators in time
$$
 (m N)^{O_k(1)} .
$$
There is no restriction on Frattini layer ranks, actions on the layers, number of layers or prime divisors of the Frattini subgroup. One can also use any marked nilpotent normal subgroup $D\le\Phi(G)$ in place of $\Phi(G)$, with a preparation for $G/D$ and the primes of $D$.

The same result is polynomial without the $\mathcal C_k$ hypothesis when $H$ has polynomial order, by branching over its elements and applying the theorem with trivial quotient movement. Section 6 gives unmarked families of $p$-groups of unbounded generator rank. Section 5 explains how to compute $\Phi(G)$ itself in polynomial time from the table by the same relation module.

## 2. One relation module for every elementary abelian extension

Fix a quotient group $Q$ and a prime $p$. Write $F=\mathbb F_p$, $A=FQ$ for the group algebra, $J=\operatorname{rad} A$ and $I=\ker(A\to F)$ for the augmentation ideal. Use left modules. The free presentation
$$
 P_0=\bigoplus_{x\in Q\setminus\{1\}} A e_x,\qquad
 \delta(e_x)=x-1,\qquad e_1=0
$$
has kernel $R_0$ with $F$-basis
$$
 r(x,y)=x e_y-e_{xy}+e_x,\qquad x,y\ne1 .
$$
Indeed all these elements map to zero, their coordinates $x e_y$ with $x,y\ne1$ are independent, and the kernel has dimension $(|Q|-1)^2$. Use $r(1,y)=r(x,1)=0$. The identity
$$
 z r(x,y)=r(zx,y)-r(z,xy)+r(z,x)
$$
shows that module maps $R_0\to V$ correspond exactly to normalized functions $c:Q\times Q\to V$ satisfying
$$
 z c(x,y)-c(zx,y)+c(z,xy)-c(z,x)=0 .
$$
Restrictions of module maps on $P_0$ give precisely the functions $x b(y)-b(xy)+b(x)$ with $b(1)=0$.

For an extension with elementary abelian kernel $V$, conjugation gives the $A$-module action and a normalized section supplies such a function by multiplication of its lifts. The extension has table
$$
 (v,x)(w,y)=(v+x w+c(x,y),xy).
$$
Conversely the displayed identity is associativity, and the normalized table is a group by solving for inverses. Changing section adds a function of the indicated form. These statements follow directly by multiplying lifts, using additive notation for $V$.

Choose a projective cover $\rho:P\to I$, so $R=\ker\rho\subseteq JP$. We recall a deterministic construction. Find $J$, matrix factors of $A/J$ and primitive idempotent lifts as in [filtered arrows over residue fields, Sections 2–3](../FilteredArrowSpecies/README.md). For this step no common field models or enumeration in large field extensions are needed. Use the polynomial matrix decomposition of Lemma 2 there and lift only the primitive idempotents by iterated idempotence correction. Take the appropriate copies of $Ae$ for the multiplicities in the semisimple module $I/JI$, read from its first diagonal components over the computed centers. Map the generators to idempotent-compatible lifts of the chosen coordinate generators of $I/JI$. This induces an isomorphism $P/JP\to I/JI$, hence is onto by nilpotence of $J$ and has the required kernel. The summands are projective as direct summands of free modules. Dimensions and all linear systems are polynomial in $p$ and $|Q|$. Use deterministic choices on the fixed quotient table.

By projectivity choose maps $j:P\to P_0$, $h:P_0\to P$ with $\delta j=\rho$, $\rho h=\delta$. Then $hj$ is invertible because it induces the identity modulo $JP$, so we may correct $j$ by $(hj)^{-1}$ on the right. Thus
$$
 hj=1,\qquad R_0=jR\oplus\ker h.
$$
Given the map $f_0:R_0\to V$ of an extension, take $f=f_0j|_R$. It has the equivalent normalized cocycle
$$
 c_f(x,y)=f h r(x,y).
$$
Indeed $f_0-f h$ on $R_0$ is the restriction of $f_0(1-jh)$ on $P_0$, since $(1-jh)P_0\subseteq\ker h\subseteq R_0$. The section correction is therefore explicit. Two maps on $R$ for the same module give equivalent classes precisely when their difference extends over $P$, by restriction along $j$ and extension along $h$.

**Lemma 2.** If $V$ is contained in the Frattini subgroup of the extension, then every representative $f:R\to V$ is surjective.

*Proof.* In the normalized table the subset $\operatorname{im} f\times Q$ is a subgroup mapping onto $Q$ and supplementing $V$. A proper subgroup cannot supplement a subgroup of the Frattini subgroup, by enlarging it to a maximal subgroup. Thus $\operatorname{im} f=V$. $\square$

## 3. The kernel orbit

Let $H$ be the prescribed quotient group of movements on $Q$. For $\sigma\in H$ write $\sigma_*$ for the induced field-linear map on $A$, also restricted to $I$. Use the simultaneous group
$$
 \Gamma_H=\{(\sigma,T): \sigma\in H,\ T\in\mathrm{GL}_F(P),\
 T(a u)=\sigma_*(a)T(u),\ \rho T=\sigma_*\rho\}.
$$
Every $\sigma$ lifts by projectivity into the module with scalars twisted by $\sigma_*$. Such a lift is invertible because it induces an isomorphism modulo $JP$ and $J$ is nilpotent. The kernel over $H$ consists of $1+w$ with $w\in\operatorname{Hom}_A(P,R)$. Every $w$ sends $J^iP$ into $J^{i+1}P$, so this kernel is a $p$-group. Generate it by adding the identity to lifts of bases of the successive quotients of $\operatorname{Hom}_A(P,J^iP)$ restricted to maps landing in $R$, for $i\ge1$. Multiplication of corrections reduces to addition on these quotients, so successive cancellation proves generation. All lifts are linear solves.

**Theorem 3.** Two extensions by elementary abelian $p$-kernels contained in their respective Frattini subgroups are equivalent respecting the kernels and allowed quotient action if and only if their subspaces $\ker f\subseteq R$ are in the same $\Gamma_H$-orbit. The coefficient modules need not be specified in advance. Every inducing pair of movements on the quotient and kernel is realized by this orbit rule.

*Proof.* Write $f:R\to V$ and $f':R\to V'$ for the two surjections. An allowed comparison inducing $\sigma$ and a kernel map $\beta:V\to V'$ requires $\beta$ invertible and $\sigma_*$-semilinear with respect to the group algebra. Let $\tau_0$ be the simultaneous movement on $P_0$ carrying $e_x$ to $e_{\sigma x}$ and twisting the coefficients by $\sigma_*$. Then $\tau_0 r(x,y)=r(\sigma x,\sigma y)$. A group isomorphism with these induced maps has form
$$
 (v,x)\longmapsto(\beta v+b(x),\sigma x)
$$
for a normalized $b$. Comparing products shows that $f'h\tau_0-\beta f h$ on $R_0$ must be the restriction of a $\sigma_*$-semilinear map on $P_0$. In fact its values on $r(x,y)$ are $b(xy)-b(x)-(\sigma x)b(y)$, obtained by assigning $-b(x)$ to $e_x$. This is also sufficient.

Choose any lift $T$ of $\sigma$ in $\Gamma_H$. The map $h\tau_0-T h$ lands in $R$ by the cover identities. Consequently the extension condition just proved implies
$$
 f'T-\beta f\quad\text{on }R
$$
extends to a $\sigma_*$-semilinear map $d:P\to V'$ by subtracting the term $f'(h\tau_0-T h)$ and restricting along $j$. Lift $d$ to a $\sigma_*$-semilinear map $D:P\to R$ through $f'$ by projectivity and Lemma 2. Then $T-D$ is still a cover lift and is invertible by its action modulo $JP$. It satisfies $f'(T-D)=\beta f$ on $R$. Thus this lift carries $\ker f$ to $\ker f'$ and induces the very same $\beta$.

Conversely if $T$ carries the kernels, the quotient rule $f'T=\beta f$ defines an invertible semilinear $\beta$. The difference $f'h\tau_0-\beta f h$ on $R_0$ is then the restriction of $f'(h\tau_0-T h)$, so the required group isomorphism exists and is obtained explicitly by the section formula. $\square$

## 4. Lifting through the full Frattini subgroup

At one elementary abelian step act faithfully by $\Gamma_H$ on the direct sum of $P$ and the permutation module of $Q$. This group is in $\mathcal C_k$ because the kernel over $H$ is a $p$-group. The prime-to-$p$ order bound $m_p$ is unchanged. Apply [bounded factor generators, Theorem 1](../BoundedFactorGenerators/README.md) to the action on subspaces of $R$. This supplies a canonical kernel $L$, a transporter and the full stabilizer. Take $R/L$ in deterministic quotient coordinates with $f$ the quotient map, and use the table of Section 2. Theorem 3 supplies the group witness to this canonical extension.

For generators of the extension automorphism group lift the stabilizer generators by Theorem 3. The automorphisms inducing the identity both on $Q$ and on $V$ are exactly the maps with $b(xy)=b(x)+x b(y)$. These are obtained by linear equations. Adjoin a basis for this additive group. Theorem 3 realizes all inducing pairs, hence the generators give the full group respecting the kernel and the quotient convention. Moreover the kernel over the action on $Q$ is a $p$-group. On the pairs with $\sigma=1$ it is an image of the stabilizer inside the cover correction group, and the remaining $b$-kernel is elementary abelian. This verifies precisely the inheritance needed for the next step.

Let $D$ be the marked nilpotent normal subgroup inside $\Phi(G)$, with $D=\Phi(G)$ in the unmarked application. To see that $\Phi(G)$ is nilpotent, each of its Sylow subgroups $P$ satisfies $G=\Phi(G)N_G(P)$ by conjugacy inside the normal subgroup $\Phi(G)$. Therefore $N_G(P)=G$. All its Sylow subgroups are normal and commute.

First suppose $D$ is a $p$-group. Take
$$
 D_1=D,\qquad D_{i+1}=D_i^p[D_i,D].
$$
These characteristic terms strictly decrease until one. For $D_i\ne1$ the quotient by $D_i^p[D_i,D_i]$ is nonzero since a nontrivial $p$-group maps onto a group of order $p$. Its dual has nonzero $D$-fixed vectors by orbit counting, giving a nonzero functional killing $[D_i,D]$. Thus $D_i/D_{i+1}$ is nonzero elementary abelian. Lift from $G/D_i$ to $G/D_{i+1}$ using the one-step method. The new kernel is contained in the Frattini subgroup of the new quotient because maximal subgroups lift to maximal subgroups under surjection. All the successive kernels must be respected under comparison of the original pairs, by characteristicity inside $D$. Conversely retaining these marks is sufficient. Each residual group over $Q$ has a $p$-kernel by induction, so the same $m_p$ works at every step. Use deterministic generators on canonical targets by repeating a local stabilizer calculation on the canonical kernel when necessary.

For general $D$, write $D=\prod_p D(p)$ as its product of Sylow subgroups and put
$$
 G(p)=G/\prod_{r\ne p}D(r).
$$
The natural map identifies $G$ with the fiber product of the $G(p)$ over $Q=G/D$. Indeed the map is injective by the intersection of the kernels, and the fiber product has order $|Q|\prod_p |D(p)|=|G|$. For $D=1$ just use $Q$. Every comparison respecting $D$ induces compatible movements on these marked groups by characteristicity of the Sylow parts. Conversely compatible isomorphisms give an isomorphism of the fiber products respecting the kernel.

Process the primes in increasing order. At each stage use only the current subgroup of $H$ on $Q$ as the base action for that prime. Normalize the full $p$-part by the preceding construction, move the quotient identifications of all pending factors by the successful quotient movement, and restrict to the projection onto $Q$ of the new factor stabilizer. The previous normalized factors admit every such quotient movement by their own stabilizers. Thus the full set of compatible movements is retained. The projection back to $Q$ after **each prime** prevents any accumulation of prime-to-characteristic orders from earlier kernel groups. A quotient movement restricts the group for the other primes but does not introduce new order factors.

For the simultaneous witness, lift the final required quotient adjustments through the saved stabilizers on the earlier factors. Such lifts are obtained by permutation group membership with products on $Q$. To generate all symmetries, lift each generator of the final quotient subgroup simultaneously to the normalized factors and adjoin the independent kernels over $Q$ of the individual factor stabilizers. These kernels can be computed as pointwise stabilizers of the $Q$ domain in the permutation actions on the factor tables together with their quotient, keeping the factor action faithful. Any compatible tuple differs from a lift of its common quotient action by such independent kernel elements. Use the same construction to form the canonical table in a fixed order on the fiber product.

All groups involved in these permutation operations act on domains polynomial in the written input size. Every step has group algebra and presentation dimensions polynomial in $|G|$, and the number of strict layers across all primes is at most $\log_2 |G|$. The field operations use $p\le |G|$. Generator lists can be shortened by membership in the table permutations. This proves Theorem 1. $\square$

For a quotient group of polynomial order, instead try every possible movement of the input quotient identification and use trivial base action throughout each trial. Choose the least result. The winning trials and their identity-on-quotient stabilizers give all transporters by the same fiber argument. Translating by one winner gives the full symmetry group.

## 5. Finding the Frattini subgroup from the table

The same projective presentation also finds the kernel to which Theorem 1 applies. First consider a group $Y$ with a given elementary abelian normal $p$-subgroup $V$, with quotient $Q$. Retain the notation $A,J,P,R,f$ of Section 2 for this extension. No Frattini assumption is made on $V$.

**Theorem 4.** One has
$$
 V\cap\Phi(Y)=JV+\operatorname{im} f .
$$

*Proof.* A maximal subgroup $M$ not containing $V$ supplements $V$. Its intersection $W=M\cap V$ is normal in $Y$ since $V$ is abelian and $Y=MV$. The quotient $V/W$ is a simple $A$-module. Any proper intermediate submodule strictly containing $W$ would give, by adjoining it to $M$, a larger proper subgroup. The extension of $Q$ by $V/W$ splits with complement $M/W$. Conversely any simple quotient $V/W$ with split extension gives a maximal subgroup, by lifting a complement. A subgroup strictly containing the complement intersects the simple module nontrivially and therefore contains it.

For a surjection $\lambda:V\to S$ onto a simple module, the induced extension splits exactly when $\lambda f$ extends over $P$ by Section 2. But every map from $P$ to a simple module kills $JP$ and hence kills $R$. Thus splitting is equivalent to $\lambda f=0$. The kernels to intersect are precisely those of the simple quotients factoring through $V/\operatorname{im}f$. Their intersection is $JV+\operatorname{im} f$ since the quotient by this sum is semisimple and $J$ annihilates every simple module. The formula includes the empty intersection case. $\square$

**Corollary 5.** The subgroup $\Phi(G)$ is deterministically obtainable in polynomial time from a Cayley table.

*Proof.* For each prime $p$ dividing $|G|$ obtain the largest normal $p$-subgroup $P$ by taking all elements whose normal closure has $p$-power order. This works because products of normal $p$-subgroups are normal $p$-subgroups. These tests and integer trial division are polynomial in the table size. Now $\Phi(P)=P^p[P,P]$. Every maximal subgroup of a finite $p$-group is normal of index $p$ by the normalizer condition, and hyperplanes of the elementary abelian quotient separate its nonzero elements. Moreover $\Phi(P)\le\Phi(G)$. Otherwise some maximal subgroup $M$ would satisfy $M\Phi(P)=G$, giving $P=(M\cap P)\Phi(P)$ and forcing $P\le M$, a contradiction.

In $Y=G/\Phi(P)$ take $V=P/\Phi(P)$ and apply Theorem 4. Since $\Phi(P)\le\Phi(G)$, all maximal subgroups of $G$ descend, and $\Phi(Y)=\Phi(G)/\Phi(P)$. Thus the preimage of the computed intersection inside $P$ gives $P\cap\Phi(G)$. The Sylow subgroups of $\Phi(G)$ are normal in $G$ as seen in Section 4, so the product of these intersections is the desired subgroup. $\square$

## 6. A family with unbounded generator rank

For a finite $p$-group $G$, its Frattini quotient $V=G/\Phi(G)$ is elementary abelian. Form the intrinsic chain of the images of the upper central series $Z_i(G)$ in $V$, deleting repeated terms. This chain ends in $V$. One can refine it further by any ordered list of characteristic subgroups, for example the subgroups generated by elements killed by each $p^j$ power. Insert intersections into each gap by the rule $U\mapsto U+(T\cap W)$ inside $U<W$ whenever strictly intermediate, keeping a fixed order of the tests. All these spaces are obtained by elementary table operations.

**Corollary 6.** For fixed $p$ and bounded dimensions of successive quotients in this flag, unmarked $p$-group canonization with witnesses and full automorphism generators is deterministic polynomial time in the table length. For dimensions at most one the conclusion holds uniformly for all primes.

*Proof.* Choose standard coordinates on $V$ adapted to the flag. Retain its dimension sequence and use the full flag stabilizer as $H$, generated by block general linear operations and elementary shears. Every group comparison respects the flag. The shear kernel is a $p$-group and the diagonal groups have bounded orders for fixed $p$ and bounded jumps. A common multiple of their prime-to-$p$ orders therefore suffices for $m_p$, independent of the number of layers. With jumps at most one the diagonal group is abelian of exponent dividing $p-1$. Use Theorem 1. $\square$

For example the product of cyclic groups of orders $p,p^2,\ldots,p^r$ has generator rank $r$, and the additional power tests give a one-dimensional jump at each order. The criterion uses only the intrinsic flag and does not require commutativity of the group being classified.
