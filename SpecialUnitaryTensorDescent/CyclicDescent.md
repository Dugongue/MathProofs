# Special-linear tensor comparison and descent of a single array

Let $K=\mathbf F_{s^d}$, $k=\mathbf F_s$, $d>1$, and $\sigma(z)=z^s$. The fields are fixed. Write $D(K/k)$ for comparison of two ordinary covariant three-tensors over $K$ requiring that all three determinants belong to $k^\times$. Use independent spaces and impose no conciseness or symmetry assumption.

**Theorem 1.** There is a deterministic polynomial-time construction of **one** three-tensor $X$ over $K$ from a pair $T,S$ such that the following are equivalent.

1. The pair passes $D(K/k)$.
2. Some three determinant-one changes over $K$ take $X$ to a tensor with all entries in $k$.

If $\gcd(d,s-1)=1$, both are also equivalent to existence of a special-linear comparison from $X$ to $\sigma X$. No compatibility of that comparison with its conjugates is required. Under this coprimality hypothesis the image of the reduction has the promise that special-linear comparison to the conjugate implies actual descent by special-linear changes.

**Corollary.** For $K=\mathbf F_{2^d}$ unrestricted special-linear TI is polynomial-time many-one equivalent to its restriction to pairs $(X,X^{(2)})$, where the superscript means squaring entries. The reduction lands in the promised family of Theorem 1. For $K=\mathbf F_4$ this restricted problem is also equivalent to special unitary tensor isomorphism by *Classical tensor actions and the remaining determinant question*. We do not assert effective descent from an arbitrary isomorphism to the conjugate of a general array.

## 1. Keeping compositions in the reduction to one tensor

Use [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md) with no target offset. At fixed signature and character choices the construction acts on an individual system. Every original comparison has a preferred lift and every output comparison projects to an original comparison with exactly the reported characters. Both operations preserve identities and composition and commute with $\sigma$. Projecting a preferred lift recovers the original comparison.

Use fixed ordered bases for all sums, duals, products and complementary quotient coordinates. All auxiliary constants can be taken in the prime field. For the preferred lift take the named maps on sums and derived spaces, identity on every extra marked coordinate, diagonal corner, anchor and private line, and the induced maps on the quotients. On regular copies use the algebra map, and on the extra modules use the corresponding arrow map and identity on the multiplicity coordinates. Use no shears. These choices preserve compositions, including dual actions since $(AB)^{-t}=A^{-t}B^{-t}$.

In the opposite direction the intrinsic module subspaces of Section 5 of that construction and their product spans give quotient maps which compose. The resulting algebra isotopy has first component $x\mapsto U\phi(x)$ with $U$ the image of the unit. For a second such isotopy with parameters $U',\phi'$, the composite has parameters $U'\phi'(U),\phi'\phi$. To align the named vertex idempotents conjugate by a unit in $1+J$ in the target, with $J$ the radical. Any ambiguity commutes with all the aligned idempotents and so is diagonal with residue one in each corner. It acts trivially on every off-diagonal space. For two consecutive alignments by $u,u'$ one may use $u'\phi'(u)$ on the composite. Consequently the normalized maps on the off-diagonal spaces compose. The map on the common corner $W$ restricts to $\lambda g_i$ on the original summands with $\lambda$ read off from the distinguished scalar line. Dividing by $\lambda$ respects composition. All these operations commute with Frobenius. The initial named inclusions recover the original maps before any padding.

## 2. A cyclic comparison

Assume matching formats. A format mismatch may first be replaced by a fixed negative pair of matching formats. Apply Section 1 to $T,S$ with the three characters their own determinants, so we may suppose each dimension $n_j$ is divisible by $|K|-1$. This also eliminates the sign of all cyclic block permutations, since the dimensions are even in odd characteristic. The new determinant profile is exactly the old one.

Use $d$ blocks in each of three roles. Put $A_0=S$ and $A_i=T$ for $1\le i<d$. Record as tensor the direct sum of $\sigma^i A_i$ in the corresponding triple of blocks. In each role also mark the operator with scalar $\sigma^i\theta$ on block $i$, where $\theta$ has degree $d$ over $k$. Call this system $Y$. Use Section 1 once more for the determinants on the three whole roles. This yields $X$.

A comparison $f:Y\to\sigma Y$ sends block $i$ to $i-1$ modulo $d$, since the marked eigenvalues are distinct. Its restriction is $\sigma^i a_i$ for an arbitrary comparison
$$
 a_i:A_i\longrightarrow A_{i-1}.
$$
Conversely every such tuple works. In multiplicative triple notation its determinant is
$$
 \Delta(f)=\prod_{i=0}^{d-1}\sigma^i\Delta(a_i).
 \tag{1}
$$
The composite $\sigma^{d-1}(f)\cdots\sigma(f) f$ is identity precisely when the maps $a_i$ compose to identity around the cycle. Indeed on a path beginning at $i$, all maps are twisted by that same $\sigma^i$ after accounting for the successive shifts. This criterion passes up on preferred lifts and down on all comparisons by Section 1.

If a comparison $g:T\to S$ has determinant triple in $(k^\times)^3$, take $a_0=g^{-1},a_1=g$ and all other maps identity. The composite is identity and (1) is one. The preferred lift gives an equally compatible special-linear comparison $P:X\to\sigma X$.

## 3. Actual descent

For any such $P$ write $P=\sigma(C)^{-1}C$ in each role, with $\det C=1$. Indeed the $\sigma$-semilinear map $L(v)=P^{-1}\sigma(v)$ satisfies $L^d=1$. Its fixed vectors span over $K$. Otherwise a nonzero linear functional $\ell$ vanishing on them gives
$$
 \sum_{j=0}^{d-1}\sigma^j(t)\ell(L^j v)=0
$$
for all $v$ and $t$, by summing the translates of $tv$. The polynomial in $t$ has degree less than $|K|$ and coefficient $\ell(v)$ at $t$, a contradiction. Take a basis of fixed columns as $C^{-1}$. Then $\det C$ is in $k^\times$, so left multiplication by a matrix over $k$ can make it one. This gives $\sigma(CX)=CX$ with the three changes understood. Conversely any such special-linear descent gives a compatible $P=\sigma(C)^{-1}C$.

Suppose therefore that $X$ descends by special-linear changes. Project the compatible comparison to $Y$. Write $H$ for the determinant image of the ordinary automorphisms of $T$, and $b_i=\Delta(a_i)$. Compatibility implies $\prod b_i=1$. By (1),
$$
 1=\prod_{i=1}^{d-1}b_i^{s^i-1}
 =\left(b_1\prod_{i=2}^{d-1}b_i^{1+s+\cdots+s^{i-1}}\right)^{s-1}.
$$
Every $b_i$ for $i\ge2$ belongs to $H$. Hence the expression in parentheses belongs to the actual determinant coset $b_1H$ of comparisons from $T$ to $S$. Its three coordinates belong to $k^\times$, proving necessity. Nothing about the realizability of arbitrary independent coordinates of $H$ was assumed.

## 4. When one comparison suffices

Even without compatibility, (1) implies $b_1^{s-1}\in H$ since $b_0b_1\in H$ and $b_i\in H$ for $i\ge2$. Conversely this condition suffices for (1) by taking $a_i$ identity for $i\ge2$ and choosing $a_0$ with determinant $b_1^{-s}$. This is exactly invariance of the determinant coset under $\sigma$.

Write $r=(s^d-1)/(s-1)$. If $\gcd(d,s-1)=1$ then $\gcd(r,s-1)=1$. Choose $e$ divisible by $r$ and congruent to one modulo $s-1$. Now $b_1^e$ belongs to $b_1H$ and is fixed by $\sigma$. This proves the remaining assertion and the corollary.

The arithmetic condition matters. For $s=3,d=2$ take a free line and report the character given by its square in the first coordinate, with the other two trivial. Apply the three-character construction and multiply the target in the first mode by a matrix with determinant a generator of $\mathbf F_9^\times$. The first determinant coset consists of the nonsquares. It is Frobenius-stable but contains no element of $\mathbf F_3^\times$. Thus the resulting cyclic comparison can succeed without descent. All steps use constant extension degree and polynomial dimensions.

The construction changes the form of the unresolved comparison. In particular a comparison of $X$ to its conjugate in ordinary TI still ignores the orientation condition. No unrestricted reduction to ordinary TI follows here.
