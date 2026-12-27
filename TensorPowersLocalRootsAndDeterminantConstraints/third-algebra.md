# Local fibers and arbitrary tensor roots at every power

Let $K$ be a global field and $L/K$ a finite Galois extension of degree $n$. Define

$$
R_i(E)=E[X_1,\ldots,X_i]/(X_1^2,\ldots,X_i^2),\qquad
A=K\times\prod_{i\ge1} R_i(L)^{a_i},
$$

where superscripts here denote direct products, the multiplicities have finite support and $a_1>0$. In particular $A$ can be the product of $K$ and the dual numbers over $L$. Write $T$ for multiplication, $D=\dim_K A$ and $T_r=T^{\otimes r}$, regrouping corresponding modes in fixed tensor product bases. Write

$$
U_F=\operatorname{Nm}_{L\otimes_K F/F}((L\otimes_K F)^\times),\quad
Q_F=F^\times/U_F,\quad Q=Q_K,\quad
W=\ker(Q\to\prod_v Q_{K_v}).
$$

Use additive notation for quotient groups. Equivalence always permits three independent changes of basis, with no mode permutations.

**Theorem.** For every positive integer $r$ the following hold.

1. Every tensor locally GL-equivalent to $T_r$ is globally GL-equivalent to $T_r$. Inside this global orbit the SL-orbits are parametrized by $Q$, with origin $T_r$. The entire fiber of local SL-equivalence to $T_r$ is $W$.
2. Under these identifications tensor product adds classes, including between different levels. Taking the $r$-th power from level one acts by multiplication by $r$. Thus among locally equivalent classes the kernel is $W[r]$ and the cokernel is $W/rW$.
3. If an arbitrary three-tensor $S$ over $K$ has $S^{\otimes r}$ locally GL-equivalent to $T_r$, then $S$ is GL-equivalent to $T$. Consequently a class in $W$ at level $r$ admits an SL-equivalent $r$-th tensor power of any tensor precisely when it belongs to $W\cap rQ$. For $n\mid r$ **every nonzero class in the local fiber has no such global root**, although it has an SL-equivalent power over every completion. For $\gcd(r,n)=1$ each local-fiber class has a unique root class and that class lies in the level-one local fiber.

## Product structure and determinants

For two positive indices, tensoring the corresponding blocks gives $n$ copies of $R_{i+j}(L)$ since $L\otimes_K L\simeq L^n$. Thus $A^{\otimes r}$ has the same displayed shape, with multiplicities given by the coefficients of

$$
P(z)^r,\qquad P(z)=1+n\sum_{i\ge1}a_i z^i,
$$

where each positive-degree coefficient is divided by $n$. In particular the linear multiplicity is $ra_1$.

For multiplication $\mu$ the action is $h\mu(f^{-1}-,g^{-1}-)$. In the stabilizer, evaluating at the unit gives $(f,g,h)=(as,bs,abs)$ for units $a,b$ acting by multiplication and an algebra automorphism $s$. Indeed $h=bf=ag$ makes $a=f(1),b=g(1)$ units, and then $s=(ab)^{-1}h$ is multiplicative. In determinant coordinates $(x,y,z)\mapsto(z/y,z/x,xy/z)$ the stabilizer image is the product of two full unit determinant groups (use the scalar summand) and the automorphism determinant group.

Over $F/K$, split $L\otimes_K F$ into field factors. The local algebra blocks are distinguished by their residue fields and tangent dimensions. A permutation of isomorphic nonscalar blocks has positive sign as each block dimension is even. A residue-field automorphism acts on coefficients with determinant a sign, raised to the even power $2^i$. After these operations the remaining maps are linear over their respective coefficient fields, since separable coefficients lift uniquely through nilpotents (apply the simple-root criterion to a primitive element). Thus their determinants are norms. Conversely scaling the variable on the dual-number blocks realizes all of $U_F$. Since the kernel of the determinant triple is the product of the SL groups, the orbit parameter is exactly $xy/z$ modulo $U_F$.

For levels $s,t$ the tensor product of transporters gives class $D^t c_s+D^s c_t$ by the determinant of a Kronecker product. Scalar norms show $nQ_F=0$ and $D\equiv1\pmod n$, proving additivity.

## Descent at every level

We prove ordinary local-global rigidity for any algebra of the displayed shape. Given a locally equivalent bilinear product $*$, choose $a,b$ with $L_a,R_b$ invertible. Their determinant polynomials are nonzero by local equivalence, and $K$ is infinite. The product $x\circ y=R_b^{-1}(x)*L_a^{-1}(y)$ has unit $a*b$. Locally if $h(x*y)=f(x)g(y)$, the map $x\mapsto(f(a)g(b))^{-1}h(x)$ identifies this unital product with the model. Associativity and commutativity descend. Call the resulting algebra $C$.

Its nilradical $J$ commutes with completions. Indeed completions are separable extensions, so reduced finite algebras stay reduced, and nilpotent ideals stay nilpotent. In characteristic $p$ the separability criterion follows because a uniformizer is a $p$-basis of $K$ remaining $p$-independent locally by valuations. Here $[K:K^p]=p$ by comparison with a rational function subfield and its Frobenius image. The quotient $C/J$ is étale by local verification and lifts uniquely as coefficient algebra by simple-root lifting.

Partition its field factors by the rank of $J/J^2$ over each factor. The rank-zero part is $K$. For rank $i>0$ this étale algebra is everywhere locally the corresponding power $L^{a_i}$. It is therefore globally that power. In a common finite Galois splitting field, Chebotarev gives the same fixed-point counts on embeddings for every group element as for $a_i$ regular copies of $\operatorname{Gal}(L/K)$. The kernel is identical and the resulting quotient action is free, proving the assertion. In particular mixing isomorphic factors locally creates no additional étale forms.

It remains to recognize each local algebra $H$ over its residue field $L$ with maximal ideal $I$ and tangent rank $i$. It becomes $R_i$ at every completion of $L$, because any local identifications can only permute matching factors and act on their coefficients. If the characteristic is two, every element of $I$ squares to zero by local verification. Lift a tangent basis arbitrarily. These lifts generate by nilpotence, and dimension $2^i$ gives the desired isomorphism.

In other characteristics consider the projective locus of tangent vectors squaring to zero in $I^2/I^3$. In the model it is the reduced union of the $i$ coordinate points, by the equations $x_jx_k=0$ for $j\ne k$. It is therefore finite étale of degree $i$, split at every place, hence split globally by Chebotarev. The resulting lines form a basis of tangent directions. For each line choose a nonzero vector and a lift $u\in I$. We show it can be corrected to square zero.

In a local model the square-zero lifts of that vector are precisely $X_j$ times units with the prescribed constant term, after choosing the corresponding axis. Indeed writing a lift as $X_j b+c$ with $b,c$ independent of $X_j$ and $b$ a unit gives $2bc=0$ when the square vanishes. The following linear lifting argument avoids any rational-point assumption on this description. Starting with $u^2\in I^3$, suppose $u^2\in I^{k+1}$ for $k\ge2$. Seek $w\in I^k$ satisfying

$$
2uw\equiv-u^2\pmod {I^{k+2}}.
$$

Locally write $u=X_j b+c$ as above. The coefficient of $X_j$ in $u^2$ shows $c$ has order at least $k$, so $w=-c$ works locally. Linear solvability descends to $L$. Replace $u$ by $u+w$ and iterate until the square vanishes. The corrected lifts generate and dimension again yields $H\simeq R_i(L)$. This completes descent.

## Cancellation of arbitrary roots

We give the details because the power map within one orbit alone cannot exclude roots coming from unrelated tensors. Regard $S$ as $V\times Y\to Z$. All three mode maps are concise (the input radicals vanish and outputs span), since failure would persist under powers. Its centroid $C$ consists of triples sending $S$ to the same tensor by precomposition on either input or postcomposition on the output. Each projection is injective. The three maps to the ambient tensor space from the separate endomorphism spaces are injective and the centroid identifies with the intersection of their images.

Under tensor products of concise tensors this intersection tensorizes. Indeed for subspaces $M_j,N_j$ one has $\bigcap_j(M_j\otimes N_j)=(\bigcap_j M_j)\otimes(\bigcap_j N_j)$ by imposing the two sets of factor conditions separately. Each mode image of a product is the tensor product of the corresponding images, since endomorphism spaces tensorize. For commutative unital multiplication the centroid is the regular algebra on all three modes, by evaluation at the unit. Ordinary equivalence conjugates these triples. By descent $S^{\otimes r}$ is ordinary multiplication up to equivalence, so its centroid is $A^{\otimes r}$. Embedding each triple of $C$ into this centroid on one position with identity elsewhere shows that componentwise composition closes in $C$ and commutes (cancel the identity factors). Hence we have an algebra isomorphism

$$
C^{\otimes r}\simeq A^{\otimes r},
$$

and each powered mode is a free rank-one module over this algebra.

Each original mode is already free of rank one over $C$. For instance $V^{\otimes r}$ restricted to the first copy of $C$ is free of rank $D^{r-1}$ and is also $D^{r-1}$ copies of $V$, since mode dimensions are $D$. Over every local factor of $C$, reduction modulo the maximal ideal gives one generator for $V$ by Nakayama, and dimension equality on that factor gives freeness. Thus $S$ in module bases is multiplication times a fixed element of $C$ by bilinearity over the centroid. Conciseness makes that element a unit.

Finally $C$ has a direct factor $K$. Take the projection $C^{\otimes r}\to K$ from the scalar factor and its supporting idempotent $e$. Evaluate the last $r-1$ factors by the restrictions of this projection, leaving the first untouched. This surjection to $C$ takes $e$ to a nonzero idempotent generating a one-dimensional ideal, as the original projection factors through it. Consequently $C$ occurs as a direct factor of $C^{\otimes r}$ by taking scalar factors in the other positions. The model has exactly one field factor, so $C$ has the displayed shape, possibly with different multiplicities. Its polynomial raised to the $r$-th power is $P(z)^r$. Equality over the integers with constant term one implies equality of polynomials. This proves $C\simeq A$ and the asserted cancellation.

The root criteria now follow from additivity and $nQ=0$. In particular the classes obstructed even against arbitrary roots are detected by the image of $W$ in $Q/rQ$, which need not be identified with $W/rW$ to obtain the conclusion at multiples of $n$.
