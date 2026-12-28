# Entire tensor genera with surjective restriction after every base extension

Let $E/K$ be a finite abelian extension of global fields with group $G$ of exponent dividing $m\ge2$. Write $R=\mathbf Z/m$, let $W$ be finite free over $R$, and use $W^*=\operatorname{Hom}_R(W,R)$. Choose an arbitrary submodule
$$
D\ \le\ G\otimes_R W^*
$$
such that $D\cap(L\otimes_R W^*)=0$ for each decomposition subgroup $L$ of $E/K$. For $J\le G$ write $D_J=D\cap(J\otimes_R W^*)$. These are actual intersections since $W^*$ is free.

**Theorem.** There is a single concise absolutely indecomposable three-tensor of consecutive dimensions with finite commutative étale special stabilizer split by $E$ whose full based ordinary and special-linear genera over every finite extension $B/K$ are naturally
$$
\mathcal G(B)=\operatorname{Hom}_R(D_J,R),\qquad
J=\operatorname{Gal}(E/(E\cap B)).
$$
All restriction maps are surjective. They are dual to inclusion of the indicated submodules. The construction works also for global fields of characteristic dividing $m$. The genera also occur for local symmetric Frobenius algebras with fourth radical power zero by *Local symmetric algebras realizing finite étale obstruction sets*.

In particular every locally trivial class after extension comes from one over the original field. This feature is independent of the equivalence pattern of the original list. We compare two realizations of the same pattern below.

## 1. The coefficient module

Use the perfect pairing between $\operatorname{Hom}(G,W)$ and $G\otimes_R W^*$ given on simple tensors by evaluation. Here all homomorphisms are additive. Perfection follows by decomposing $G$ into cyclic summands and choosing a basis of $W$. The dual with values in $R$ is exact on finite modules killed by $m$: identify $R$ with the $m$-torsion in $\mathbf Q/\mathbf Z$ via $1\mapsto1/m$ and extend characters using divisibility. In particular an annihilator determines its subgroup and restrictions of linear functionals are onto.

Put $V=D^\perp\le\operatorname{Hom}(G,W)$. On $M=W\oplus V$ define
$$
g(w,A)=(w+A(g),A).
$$
This is an action since $A$ is additive. The product of any two augmentation operators is zero. It defines a finite étale coefficient group even in residue characteristic. For any $J$ the annihilator of the image of $V$ in $\operatorname{Hom}(J,W)$ is $D_J$, by the evaluation pairing. In particular restriction of $V$ to every subgroup of a decomposition group is onto the entire Hom group there.

## 2. Local kernels and transfers

Let $B$ be as above. A locally trivial class in $H^1(B,M)$ becomes trivial over $BE$, since there it is a continuous homomorphism into a constant finite group and Chebotarev tests its image. Thus it inflates from $J$. Its projection to the constant quotient $V$ is likewise a homomorphism trivial everywhere locally and is zero. Since the $J$-action on $V$ is trivial this says that a representing cocycle has all values in $W$. It is just a homomorphism $J\to W$. Its possible coboundaries are exactly $g\mapsto A(g)$ for $A\in V$.

Conversely every such homomorphism represents a locally trivial class. The local image is contained in a decomposition subgroup and evaluation from $V$ is onto there. Hence
$$
\Sha^1(B,M)=\operatorname{Hom}(J,W)/\operatorname{res}_J V
\simeq \operatorname{Hom}_R(D_J,R).
$$
The equality is natural under restriction, including for extensions not contained in $E$. Realize the coefficient group using *Small tensors for abelian Galois modules*. Its stabilizer cohomology identifies the two stated genera with this kernel.

For an inclusion $J'\le J$ of intermediate-field subgroups, corestriction is explicit. For a functional on $D_{J'}$ choose any extension to $D_J$ and multiply it by $[J:J']$. This is independent of the extension since $[J:J']D_J\subseteq D_{J'}$. It is the cohomological transfer by the restriction–corestriction identity and surjectivity. In particular for elementary abelian $G$ and $m=p$ all proper intermediate transfers vanish.

## 3. Independent forbidden subgroups

For $G=\mathbf F_p^b$, $m=p$, choose any collection $\mathcal C$ of subspaces $P$ contained in no decomposition subgroup. Take $W=\bigoplus_{P\in\mathcal C}P$ and let $D$ be spanned by the maps $W\to G$ given by projection onto one summand followed by inclusion. The image of a combination is the sum of the subspaces on which its coefficients are nonzero. Thus the local hypothesis holds and
$$
\mathcal G(B)=\mathbf F_p^{\{P\in\mathcal C\mid P\subseteq J\}}.
$$
Restriction deletes exactly the invisible coordinates. Equivalence of two selected classes is tested by their difference, so a single pair represents any desired subset of forbidden subgroups.

For cyclic decomposition groups and all $k$-planes with $2\le k\le b$, a subgroup $J$ of dimension $r$ gives genus dimension equal to the Gaussian coefficient $\binom{r}{k}_p$. This contrasts with the dimension $p^{b-r}\binom{r}{k}_p$ from *Independent local obstructions in one genus*. The previous construction has exactly the same base comparison profiles but includes extra classes over some intermediate fields. Thus even all pairwise comparison data for the original genus over all finite extensions do not determine the full genera there. For a strict example take $b=3,k=2,r=2$ and a locally cyclic elementary abelian extension; dimensions one and $p$ differ. At $p=2$ such extensions arise by adjoining square roots of primes chosen successively one modulo eight times the product of preceding primes, by Dirichlet's theorem and quadratic reciprocity.

Writing $u=\binom{b}{k}_p$, our coefficient module has dimension $((b+1)k-1)u$. It decomposes into $u$ independent blocks, since the pairing conditions on $V$ separate across the summands. In the presentation construction of *Small tensors for abelian Galois modules* take the disjoint union of the colored variable and constraint sets of the individual blocks with separate colors, then apply the single simplex graph construction once. Automorphisms form the product since all names are distinguished. The size bound is therefore linear in $u$ times the bound for one block.

## 4. Uniform dimension thresholds

Assume $G=\mathbf F_p^b$ has cyclic decomposition groups. Identify $W$ and $G$ with the additive space of $\mathbf F_{p^b}$, and choose $1\le s<b$. Let $D$ consist of the maps
$$
x\longmapsto\sum_{i=0}^{s-1}a_i x^{p^i},\qquad a_i\in\mathbf F_{p^b}.
$$
These maps are linear over $\mathbf F_p$. The polynomial root bound makes their coefficient parametrization injective and gives minimum nonzero rank at least $b-s+1$. Thus $D$ has dimension $bs$, satisfies the local hypothesis and gives a coefficient module of dimension $b+b^2-bs$.

For any subgroup $J$ of dimension $r$ the exact formula is
$$
\dim_{\mathbf F_p}\mathcal G(B)=b\max(0,r-b+s).
$$
Indeed if $r\le b-s$ no nonzero image can lie in $J$. Otherwise projection onto $G/J$ gives the lower bound $bs-b(b-r)$ on the dimension of the subspace of maps taking values in $J$. Quotient $J$ further by any subspace of dimension $b-s$. Composition with this quotient is injective on those maps by the rank bound, giving the matching upper bound.

Every subspace of maps with the same lower rank bound satisfies the same upper bound at every $J$ by the same quotient argument. This construction attains all these bounds simultaneously. This optimality concerns the indicated matrix-space realization. It is not an absolute size bound on all possible stabilizers.

For $s=1$ the base genus has $p^b$ classes and collapses to one over every finite extension meeting $E$ nontrivially. For general $s$ the least degree merging the **entire** genus is $p^s$, and all inclusion-minimal fields are exactly the fixed fields of the $(b-s)$-dimensional subspaces. Indeed surjectivity makes merging equivalent to dimension zero. Every successful extension contains its successful intersection with $E$, and the dimension criterion determines the maximal successful subgroups.

## 5. Lift counts

For every successful comparison between the normalized consecutive-dimensional models the number of rational special transporters is $|M^J|$, since commutative twisting leaves the stabilizer unchanged. By the action formula
$$
|M^J|=|W|\cdot |\ker(V\to\operatorname{Hom}(J,W))|
=\frac{|W||V||D_J|}{|\operatorname{Hom}(J,W)|}.
$$
Consequently for the dimension-threshold examples at fixed $r$ the exact count is constant across all such fields, even over extensions outside the prescribed tower.

The linearized polynomials in Section 4 are the classical construction of maximum rank distance spaces; see E. M. Gabidulin, *Theory of codes with maximum rank distance*. For descent and transfers see J.-P. Serre, *Galois Cohomology*. The application here is to exact genera, their restriction maps and transporter counts.
