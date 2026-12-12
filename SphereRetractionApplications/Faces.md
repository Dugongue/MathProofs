# Every enumerable complex of bounded dimension as simultaneous sphere restrictions

Fix $k\ge1$. For each computably enumerable collection $\mathcal K$ of subsets of $\mathbb N$ of size at most $k$, containing the empty set and closed under subsets, there are a closed simply connected smooth six-manifold $M$ and primitive classes $A_t\in H_2(M;\mathbb Z)$ polynomial in $t$ of degree $k$ with the following properties.

1. As $f$ ranges over maps $M\to S^2$, the sets
$$
D(f)=\{t\ge0:\deg(f|_{A_t})=1\}
$$
are **exactly** the members of $\mathcal K$. The notation means evaluation on an oriented sphere representing the class.
2. For every integer $h\ne\pm1$, a single map has degree $h$ on **all** the marks. For each finite set of marks, arbitrary prescribed maps of this common degree on disjoint representatives extend simultaneously.
3. Any $k+1$ consecutive marks form a basis of the same primitive rank-$(k+1)$ direct summand. Integer-valued polynomials are used for the coordinates. If $\mathcal K$ has a face of size $k$, the polynomial degree $k$ is optimal, even allowing other ambient spaces.

The manifold can be stably parallelizable with $H_2$ free and $H_3=0$. Here simultaneous restriction means one map to a **common** model sphere. It makes no assertion of retraction onto a disconnected union.

## The arithmetic construction

Use the [six-manifold realization of homogeneous quadratics](../DecemberTheoremsAndApplications/SpinSix.md) underlying the [single marked sphere theorem](../DecemberTheoremsAndApplications/SphereRetractions.md). For a fixed homogeneous quadratic system, the first block of coordinates of pullbacks of the generator of $H^2(S^2;\mathbb Z)$ is precisely its integral solution set. All our functionals ignore the remaining block.

For a face $F$ let $P_F(T)=\prod_{v\in F}(T-v)$, with $P_\varnothing=1$. Use coefficient tuples padded through degree $k$. These form a computably enumerable subset of $\mathbb Z^{k+1}$. By [Diophantine representation](https://math.mit.edu/~poonen/slides/h10.pdf), a fixed polynomial equation on the coefficients $x_0,\ldots,x_k$ and extra integer witnesses recognizes this subset existentially. Homogenize a circuit computing the equation with variable $a$, retaining the $x_j$ as separate input coordinates. Addition becomes $a(u+v-w)=0$, multiplication becomes $uv-aw=0$, constants give $a(u-ca)=0$ and the final zero test is $aw=0$ for the output $w$. Thus at $a=1$ the allowed coefficient vectors are exactly the indicated ones.

Add variables and equations
$$
a\ell_j=x_j^2\quad(0\le j\le k),\qquad
a s=0,\qquad
s^2=2\sum_{r=1}^4 U_r^2+3\sum_{r=1}^4 V_r^2,\qquad
z_j^2=0\quad(1\le j\le k).
$$
Choose the homology vector $A_t$ to evaluate on cohomology by
$$
L_t=a+s+3\sum_{j=0}^k x_j t^j +\sum_{j=1}^k z_j\binom{t}{j}.
$$
The last sum is zero on every spherical class. Its purpose is to control the ambient integral lattice.

If $a=0$, every $x_j=0$, so $L_t=s$ identically. The allowed values of $s$ are precisely the integers other than $\pm1$. Indeed for $|s|\ge2$ write $s^2=2A+3B$ with $B$ either zero or one according to parity, and apply the four-square theorem twice. Set every circuit coordinate to zero. The zero solution supplies charge zero.

Suppose some $L_t=1$ and $a\ne0$. Then $s=0$. **Every prime dividing $a$ divides every $x_j$**, by the equations $a\ell_j=x_j^2$. Such a prime would divide $L_t$. Hence $a=\pm1$ and reduction modulo three forces $a=1$. It follows that
$$
L_u=1+3P_F(u)\qquad\text{for every }u
$$
for a single face $F$. This gives $D(f)=F$. Conversely the witnesses for any face yield a solution by setting $a=1,\ell_j=x_j^2$ and $s,U,V,z$ to zero. The six-manifold construction realizes that solution. Maps with no unit evaluation contribute only the empty face.

## Lattice control, effectiveness and optimality

Write $A_t=\sum_{j=0}^k\binom{t}{j}C_j$ by finite differences. The vectors $C_j$ are integral. In the coordinate rows dual to $a,z_1,\ldots,z_k$ their columns give the identity matrix. Thus they span a primitive summand. The evaluation matrix on $t,t+1,\ldots,t+k$ is unimodular by successive forward differences and Pascal's identity. This proves the consecutive basis assertion.

Each finite list of distinct classes admits pairwise disjoint embedded oriented sphere representatives by Hurewicz and general position. For degrees equal to one, simultaneous extension of given parametrizations is equivalent to containment in $D(f)$ for some $f$, hence to membership in $\mathcal K$. Indeed degree classifies sphere maps up to homotopy and the finite disjoint union is a cofibration. The same argument gives the assertion for other common degrees. The homology vectors are effective inputs. The [triangulated search](../DecemberTheoremsAndApplications/SphereRetractions.md) also works with a disjointness check on finitely many embedded spheres.

For any polynomial family of smaller degree, a map giving degree one at $k$ distinct parameters gives degree one identically by interpolation. Such a map is excluded because all faces are finite.

Even without polynomial dependence, the marks on a compact manifold must span at least $k+1$ rational homology dimensions when **every** $k$-subset is a face. Suppose otherwise. If the affine dimension were below $k$, at most $k$ marks would form an affine basis, and a map giving degree one there would do so everywhere. Thus the linear span has dimension $k$. Choose marks $v_1,\ldots,v_k$ forming a rational linear basis. For any other mark $w=\sum m_j v_j$, choose, for each $i$, a degree functional giving one on $w$ and all $v_j$ except $v_i$. Its value $r_i$ on $v_i$ is an integer different from one. For fixed $i$ no two other marks can have the same $r_i$, since the functional on the span would then be identical and take value one on at least $k+1$ marks.

Consequently as $w$ runs through the remaining marks, every $|r_i|$ tends to infinity. But
$$
m_i(r_i-1)=1-\sum_j m_j.
$$
Writing the right side as $b$, we have $b(1+\sum_i 1/(r_i-1))=1$. Thus $b$ tends to one and all $m_i$ tend to zero, impossible for nonzero integral homology vectors in the free quotient, which form a discrete lattice. This proves the dimension bound.

## Two extremes

**An affine line of primitive classes.** Take $k=1$ and include precisely the singletons of a computably enumerable complete set, along with the empty face. In a fixed integral basis the marks are $(1,t,0,\ldots,0)$. Retraction onto a sphere representing one of these classes is computably enumerable complete. Any two consecutive classes are part of a basis. No single map works at two distinct parameters. The maps of degrees two and three are independent of the input. In particular all markings split after one suspension by subtracting these maps using the suspension pinch, and every proper localization admits a degree-one restriction by inverting an available prime.

**Individually retractable spheres with arbitrary pair compatibility.** For $k=2$ include all singletons and exactly the edges of any computably enumerable simple graph. One example on vertices $(e,n)$ coded in $\mathbb N$ puts an edge inside block $e$ when the pair of second coordinates appears in the $e$-th enumeration of pairs. There are no cross-block edges. Every computably enumerable graph on $\mathbb N$ appears as an induced block on this one manifold. All spheres individually retract. Deciding whether two prescribed degree-one maps extend together is computably enumerable complete by using an enumeration that prints a designated edge exactly when a given machine halts. No three ever extend together.

More generally a single universal example for each $k$ is obtained by enumerating finite subsets of size at most $k$ inside disjoint blocks, taking downward closures and adjoining the empty set. The same one manifold therefore handles every computably enumerable family of that bounded dimension by restriction to a block.
