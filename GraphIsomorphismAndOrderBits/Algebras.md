# Graph isomorphism at associator dimension one

Let $A$ be a finite-dimensional commutative unital algebra, possibly nonassociative, over a fixed finite field $F=\mathbb F_q$. Inputs are structure constants in arbitrary bases. Isomorphisms are $F$-linear. Use left multiplication maps $L_x$ and put

$$
 b(x,y)=\operatorname{tr}(L_x L_y),\quad
 \lambda(x)=\operatorname{tr} L_x,\quad
 R=\operatorname{span}\{[x,y,z]=(xy)z-x(yz)\}.
$$

Assume $b$ nonsingular. The trace seed $v$ specified by $b(v,x)=\lambda(x)$ equals the unit, since $L_1=I$. Every column of the Krylov tuple in [Ganz, §9.3](https://hexagonmath.org/pdf/2612.00981v1#page=65) is therefore the unit. This concerns that specific tuple.

## Theorem 6

For each fixed $d\ge1$, isomorphism under the additional bound $\dim R\le d$ is polynomial-time many-one equivalent to GI. Already $\dim R=1$ suffices for hardness. In that case the correspondence with weighted graphs for a split quotient preserves every isomorphism.

### Embedding

For a graph $X$ on $n$ vertices with at least one edge let $D$ be its Laplacian over $F$. On $F\oplus F^n$ define

$$
 (r,u)(s,w)=(rs+u^{\mathsf T}Dw,\ u\odot w)
$$

with coordinatewise multiplication in the second slot. The unit is $(1,\mathbf1)$ since $D\mathbf1=0$. Triangular multiplication operators give $b((r,u),(s,w))=rs+u^{\mathsf T}w$. The quotient by $F a$, $a=(1,0)$, is associative and

$$
 [(0,u),(0,w),a]=(u^{\mathsf T}Dw)a .
$$

Thus $R=F a$. Any isomorphism preserves the unique nonzero idempotent of that line, preserves the first coordinate by multiplication with $a$, and permutes the primitive coordinate idempotents of the quotient. It is exactly a permutation carrying one Laplacian to the other. Off-diagonal entries detect edges also in characteristic two. The graph transformation in [Theorem 1](Order.md) ensures a nonempty edge set and preserves groups for arbitrary inputs.

Over the binary field one may require $\operatorname{rank}D=n-1$, the maximum compatible with the unit. Indeed the odd spanning-tree construction in Theorem 1 does precisely this. The perfect-power and valuation problems there stay hard for the same logarithmic-query class on these algebra images.

### Structure when the associator span is a line

Write $R=F a$ and $[x,y,z]=\phi(x,y,z)a$. First $R$ is an ideal. Set $f(x)=xa\bmod R$. Expand

$$
 [xy,z,w]-[x,yz,w]+[x,y,zw]=x[y,z,w]+[x,y,z]w .
$$

Modulo $R$ this gives $f(x)\phi(y,z,w)+\phi(x,y,z)f(w)=0$. If $f(x)\ne0$, set $y=w=x$. Commutativity gives $\phi(x,z,x)=0$, hence $\phi(x,x,z)=0$. Keeping $y=x$ now gives $\phi(x,z,w)=0$ for all $z,w$. If $f$ were nonzero, the vectors outside its kernel would span $A$, forcing $\phi=0$. Thus $f=0$.

If $a^2=0$, then $L_a L_x$ takes values in $R$ and vanishes on $R$, contradicting nonsingularity of $b$. Normalize $a^2=a$. The functional $r$ given by $xa=r(x)a$ and the quotient map onto $B=A/R$ identify $A$ linearly with $F\oplus B$. Multiplication necessarily has the form

$$
 (r,u)(s,w)=(rs+D(u,w),uw)
$$

for a nonzero symmetric bilinear form $D$ on $B$ with $D(1,u)=0$. The trace pairing is the orthogonal sum of the scalar pairing and the regular trace pairing of $B$. The latter is nonsingular, so $B$ is reduced, since nilpotents pair to zero. Thus $B$ is a product of finite extension fields. Conversely these data give such an algebra by the embedding computation with the regular action of $B$ in the second slot, using separability for nonsingularity. Isomorphisms are exactly isomorphisms of $B$ preserving $D$.

For $B=F^n$ the condition on $D$ determines the diagonal from the off-diagonal entries. These data give all choices of symmetric edge weights except the all-zero assignment. The distinguished line, scalar coordinate and quotient are intrinsic, so the graph construction can be decoded after arbitrary rebasing.

### Reduction to GI for bounded associator dimension

Let $r=\dim R$ and $I=R+AR$ where products denote linear spans. This is an ideal by $x(au)=(xa)u-[x,a,u]$ for $u\in R$. Choose $r$ associators $[y_j,z_j,w_j]$ spanning $R$. The displayed identity gives

$$
 x[y_j,z_j,w_j]\equiv-[x,y_j,z_j]w_j\pmod R.
$$

Hence $\dim I\le r+r^2$. The quotient $B=A/I$ is commutative associative. Its nilradical $J$ is the kernel of a sufficiently high $q$-Frobenius power, computable by linear algebra and repeated powering. An exponent $q^s\ge\dim B$ suffices by the nilpotence index bound. Write $H$ for the preimage of $J$. For $h\in H$ and $y\in A$ the trace contribution of $L_h L_y$ on $B$ is zero. Hence $H\to\operatorname{End}(I)$ given by $h\mapsto L_h|_I$ is injective by nonsingularity. Consequently $\dim H\le(r+r^2)^2$. The quotient $C=A/H$ is a product of finite extension fields, possibly the zero algebra.

Enumerate all ordered bases of $H$. After fixing one, identify $\operatorname{End}(H)$ with matrices and write $g(x)=L_x|_H$. As $g|_H$ is injective, a section $s:C\to A$ is specified uniquely by requiring $g(s(c))$ to belong to a fixed complement of $g(H)$. Choose the complement by greedily adjoining standard matrix units in a fixed order. An isomorphism matching ordered bases preserves this choice. Record the multiplication table on $H$ and the maps

$$
 c\mapsto g(s(c)),\qquad
 (c,c')\mapsto s(c)s(c')-s(cc')\in H .
$$

These determine the multiplication by bilinearity. Matching the data under an algebra isomorphism of $C$ is necessary and sufficient for a basis-matching isomorphism of $A$.

1. In a product of finite fields the elements fixed by $q$-Frobenius form a product of copies of $F$. Compute this fixed space. On it refine joint eigenspaces of multiplication by the members of any basis of the fixed space, trying each eigenvalue in $F$. The common lines are exactly the factor lines, since the fixed space separates them. Normalize to nonzero idempotents by solving $e^2=e$ on each line. Multiplication by these idempotents on $C$ extracts the field factors $E_i$.
2. For each degree $a$ use one common model $K_a$ from the two inputs. Compute identifications $\theta_i:K_a\to E_i$. Indeed $K_a\otimes_F E_i$ is the product of $a$ copies of $E_i$, by separability and splitting over a finite field of equal degree. Find one factor idempotent by step 1. Projecting both tensor inclusions to this factor gives isomorphisms by injectivity and dimension. Compose one with the inverse of the other.
3. Use a directed cycle of length $a$ for each factor, including a loop for length one. Its points represent the maps $\theta_i\operatorname{Frob}_q^t$ for $0\le t<a$. Color points by degree and the first recorded linear map on the transported model basis. Color each ordered pair, including loops, by the array of values of the second map on the two transported bases. Keep the successor relation separately. Degree-preserving permutations of cycles and independent rotations are precisely the choices of factor permutation and field isomorphisms. By linearity and bilinearity, preservation of the colors is exactly preservation of the two maps. The empty product has no cycle nodes.

Use a typed root carrying the table on $H$ for each basis, attaching its graph to that root. Take the disjoint union over the bases, with no basis number as a color. An algebra isomorphism pairs up the bases and hence the components. Conversely any pairing gives at least one matched component and thus an algebra isomorphism. The color and relation conversion in [Order](Order.md) completes the reduction. There are at most $q^{(r+r^2)^4}$ basis choices with work polynomial in input size and $q$ per basis before final encoding. For fixed $d,q$ this is polynomial. All input hypotheses can be tested by linear algebra.

The union over bases is a decision reduction. In dimension $\dim R=1$ use just the unique idempotent basis of $H=R$. In this case every isomorphism of the resulting cycle structure lifts uniquely. Thus Theorem 1 gives matching upper bounds for order tests in this dimension.

## Two deterministic algorithms in restricted regimes

**Low rank when $\dim R=1$.** Put $U=B/\operatorname{rad}D$, of dimension $t$, with its induced nonsingular symmetric form. For each factor record the model-to-$U$ linear map taken up to precomposition by Frobenius rotation. Compare multisets grouped by degree under each isometry $U\to U'$ of the two quotient forms. Equality gives a factor bijection and a rotation on each factor that induces the specified map into $U'$, hence preserves $D$. The converse follows by passing an isomorphism to the quotient. Enumerating at most $q^{t^2}$ matrices costs $q^{t^2}\operatorname{poly}(\dim A,q)$ time. This gives polynomial time when $t^2\log q=O(\log\dim A)$ for fixed $q$.

**Small codimension of an invariant frame.** For any algebra with nonsingular isomorphism-invariant trace pairing, suppose one has an isomorphism-equivariant ordered independent list $f_1,\ldots,f_k$ in dimension $N$. Put $W=\langle f_i\rangle$, $e=N-k$ and $\beta(x)=(b(f_i,x))_i$. A canonical multiplication table can be computed in $q^{e^2}\operatorname{poly}(N,\log q)$ time beyond finding the list. Indeed $\beta$ is onto. Greedily supplement $\beta(W)$ with $r$ standard coordinate vectors. Prescribe these images for the first $r$ new vectors and zero for the remaining $e-r$. A completion exists because $A/W\to F^k/\beta(W)$ is onto. Lift the prescribed quotient basis and a basis of its kernel, then adjust by $W$ for the exact images. Each prescribed image has $q^e$ lifts. Enumerate all tuples, retain bases and take the least multiplication table in a fixed field encoding. The candidate sets correspond bijectively under isomorphisms, and equal tables give an isomorphism. This canonizes even with nontrivial stabilizers and requires no nonsingularity on $W$ itself.
