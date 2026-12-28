# Counting low-degree curves on smooth hypersurfaces with a common zeta function

Fix a prime $p$ and write $k=\mathbb F_p$. Use the [smooth hypersurface construction, Sections 1 and 3](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md) with **arbitrary** homogeneous $P$ of degree $p+1$ in $n$ variables. On four columns of length $n$ take
$$
 X_P: \quad
 P(x)+(x^{[p]})^t u+(x^{[p]})^t y-(y^{[p]})^t x
          +(u^{[p]})^t v-(v^{[p]})^t u=0
 \quad\subset\mathbb P^{4n-1}.
$$
Here $[p]$ means entrywise powering. Take $4n>p+1$ and $n\ge 2$. At fixed $n$ these are smooth Fano hypersurfaces with the same point counts over every finite extension of $k$. Even their point functors on finite commutative $k$-algebras are naturally isomorphic by the cited construction. This larger family contains the tensor-isomorphism examples. We do not require the special input forms produced by the tensor encoding.

**Theorem 1.** The following unmarked counts over $k$ are $\#\mathsf P$-complete under deterministic polynomial-time Turing reductions, with the dense equation as input.

* For every fixed odd $p$, count smooth conics on $X_P$, or count degree-two morphisms $\mathbb P^1\to X_P$.
* For $p=2$, count twisted cubics on $X_P$, or count geometrically integral singular plane cubics on $X_P$.

All curves here are defined over $k$. A twisted cubic is an embedded rational normal curve of degree three, in its own linear span. No point, direction, parametrization or span is prescribed. In the binary case hardness already holds on **rational smooth cubics**. For every prime the whole reduction at a given input uses a single ambient dimension and thus a single target zeta function. The dimension grows with the input.

The binary case has a further distinction.

**Theorem 2.** Over $\mathbb F_2$, at fixed $n$ all $X_P$ have identical numbers of lines, smooth conics and parametrized morphisms of each degree through three. The sum of their twisted cubic and geometrically integral singular plane cubic counts is also independent of $P$. Each of the two separate counts in this sum is hard as in Theorem 1. There exists a fixed $d_*\in\{4,5,6,7,8\}$ such that the count of degree-$d_*$ morphisms is $\#\mathsf P$-complete, whereas for every smaller degree it depends only on $n$. We give an intrinsic finite criterion defining $d_*$ without claiming its exact value.

Thus already the first point count of an unmarked curve incidence space can be hard on a family with completely explicit ambient zeta function. Any procedure returning the incidence zeta function in a form allowing efficient extraction of that coefficient inherits this lower bound.

## 1. A finite formula for spaces of maps

Write $V_d=k[t]_{\le d}$ by dehomogenizing binary forms of degree $d$. Equality throughout is polynomial equality, even over the binary field. For a subspace $T\le V_d$, let $A_T(P)$ count all $4n$-tuples of forms from $T$ satisfying the hypersurface identity in $V_{(p+1)d}$, with zero and tuples with base points allowed. Fix a nontrivial additive character $\psi$ of $k$.

For a linear functional $\lambda$ on $V_{(p+1)d}$ use the bilinear form
$$
 M(a,b)=\lambda(a^p b)\qquad (a,b\in T).
$$
Put
$$
 R=\operatorname{rad}(M-M^t),\qquad
 S=\operatorname{rad}(M|_{R\times R}).
$$
The second form is symmetric. Dependence of $R,S$ on $T,\lambda$ is understood. Finally let
$$
 B(z_1,\ldots,z_{p+1})=\lambda(z_1\cdots z_{p+1})\quad(z_i\in S).
$$
This is a symmetric multilinear form. On a homogeneous polynomial in $n$ variables write $B_{P}(x)$ for the result of applying $B$ to each monomial with its prescribed multiplicities and coefficients. This substitution uses no factorials.

For $m=(p+1)d+1$ we have
$$
 p^m A_T(P)=
 \sum_{\lambda} p^{n(2\dim T+\dim R)}
                  \sum_{x\in S^n}\psi(B_{P}(x)).
 \tag{1}
$$
Indeed use additive orthogonality on the polynomial identity. The $y,v$ sums restrict $x,u$ to $R^n$ and give $p^{2n\dim T}$. The $u$ sum restricts $x$ to $S^n$ and gives $p^{n\dim R}$. This proves (1). In particular
$$
                B(a,\ldots,a,b)=0
                \quad\text{with $p$ copies of $a$}.              \tag{2}
$$
We call $B$ the remaining form. If it vanishes then this summand of (1) is independent of $P$. To test its vanishing one uses the multilinear form itself. Its diagonal polynomial alone could be identically zero.

The number $E_d(P)$ of tuples spanning $V_d$ equals
$$
 E_d(P)=\sum_{T\le V_d}\mu(T,V_d) A_T(P),                          \tag{3}
$$
by subspace inclusion-exclusion. The coefficient is one for the full space and minus one for each hyperplane. We need no other explicit values. Such a tuple has no geometric base point, and its morphism is the degree-$d$ Veronese embedding followed by a linear embedding. For $d\ge1$ dividing this count by
$$
                          (p-1)|\mathrm{PGL}_2(k)|               \tag{4}
$$
counts rational normal curves over $k$. Indeed every geometric rational normal curve defined over $k$ is a smooth form of the projective line, and every such form over $k$ is split. Its anticanonical linear system exhibits it as a conic, and a ternary quadratic over a finite field has a nontrivial zero. For the latter assertion the zero count is divisible by $p$ by summing $1-Q^{p-1}$ for the defining quadratic $Q$ and using the total degree bound. The parametrizations differ by source automorphisms and a common scalar on all entries.

Let $H_d(P)$ count tuples of degree $d$ without geometric base points. Then $H_d(P)/(p-1)$ counts actual morphisms of that degree. A tuple other than the zero tuple has a unique common homogeneous divisor of maximal degree up to scalar. Cancelling it preserves the hypersurface equation by homogeneity. Thus
$$
 A_{V_d}(P)-1=\sum_{j=0}^d |\mathbb P^{d-j}(k)|\, H_j(P).
 \tag{5}
$$
Equivalently one can use inclusion-exclusion in $V_d$ on the subspaces of forms divisible by any fixed irreducible homogeneous factor of degree at most $d$. All nonempty intersections are proper subspaces. This version will allow the same test to handle both $H_d$ and $E_d$.

For fixed $p,d$ these counts of morphisms and rational normal curves belong to $\#\mathsf P$. Guess all entries of a tuple, verify the formal identity and the required rank or common-divisor condition, and demand the lexicographically least representative under the finite scalar or scalar and source-coordinate actions as appropriate. The groups used for uniqueness have fixed size.

## 2. Extracting a graph partition function

We record the reduction in detail because counting maps by a signed formula does not automatically give a lower bound for their ordinary unsigned count. It follows the witness accounting principle of [costed reductions](../UniversalEngineReductions/README.md).

The radical of a symmetric multilinear form means its kernel in a single slot. Fix a nonzero remaining form $B_0$ on a space $D$ of dimension $r$ with zero radical. We will use situations in which all terms of (1) under consideration have
$$
              \dim(S/\operatorname{rad} B)\le r .
 \tag{6}
$$
Some may vanish, and some can have larger $\dim S$.

Introduce $r$ variables for a basis of $D$, independent variables $x_v$ for the vertices of an input graph $G$, and $p-1$ new variables $z_{e,j}$ for each edge. Use the homogeneous graph polynomial
$$
             P_G=\sum_{e=vw}x_v x_w\prod_{j=1}^{p-1} z_{e,j}.
$$
Extra unused variables are permitted. Take a common $n$ above the polynomial size bound for all graph queries in the source reduction, padding each table separately. Equation (7) keeps track of this padding. In each query add a form $A$ of degree $p+1$ in the $r$ basis variables alone. Let $L(A)$ be the scalar given by substituting the ordered basis of $D$ into $(B_0)_{A}$. Sum the queried count for $P_G+A$ over all $A$ with weights $\psi(-L(A))$, and divide by the number of $A$. This is a fixed finite Fourier coefficient. It is exact arithmetic in a fixed cyclotomic field. There are constantly many queries for fixed $p,d,r$. This use of basis variables places no restriction on a curve in the queried incidence problem.

Inside (1) the average enforces
$$
      B(a_{i_1},\ldots,a_{i_{p+1}})
            =B_0(e_{i_1},\ldots,e_{i_{p+1}})
$$
for all indices, where $a_i\in S$ are the sections on the basis variables. Indeed one can vary each monomial coefficient of $A$ independently. Their classes in $S/\operatorname{rad}B$ must be independent because $B_0$ is nondegenerate in one slot. By (6) they are a basis there. Thus a surviving term identifies the whole quotient with $(D,B_0)$.

For this fixed $B_0$ put
$$
 W(a,b)=\sum_{c_1,\ldots,c_{p-1}\in D}
                  \psi(B_0(a,b,c_1,\ldots,c_{p-1})),\qquad
 Z_W(G)=\sum_{\xi:V(G)\to D}\prod_{vw\in E(G)}W(\xi_v,\xi_w).
$$
The symmetric matrix $W$ is nonnegative integral by summing the last variable first. Its zero-index row and column are constant $|D|^{p-1}$. Some entry is strictly smaller because $B_0$ is nonzero. Consequently its support graph is connected with a loop, and the two-by-two minor using the zero index and the deficient entry is nonzero. The [Bulatov–Grohe theorem on nonnegative symmetric partition functions](https://www.sciencedirect.com/science/article/pii/S030439750500530X) gives $\#\mathsf P$-hardness of $Z_W$. Graphs with repeated edges or loops can also be supplied in the displayed encoding.

Each surviving term $(T,\lambda)$ in (1), before the factor $p^{-m}$, contributes
$$
  p^{n(2\dim T+\dim R)}
  c_{T,\lambda}\,
  |\operatorname{rad}B|^{\,n-r}
  |D|^{\,h}\, Z_W(G),                                            \tag{7}
$$
where $c_{T,\lambda}$ is the number of surviving ordered basis assignments in $S$, and $h$ counts unused variables outside the basis and graph variables. The formula follows by dropping every free variable to the quotient. Each has the same number of radical lifts. Thus at fixed $n$ all factors other than $|D|^h Z_W(G)$ are independent of $G$. We will verify that after inclusion-exclusion the common coefficient is nonzero. One can recover it by a second query family with all $n-r$ nonbasis variables unused, for which the last factor is $|D|^{n-r}$. All numbers have polynomial bit length. In particular no positivity assumption about the Fourier coefficient itself is needed.

## 3. Odd characteristic and conics

Take $d=2$. In the basis $1,t,t^2$ on $V_2$, the full matrix of $M$ is
$$
                     M_{ij}=\lambda(t^{pi+j}),\qquad 0\le i,j\le 2 .
$$

**For $p\ge5$**, choose $\lambda$ extracting the coefficient of $t^3$. Then $M=0$, $R=S=V_2$. The remaining form $B_0$ has zero radical. Indeed fixing all but two entries at $t,1,\ldots,1$ gives the nondegenerate pairing extracting the coefficient of $t^2$ in the product of the two free entries. Thus $r=3$ works in (6), and no proper $T$ can survive. The full-space coefficient is positive by this witness. This works for both (3) and the inclusion-exclusion for $H_2$.

**For $p=3$**, all nine entries of $M$ are independent coefficients of $\lambda$. On $T=V_2$, if $M-M^t\ne0$ then $\dim R=1$, so (2) forces $B=0$. If $M$ is symmetric then $R=V_2$ and $S=\ker M$. The only possibility for nonzero $B$ is $\operatorname{rank}M=1$, since $M=0$ here gives $\lambda=0$. Thus $r=2$ works on all $T$. Choose $\lambda$ extracting the coefficient of $t^4$. Now $M$ has a single one at $(1,1)$ with zero-based indices. On $S=\langle 1,t^2\rangle$ the remaining form $B_0$ has value one on the multiset with two of each basis vector, and zero on all other basis multisets. This has zero radical.

Every surviving term has $\dim S=2$. On the full space the exponent $2\dim T+\dim R$ in (7) is nine. On a proper space it can only be six, since then $\dim T=\dim R=\dim S=2$. Subspaces of lower dimension never contribute. Consequently after either inclusion-exclusion the coefficient, apart from common nonzero factors, is
$$
                          a\,3^{9n}-b\,3^{6n}
$$
with fixed integers $a\ge1$ and $b\ge0$. For (3) this uses the negative coefficients of the hyperplanes. For $H_2$, among the proper spaces of dimension two only those divisible by a linear factor enter, again with coefficient minus one. In either case $b$ is bounded by $13\cdot 3^9\cdot 3^4$, using the number of hyperplanes, functionals and possible basis assignments in such a plane. Padding to $n\ge6$ guarantees nonvanishing. This proves the assertions for odd primes.

## 4. Binary cubics and the exchange of curve counts

In characteristic two (2) makes $B$ alternating. It therefore vanishes whenever $\dim S<3$. For $d\le2$ this rules out all nonzero contributions, since in the only borderline case $S=T=V_2$ one would need $M=0$, and the indices $2i+j$ cover all exponents through six. Thus (1), (3) and (5) give the claimed independence in these degrees.

Now take $d=3$, first on $T=V_3$. To obtain $\dim S\ge3$ the alternating matrix $M-M^t$ must vanish. Thus $R=V_3$, and $M$ has rank at most one. Again rank zero gives $\lambda=0$. Write a rank-one symmetric matrix as $M=vv^t$ over the binary field. The overlaps of the entries $\lambda(t^{2i+j})$ give
$$
             v_i v_2=v_{i+1}v_0,\qquad
             v_i v_3=v_{i+1}v_1\qquad(0\le i\le2).
$$
If $v_0=1$ the first recurrence gives either the first coordinate vector or the all-ones vector. Reversing the order gives the corresponding conclusion for $v_3=1$. When both endpoints vanish these relations force $v_1=v_2=0$. The only resulting nonzero functionals are evaluations at $0,1,\infty$ on homogeneous forms of degree nine. Then $S$ consists of the cubics vanishing at the point, and $B=0$ again. This proves independence of the full-space tuple count, hence of the degree-three morphism count by (5).

In (3), however, a hyperplane can contribute. Take
$$
                T=\langle1,t,t^3\rangle,\qquad
                \lambda(f)=[t^4]f .
$$
No exponent $2i+j$ with $i,j\in\{0,1,3\}$ equals four. Thus $R=S=T$, while $B(1,t,t^3)=1$. The remaining form is the nonzero alternating volume form on three variables. Use this $B_0$ and $r=3$ in Section 2. Every survivor is a hyperplane and every surviving coefficient in (3) is negative. There is at least one and there can be no cancellation.

Here the Fourier coefficient needs just two choices of $A$, zero and the product of the three basis variables. Alternation already forces every repeated-index entry to vanish. The graph variables can be colored red and the edge variables blue. Use two red and one blue basis variables. Thus all the resulting $P$ have bidegree $(2,1)$, and the same holds for the nonzero monomials of the reference queries. The [projection from two complementary planes](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md) gives rationality over $k$ for every resulting hypersurface.

The graph problem obtained here has a direct bilinear interpretation. The matrix $W(a,b)$ is eight times the indicator of $a\wedge b=0$ on $\mathbb F_2^3$. Hence the recovered partition function counts solutions of the equations
$$
                    x_v\wedge x_w=0\quad(vw\in E(G))
$$
up to the factor $8^{|E(G)|}$. One fixed nonzero bilinear map suffices. Equivalently the color zero may be adjacent to every color and distinct nonzero colors may not be adjacent. This is a connected looped noncomplete target, also covered by [Dyer and Greenhill](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf). This is a finite counting counterpart of the fixed bilinear relation in [Manin's Conjecture 7.2](https://arxiv.org/pdf/2007.10632#page=17). The integral solvability question there has different quantifiers.

**Where the compensating maps go.** A base-point-free tuple of degree three has span of dimension two, three or four. Dimension one is impossible since a single cubic section has a geometric zero. Dimension two gives a degree-three map onto a line. These contribute a constant number per line and the line count is independent of $P$. Dimension four gives a twisted cubic. Dimension three gives a morphism to a plane with nondegenerate image. The product of the map degree onto the image and its plane degree is three, so this is the normalization of a geometrically integral plane cubic. It is singular by the genus formula. Conversely every such singular plane cubic has a genus-zero normalization, hence a split normalization over the finite field. Its parametrizations by degree-three tuples are counted by exactly (4), just as for a twisted cubic. The two maps with the same image differ by a unique automorphism of the normalization, up to the common scalar on tuples.

It follows that the sum of the two curve counts is independent of $P$. For hardness one can take the difference of two queries with the same format. The singular count has exactly the negative of the variation of the twisted count, so the same nonzero Fourier coefficient works with the sign reversed. Membership in $\#\mathsf P$ follows by the same canonical parametrization test, now requiring span dimension three and no base point. This proves Theorem 1.

## 5. The first varying count of binary morphisms

Define $d_*$ to be the least $d$ for which some $\lambda$ on the full space $T=V_d$ in (1) gives a nonzero remaining form. We have proved $d_*\ge4$. For an upper bound take $d=8$ and $\lambda(f)=[t^{12}]f$. Label the basis by $e_i=t^{4+i}$ for $-4\le i\le4$. Then
$$
                       M(e_i,e_j)=1 \ \Longleftrightarrow\ j=-2i .
$$
Inside this interval the directed edges consist of the loop at zero, the paths
$$
                 1\to -2\to 4,\qquad -1\to 2\to -4,
$$
and the isolated vertices $3,-3$. The endpoint sums of the two paths and both isolated vectors are in $R$, since the alternating matrix is the undirected path adjacency matrix off the loop. These vectors together with $e_0$ span $R$ by the path equations. The restricted form $M$ has only the loop entry on this basis. Thus $S$ contains $e_1+e_4,e_{-1}+e_{-4},e_{-3}$, whose product has coefficient one at degree twelve, from $4-1-3=0$. This proves $d_*\le8$.

At this least degree choose a remaining form of maximal dimension after quotient by its radical. Use that quotient for $(D,B_0)$ in Section 2, now with the full space only. Condition (6) holds by maximality, and the coefficient in (7) is positive by the choice of $B_0$. All smaller full-space counts are independent of $P$ by minimality. Thus (5) shows that the nontrivial Fourier coefficient for $H_{d_*}$ is exactly the same as for $A_{V_{d_*}}$. This proves hardness and variation, and completes Theorem 2. The choice of degree and form involves only fixed finite spaces independent of any input. The theorem does not invoke a computational search or identify $d_*$ with the upper endpoint.

All the oracle queries above concern unmarked closed curves or actual morphisms. The equalities of ambient point counts concern every finite extension. The hardness and equalities for curves and maps asserted here concern the prime field.
