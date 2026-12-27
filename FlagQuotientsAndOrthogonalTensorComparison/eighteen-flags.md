# Removing all changes of splitting along bounded flags

Over $k=\mathbb F_3$ consider named spaces with vector pins, linear and bilinear maps and possibly named subspaces. Specify matching flags on each vertex, with at most $h$ successive quotients per flag. All comparisons in the statement are required to preserve these flags. Unfiltered auxiliary vertices may have one step. A subspace can be encoded by its domain and an inclusion with the uniquely induced map. Repeated vertices and dual positions are allowed.

**Theorem.** For fixed $h$ there is a deterministic polynomial transformation to an ordinary diagram on the graded spaces with forced auxiliary vertices. Its rational comparison set is **exactly the image** of the original comparison set on the successive quotients. In particular the automorphism group becomes the quotient by the entire subgroup acting trivially on those quotients. Every determinant product is retained up to explicit basis corrections. No generators of the actual automorphism group or of this kernel are required.

If automorphisms act trivially on all successive quotients, a fixed-sign comparison with the flags reduces to ordinary TI and at most one genuinely rigid determinant query. With scalar actions on the successive quotients one may instead follow this transformation with scalar removal. If only one attainable sign is needed, any feasible marking of the flags suffices under the fixed-sign promise. The theorem does not require the stabilizer scheme to be smooth.

The size bound below is $N^{O(2^r)}$, $r=3(h-1)$, for $h\ge2$ and explicit input length $N$. It is intended for bounded height. The bound does not depend exponentially on the dimensions of the steps, the number of vertices or the size of the group of changes of splitting.

## Splittings and the group acting on the data

Choose adapted frames and identify both underlying tuples with the same direct sums of graded pieces. The flag-preserving group is $U\rtimes L$, with $L$ the product of general linear groups of all the pieces. The kernel $U$ consists of independent block unitriangular matrices on the vertices, with identity on the graded pieces. The diagram data form one vector $x$ in a direct sum $W$ of tensor words of length at most three on the original spaces and their duals. Inputs of arrows give dual positions. Express these words on the split spaces with the indicated action. For the comparison diagram use $y$.

Give the graded pieces levels $0,\ldots,h-1$ so strict triangular terms raise level. On dual positions reverse levels, so the inverse transpose has the same raising property. On tensor products add levels. Write $W_i$ for exact level $i$ and $F_i$ for levels at least $i$. Then $W=F_0$, $F_{r+1}=0$, and
$$
(u-1)F_i\subseteq F_{i+1}\quad (u\in U).
$$
All these are statements about the split data representation. A graded map $l\in L$ lifts to a comparison precisely when $lx\in Uy$. We will turn this membership test into equality of two small subspaces.

## A degree bound for a rational unitriangular orbit

Fix $x$. For $0\le i\le r$ let
$$
U_i=\{u\in U:ux-x\in F_i\},\qquad
d_i(u)=(ux-x)_i\in W_i\quad (u\in U_i).
$$
Here the right subscript denotes the exact level component. Then $U_i$ is a subgroup, $d_i$ is additive on it, and the kernel is $U_{i+1}$. Indeed in $uvx-x=u(vx-x)+(ux-x)$ the action on the current layer is trivial. The image $D_i$ is a vector subspace since the field is prime.

Choose an ordered basis of $D_i$, lifts $u_j\in U_i$ for the basis elements, and linear coordinate functionals $a_j$ on $D_i$ extended to $W_i$. Define
$$
s_i(z)=\prod_j u_j^{a_j(z)}
$$
in the chosen order, using representatives $0,1,2$ of the scalars. This lies in $U_i$ for every $z$ and $d_i(s_i(z))=z$ on $D_i$. No homomorphic section is required. The algorithm will not need to find any of these choices.

As a function on $k$-points, the matrix of $s_i(z)^{-1}$ acting on $W$ has polynomial degree at most $r$, regardless of how many basis elements occur. In fact write the action of $u_j^{-1}$ as $1+N_j$ where $N_j$ raises level. The factor with exponent $a$ is
$$
1+aN_j+\tfrac12 a(a-1)N_j^2
$$
at each of the three possible exponents. A term of degree at most $d$ with $d$ total copies of the $N_j$ raises level by at least $d$, so terms with more than $r$ copies vanish even when the operators do not commute.

Starting with $v_0=v$ test successively
$$
z_i=(v_i-x)_i\in D_i,\qquad
v_{i+1}=s_i(z_i)^{-1}v_i,\qquad i=0,\ldots,r .
$$
The update is defined even on failures. After previous tests pass, $v_i-x\in F_i$. Passing the next test makes $v_{i+1}-x\in F_{i+1}$. Thus all tests passing implies $v_{r+1}=x$ and $v\in Ux$. Conversely if $v$ began in the orbit then $v_i$ stays there. Whenever it agrees below level $i$, every element carrying $x$ to $v_i$ lies in $U_i$. Hence the test at level $i$ passes.

The tests can be represented by polynomial equations of degree at most $B=2^{r-1}$ for $r\ge1$. In particular height two needs only degree four. Here are details of the degree control. In the polynomial updates reset the layers through $i$ to those of $x$ immediately after the test at level $i$. This is exact on every prefix that passes and no point that has failed can pass all the equations. The level-zero test is linear and $D_0=0$.

Inductively each remaining error component in level $l\ge1$ has degree at most $2^{l-1}$. This holds initially. In the update at level $i\ge1$, a term of the section inverse with $j$ raising operators has degree at most $j2^{i-1}$ in the original variables. Applied to $x$ with $j>0$, its first acting operator sends $x$ into $F_i$, since each lift and its inverse lie in $U_i$. To contribute in level $l>i$ we therefore need $j\le l-i+1$, giving degree at most $(l-i+1)2^{i-1}\le 2^{l-1}$. Applied instead to an old error at level $a\ge i$, we need $j\le l-a$, giving degree at most $2^{a-1}+(l-a)2^{i-1}\le2^{l-1}$. This proves the induction. Apply linear annihilators of each $D_i$ to its test vector. At height one no transformation is needed.

## Computing the quotient without finding the equations

Define
$$
\nu(v)=\bigoplus_{j=0}^B v^{\otimes j},\qquad
P_x=\langle \nu(ux):u\in U\rangle .
$$
The degree-zero coordinate is one. Every polynomial of degree at most $B$ is a linear functional of $\nu(v)$, over this small field as well. Therefore
$$
\nu(v)\in P_x\quad\Longleftrightarrow\quad v\in Ux.
$$
For the forward implication all the polynomial tests just proved must vanish on $v$. The reverse is by definition. The use of tensor powers avoids symmetrizing by factorials.

Compute $P_x$ by starting with the line of $\nu(x)$ and closing the span under the induced tensor-power maps of elementary block shears generating $U$. Such shears generate by triangular elimination. Every strict enlargement increases the dimension and the ambient space is polynomial for fixed height. No testing over the whole orbit is performed.

Because $L$ normalizes $U$, one has
$$
lP_x=P_y\quad\Longleftrightarrow\quad lx\in Uy.
$$
The reverse follows by equality of the two orbits, and the forward by applying the preceding criterion to $\nu(lx)$.

Build the new diagram with the graded spaces as free vertices. Force direct sums by summand inclusions, duals by evaluation, tensor powers by the successive spanning bilinear products, and the scalar term by a pinned line. Mark $P_x$ by its inclusion. All auxiliary maps are uniquely forced. This gives precisely the stated comparison set, with the sign on an original vertex obtained by multiplying the graded signs and the adapted-frame determinant ratio. The output is a diagram, so no packing step with uncontrolled auxiliary automorphisms is needed for a rigid query. For ordinary tests one may use bounded-signature packing as in [the central quotient note](eighteen-arithmetic.md).

## Scope and inputs that supply flags

* In a positive comparison with a given feasible matching of short lists of subspaces, one may add the flags they generate. Alternatively use flags defined by kernels and images of intrinsic linear operators. If ordered flags are functorial, the unrestricted comparisons have exactly the same graded images as the flag-preserving ones.
* With lists of generators of rational automorphism groups on both inputs, take the augmentation filtration on each vertex. Start at the full space, and at each step take the span of $(g-I)v$ for generators $g$ and $v$ in the current space. This is the same as using all group elements, by telescoping products on an invariant space and using finiteness for inverses. Every resulting step is invariant and the action on each successive quotient is trivial. If zero is reached in boundedly many steps, the flags match under all comparisons and the output is rigid. Only the flags themselves need be supplied or computable. There is no requirement that the generator lists be matched.
* In particular if every product of two differences on each vertex vanishes, one proper cut suffices. Groups of matrices with a single arbitrary rectangular off-diagonal block and identity diagonal can have order $3^{ab}$ on a space of size $a+b$. For example on $X$ with a named fixed inclusion of $k^a$ and a fixed quotient onto $k^b$ with that kernel, these are exactly the automorphisms. The inclusion and quotient bases can be pinned, and the flag is read directly from the data.
* The same construction with small automorphism lists over a **quotient** action can be followed by the bounded group reduction. If the automorphisms of the flagged objects are known only through their graded images, lists of these images suffice since the auxiliary actions just constructed are unique and explicit.

An arbitrary rigid instance already has trivial action on a one-step flag. In that case this construction does not extract its determinant. It also does not produce canonical short flags for arbitrary groups or bound the complexity at unbounded height.
