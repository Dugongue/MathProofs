# Sparse trilinear determinant markers

We count the nonzero coefficients needed to enforce determinant one by a fixed system of tensors of order at most three. We use the model, torus lifting argument and monomial subgroup bound of [The exact dimension of a trilinear determinant marker](../TrilinearDeterminantMarkers/README.md) and the compression and weight estimates of [Dense array bounds](../PrescribedTensorDeterminants/DenseMarkers.md). The designated action may be on an invariant subquotient. These bounds concern fixed markers and place no restriction on algorithms constructing different systems from different input tensors.

## Sparse coefficient arrays in arbitrary bases

Let $z_q(n)$ be the minimum total number of nonzero entries in a marker for $\mathrm{SL}_n(\mathbb F_q)$. We count entries in arbitrary bases. Write $h=\lfloor n/2\rfloor$, $B=\binom nh$, and $C_j=\binom nj$.

**Theorem.** Uniformly over finite fields,
$$
 z_3(n)=\Theta(\sqrt n\,2^n),\qquad z_q(n)=\Theta(n\,2^n)\quad(q>3).
$$

The upper bounds use the constructions for the total dense cost in exterior bases. A wedge multiplication with degrees $1,j$ has $(n-j)\binom nj$ nonzeros. The final volume has $B$ nonzeros in even dimension and $n\binom{n-1}h$ in odd dimension. Summing gives the stated estimates, since the ternary construction uses at most one wedge multiplication.

For the lower bounds suppose along a sequence that the total number $Z$ of nonzero entries is $o(nB)$ for $q=3$ or $o(n^{3/2}B)$ for $q>3$. These are the desired scales by Stirling's formula. Use compression to primal and dual mode supports as in the dense proof. The **sum** of the compressed dimensions is at most $3Z$, because each nonzero entry contributes at most one basis vector at each of at most three positions. Thus the torus lifting argument applies, with groups $J,K$ and lifted torus $\widetilde T$ as before. Added evaluation pairings are never charged.

Recall that a weight is a residue vector modulo constant shifts, with residues modulo $q-1$. Write $s(u)$ for the smallest support size of a representative of $u$. Call a weight central if $s(u)\ge h-2\sqrt n$. Each central orbit has $\Omega(B)$ members. We use the following stronger observation.

**Central weights.** All central representatives have two major values occupying $n/2+O(\sqrt n)$ positions each, with at most one position left over. An orbit with one leftover costs $\Omega(nB)$.

Indeed let $M$ be the largest multiplicity and $b=\lceil n/2+2\sqrt n\rceil$, so $M\le b$. If $M<n/3$, the multinomial orbit before quotienting by common shifts has size at least $3^{n-o(n)}$ by the factorial transfer argument with cap $\lceil n/3\rceil$. Even after dividing by $n$ this exceeds the budget. Thus $M\ge n/3$ and at most three common shifts preserve the multiset. If the two largest multiplicities sum to at most $n-2$, the product of all multiplicity factorials is at most $b!(n-b-2)!2!$. Indeed the sorted vector $(b,n-b-2,2,0,\ldots)$ dominates in all prefix sums, and transferring a unit from a smaller to a larger entry increases the factorial product. The orbit therefore has size $\Omega(n^2B)$, impossible. With one leftover, the same calculation with $(b,n-b-1,1)$ gives the assertion. Without leftovers use $(b,n-b)$.

### From crossed blocks to nonzeros

Consider a nonzero component on weights $(u,v,w)$ of an original tensor. Suppose permutations preserving $u$ give $R$ distinct pairs $(v_i,w_i)$ such that all components on $(v_i,w_j)$ vanish when $i\ne j$, for every first weight. The components on $(u,v_i,w_i)$ are nonzero, since the permutations lift to the normalizer of $\widetilde T$. Let $N$ be the orbit size of $u$ and $d$ its multiplicity in the first factor's individual mode support $U$. Then
$$
                    Z\ge N\max(d,R/d)\ge N\sqrt R. \tag{1}
$$

Indeed the dimension of $U$ is at least $Nd$, giving the first flattening bound. For the other bound, contract the first factor by a covector. Restricting the resulting matrix to the indicated weight spaces on the two sides gives $R$ diagonal blocks with all crossed blocks zero. Each block depends only on the restriction of the covector to $U_u$, since the torus relation determines the first weight uniquely. Each is a nonzero linear map on $U_u^*$.

Call a restriction bad if it hits fewer than $R/d$ blocks, meaning that they become nonzero under the contraction. The bad restrictions span a proper subspace. Otherwise a basis of $d$ such restrictions would together hit fewer than $R$ blocks. Consequently some nonzero vector of $U_u$ has the property that a contracting covector nonzero on it yields rank at least $R/d$. Permuting gives such a vector for each weight in the orbit. These vectors are independent, so in any basis of the original first factor at least $N$ coordinate covectors evaluate nontrivially on one or more of them. Their slices have disjoint entries, each with at least $R/d$ nonzeros by rank. Embedding the compressed factors into the original ones preserves these ranks. This proves (1).

If the coefficient subspaces of $U_u$ obtained by contracting each of the $R$ blocks in the other two positions coincide, the same argument gives $Z\ge NR$. Indeed one can use any nonzero vector in their common subspace to hit every block.

### Diagonal actions

As in the dense proof we assign exponent vectors to weights, compatibly with negation. This gives an action of the full diagonal group on the compressed spaces, preserving the added pairings. Call a nonzero component violating if the sum of its assigned exponents is nonzero. Our actions induce some determinant other than one on the designated representation, so at least one violation must occur. Every violation involves three nonzero weights, since the original weights sum to zero modulo constants and opposite weights cancel.

For each field range we specify a cutoff. Weights above or at the cutoff are called high, and those below it low.

### Ternary signs near the middle

For $q=3$ use cutoff $h-\sqrt n/2$. Resolve ties in taking smallest representatives consistently. This gives the ordinary diagonal action. View these binary representatives as subsets, so addition means symmetric difference and complementation preserves the weight.

Whenever a weight has size at least $h-\sqrt n$ its multiplicity is $o(n)$ by the orbit bound. We record a sign rule for such a weight, represented by a subset $A$. Suppose an even permutation preserves $A$, and a lift of its permutation matrix normalizing $\widetilde T$ has order prime to three. On the weight space this lift acts by the sign of the permutation restricted to $A$.

To prove the rule, extend scalars to an algebraic closure and pass to simple $J$-composition factors, on which the normal $3$-group $K$ acts trivially. The lift is semisimple so it suffices to prove the scalar assertion there. The center acts by scalars on each simple factor, giving a projective representation of $\mathrm{PSL}_n(3)$. By [Steinberg, *Representations of Algebraic Groups*, Theorem 1.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/02AE5498AF62BCAB6B313C75016E6015/S0027763000011016a.pdf/representations_of_algebraic_groups.pdf#page=2), the simple $\mathrm{SL}_n(3)$-module comes by restriction from a rational module of the simply connected algebraic group $\mathrm{SL}_n$. In the projective formulation of the theorem one lifts the rational representation to the simply connected group. The two finite linear actions then agree up to a character, necessarily trivial by perfectness.

Each algebraic diagonal weight restricting to $A$ is an integer vector modulo constants. It must be constant on $A$ and separately on $A^c$. Otherwise permuting within a nonconstant part gives $\Omega(n)$ distinct algebraic weights with the same restriction, contradicting the multiplicity bound. No two distinct permutations of a vector differ by a constant since their sums agree over the integers.

Each algebraic root subgroup on two indices in the same part fixes every vector in these algebraic weight spaces. Indeed in its polynomial action with parameter $t$, the coefficient of $t^l$ has weight shifted by $l(e_i-e_j)$ by diagonal conjugation. For $l>0$ the new weight restricts to a subset differing at most in those two indices. Its multiplicity is still $o(n)$ since the size is still within $\sqrt n+2$ of the middle. Yet the two changed integer entries differ from each other and have the same parity, contradicting constancy on each part. Thus the two block special linear groups fix the weight space. The original even permutation differs from their product by a diagonal matrix recording the two block signs. This proves the sign rule.

### A skew matrix of crossed blocks

Suppose a component on weights $u,v,w$ has $u$ high. On a set of $\Omega(n)$ positions with constant $u$, suppose the pair $(v,w)$ takes one exceptional value and a common value elsewhere. The two pairs must differ in both bits. Restrict to a power-of-two number $R=\Omega(n)$ of these positions including the exception. The regular translation group of an elementary abelian $2$-group on those positions consists of even permutations, since each nonidentity translation is a product of $R/2$ transpositions. This group of permutation matrices lifts into the torus normalizer by Schur–Zassenhaus, as the kernel there is a $3$-group.

Translating gives pairs $(v_i,w_i)$ with the exception at position $i$. The translation group fixes the first weight space pointwise by the sign rule. In a crossed pair $v_i,w_j$, $i\ne j$, the forced first weight differs from $u$ by flipping precisely $i,j$. Translation interchanging $i,j$ acts there by minus one, since the two exceptional positions form one transposition and the remaining $R-2$ positions an odd number of transpositions.

Choose covectors in the second and third factors supported on one indicated weight pair with nonzero contraction in the first factor, and transport each by the translations. The $R$ pairs of covectors so obtained have the same nonzero diagonal contraction vector. The off-diagonal contraction vectors are negatives under transposition because the interchanging translation swaps the chosen indices and acts by minus one on the forced first weight. Thus for any first covector nonzero on the diagonal vector, the resulting $R\times R$ matrix added to its transpose is a nonzero scalar matrix. Its rank is at least $R/2$. Repeating over the $\Omega(B)$ first weights in the orbit gives $Z=\Omega(nB)$ by the same independent-vector argument as in (1).

Thus on either color class of a high first weight the pair of other bits must be constant. Otherwise one could retain one exceptional position and at least half the positions of that class with the other value. Since there are just two classes, the other weights are each zero or equal to the first modulo complements. Three nonzero weights of this kind cannot sum to zero. This rules out all violations containing a high weight.

### Choosing many cutoffs for $q>3$

Consider integers $a$ between $h-\sqrt n$ and $h-\sqrt n/2$. Use the band $|s(u)-a|\le10$. Set $\epsilon_n=\sqrt{Z/(n^{3/2}B)}$. Discard a band if the sum of multiplicities, counting one weight per orbit in each compressed space, exceeds $\epsilon_n n$, or if one of its weights has a leftover position. There are $o(\sqrt n)$ discarded bands because each orbit contributes to at most 21 bands, each band containing a leftover costs $\Omega(nB)$ and the total compressed dimension is at most $3Z$. Thus $\Omega(\sqrt n)$ cutoffs remain, and we may keep them spaced at least 20 apart.

For each retained cutoff use twice the smallest representative on low weights. For a high representative $u$ with major values $b,c$, assign
$$
 \begin{cases}
 2u-(b+c)\mathbf1 & 2b\ne 2c,\\
 2u-2b\mathbf1 & 2b=2c .
 \end{cases}
$$
These choices are well defined, respect negation and induce the squared diagonal action. Some square differs from one. We next show that a violation must use one high weight and two low weights, unless all three are low.

**Three high weights.** First, no such component can have two positions differing in all three values, with all six entries major. To prove this, choose such positions $i,j$ and in each factor take the eigenspace for the subgroup of the lifted torus with $t_i=t_j$ corresponding to its selected weight. Weights restricting to the same character differ by multiples of $e_i-e_j$. Only the original weight and the one with $i,j$ exchanged can occur, since every other shift puts two positions outside the two major values.

Use the subgroup of $J$ centralizing this smaller torus and projecting into the group generated by the full torus and the coordinate $\mathrm{SL}_2(k)$ on $i,j$. It projects onto that group by complement conjugacy. Project the tensor onto the three chosen eigenspaces. The projected tensor is invariant under this subgroup. In the two blocks per factor just described it consists of two nonzero components, on $000$ and $111$. Indeed swapping only one weight breaks the weight relation, as does swapping two since the full swap preserves it. The full swap carries one component to the other through a monomial lift normalizing the lifted torus.

Pass to the three mode supports of the projected tensor. Its centroid consists of triples of endomorphisms whose actions in their respective positions on the tensor agree. Every such triple preserves both blocks in each position. Indeed an off-diagonal block acting in one position creates a mixed component that cannot appear by acting in a different position, so it must annihilate the corresponding component and is zero by the mode support restriction. Hence the full lifted torus, scalar on each block, acts trivially by conjugation on the centroid.

The kernel of this centroid action thus contains the full lifted torus. Its projection contains both root groups by taking commutators of diagonal matrices with shears, since a ratio other than one is available. In particular it projects onto a determinant-one signed swap. Within the kernel lift the swap and adjust by the kernel of projection to normalize the lifted torus, using complement conjugacy again. It exchanges the two blocks, contradicting the fact that the triple of projections onto the first block belongs to the centroid and must be fixed.

Consequently after deleting the at most three leftover positions, distinct binary patterns in a triple of high weights differ in exactly two places. Differing in one would contradict equality of coordinate sums. Rename the values so one pattern is $000$. All of $011,101,110$ must occur as well. Indeed the marginal counts of ones are $n/2+O(\sqrt n)$, so solving for the counts of the three patterns gives $n/4+O(\sqrt n)$ each. If the three changes from zero to one in the original residue labels are $a,b,c$, the equal sums imply $a+b=a+c=b+c=0$. All three differences therefore have order two and the assigned exponent sum is zero on the remaining positions. As this sum is constant, it vanishes everywhere.

**Two high weights.** Away from the low support and all leftover positions both major values of one high weight occur. Indeed if neither has a leftover this follows since each major class has size at least $a$. Otherwise take a weight having a leftover. Its size is above $a+10$, so each of its major classes has at least $a+10$ positions. On these remaining positions the two high values sum to a constant, so both major values of the other also occur and their differences coincide up to sign. The assigned exponent sum is zero there, either by centering or because both high differences have order two. As it is constant it vanishes throughout.

**One high weight.** Let $v,w$ be the two smallest low representatives. Their supports leave at least $n-2a$ positions uncovered, so the major values of $v+w$ are $0,c$ with $c\ne0$. Indeed $-v-w$ represents the high weight. If $2c=0$ this gives zero exponent sum, so in a violation $2c\ne0$. Put $A=\{i:v_i+w_i=c\}$. Its size is at least $a$, because any high weight with a leftover has size above $a+10$. The pairs $(v_i,w_i)$ vary within $A$ since neither low support contains $A$.

We claim that all but at most three positions of $A$ have the same pair. Suppose otherwise. Choose four distinct positions $t_1,\ldots,t_4$ in $A$, each with a pair occurring on at most half of $A$. This is possible since at most one pair occurs more often. For each of these positions choose a private set of $\Omega(n)$ destinations in $A$ with different pairs, disjoint from the four positions and from the other sets. This can be done greedily since each has at least $|A|/2$ candidates. For fixed $t_i$ and a destination $j$, write $\delta_j=v_{t_i}-v_j\ne0$. Retain at least half the destinations by discarding the smaller of the classes $\delta_j=c$ and $\delta_j=-c$. Shrink the four sets to the same length $L=\Omega(n)$.

Index each set cyclically modulo $L$. Use all $L^3$ choices of four destinations whose indices sum to zero. Swap each $t_i$ with its destination. These permutations preserve the high weight, and two choices differ in at least two destinations. For a crossed block and a differing choice $j,l$ within one set, the changes of the sum $v+w$ at $j,l$ are $\delta_j,-\delta_l$. They cannot both give the new value zero since that would require $\delta_j=-c,\delta_l=c$. Hence at least one position moves outside the two major values per differing choice.

The two major values remain present at $n/2+O(\sqrt n)$ positions each. Moreover the forced first weight is central, since at most 12 coordinates changed. It cannot have two leftover positions, so every crossed block vanishes. Bound (1) now costs $\Omega(B)\sqrt{L^3}=\Omega(n^{3/2}B)$, a contradiction. This proves the claim.

Since at least one entry of the common pair is nonzero, one low support has size at least $|A|-3$. Thus $a\le|A|\le a+2$. The high support size is at most $|A|+1$ and lies in the retained band, so the high weight has **no** leftover position. We can now repeat the swaps with just one exceptional position $t$ and the $\Omega(n)$ positions of the common pair as destinations. For each crossed block with choices $j,l$, the changes at $j,l$ are $\delta,-\delta$ for one fixed nonzero $\delta$. These cannot both give zero since $2c\ne0$. Even one leftover position is impossible, as the new size is within two of the old one and still in the band. Thus we have $R=\Omega(n)$ blocks and all crossed blocks vanish.

The first weight space has multiplicity $d=o(n)$ by the band condition. The subgroup normalizing the lifted torus and projecting onto even permutations supported on $A$ has a subgroup fixing the first weight space pointwise and still surjecting onto $\operatorname{Alt}(A)$. Otherwise, by simplicity, the alternating group would be a quotient of a subgroup of $\mathrm{GL}_d(k)$. For an odd prime $\ell\in\{3,5\}$ different from the characteristic, take the preimage of a group generated by $\lfloor |A|/\ell\rfloor$ disjoint $\ell$-cycles and then its Sylow $\ell$-subgroup. This gives an $\ell$-subgroup with an elementary abelian quotient of rank at least $\lfloor |A|/\ell\rfloor$, contradicting the monomial basis bound of $2d$ on the generator number.

Any two of the swaps used here differ by an even permutation supported on $A$. The subgroup just constructed can therefore carry either diagonal block to the other, fixing the first weight space pointwise. The coefficient subspaces there coincide, so the strengthened version of (1) supplies $\Omega(B)$ independent vectors in the high weight orbit, each guaranteeing slice rank $\Omega(n)$ whenever evaluated nontrivially.

### Finishing with low weights

It remains to show that in either field range a cutoff cannot have all its violations among low weights. Suppose it does. Choose one with representatives $u,v,w$ having largest possible support size $s$ in the first factor, allowing reordering. Then $u+v+w=c\mathbf1$ with $c\ne0$, and for $q>3$ we have $2c\ne0$. Their supports cover all coordinates, so $\lceil n/3\rceil\le s\le h-\sqrt n/2$.

Put $\Delta=h-s$, $t=\lfloor(\Delta-1)/2\rfloor$. The support of $v$ has at least $n-2s$ positions outside the other two supports, and likewise for $w$. On each such private position the corresponding value is $c$. Choose $t$ private positions of $v$ and $4t$ private positions of $w$, possible since $n-2s\ge2\Delta$. Permuting these $5t$ positions gives $R=\binom{5t}t$ pairs $(v_I,w_I)$ indexed by the $t$-subsets $I$ assigned to $v$, leaving $u$ fixed.

For $I\ne J$ the crossed pair forces the first representative $c\mathbf1-v_I-w_J$ supported on the support of $u$ together with the symmetric difference of $I,J$. Its support is strictly larger than $s$ but at most $s+2t<h$, so it is the smallest representative. If low, it contradicts maximality of $s$. If high, the ternary case has already excluded such a component. For $q>3$ the forced high representative has zero as a major value since its support is below $h$. Both $c$ and $-c$ occur on newly changed coordinates, and at least one must be major because there is at most one leftover. Its difference does not have order two, so the centered choice gives a violation with precisely one high weight, contrary to the assumption on this cutoff.

By (1), $Z\ge C_s\sqrt R$. By decreasing successive binomial ratios and Stirling's formula,
$$
 \frac{\log_2(B/C_s)}{\Delta}
 \le\frac{\log_2(B/C_r)}{h-r}
 \longrightarrow 6(1-H_2(1/3))<1/2,\qquad r=\lceil n/3\rceil ,
$$
where $H_2$ denotes binary entropy. But $\binom{5t}t\ge5^t$ by choosing one position in each of $t$ disjoint groups of five. Thus $\log_2(\sqrt R)/\Delta$ has lower limit at least $(\log_2 5)/4>1/2$. Since $\Delta\ge\sqrt n/2$, this gives $Z\ge B\,2^{\Omega(\sqrt n)}$, a contradiction.
This completes the ternary proof. For larger fields each retained cutoff must now supply a violation with precisely one high weight, hence the independent vectors just obtained. Assign them to the tensor and position carrying that weight. For a fixed tensor and position the vectors for different cutoffs remain independent together, because the support sizes of their weights lie between $a$ and $a+3$ for cutoffs spaced at least 20 apart. At least as many coordinate slices have rank $\Omega(n)$, as in (1). Summing these costs over all tensors and positions charges any one nonzero entry at most three times. The $\Omega(\sqrt n)$ cutoffs therefore give
$$
 3Z\ge \Omega(\sqrt n)\,\Omega(B)\,\Omega(n),
$$
the last contradiction. $\square$

## Finite checks

These Python 3 checks cover translations, residue changes, four-coordinate codes and finite binomial comparisons. The proof of the asymptotic bounds is independent of them.

```python
"""Finite arithmetic checks on the two crossed-block constructions."""
from itertools import product
from math import comb

for d in range(2, 8):
    size = 2**d
    for shift in range(1, size):
        pairs = [(i, i ^ shift) for i in range(size) if i < (i ^ shift)]
        assert len(pairs) % 2 == 0
        for bit in (0, 1):
            for i, j in pairs:
                assert i ^ j == shift
                # Prior to the two flips the subset is empty or full.
                changed = size//2-1 if bit else 1
                assert changed % 2 == 1

cases = 0
for m in range(3, 30):
    for c in range(1, m):
        if (2*c) % m == 0:
            continue
        for x, y in product(range(1, m), repeat=2):
            if {x, y} == {c, (-c) % m}:
                continue
            assert not ({(c+x) % m, (c-y) % m} <= {0, c})
            cases += 1

for l in range(2, 12):
    code = [u+((-sum(u)) % l,) for u in product(range(l), repeat=3)]
    for delete in range(4):
        assert len({u[:delete]+u[delete+1:] for u in code}) == l**3

for n in range(200, 800):
    h = n//2
    r = (n+2)//3
    assert comb(n,h)**2 < 2**(h-r)*comb(n,r)**2
print("residue cases", cases, "and 600 binomial comparisons passed")
```
