# An exponential obstruction to recovering tensor symmetries from graph symmetries

*Research note with an informal proof*

Fix a finite field $k$ of order $q$. For every $d\ge3$ we construct a concise trilinear form of equal side $n=2d+1$ whose three pair adjoint algebras are scalar, yet **every graph whose automorphism group has the tensor stabilizer as a quotient of a subgroup has at least $q^{d-1}$ vertices**. This holds for ordinary and determinant-one stabilizers. The argument uses no classification theorem.

## The tensor

Let $U=k^d$, $V=U\oplus U^*$ and $B((u,f),(v,g))=f(v)+g(u)$. On three copies of $k\oplus V$ take
$$
 T((a,x),(b,y),(c,z))=abc+aB(y,z)+bB(x,z)+cB(x,y).
$$
With $e=(1,0)$ the slice at $e$ is the nondegenerate form $D=1\oplus B$, giving concision. Simultaneous action by $1\oplus g\oplus g^{-\mathsf T}$ preserves every term for $g\in\mathrm{GL}_d(k)$ and has determinant one in each mode.

For a first and second slot adjoint $(P,Q)$, the slice at $e$ makes $Q$ the $D$-adjoint of $P$. Write
$$
 L_{(c,z)}(a,x)=(ca+B(z,x),cx+az).
$$
The other slices are $D(L_{(c,z)}(-),-)$, so $P$ commutes with every $L$. Since $L_w e=w$, this forces $P(w)=L_w P(e)=L_{P(e)}w$. Write $P(e)=(s,v)$. Commuting with $L_{(0,z)}$ on $(0,x)$ gives $B(z,x)v=B(v,x)z$. If $v\ne0$, take $z$ independent of $v$ and $x$ with $B(z,x)=1$, a contradiction. Thus $P=Q=sI$. Symmetry handles the other pairs, including in characteristic two. In particular the centroid is scalar and there is no nontrivial direct sum decomposition. The matrix-factor reduction leaves a single piece of full dimension in each mode.

## A small permutation action cannot carry the group

Every nontrivial action of $\mathrm{SL}_d(k)$ on a finite set has at least $q^{d-1}$ points. Indeed the elementary transvections generate by elimination, so some transvection acts nontrivially. Conjugating, the first-row unipotent group $A\simeq(k^{d-1},+)$ acts nontrivially. On the complex permutation module, simultaneous diagonalization of $A$ gives a nontrivial character. The lower-right $\mathrm{SL}_{d-1}(k)$ normalizes $A$ and is transitive on nonzero characters. To see this, identify them with nonzero dual vectors via any fixed nontrivial additive character of $k$. The usual basis extension with determinant correction proves transitivity in dimension at least two. Thus every nontrivial character occurs, and so does the constant vector. The dimension is at least $|A|$.

Now suppose a subgroup of a permutation group on $r$ points maps onto either tensor stabilizer. Pull back the displayed copy of $\mathrm{SL}_d(k)$. Among subgroups still mapping onto that copy choose one of minimal order, say $H$. A moved point has proper stabilizer $H_0$. Minimality forces its image to be proper, and the index of this image in $\mathrm{SL}_d(k)$ is at most $[H:H_0]\le r$. The coset action is nontrivial, giving $r\ge q^{d-1}=q^{(n-3)/2}$.

## Consequences and limits

This excludes polynomial-size graph representations required to recover the full stabilizer by a subgroup and quotient, even allowing auxiliary graph symmetries to be discarded. It also rules out polynomial equivariant point sets on which the displayed special linear subgroup must act nontrivially. In particular a stable spanning set of vectors would give a faithful action. The same argument works if the graph is colored.

Even on the matrix-amplified family in *Cancelling matrix multiplication in tensor isomorphism with determinant constraints*, repeating the displayed action in the rows retains this subgroup, and the side grows only by the constant $(q-1)^2$. Thus rigidity of determinant labels alone cannot guarantee a compact group-preserving graph representation.

This is a limit on a specific output requirement. A decision reduction may discard these symmetries, and an algorithm can output matrix generators by separate algebraic computations. No separation of decision complexity classes follows.
