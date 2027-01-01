# Transport of linear data under solvable permutation groups

**Theorem.** Let $G$ be a solvable permutation group given by generators on $m$ letters. On the same generators give compatible linear or affine actions over explicitly represented finite fields of characteristic $p$. One can compute the full transporter for an ordered list of vector pairs under affine actions and subspace pairs under linear actions in deterministic time polynomial in $p$ and the total bit length. A full transporter is either empty or one movement and generators of the stabilizer of the source in $G$. For fixed characteristic the extension degree may vary.

There is no bound on the exponent or on the matrix image. The input permutations are faithful. Auxiliary representations may have kernels. We use the order estimates and subdivision method of [Solvable linear actions, Sections 2–5](../SolvableLinearActions/README.md). The earlier bound there charges a common multiple of the prime-to-characteristic orders by value. Here we keep scalars out of the enumerated image, recover scalar and translation data separately, and descend the subdivision before making recursive calls.

## 1. Effective data and scalar constraints

Use ordinary permutation group algorithms with stabilizer chains. Membership, generator reduction, point constraints and normal closures take polynomial time. For the last operation adjoin missing conjugates until the subgroup stops growing. Keep auxiliary matrices by the same group operations using straight-line products. For an additional permutation action find the kernel and lifts in the joint action by pointwise stabilization. For any polynomial size image with effective equality and multiplication one can enumerate by generators with lifts and use Schreier generators for its kernel.

**Scalar lemma.** Given a homomorphism $\lambda:G\to E^\times$ by generator values in a finite field, one can impose an exact value, returning a lift if it exists and the full kernel. This also holds for a tuple. This subroutine is polynomial in bit length for arbitrary characteristic and does not require solvability.

Indeed let $M=\operatorname{lcm}(1,\ldots,m)$. Its bit length and prime-power decomposition are polynomially accessible by sieving to $m$. Every image element has order dividing $M$. For each exact prime power $a$ in $M$, use the action of the powered multipliers $\lambda(g)^{M/a}$ by multiplication on the orbit of $1$. This orbit has at most $a\le m$ elements. A candidate $u$ must satisfy $u^M=1$ and the action must carry $1$ to $u^{M/a}$ in each orbit simultaneously. These tests suffice by coprimality of the collection of exponents together with $M$. Use successive point constraints in the joint permutation action. The empty collection when $M=1$ works as well.

For a tuple take a separate orbit for each coordinate and each exact prime power. Impose all point constraints simultaneously on the disjoint union. No bound on a joint orbit of a tuple is needed.

## 2. A projective alternative

Write $D$ for the image of the current group under the linear part on $V=E^n$, with $n>0$. Generate the unital matrix algebra by span and multiplication, compute its radical $J$, and use the flag $J^iV$. We use finite-field radical computation as in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495) or [Optimal factor images, Section 1](../OptimalFactorImages/README.md). On each semisimple layer split the center of the acting algebra into its field factors. In a product of finite fields the subalgebra fixed by $x\mapsto x^p$ is a product of prime fields. Find it by prime-field linear equations and split at the $p$ possible values of a nonscalar fixed element, repeating on each factor. The primitive central idempotents split the layer into isotypic summands. Any proper flag obtained this way suffices for Section 5.

If only one factor remains, the acting algebra is a simple matrix algebra over a finite field of degree $f$ over $E$, by semisimplicity and the finite division ring theorem. If $f>1$, extend scalars by that very center and split again. The $f$ conjugate summands have equal dimension $n/f$, since the $|E|$-power Frobenius permutes them transitively. Use these as ordered layers. For $f=1$ the module is absolutely isotypic.

**Lemma.** In the absolutely isotypic case one can either produce a nonscalar abelian normal subgroup of $D$ or bound and enumerate its projective image in size $n^{O(1)}$.

Here nonscalar means containing a nonscalar element. The argument spells out the scalar bookkeeping in the dichotomy of [Solvable linear actions](../SolvableLinearActions/README.md). For a subgroup $T$ with scalar commutators, the tuples of commutators against its generators define a homomorphism with kernel $Z(T)$. There are at most $n^2$ tuples, since representatives with distinct tuples are nonzero simultaneous eigenvectors with distinct weights in the conjugation action on $\operatorname{End}(V)$. Thus the center can be computed with lifts.

Start with $B=1$, normal in $D$, with scalar commutators and scalar center. Enumerate $W=B/Z(B)$ by multiplying modulo scalar matrices. Its size is at most $n^2$ by the tuple argument. Compute $C=C_D(B)$ by first taking the kernel on the permutation set $W$. Elements of this kernel act on $B$ by multiplying its elements by scalars depending homomorphically on $W$. There are at most $|W|$ such homomorphisms into the cyclic scalar group. Thus a second small image computation gives $C$ exactly.

If $C$ is nonscalar, take its last nonscalar derived term $T$. Derived terms are obtained by normal closure of generator commutators in the preceding group, with all computations on lifts. Solvability and the permutation group order bound ensure polynomially many steps. Then $T$ is normal in $D$ with scalar commutators. Return $Z(T)$ if nonscalar. Otherwise replace $B$ by $BT$. The factors commute, so the center of the product is the product of their centers. The projective order increases strictly since a member of $T$ projectively in $B$ would be scalar by centralizing $B$. Repeat until $C$ is scalar.

The commutator pairing on $W$ is alternating, nondegenerate and $D$-invariant. Any nonzero invariant isotropic subgroup lifts to a nonscalar abelian normal subgroup. In a primary component of exponent $r^j$, $j\ge2$, take $r^{\lceil j/2\rceil}$ times the component. Otherwise each component $P$ is elementary abelian, with a nondegenerate alternating form over $\mathbb F_r$ since distinct primary components pair trivially. These conversions can use the explicit table of $W$ and the at most $n^2$ powers of a generator of the pairing values on a component.

Compute the radical $I$ of the algebra of the induced conjugation action on $P$. If $IP\ne0$ take the last nonzero $U=I^jP$ with $j>0$. Then $U\cap U^\perp\ne0$. Otherwise the invariant decomposition $P=U\oplus U^\perp$ gives $I^jU=0$ and $I^jU^\perp\subseteq U^\perp$, contradicting $I^jP=U$. Return the inverse image of this intersection.

If all components are completely reducible, the image on $W$ has order at most $|W|^a$ by [the solvable order estimates, Lemma 3](../SolvableLinearActions/README.md), applied on each component over its prime field. The kernel on $W$ has index over $C$ at most $|W|$ by the same scalar homomorphism argument. Since $C$ is scalar, the entire projective image has order at most $|W|^{a+1}$. Enumerate it using equality modulo scalars. This proves the lemma.

## 3. Descent of a subdivision

Let $A$ be the nonscalar abelian normal subgroup. Its $p$-part acts trivially, since a normal $p$-subgroup has fixed vectors on a nonzero simple module and its fixed space is invariant. Thus over an algebraic closure $A$ has a simultaneous weight decomposition. The weights form a transitive $D$-set of size $2\le t\le n$. Indeed on a simple copy each orbit sum is invariant, and all copies have the same weights.

Let $\sigma$ be the $|E|$-power Frobenius. It commutes on this set with $D$, so all its cycles have the same length $f\le t$. To find the weights, the commutative algebra $E[A]$ is a product of fields, with one factor per Frobenius orbit. This follows also by extending to the algebraic closure, where it is the full diagonal algebra on the distinct weights by separation of points. Split as in Section 2, use any one factor as an extension of degree $f$, and split there again. The images of the resulting primitive idempotents give all weight spaces, including their permutations by $\sigma$ and $D$.

Choose a primitive quotient on $b\ge2$ blocks of the **joint** permutation group generated by $\sigma$ and $D$. For example identify a pair of points, close the equivalence under generators, and if this leaves several classes pass to the action on the classes. Repeat until every distinct pair generates the universal equivalence. The final action is primitive and solvable, hence of order at most $b^c$ for an absolute $c$ by the same Lemma 3. The original group has index at most $b^c$ over the subgroup fixing the blocks. The sums on these blocks have equal dimension $n/b$.

The permutation of the blocks by $\sigma$ still centralizes a transitive group. Its order is the common cycle length $e\le b$, dividing $f$. Each block sum is therefore defined over the subextension of degree $e$, since its unique reduced echelon basis is fixed by $\sigma^e$. Obtain that subfield by linear equations and carry the block sums and the induced linear data down to it. The degree $f$ was only needed temporarily. This is essential even if many weight spaces were joined into just two blocks.

## 4. Small projective image

Enumerate the cosets of the kernel $H$ of the projective action. For subspaces its linear action by scalars fixes everything. For an affine vector pair apply a representative first and solve the remaining problem in $H$. Write its action as $v\mapsto\lambda(h)v+d(h)$.

Find $K=\ker\lambda$ by Section 1. Its translation image $R$ is the prime-field span of the displacements of the generators. Keep basis lifts. The kernel of displacement in $K$ is normally generated there by the discrepancies of the generators with products of the basis lifts, the commutators of basis lifts and their $p$-th powers. Indeed the quotient is elementary abelian on at most $\dim_{\mathbb F_p} R$ generators and maps onto $R$. This gives lifts of arbitrary translations in $R$ and their full kernel.

If all actions are translations this suffices. Otherwise let $L$ be the field generated by the multipliers over the prime field. The subspace $R$ is closed under these multipliers by conjugation and hence is an $L$-space. Choose an element with multiplier $\alpha\ne1$ and displacement $d$, and put $z=d/(1-\alpha)$. Modulo $R$ this element has a unique fixed point $z+R$, as $1-\alpha$ is invertible in $L$. The action of $H$ on the quotient is abelian, so this point is common to $H$.

To carry $x$ to $y$, solve
$$
 \lambda(x-z)=y-z\pmod R,\qquad \lambda\in L.
$$
If $x-z$ lies outside $R$ there is at most one solution by the field property. Find it by prime-field linear equations, check nonzero membership in the multiplier image and lift by Section 1. Otherwise it suffices that $y-z\in R$, and all multipliers are allowed. Correct any lift by a translation to obtain the exact image. For the point stabilizer, outside the fixed coset only multiplier one works. Inside, correct generators of $H$ to fix the point by translations. In either case add the zero-displacement kernel in $K$. This gives the full stabilizer since its quotient by that kernel is the allowed multiplier group.

## 5. Transport through a flag and cost

For the block case of Section 3 enumerate cosets of the block-fixing subgroup and apply a representative first. Process the ordered summands as a flag for that subgroup. The same flag rule applies directly to the splits in Section 2. Scalar extension preserves the equality test on the original data and never enlarges the acting permutation group.

Start at the top quotient. Once the earlier projections have been matched, carry the pending source data by the movement already obtained and continue inside the whole stabilizer of the matched target. At the next step choose a linear splitting with new kernel layer $B$. For vectors the lifts of the matched vector form an affine space modeled on $B$, so make an affine vector call there. For subspaces the current ambient action has form $(x,y)\mapsto(a x,b y+c x)$. The projected subspace $U$ is already fixed. First match the intersection with $B$ by a subspace call and call this intersection $L$. The remaining subspace data are exactly a map $f:U\to B/L$ specifying the graph modulo $L$. Its transformation is
$$
 f\longmapsto(\bar b f+\bar c)a^{-1}.
$$
This is an affine vector call. Passing to the full stabilizer after each step keeps all possible extensions.

Whenever several cosets succeed with movements $u_i$ and the common target stabilizer inside the subgroup is $S$, the full target stabilizer is generated by $S$ and $u_i u_1^{-1}$. Indeed the solutions in each branch are precisely $S u_i$. Conjugate to get the source stabilizer. This also explains how to process ordered lists, one constraint at a time.

For vectors a proper flag gives children of positive dimensions summing to $n$ after omitting trivial calls. A block split gives at most $b^{c+1}$ children of dimension $n/b$. Thus $n^h$ bounds the positive-dimensional call count by induction for an integer $h\ge c+3$, $h\ge2$. The same holds for subspace children of subspace calls. Each such call adds only polynomially many vector procedures in dimension at most the square of its input dimension. Vector procedures never generate subspace calls.

Along a path of either kind the field degree increases only by a factor at most the ratio of parent to child dimensions. Use the descended field in Section 3 and the equal summands in Section 2. After a child finishes keep its answer as permutations, so sibling calls start over the same parent field. A path can change from subspaces to vectors only once, at polynomial dimension. Temporary splitting fields also have polynomial relative degree. Use multiplication tables over the prime field throughout, so all field descriptions have polynomial length. Permutation generating sets can be reduced after every operation. This proves the claimed time bound and the theorem.
