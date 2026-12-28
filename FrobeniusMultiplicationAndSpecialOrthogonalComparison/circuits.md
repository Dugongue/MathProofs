# Cubic polynomials and multiplication in a commutative local algebra

Work over $k=\mathbb F_3$. A diagram consists of based vector spaces with named linear and bilinear arrows and pins. The sign problem $O_0$ asks for a simultaneous comparison with determinant one on a designated vertex $X$ carrying a named nonsingular symmetric pairing. The other maps may be unrelated changes of basis. This includes a three-tensor with just one special orthogonal mode.

The [symmetric trilinear reduction](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-orthogonal.md) realizes $O_0$ by one concise symmetric table. Its marker chain uses nonzero diagonal entries. In characteristic three these cannot occur in the third polarization of an ordinary cubic. We modify the chain to realize an ordinary cubic, prove that polarization loses no comparisons on the resulting pairs, and use sparse contractions of the new table to strengthen [the multiplication tensor construction, Section 10](../CoupledClassicalActionsAndMovingAlternatingForms/structure.md) to commutative local algebras.

## 1. Statements

**Theorem 1.** The following problems are polynomial-time many-one equivalent.

1. $O_0$.
2. Equivalence of ordinary homogeneous cubic polynomials under one special orthogonal substitution.
3. Isometry of a symmetric trilinear form under one special orthogonal map, even with the restriction that $D(x,x,x)=0$ identically.
4. Three-tensor comparison under $\mathrm{SO}\times\mathrm{GL}\times\mathrm{GL}$, even for polarizations of ordinary cubics with scalar centroid.

For the reductions out of diagrams the same cubic and its polarization work in all three formulations. The carrier $N$ has even dimension $n$ and can have the dot product $H$. The maps in (2) and (3) are exactly the same, with **one** lift per diagram comparison and the same determinant. The independent-slot problem has four lifts per diagram comparison with that first determinant. The constructed table has the following properties.

* $D$ is concise, meaning $x\mapsto D(x,-,-)$ is injective, and $H$ is outside the image.
* The vector dual under $H$ to the trace of the multiplication defined by $D$ has nonzero norm. In particular if a map carries $H$ and $D$ up to nonzero multipliers, the multiplier on $H$ must be one.
* On a specified basis of $N$ all contractions have rank strictly less than $n-3$. The basis need not be orthonormal.

**Theorem 2.** In the single-tensor special orthogonal problem one can instead require the tensor to be multiplication in a split commutative unital local algebra $A$ with radical $J$, where
$$
      J^3=0,\qquad \operatorname{Ann}(J)=J^2,\qquad
      (\dim A/J,\dim J/J^2,\dim J^2)=(1,n+2,2n+1)
$$
for even $n$. The first mode has a nonsingular symmetric metric, and $1,J/J^2,J^2$ have mutually orthogonal nondegenerate representatives. The metric is additional data. It need not be invariant under algebra multiplication. One can require the standard dot product in a common basis of the algebra on all three modes.

The reduction works both for algebra isomorphisms preserving this metric and for arbitrary multiplication tensor comparisons whose first map alone is isometric. The two versions respectively have $2$ and $4|A^\times|$ lifts of each original comparison, preserving the requested sign. Each version is polynomial-time many-one equivalent to $O_0$.

For these constructions assume matching dimensions, the same diagram signature and equal Gram matrices on $X$. Over $k$ diagonalize nonsingular symmetric forms and convert pairs of minus entries to pairs of plus entries by sum and difference vectors. Equal determinant classes therefore suffice. A reflection corrects any basis-change sign in positive dimension. A discrepancy precludes an isometry and can be replaced by a fixed infeasible diagram in the constructions below, for example a scalar fixed by multiplication and required to take zero to one. A zero-dimensional vertex has its unique map.

## 2. Metric representation of a diagram

We give details of the data part of the [trilinear construction](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-orthogonal.md) to specify which properties of it are used. Introduce a common scalar space, fixed by multiplication $k\times k\to k$. Encode bilinear arrows $f$ by expressions $\lambda(f(x,y))$ on the two inputs and the dual of the output. For a linear arrow use $\lambda(f(x))t$, and for a pin use $\lambda(v)st$, with scalar slots $s,t$. A scalar-valued form uses the scalar space as output. Each dual variable will carry the inverse transpose of its primal map. Marked duality can also be imposed by named evaluation. Include the designated metric by the procedure below. Vacuous expressions involving a zero space can be removed.

Construct a metric space $M$ with pairing $B$ as an orthogonal sum of blocks. For every positive-dimensional variable $Y$, including the scalar and the designated variable when nonzero, use at least four copies of
$$
                 Y\oplus Y^*,\qquad
      B((y,\lambda),(z,\rho))=\lambda(z)+\rho(y).
$$
Take enough copies to allocate a separate block for every argument of every expression. Use the required half of each block. For positive-dimensional $X$ include three extra blocks with its designated metric. Add further scalar hyperbolic copies if necessary to have $m=\dim M\ge 8$ and $3\nmid m$. Each extra copy adds two.

Require the following self-adjoint operators on $M$ to be intertwined, each zero off the indicated blocks.

* The orthogonal projection onto each block and the interchange of consecutive copies in each family.
* Between two copies of each hyperbolic family use the projection onto the primal half as a map between copies, together with its metric adjoint in the reverse direction.
* From one extra $X$ block to its hyperbolic family take the inclusion in the primal half, together with the adjoint in the reverse direction.

The projections and interchanges give a common isometry across each family. The coupled primal projection forces preservation of the primal and dual halves separately, hence the map has the form $g_Y\oplus g_Y^{-t}$. The inclusion ties the extra copies to $g_X$. Conversely all these equations hold for the prescribed maps and their metric adjoints. The common kernel of the commutators of the operators is zero. Indeed the commutator of a block projection and an interchange is invertible on the two blocks and zero elsewhere, and every block occurs in such a pair.

For each expression extend its trilinear table to the three allocated blocks, using the requested projections onto halves, and put the same values under permutations of the blocks. The sum $D_M$ is symmetric and has no term with two arguments from a common block. Thus its contraction with $B^{-1}$ vanishes. Write $P_M$ for the sum of the corresponding trilinear expressions, each used once in its allocated order. Its third polarization is $D_M$. Under maps preserving the indicated blocks the equation for $D_M$ imposes each expression separately, and implies the equation for $P_M$. In particular multiplication on the scalar forces its primal map to be one.

These marked maps are in bijection with diagram comparisons. Every hyperbolic pair contributes determinant one and the extra copies give $(\det g_X)^3=\det g_X$. The zero-dimensional designated case has determinant one throughout.

## 3. A polarizable marker chain

Let $E$ have orthogonal basis $e_1,\ldots,e_s$ with $H(e_i,e_i)=\eta_i$ nonzero. Use
$$
                     N=E\perp M,\qquad H|_M=B .
$$
Choose $s\ge m+4$ sufficiently large for the operator list below, with $n=s+m$ even. Set $\eta_1$ equal to the nonzero field element $m\bmod 3$. Choose the remaining $\eta_i$ so that $H$ has square determinant. The same choices apply on both sides.

Set $L_1=I_M$. Assign the listed self-adjoint operators to the other indices, padding with zeros. Place a proper nonzero block projection last. For each $i\ge2$ add a scalar multiple of the identity to its assigned operator to obtain $L_i$ satisfying
$$
                       \operatorname{tr}L_i=-\eta_i/\eta_{i-1}.
$$
This is possible since $3\nmid m$. The shifts are the same on corresponding inputs. They preserve the intertwining requirements and all commutators. Also $L_s\ne0$ since the final projection was nonscalar.

Define a symmetric trilinear table by the following entries and their permutations, zero elsewhere.
$$
 \begin{aligned}
 D|_{M^3}&=D_M,\\
 D(e_i,u,v)&=B(L_i u,v) &&(u,v\in M),\\
 D(e_i,e_i,e_{i+1})&=\eta_{i+1} &&(1\le i<s).
 \end{aligned}
$$
In particular all entries with two marker inputs and one data input vanish. There are no pure diagonal entries, and $D(x,x,x)=0$ by the characteristic. In coordinates $x=\sum_i z_i e_i+u$ put
$$
 P(x)=P_M(u)+\tfrac12\sum_i z_i B(L_i u,u)
              +\tfrac12\sum_{i<s}\eta_{i+1}z_i^2z_{i+1}.
$$
The coefficient of $abc$ in $P(ax+by+cz)$ is $D(x,y,z)$. No division by three is needed.

Define the symmetric multiplication $\mu$ on $N$ by
$$
           H(\mu(x,y),z)=D(x,y,z),\qquad M_x(y)=\mu(x,y).
$$
The trace vector $p$ defined by $H(p,x)=\operatorname{tr}M_x$ is exactly $e_1$. On $M$ the trace is zero by the block rule and $D(M,E,E)=0$. On $e_1$ the trace is $m$, and on $e_i$ for $i\ge2$ the contribution $\eta_i/\eta_{i-1}$ from the chain cancels the assigned trace. Since $\mu(e_i,e_i)=e_{i+1}$ for $i<s$, every simultaneous comparison of $H,D$ carries the whole ordered marker basis to its counterpart. It must preserve $M$ and intertwine all operators. Every diagram comparison extends in precisely one way. Its extension preserves the displayed cubic term by term. Conversely any cubic comparison preserves its polarization. Thus the isometric comparison sets for $P$ and $D$ are equal, without assuming polarization is injective on all cubics.

More generally, if $H'(hx,hy)=cH(x,y)$ and $D'(hx,hy,hz)=dD(x,y,z)$ for nonzero $c,d$, then $M'_{hx}=(d/c)hM_xh^{-1}$. Taking traces gives $h p=(c^2/d)p'$. The two trace vectors have the same nonzero norm and every nonzero ternary scalar has square one, so $c=1$.

The restriction to $E$ is concise. Testing $D(z,e_i,e_i)$ for $i<s$ detects all marker coordinates except the first, and $D(z,e_1,e_2)$ detects the first. Once the marker part vanishes, $D(z,e_1,-)$ detects the data part. Also $D(z,e_s,e_s)=0$ for all $z$, whereas $H(e_s,e_s)\ne0$. For $u\in M$, $M_u$ maps $E$ into $M$ and thus has rank at most $2m$. For a marker basis vector the marker block has support in at most three consecutive coordinates, so the rank is at most $m+3$. Both bounds are strictly less than $n-3$ by the choices of $m,s$. The marker basis and any basis of $M$ give the asserted basis.

## 4. Centroid and independent slots

A centroid element $C$ satisfies
$$
                 D(Cx,y,z)=D(x,Cy,z)=D(x,y,Cz).
$$
Write $Ce_i=Ae_i+Qe_i$ in $E\oplus M$. On two marker inputs and one data input this gives $L_j Qe_i=L_i Qe_j$. Since $L_1=I$, the vector $Qe_1$ is killed by all commutators and hence is zero. Therefore $Q=0$. The same mixed inputs and conciseness on $E$ show that $C$ maps $M$ into $M$.

Write $a_{ji}$ for the entry of $A$ in row $j$, column $i$. For $j<s$ the value $D(Ae_i,e_j,e_{j+1})=\eta_{j+1}a_{ji}$ vanishes unless $i=j$ or $i=j+1$. Indeed, moving $A$ to each other slot in turn requires both pairs $(i,j)$ and $(i,j+1)$ to have index difference at most one. Taking $i=j$ shows $a_{jj}=a_{j+1,j+1}$ by moving $A$ to the last slot. Write $a$ for the common diagonal entry. For $i=j+1$ comparison with the second slot gives
$$
       \eta_{j+1}a_{j,j+1}=\eta_{j+2}a_{j+2,j}
       \quad(j\le s-2),\qquad a_{s-1,s}=0.
$$
Hence the only possible entry above the diagonal is $a_{s-2,s-1}$. In the last row, $D(Ae_i,e_{s-1},e_{s-1})=\eta_s a_{si}$ vanishes for $i<s-2$ by moving $A$ to another slot. In particular $Ce_1=ae_1$. The $e_1$ slice on $M$ is $B$, so $C|_M=aI$. The remaining equations on one marker and two data inputs are
$$
                         \sum_j a_{ji} L_j=aL_i .
$$
For $i=s-2$ these force $a_{s,s-2}=0$ since $L_s\ne0$. The previous relation now forces $a_{s-2,s-1}=0$, and the equation for $i=s-1$ kills $a_{s,s-1}$. Thus the centroid consists exactly of scalars. This argument also works over every extension.

Suppose $D'(f x,g y,h z)=D(x,y,z)$. Swapping two slots and using symmetry gives equal slot actions of $f^{-1}g$ on $D$, hence it is in the centroid. For example, replacing $y$ by $g^{-1}f y$ gives $D(x,g^{-1}f y,z)=D(g^{-1}f x,y,z)$, which by symmetry implies the centroid condition. Inverting and doing the same for the last slot gives $g=\alpha f$, $h=\beta f$. Then $p_0=\alpha\beta f$ is a simultaneous comparison of $D$, since $\alpha,\beta=\pm1$. It is isometric if $f$ is, with the same determinant in even dimension. Conversely every such $p_0$ gives one triple for each of the four scalar pairs by $f=\alpha\beta p_0$. This proves the lift assertion.

For the converse reductions, a trilinear table is a diagram by duality and evaluation. To encode an arbitrary ordinary cubic on $V$ use both multiplications
$$
    V^*\times V^*\to\operatorname{Sym}^2 V^*,\qquad
    \operatorname{Sym}^2 V^*\times V^*\to\operatorname{Sym}^3 V^*
$$
and pin the cubic as a vector of the last space. Products span the targets, so their maps are forced. This includes pure cubes. The metric can be changed to the dot product by the determinant-one frame choices of Section 1. This proves Theorem 1. $\square$

## 5. Encoding the table in a commutative local algebra

Take the output $N,H,D,\mu$ of Section 3. Let $T$ be a dot-product plane with basis $a,b$, and put
$$
             U=T\perp N,\qquad W=(T\otimes N)\perp k z .
$$
On the tensor product use the tensor product of the two metrics and on $z$ use norm one. Set
$$
                      A=k1\perp U\perp W
$$
with $1$ a unit of norm one. Make $W$ annihilate $U\oplus W$. The symmetric products in $U$ are
$$
 \begin{aligned}
        tt' &= \ell(t)\ell(t') z &&(t,t'\in T),\\
        tx  &= t\otimes x &&(t\in T,\ x\in N),\\
        xy  &= a\otimes\mu(x,y) &&(x,y\in N),
 \end{aligned}
 \qquad \ell(a)=\ell(b)=1 .
$$
All products of three radical elements vanish, giving associativity. The ideal $J=U\oplus W$ is nilpotent with quotient $k$, so it is the radical and the algebra is local. Also $J^2=W$. A vector $t+x\in U$ annihilating $U$ must have $x=0$ by its product with $b$, and then $t=0$ by products with $N$. Hence $\operatorname{Ann}(J)=W$. The dimension $3n+4$ is even and the whole metric has square determinant since $H$ does. One common determinant-one basis change gives a dot product.

We prove that the marked summands used above can be recovered from multiplication and isometry. Any isometric algebra comparison preserves $J,W$ and hence $U=J\cap W^\perp$. For $v\in U$ let $\rho(v)$ be the rank of multiplication by $v$ from $U$ to $W$. Then
$$
                 \langle v\in U\mid\rho(v)<n\rangle= k a\oplus N.
$$
Indeed if $v$ has nonzero $b$ coordinate, projecting its products with $N$ to $b\otimes N$ gives rank $n$. Every vector in the basis of $N$ from Section 3 has rank less than $n$ on $U$, since the two extra columns add at most two to its contraction rank. Finally multiplication by $a-e_1$ kills $M\subset N$, since $L_1=I$. It has rank at most $n+2-m<n$. These vectors span the claimed subspace. The identity is used only to constrain comparisons and requires no enumeration.

Isometry now identifies the perpendicular line $k b$, and its square identifies $k z$. Among the vectors of $k a\oplus N$ those whose product with $b$ belongs to $k z$ form exactly $k a$. Hence $N$ is also identified. Denote the maps on $a,b$ by the signs $\lambda,\tau$ and the map on $N$ by $g$. The product $b^2=z$ fixes $z$ and $ab=z$ forces $\lambda\tau=1$, so $\tau=\lambda$. The map on $T\otimes N$ is forced by multiplication to be $\lambda I_T\otimes g$. The last multiplication equation becomes
$$
                        \mu'(gx,gy)=\lambda g\mu(x,y).
$$
Thus $p_0=\lambda g$ is an isometry intertwining $\mu$ and $\mu'$, equivalently a simultaneous comparison of $H,D$. Conversely every such map and either $\lambda$ give a unique isometric algebra comparison. Its determinant is precisely $\det p_0$. Indeed the marker plane contributes $\lambda^2=1$, the two tensor copies contribute the square of $\det(\lambda g)$, the two scalar lines are fixed, and $\det g=\det p_0$ since $n$ is even.

## 6. A free second and third slot

For completeness let $R,S,F$ be three invertible maps satisfying the multiplication tensor equation $F(xy)=R(x)S(y)$, with only $R$ required to be isometric. Writing $u=R(1)$ and $v=S(1)$ gives
$$
              F(x)=R(x)v=u S(x).
$$
Both $u,v$ are units since multiplication by each is bijective. Then $\phi(x)=u^{-1}F(x)v^{-1}$ is a unital algebra isomorphism and all solutions are
$$
             R=u\phi,\qquad S=\phi v,\qquad F=u\phi v .
$$
Here the products with units denote output multiplication. As $R$ takes $J$ onto $J'$, it matches the perpendicular lines spanned by the identity elements. Hence $u=\pm1$, and $\phi$ itself is isometric. The sign on $R$ agrees with the sign on $\phi$ by even dimension. Conversely any such $\phi$, either scalar $u$, and any target unit $v$ work. The cardinality of the unit group is $2\cdot 3^{\dim J}$. Together with Section 5 this proves the stated multiplicity. The reverse reduction simply names the tensor with its metric or uses the same variable in the three slots for algebra isomorphism. This proves Theorem 2. $\square$

In the [witness transfer framework](../UniversalEngineReductions/README.md), the cubic and its diagonal-action polarization give bijections. The other constructions admit exact count transfer by division by their displayed factors. The extra choices can be read off from a lift and chosen freely when building one. In particular the even factors can destroy parity. All sizes are polynomial since one uses a number of data blocks linear in the number of argument occurrences, a linear number of operators in the number of blocks and a marker dimension linear in the combined data dimension and operator count.

These equivalences preserve the special orthogonal problem. They do not establish a reduction of the unrestricted problem to ordinary tensor isomorphism or a reduction of special-linear tensor isomorphism to it.
