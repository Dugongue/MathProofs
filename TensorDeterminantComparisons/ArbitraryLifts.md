# Removing coherent lifts from the order on oriented flags

We strengthen the negative direction of *Two independent widths for oriented flags over the ternary field*, including the order for arbitrary finite palettes in Section 7 there. Use its notation $F_j(a;\mathcal B)$ and the same field $K=\mathbf F_3$. The positive arrows already hold by deterministic polynomial-time many-one reductions.

**Theorem.** Both order conditions of the palette theorem remain necessary if we drop the requirement of a homomorphic section. They remain necessary even with polynomially many alternative branches, allowed to depend jointly on both inputs. The requirement is that each accepted target comparison induce an allowed source comparison on visible invariant subquotients, and that every allowed source comparison occur in at least one branch. The target systems have polynomial total size and bounded tensor order, with the $j$ unrestricted sign tests and one additional flag sign as before.

In particular all the finite partial orders there hold under this more permissive requirement. The result does not assert separations of decision degrees when an arbitrary encoding is allowed to lose witnesses.

The proof uses three previous arguments.

* From *Size and orbit bounds for compressing independent determinant signs* we use the Frattini approach to lifting special linear groups. We give the details needed here.
* From *Permutation parity needs exponentially large fixed tensor markers in odd finite characteristic* we use its main theorem and two group estimates. For $m$ points with $m/\log N\to\infty$, a subgroup of $A_m$ of polynomial index contains the alternating group off $O(\log N)$ points. Also a permutation group of polynomial degree with a transitive nilpotent normal subgroup has no section $A_m$. These are its Lemma 1 and the permutation estimate in the proof of Lemma 2.
* From the flag argument we use the extension and self-duality lemmas of Section 4. We explain why the determinant conclusion still holds in the absence of a section.

A section of a group, in the sense used in group bounds, is a quotient of a subgroup. In contrast, a section of a homomorphism would be a splitting, which is not assumed.

## 1. Conventions and groups of lifts

Consider a pair consisting of the same source object twice. In any nonempty branch choose one accepted output comparison. Compose with its inverse to regard the accepted comparisons as an automorphism group acting on the visible subquotients. The original set of visible comparisons in that branch was a coset of the image group. The image of the automorphism group lies in the permitted source group, since it is obtained by ratios of permitted comparisons.

We may introduce each visible subquotient as an actual additional role using inclusion and quotient maps. If a domain or kernel subspace was required to be invariant only under the accepted group, include it by the same marks. Every accepted automorphism extends to these marks. Also name the target radical, the nonsingular quotient and each color space in that quotient. The additional target sign is their determinant product, with the radical counted once. We will temporarily drop **all** determinant tests and construct automorphisms preserving the ordinary marks. Any such automorphism that passes all tests is still subject to soundness on the original roles. This convention also lets us require pointwise identity on any desired space by marking individual basis vectors.

If a subgroup $G$ of source automorphisms is in the image of one branch, take a subgroup $H$ of the accepted automorphism group minimal subject to mapping onto $G$. Its kernel $R$ is nilpotent. Indeed it is contained in every maximal subgroup by minimality. For each Sylow subgroup of $R$, its normalizer together with $R$ generates $H$ by Sylow conjugacy. The normalizer must therefore be $H$ itself. If $G$ is perfect then $H$ is perfect by minimality applied to its derived group.

Suppose $G=\operatorname{SL}_n(3)$ with $n/\log(N+2)\to\infty$, where $N$ is the source length. A representation in characteristic different from three of dimension polynomial in $N$ must be trivial. On the elementary abelian subgroup with arbitrary off-diagonal first row, any occurring nontrivial character would force all $3^{n-1}-1$ by conjugation by the lower special linear group. This subgroup and its conjugates generate $G$. In particular $G$ has no proper subgroup of polynomial index, by the complex permutation representation on cosets.

Write $R=P\times R_o$ with $P$ its Sylow two-subgroup and $R_o$ of odd order. Let $M$ be the sum of ambient target dimensions. The two-valuation of $|\operatorname{GL}_d(3)|$ is at most $3d$. Indeed the summands $v_2(3^i-1)$ are one at odd $i$ and $2+v_2(i)$ at even $i$ by successive squaring, so their sum is at most $2d+v_2(d!)$. Hence $\log_2|P|\le3M$.

Conjugation on $P/\Phi(P)$, with $\Phi$ the Frattini subgroup, factors through $G$. The quotient is elementary abelian because maximal subgroups of a finite two-group are normal of index two. Its dimension is polynomial, so the action is trivial by the characteristic-two bound. Automorphisms of $P$ acting trivially on this quotient form a two-group. They act freely on the tuples lifting one fixed basis, since any such tuple generates by the definition of $\Phi(P)$. There are a power of two many such tuples. Perfectness of $H$ now makes its action on $P$ trivial.

Thus $H/R_o$ is a central extension of $G$. It splits for $n\ge5$ by [Steinberg, Lectures on Chevalley groups, central extensions, final Corollary 2](https://math.soimeme.org/~arunram/Resources/LOCGS7CentralExtensions.html). Since $H/R_o$ is perfect the central factor is trivial. In particular **the kernel $R$ has odd order**.

## 2. Self-duality with the odd kernel

For the same $G$, write $D^+$ for its even diagonal signs. A Sylow two-subgroup $D$ of the preimage maps isomorphically onto $D^+$. All permutations of the diagonal positions are realized by conjugation in $N_H(D)$. Indeed lift determinant-one signed permutation matrices and use Sylow conjugacy in the preimage of $D^+$ to adjust each lift to normalize $D$. The adjustment induces trivial conjugation on $D^+$.

Consequently the small-support extension of the flag argument still gives individual coordinate negations preserving every ordinary tensor. On any role of dimension less than $n$ the extension acts trivially by the character orbit bound. The following point is needed for target spaces of unbounded dimension with a nonsingular form.

**Lemma.** Every self-dual $H$-module of polynomial dimension has determinant one on each of these extended coordinate negations.

Extend scalars to an algebraic closure. On a simple $H$-factor $U$, restriction to $R$ is semisimple. The translates of a simple $R$-submodule span $U$ by normality and simplicity. Its different isomorphism types form one orbit under $H/R=G$, of polynomial size and hence of size one by Section 1. In particular if $U$ is self-dual then the simple $R$-type is self-dual.

A simple self-dual module of a finite nilpotent group of odd order must be trivial. Otherwise its image is a nontrivial nilpotent group and has nontrivial center. On a simple module the center acts by scalars, and self-duality forces these scalars to have square one, impossible for nonidentity elements of this odd-order image. Thus every self-dual simple $H$-factor descends to $G$, where the self-duality lemma for special linear groups in the flag argument gives the desired determinant.

Non-self-dual composition factors occur paired with their duals. Their extended determinants cancel since restriction to $D$ and taking each sign character space are exact and the small-support extension commutes with duality. Multiplying determinants through the composition series proves the lemma.

In particular suppose the visible image of an accepted automorphism group contains a special linear group of degree $n$ acting naturally on one input role and trivially on all others. If the target radical has dimension less than $n$, the extended negation on that source role passes the entire **additional** target sign. This follows from the dimension bound on the radical and self-duality on the nonsingular quotient. Its action on the original subquotients is the specified single coordinate negation and identity elsewhere, since the original characters there have singleton or empty supports. We have made no assertion yet about the other $j$ target signs.

## 3. Permuting small target blocks

Use a source hyperbolic block of dimension $2m$ as in the flag proof, with $m/\log(N+2)\to\infty$. Write $p_i,q_i$ for its hyperbolic pairs and $u_i=p_i+q_i$, $v_i=p_i-q_i$. Use the subgroup $G_m$ generated by the hyperbolic copy of $\operatorname{SL}_m(3)$ and all conjugates of that copy by even permutations of the $u_i$ alone. All these transformations have determinant one.

The group $G_m$ contains the alternating group acting on just the $u_i$. Indeed it contains the diagonal $A_m$ acting in the same way on the $u_i$ and $v_i$ by permutation matrices in the hyperbolic copy. Multiplying an element of this diagonal group by the conjugate of its inverse by an even permutation of the $u_i$ alone gives a commutator on the $u_i$ and identity on the $v_i$. These commutators generate $A_m$.

Suppose the accepted image contains $G_m$. We show that **every element of $G_m$ has a lift fixing pointwise all target colors of individual block width $o(m)$ simultaneously**. The action on the other source roles is kept trivial, as in this copy of $G_m$.

It suffices to prove this for each generating special linear subgroup. Take a minimal lift group $H$ for one such subgroup as in Section 1, with nilpotent kernel $R$. Its action on the list of small target blocks is trivial. Indeed, on each $H$-orbit the action on the set of $R$-orbits factors through $\operatorname{SL}_m(3)$, so is trivial by the permutation bound of Section 1. Hence $R$ acts transitively there. If the image of $H$ on this orbit were nontrivial, it would be perfect, and its quotient by the image of $R$ would be a nontrivial quotient of $\operatorname{SL}_m(3)$. By simplicity modulo the center and perfectness, every such quotient contains $A_m$ from permutation matrices. This contradicts the transitive nilpotent normal subgroup estimate from the permutation parity theorem.

Thus each small block is individually preserved. Its dimension $o(m)$ precludes a nontrivial action of $H$ there by the same quotient argument, since any nontrivial quotient of $\operatorname{SL}_m(3)$ has order $3^{m^2-O(1)}$ while the block linear group has order at most $3^{o(m^2)}$. The assertion follows by multiplying lifts from the generating subgroups.

## 4. Pinning the remaining short spaces

Suppose we have $s$ source blocks as in Section 3 and the image contains $G_m^s$. Pin all the target colors of individual block width $o(m)$ by marking bases. Section 3 shows that we retain lifts of all of $G_m^s$, and in particular of the subgroup $A_m^s$ permuting the $u$ coordinates in each block.

Let the remaining additional target spaces, consisting of the radical and the other color spaces, have total dimension $d=o(sm)$. Take the preimage of $A_m^s$ among the retained accepted automorphisms inducing these specified source actions. The kernel of its action on those $d$ dimensions projects onto a normal subgroup of $A_m^s$. This subgroup contains a full alternating factor.

Indeed, otherwise the normal subgroup is trivial. A nontrivial component of one of its elements would give, by commutation with that factor alone, a nontrivial intersection with the factor and then the full factor by simplicity. Triviality would exhibit $A_m^s$ as a quotient of a subgroup of $\operatorname{GL}_d(3)$. Its order has two-valuation at least $s(\lfloor m/2\rfloor-1)$ by the even combinations of disjoint pair flips, contradicting the bound $3d$ in Section 1.

Thus we can also pin the remaining $d$ dimensions while keeping lifts of every even permutation of the $u_i$ in one source block. Explicitly name the span of these $u_i$ as a subspace by its inclusion and fix the other basis vectors of the source roles pointwise. Forget the sign tests. The main theorem of *Permutation parity needs exponentially large fixed tensor markers in odd finite characteristic* now applies. There are $m$ displayed positions, the tensor order stays bounded, the maximum dimension is polynomial in $N$, and every even permutation lifts. Consequently a single transposition on those positions lifts, with all pins satisfied. This gives the required negative source determinant and passes the entire additional target sign.

The same argument works for $s$ source orthogonal lines when one has lifts of $A_s$ on those lines and the total additional target dimension is $o(s)$, with $s/\log(N+2)\to\infty$. Use just one alternating group on $s$ labels in the two-valuation argument, then apply the permutation parity theorem. No assertion of Section 3 is needed in this case.

## 5. Choosing a branch and completing the argument

We use the pairs of identical inputs in Sections 6 and 7 of the flag argument. Each has $j$ independent large unrestricted determinant roles and one flagged role. The $j$ roles have dimensions comparable to $2^{L/10}$ with $N$ comparable to $2^L$. For each such role use its special linear group. We specify one more group on the flagged role in each case below. Their direct product $G_*$ consists entirely of allowed source automorphisms.

The visible cosets of the polynomially many branches cover $G_*$. Every nonempty intersection with $G_*$ is a coset of a subgroup of $G_*$. One of these subgroups has polynomial index by counting, and lies in the visible image of that branch's accepted automorphism group, by taking ratios. Fix this branch. The intersection with each factor still has at most polynomial index. Thus every special linear subgroup used here of degree growing faster than $\log(N+2)$ lies in the image by Section 1. This applies separately to all the generating conjugates in Section 3.

If the source radical index exceeds the target radical index, take the flagged role totally radical with its full special linear group. Its dimension is of order $L^a$ for finite positive index $a$, or of order $2^{L/10}$ for infinite index. The target radical is smaller. Section 2 supplies one negation on the extra source role which passes the additional target sign and is identity on the other source roles.

Otherwise consider a missing palette pair $(b,c)$ in the sense of the flag order theorem. In particular the target radical index is less than $c$. For $b>\pi$ take the same $s$ hyperbolic blocks as in that theorem and use $G_m^s$ as the extra source group. The dimensions $2m$ and $2ms$ have the scales of $L^b$ and $L^c$ respectively for finite indices, with exponential replacements as specified there. In particular $m/\log(N+2)\to\infty$. The sum of all target color spaces with total index below $c$, together with the radical, has dimension $o(sm)$. Every remaining target color has individual width $o(m)$. The fixed branch therefore satisfies Sections 3 and 4. This gives the required transposition on the extra source role.

For $b=\pi$ take $s$ orthogonal lines on the source and the extra group $A_s$. Now every additional target space has total index below $c$ and their combined dimension is $o(s)$. The polynomial-index subgroup need not contain $A_s$, but contains $A_{s'}$ on $s'=s-O(\log(N+2))$ of the lines by the small-index estimate in the parity theorem. Fix the complementary basis vectors and the other original determinant roles. Auxiliary spaces recording the moving line labels may follow their permutation. Apply the line case of Section 4 to these $s'$ lines.

In all cases Section 2 applies independently to the original $j$ large unrestricted roles since the target radical index is finite. We have obtained $j+1$ ordinary automorphisms of the same target system, each passing the additional target sign. The auxiliary pins used for different constructions may differ. On forgetting the pins all the automorphisms still preserve the original marks. Their induced actions each negate the determinant of one source role and act identically on the others.

The $j$ remaining target determinants give $j+1$ vectors in $\mathbf F_2^j$. Some nonempty subset sums to zero. Multiply those target automorphisms in any order. Determinants multiply whether or not the lifts commute. The product passes all target tests but has a forbidden visible action, contradicting soundness of the branch.

This proves the theorem. A construction allowed to retain only selected witnesses, or to give only the decision answer without visible actions, is outside its hypotheses.
