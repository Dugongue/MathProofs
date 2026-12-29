# One projected Sylow subgroup for tensor comparison

Fix $k=\mathbb F_q$ of characteristic $p$. Take a bilinear map
$$
                         T:X\times Y\longrightarrow Z
$$
on nonzero finite-dimensional spaces over $k$ with the three modes distinguished. Write $n$ for the dense input length with dimensions included and encoding length invariant under changes of bases. Denote by $H\le \operatorname{GL}(X)$ the image on $X$ of its full automorphism group. Thus for $T_i=T(x_i,-)$ in a basis of $X$, a matrix $g$ belongs to $H$ exactly when some invertible $C,B$ satisfy
$$
                  C T_i = \left(\sum_j g_{ji}T_j\right) B
                         \qquad\text{for every }i .
$$
We give total UP conditions on just this projected group and the slope behavior of the tuple. There is no Sylow condition on the other two projections.

For a subspace $F\le X$ call $F$ sufficient if
$$
           \frac{\dim T(F,W)}{\dim Z}\ge \frac{\dim W}{\dim Y}
                      \qquad(W\le Y),                         \tag{1}
$$
where the value on a pair of spaces means the linear span of the outputs. The tuple will be called polystable here if $X$ is sufficient and every equality space $W$ for $F=X$ has a complement $W'$ in $Y$ such that $T(X,W')$ complements $T(X,W)$ in $Z$. Both sufficiency and polystability are deterministic polynomial tests by [Weighted anchors](WeightedAnchors.md), Sections 1 and 7. In particular strict inequality for every proper nonzero $W$ together with sufficiency implies polystability.

**Theorem.** Let $c=c(n)$ be a polynomial-time computable nonnegative integer of size $O(\log(n+2))$. For polystable tuples each of the following conditions on $H$, taken separately, gives a total language in UP.

1. A Sylow $p$-subgroup $P$ of $H$ satisfies
$$
                    q^{\binom{\dim X}2}/|P|\le q^c.
$$
2. In even dimension a Sylow $p$-subgroup of $H$ is conjugate to a full Sylow $p$-subgroup of a symplectic or special unitary group on $X$ over $k$. Use the standard nondegenerate alternating form or, if $k$ has an involution of order two, a hyperbolic skew-Hermitian form.

More generally Section 2 gives a total criterion including these cases and allowing larger flag steps after a sufficient subspace has been reached. The successful recognition gives generators and order of the full group of triples. Positive comparison to any target with the condition imposed on the source, and negative comparison with the condition imposed on both sides, belong to UP. For a positive pair one can also require prescribed determinants on the three maps and compute all determinant counts on the successful recognition.

Here and below language conditions include the polystability test. The special unitary case is for a group in its natural representation over the quadratic extension of its fixed field.

## 1. Deterministic transport with a sufficient prefix

A flag $0=X_0<X_1<\cdots<X_l=X$ has jumps $d_j=\dim X_j/X_{j-1}$. Given a flag and a polystable tuple let $h$ be the first index for which $X_h$ is sufficient. Fix a constant $a\ge 2$ and numbers $u,v=O(\log(n+2))$. Suppose
$$
         \sum_{j: d_j\ge a}d_j^2\le u,
                 \qquad
         \sum_{j\le h: d_j\ge2}d_j^2\le v.                    \tag{2}
$$
Given two such tuples with flags of equal dimensions, we can deterministically compute the coset on $X$ of all tensor comparisons matching these flags, in polynomial time. One may also require matching any polynomial list of prescribed subspaces of $X$ and prescribe identity actions on selected grades for stabilizers. Output includes a representative if nonempty, homogeneous generators and order. The first sufficient indices must agree.

Choose splittings and list possible linear identifications on all grades of size at least $a$, and also on all grades of size at least two up to and including index $h$. There are at most $q^{u+v}$ simultaneous choices. With these identifications fixed the remaining homogeneous group preserves the flag, acts by the identity on the enumerated grades, and permits general linear groups on the other grades. Additional subspace constraints are imposed by [filtered transport](SylowModes.md), Section 5. All the grade groups remaining are of bounded degree over the fixed field. Their product has a faithful permutation representation on the disjoint union of the individual vector sets, and every subgroup has nonabelian composition factors of bounded order. The kernel on the grades is unitriangular. These features persist under all subsequent restrictions inside this group.

Pull the target back by a representative of the surviving label coset. The remaining label group is upper triangular on $X_h$ in a basis adapted to the split flag. On the rest there is no need to refine the bounded steps. Use the square tuple of [Weighted anchors](WeightedAnchors.md), Section 7, ordering the enlarged label set with the labels from $X_h$ first. Matrix unit indices can be taken in consecutive copies of the ordered prefix and then copies of the suffix. Thus the enlarged label action remains triangular on the prefix.

We detail the adaptation of the weighted proof. Use the full tuple to test polystability and take original anchors. On the prefix alone perform the weight isolation of Section 2 there. It has full rank by (1), and no semisimplicity is required of this restriction. Use the resulting row and column changes on the entire tuple. Give all suffix labels the same weight $w$, strictly larger than every prefix weight and sufficiently large that the changed suffix matrices have positive valuation on both sides. This is possible with polynomial $w$ by the Laurent bounds on the changes. Thus the special tuples are precisely the special prefixes with zero suffix. The necessary comparison of singleton multidegrees follows by restriction to the prefix.

The weighted label matrices with entries $t^{w_i-w_j}g_{ji}$ on allowed positions are still integral, and at zero they act diagonally on the prefix and separately on the zero suffix. Consequently the common special anchor, the inverse substitutions and the agreement on the semisimple quotient in Section 3 there apply unchanged. In particular no assertion about a diagonal action on the entire suffix is needed. For the square-zero lifting in Section 4 use the same filtered transport as above on the given group, with the bounded grade permutation image replacing the diagonal group. The vector and subspace results of [Luks and Miyazaki, Theorem 1.4](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=4) cover this case. The linear representations on successive enlarged spaces are obtained by the same substitutions. The precision and descent of Sections 5 and 6 apply verbatim since the degree bounds use only the weight bound and integrality, and polystability supplies semisimplicity for the full original tuple.

The resulting cosets for the list entries have a common homogeneous subgroup, namely the group also fixing all enumerated grades pointwise. Keep its generators and differences of successful representatives. The order is the order for that subgroup times the number of successful list entries. This proves the deterministic assertion.

## 2. The total criterion

Use the constants and the single-space tests of [Classical flags](ClassicalFlags.md), Section 1, for a fixed $\lambda\ge1$ and the chosen $c(n)$. Write $D,B$ for the bounds there and put
$$
       a=8\lambda+4,\quad u=32(c+B),\quad
       v=u+a^2 C_0\lceil\log_q(n+2)\rceil
$$
for a fixed positive integer $C_0$.

Require polystability. For a Sylow $p$-subgroup $P$ of $H$ impose the single-space tests of that section on $X$. In every invariant interval of dimension greater than $D$ the group must pass one of the order, transvection or Siegel radical tests. Use the list $\mathcal R$ consisting of $P$ itself, the kernels of $P$ on all intervals of dimension at most $D$, and the kernels of the individual first-superdiagonal entries on each larger interval having a unique invariant complete flag. All these are normal subgroups of $P$ of index at most $q^B$. For each $R\in\mathcal R$, require (2) for its socle flag on $X$, obtained from zero by taking the entire fixed subspace in the successive quotients. The first inequality is already part of the single-space tests. The second is the extra condition here. All requirements are independent of the choice of Sylow subgroup by conjugacy in $H$.

We prove that this criterion has the conclusions of the theorem. Throughout the proof $H$ means just the image on $X$. The kernel on $X$ of the group of triples can have an unrestricted $p$-part.

### Certifying a Sylow subgroup

Guess a flag in $X$ using unique reduced coordinates and check (2), including the first sufficient index determined by (1). Find the whole subgroup of $H$ preserving this flag and acting identically on its grades, and call it $P$. This is deterministic by Section 1 even though $H$ is still unknown. Require that its socle flag be the guessed one. Compute also the order of the full flag stabilizer in $H$, again by Section 1. Require its $p$-part to equal $|P|$.

These tests imply that $P$ is Sylow in $H$. Otherwise a larger $p$-subgroup containing $P$ would contain a strictly larger normalizer of $P$ by the normalizer condition, and this normalizer preserves the socle flag. Conversely the socle flag of a true Sylow subgroup satisfying the criterion passes these tests, since the strict kernel of the flag is a $p$-group containing that Sylow subgroup. Verify all remaining conditions of the criterion. They are polynomial checks given $P$, by the invariant subspace bound and tests of [Classical flags](ClassicalFlags.md), Section 1, and the sufficiency test for prefixes. In particular the list $\mathcal R$ has polynomial size.

### Recovering the group

For $P\le L\le H$ the generation result of [Classical flags](ClassicalFlags.md), Sections 2 and 3, applies to these subgroups of $\operatorname{GL}(X)$. It is a purely group-theoretic implication of the single-space tests. On an irreducible section of $X$ for $L$ of dimension exceeding $D$, the image contains the special linear, symplectic or special unitary group in its natural representation and lies in the corresponding general linear or similitude group. The images of $P$ there are full Sylow subgroups. The normal subgroup generation in each such section uses normalizers of the simple-entry kernels and of $P$. On the small sections it uses the kernel on the whole section. Lifting through the preceding section kernels by Sylow conjugacy gives
$$
                 L=\langle N_L(R): R\in\mathcal R\rangle .
$$
One may enlarge each normalizer to the stabilizer in $L$ of the socle flag of $R$, since this still lies in $L$ and contains that normalizer.

Consequently whenever $L$ is obtained from $H$ by imposing additional subspace stabilizations in $X$ and contains $P$, we can find generators of $L$ by computing all these enlarged groups by Section 1. Each computation uses the original flag for the indicated $R$, satisfying (2), and the additional subspaces. In particular we obtain generators of $H$ itself.

### Selecting one certificate

Use the deterministic selection in [Classical flags](ClassicalFlags.md), Section 4, on $X$ alone. We spell out why its use here still gives uniqueness. Filter the list of $P$-invariant subspaces using generators of $H$. This is the **entire** lattice for $H$. Use only the resulting lattice with fixed coordinate conventions to choose a composition series for $X$. Start at $L=H$. Refine the series one factor at a time by a complete flag on that factor, preserving the full $p$-part of the current order. Require $P$ to fix each choice and impose its stabilization by adding the inverse images of the flag terms as subspace constraints. Thus generators of the current $L$ are always available by the preceding paragraph.

On a small factor enumerate the current image and choose the first flag with orbit size prime to $p$. Such a flag exists by a Sylow subgroup, and enumeration costs at most $q^{O(D^2)}$ times a polynomial. On a large factor the current image either still contains the original special group, or has a normal Sylow subgroup with a unique invariant complete flag. This is the earlier-factor kernel dichotomy of Section 4 there. In the second case take that flag. In the first case take a deterministic complete flag for the linear type or complete a maximal totally isotropic flag by orthogonal complements in the other types. The cited construction obtains the type by the Sylow order and the form up to scalar from the current generators. Such flags form one orbit of size prime to $p$ with an explicit order formula. The unique-flag case is distinguished by testing invariance of the complete flag fixed by the current Sylow subgroup. All choices hence depend only on the actual current group in the given coordinates.

The resulting chain of stabilizers is therefore intrinsic to the input with its fixed coordinates. Every index is prime to $p$, and the final group preserves a complete flag. It has a unique Sylow $p$-subgroup given by the strict kernel on that flag. This is the only possible $P$ surviving all tests, and it gives a successful guess whenever the criterion holds. Its socle flag has a unique description. This proves total UP recognition. Multiplying the recorded indices by the final order gives $|H|$, the final order being available by Section 1 on a complete flag.

### Comparison, generators and counts

Run the recognition procedure on the two inputs. On qualifying inputs compare using the selected socle flags in Section 1. This detects unrestricted isomorphism since any comparison can be adjusted by a target automorphism to match the two Sylow subgroups in the projected groups, hence their socle flags. The criterion is invariant under comparison, so for positive comparisons with the condition imposed on the source one may require successful recognition on both sides. For negative comparison require both successful recognitions as part of the language. All choices after the guesses are deterministic, including the comparison when dimensions disagree.

Lift the generators of $H$ and any comparison by [Weighted anchors](WeightedAnchors.md), Section 6. The remaining kernel consists of units of the endomorphism algebra of the diagram of arrows $T_i$. Compute its generators and order as in [Section 2 on unit groups](SliceLists.md). This gives the full group of triples and its order by multiplication. Its determinant image is generated by the determinant triples of these generators. Translate that image by the determinants of a comparison on a positive pair. Each attainable triple has count equal to the full group order divided by the determinant image order, and every other count is zero.

## 3. Classes included

Suppose the first condition in the theorem holds. The single-space tests are satisfied by [Sylow modes](SylowModes.md), Section 1, and [Classical flags](ClassicalFlags.md), Section 5. Indeed the total loss bounds the loss on every interval by using an invariant complete flag through its endpoints and counting the remaining strictly upper triangular entries.

For each listed $R$ its socle flag has jumps $d_j$. Since $R$ acts identically on every grade, its order is at most
$$
                   q^{\binom{\dim X}2-\sum_j\binom{d_j}2}.
$$
On the other hand $|R|\ge q^{\binom{\dim X}2-c-B}$. Since $d^2\le4\binom d2$ for $d\ge2$, the sum of squares of all jumps of size at least two is at most $4(c+B)$. This gives (2) even if the first sufficient prefix is $X$. The exact condition in the theorem is checked by the verified Sylow order.

Next suppose $P$ contains a full symplectic or unitary Sylow subgroup as in the second condition. The single-space tests follow by [Classical flags](ClassicalFlags.md), Section 5, with the flag complete on the first half-space $E$. Every $P$-invariant subspace is comparable with $E$ by the Siegel radical, and $E$ is invariant. On $E$ and on $X/E$ the images of $P$ are full upper unitriangular in suitable bases.

For a listed $R$ its socle flag is $P$-invariant by normality. Intersect the flag with $E$ and project to $X/E$. Write the respective jumps as $x_j,y_j$ with zeros allowed. Then $d_j=x_j+y_j$, and there is at most one $j$ with both summands positive by comparability with $E$. In each half the projected image of $R$ has index at most $q^B$ in the projected image of $P$, and it acts trivially on the grades of the induced flag. Hence
$$
                    \sum_j\binom{x_j}2\le B,\qquad
                    \sum_j\binom{y_j}2\le B.
$$
The sum of squares of the jumps $d_j\ge2$ is at most $16B+4$, using $(x+y)^2\le2x^2+2y^2$ at the possible crossing and allowing two unit contributions there. This implies (2).

The second condition in the theorem asks for equality up to conjugacy. Check the corresponding exact Sylow order from [Classical flags](ClassicalFlags.md), Section 2. For the chosen type test preservation of a compatible form and containment of the indicated unipotent subgroup by Section 6 there, with a complete flag on $E$ required in the last step. Preservation of the form and a Sylow order force a full Sylow subgroup. Conversely such a subgroup passes by its hyperbolic coordinates.

More generally suppose the single-space tests hold and there is a $P$-invariant sufficient subspace $F$ of dimension at most $C_0\lceil\log_q(n+2)\rceil$. For every $R\in\mathcal R$ the socle filtration contains $F$ by step $\dim F$ or ends sooner. Indeed the image of $F$ modulo every step, if nonzero, has a nonzero fixed vector. Consequently $h\le \dim F$ for every listed flag. The first bound of (2) pays for all steps of size at least $a$, and the remaining steps through $h$ cost at most $a^2\dim F$. This proves (2). No choice of $F$ enters the certificate.

These results leave unrestricted tensor comparison open. In particular the argument uses polystability to turn the marked algebra comparison into a module comparison, and it uses the projected Sylow conditions to recover and select the flags.
