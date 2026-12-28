# All ordered-field lines on a smooth quartic, and a pencil theorem

## 1. Statement

Let $W$ be a projective scheme over $\mathbb Q$ and let $k\ge2$. There is a smooth Fano **quartic** $X$ over $\mathbb Q$ with good reduction at 3 and a rational point, and a closed immersion

$$
             W\longrightarrow F_{k-1}(X)
$$

inducing bijections on points over **every ordered extension** of $\mathbb Q$. Here $F_{k-1}$ parametrizes projective $(k-1)$-planes, with no marked locus. Distinct such planes over an ordered field are disjoint and there are no larger planes over that field. For $k=2$ this describes every real and rational line. The real point spaces are homeomorphic, as are the closures of the rational points in them. After a quadratic presentation of $W$ the Plücker coordinates give the $2k$-th Veronese system. The construction is polynomial in a quadratic presentation for fixed $k$, even with dense output.

For any projective family $W\to\mathbb P^1$ one can use **one** such $X$ and a **linear pencil of hyperplanes** $H_{s,t}$. Every rational member $X\cap H_{s,t}$ is smooth Fano with a common rational point and has the same conclusions for $W_{[s:t]}$. The description of the planes works even at real parameters. Smoothness is promised at rational parameters.

In both assertions the ambient dimension can be arbitrarily large. The scheme of planes can have the strong geometric and local properties of Section 5. This is a realization on ordered points. Scheme universality for different, growing plane dimensions on cubics is a separate result.

## 2. Equation and smoothness

In a sufficiently high Veronese embedding write $W$ by integral quadrics $q_j(t)$. One may do this by raising the degrees of generators to twice the chosen Veronese degree with all monomial multipliers and including the quadratic Veronese relations. Choose linear forms $L_j$ with $L_j(tt^{\mathsf T})=q_j(t)$. Store **all** matrix entries in a vector $u$ of length $n-1$, including spare coordinates after the matrix $U$. Use the following list $g(a,u)$ of quadrics.

* Take the two-row two-column minors of $U$.
* Multiply the symmetry equations, $\operatorname{tr}U-a$, the $L_j(U)$ and the spare coordinates by $a$.

On $a=1$ over ordered fields these equations identify $U$ uniquely with $tt^{\mathsf T}/(t^{\mathsf T}t)$ for $[t]\in W$, with zero spares. Indeed a nonzero symmetric rank-one matrix is a scalar times a column times its transpose and trace fixes the scalar. Such a vector $u$ has squared norm one.

Use $k$ rows $Y_i=(a_i,u_i)$ of length $n$ and $k$ rows $Z_i$ of the same length. Denote the matrix with rows $u_i$ by $B$, use the Euclidean sum of squares on every array, and write $\ell(u)=\operatorname{tr}U$. Fix a positive integer $c$ divisible by 3. With cyclic row indices define, entry by entry,

$$
 \widehat Y_{ij}=Y_{ij}^3-cY_{ij}Y_{i+1,j}^2 .
$$

Set
$$
 \begin{aligned}
 \Psi={}&(\|B\|^2-\|a\|^2)^2+
 \sum_{i<j}\|a_i u_j-a_j u_i\|^2+
 \sum_i\|g(a_i,u_i)\|^2+\|Z\|^2(\|a\|^2+\|Z\|^2),\\
 D={}&\Psi(e_{a_1})\,(\ell(u_1)-a_1)(a_1^3-ca_1a_2^2),\\
 F={}&R(Z)+\langle Z^{[3]},Y\rangle-\langle Z,\widehat Y\rangle+M(\Psi+D).
 \end{aligned}
$$

Here $R$ is any integral quartic, $[3]$ denotes entrywise cubing, $C$ is the sum of absolute coefficients of $R$, and $M=100c(k+c)^3(C+1)$. The correction $D$ puts $e_{a_1}$ on $X=V(F)$. Modulo 3 the $Y$ derivatives give $Z^{[3]}$, then the $Z$ derivatives force $Y=0$. This proves geometric smoothness at 3 and hence in characteristic zero by properness of the relative singular locus. Adjunction gives the Fano assertion. For lines one may take $R=P(x)+\sum x_i^3 z_i$ on $Z=(x,z)$ to recover the [earlier Frobenius equation](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md) modulo **any prescribed** $3^e$ by choosing $c=3^e$. Indeed both the correction to the entrywise cubes and the entire $M$ term vanish modulo $c$. Thus one may prescribe a sufficiently padded comparison instance in the reduction and independently prescribe the ordered line set in characteristic zero. The pencil uses a further restriction on two slots of $R$.

## 3. Exhaustion by a positive average

All inequalities may be checked in a real closure. There is no ordered point with $a=0$. Indeed with $h=\|Y\|$, $d=\|Z\|$ there, $\Psi\ge h^4+d^4$, $D=0$, and the absolute value of the terms outside $M(\Psi+D)$ is at most $Cd^4+d^3h+(c+1)dh^3$. Thus any candidate plane is the graph of linear maps $B,Z$ in the $k$ coordinates $a$.

Use the following positive average $\lambda$ on the unit sphere in the $a$ variables. With weight $(c-1)/(k+c-1)$ average over the signed coordinate axes, and with weight $k/(k+c-1)$ over the normalized sign vectors. Odd exponents average to zero, and the second and fourth moments are

$$
 \lambda(a_i^2)=1/k,\quad
 \lambda(a_i^4)=c/[k(k+c-1)],\quad
 \lambda(a_i^2a_j^2)=1/[k(k+c-1)]\quad(i\ne j).
$$

In particular $\lambda(L(a)(a_i^3-ca_i a_{i+1}^2))=0$ for every linear form $L$, so $\lambda(D)=0$. For lines this is just the average on two axes and two diagonals.

From now on $h,d$ denote the norms of the **coefficient arrays** of $Y,Z$ as linear functions. Write each column of $B$ as $A_j a$, and project $A_j$ orthogonally onto scalar matrices, with scalar $r_j=\operatorname{tr}(A_j)/k$. Write $E^2=\sum_j\|A_j-r_j I\|^2$. The ideal graph $Y^0$ has rows $a_i(1,r)$. At every sampled direction both $Y,Y^0$ have norm at most $h$, their difference has norm at most $E\le h$, and $\|Z\|\le d$. For a trace-free matrix $T$,

$$
 \lambda(\|Ta\|^2-(a^{\mathsf T}Ta)^2)
 =\frac{\|T\|^2}{k}-\frac{2\|\operatorname{sym}T\|^2+(c-3)\|\operatorname{diag}T\|^2}{k(k+c-1)}
 \ \ge\ \frac{\|T\|^2}{k+c-1}.
$$

This follows by expansion of the moments, with $\operatorname{sym}T=(T+T^{\mathsf T})/2$. The squared minors with $a$ are invariant under subtraction of a scalar matrix. Applying the inequality columnwise and bounding averages of squares by squares of averages gives

$$
 \lambda(\Psi)\ \ge\
 (h^2/k-2)^2+E^2/(k+c-1)+d^2/k+d^4/k^2 .
$$

The crucial cancellation is $\lambda\langle Z,\widehat{Y^0}\rangle=0$. On arrays of norm at most $h$ the map $Y\mapsto\widehat Y$ is Lipschitz with constant $Lh^2$ with $L=3(c+1)$. Expand each cubic difference by changing one factor at a time, bounding two factors by $h$ and using that the cyclic shift preserves norms. Consequently

$$
 |\lambda(F)-M\lambda(\Psi)|\ \le\ Cd^4+d^3h+Ldh^2E .
$$

If $h^2\le4k$ the right side is at most $(C+1)d^4+(2+2L)k d^2+2Lk E^2$, using $2d^3h\le d^4+d^2h^2$. If $h^2>4k$ it is bounded by $(C+1+L)(d^4+h^4)$, while the first term of the lower bound is at least $h^4/(4k^2)$. The specified $M$ therefore forces $d=E=0$ and $\lambda(\Psi)=0$ whenever $F$ vanishes on the plane. At the first axis this gives $g(1,r)=0$. Conversely for every such $r$ of norm one the graph with $Y=Y^0$, $Z=0$ lies on $X$.

The recovered data are over the original field. The graphs are pairwise disjoint. Scheme-theoretically the forward map uses the $k$ separate copies of $(t^{\mathsf T}t,tt^{\mathsf T},0)$, with $Z=0$. Every displayed equation vanishes identically there, even on isotropic inputs and nonreduced bases satisfying the $q_j$. The Plücker coordinates include every monomial of degree $2k$ in $t$ and are linear combinations of those monomials. This proves the closed immersion and the topological assertions. In these coordinates the multiplicative projective height of a rational plane is comparable to $H(t)^{2k}$, by the monomials and the triangle inequality.

## 4. A genuinely linear pencil

For $W\subset\mathbb P^1\times\mathbb P^b$ take as $t$ in the construction all ordered entries of $(\eta\otimes v)^{\otimes l}$ for a high enough $l$, including equations for duplicates. Here $\eta=(\eta_0,\eta_1)$ represents the base. Write $J_{ij}(U)$ for the trace of block $(i,j)$ using the first binary factor. On normalized rank-one data $J_{ij}=\eta_i\eta_j/(\eta_0^2+\eta_1^2)$. Label two spare slots of row one by $p,q$. Choose $R$ restricting on the corresponding $Z$ slots to $Z_{1p}^4+Z_{1q}^4$. With $U_i$ the matrix part of $u_i$, impose

$$
 sY_{1p}+t'Y_{1q}
 +c\big[sJ_{01}(U_1)-t'J_{00}(U_1)
          +sJ_{11}(U_2)-t'J_{01}(U_2)\big]=0.
$$

The pencil parameter is $[s:t']$. On a graph the coefficients of $a_1,a_2$ impose the two products of $s\eta_1-t'\eta_0$ with $\eta_0,\eta_1$ up to a common nonzero denominator. Thus they impose exactly the desired fiber, without an extra fiber at infinity. The forward immersion of the fiber factors through the section scheme by the same identities before normalization.

Take primitive integer representatives of the rational parameter. Modulo 3, at a singular point the allowed $Y$ derivatives give $Z^{[3]}$ proportional to the hyperplane normal. Thus $Z$ itself is proportional to the two-slot vector $(s,t')$ over the algebraic closure. Dotting the $Z$ derivative with $Z$ gives $R(Z)=0$, since $\langle Z,Y^{[3]}\rangle$ vanishes by cubing the hyperplane relation. The binary quartic on those slots has no zero at a nonzero pair **in the prime field**, so $Z=0$. The remaining derivatives kill $Y$. The section is smooth and contains $e_{a_1}$.

## 5. Arithmetic and complexity

Let $m$ be the number of variables of the resulting hypersurface after imposing a hyperplane if applicable, and put $b=\binom{k+3}{4}$. Increase the padding so $m\ge9b+2$. By [the plane-scheme theorem, Theorem 1](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/counting.md), the parameter scheme is geometrically integral, locally factorial, Gorenstein terminal Fano of dimension $k(m-k)-b$, with geometric Picard group generated by the Plücker bundle, trivial geometric Brauer group and trivial geometric étale fundamental group. The discrepancy bound there is $m-9b$ along the singular locus. The étale Brauer–Manin set is the whole adelic set. These conclusions depend on that theorem. The construction and exhaustion above do not.

Every real point of the parameter scheme is singular with this padding. On the graph chart $\lambda(F)$ is a linear combination of restriction coefficients which is nonnegative on all graphs and zero at every solution. Its differential vanishes there. The combination of restriction coefficients is nonzero as a functional on quartics since it takes $\|a\|^4$ to one. This proves rank deficiency also on the section chart, and the dimension formula gives singularity. All real points are confined to a closed subvariety of smaller dimension for large padding. In particular a resolution is without real points by real density at a smooth point.

At every finite place the parameter scheme has a smooth point. Use only spare slots of $u_1$ outside the two pencil slots, setting all other variables to zero. In five slots take a nonzero isotropic vector $\zeta$ for the sum of squares. For odd residue characteristic represent $-1$ by two squares modulo the prime by intersecting two sets of size $(p+1)/2$, append a 1 and lift. At 2 use $(\sqrt{-7},1,1,1,2)$. Use separate blocks $\zeta L$ for a finite collection of linear forms $L$ in $k$ variables whose cubes span all cubics. Such a collection exists over $\mathbb Q$ by polarization, and the forms span the linear forms as well. This gives the required plane, since every square in $\Psi$ vanishes and $D=0$. The $Z$ derivatives on the plane include nonzero multiples of every $L^3$. Varying the plane in these directions multiplies by arbitrary linear forms and spans all quartics. This is the smoothness test even for the pencil, which puts no constraint on $Z$.

Taking just the disjoint union of the spectra of $\mathbb Q(\sqrt2)$ and $\mathbb Q(\sqrt[3]2)$ as $W$ gives real planes and arithmetic index one, yet no rational plane. Adjoining these constant components to any input preserves rational answers and the closure of rational points. This gives counterexamples to sufficiency of étale Brauer–Manin in this **singular** class, with arbitrarily high lower bounds on discrepancies. The smooth rationally connected question is unaffected.

* For each fixed $k$ the construction gives $\exists\mathbb R$-completeness for real plane existence on smooth Fano quartics. Use bounded polynomial feasibility ([Schaefer–Cardinal–Miltzow, Theorem 2.4 and references](https://arxiv.org/abs/2407.18006)). Compute the monomials by quadratic multiplication gates, retaining all intermediate values in $[-1,1]$, and finish by one linear equation. Homogenize, imposing $x_i^2+s_i^2=h^2$ after scaling to $[-1,1]$. No real point is introduced at $h=0$. Membership uses a frame with a left inverse and the coefficients of restriction. For Boolean inputs impose $x_i^2=h x_i$ and homogeneous gate equations with unique wires. This preserves the count exactly over every ordered field, giving $\#\mathsf P$-hardness even for finite real plane sets all defined over $\mathbb Q$.
* Over $\mathbb Q$ existence is polynomial-time equivalent to existential rational feasibility by the [bounded-degree projectivization argument](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/counting.md) using [Poonen, Proposition 6.2](https://arxiv.org/pdf/0712.1782#page=6). Use a copy of one fixed projective bundle model with rational image exactly the affine line for each circuit wire. In separate blocks encode each Segre vector by its symmetric square, equate the traces to one common homogenizing coordinate, and impose the Veronese and model equations. At rational points no block can have trace zero unless it vanishes. The wire value is a ratio of the mixed to the first diagonal partial traces of the two parameter slots, with denominator nonzero by the affine-image condition. Clear denominators gate by gate. This costs polynomial size with bounded degrees before the final Veronese. The reverse reduction again uses a frame. The local and index promises can be retained.
* Given a Diophantine definition of $\mathbb Z$ over $\mathbb Q$ as in [Bhargava–Burungale](https://arxiv.org/abs/2611.16130), a fixed universal Diophantine relation with one external integer parameter and the same projectivization over the parameter line give **one fixed pencil** with computably enumerable complete rational plane existence on its integer indices. Homogenize parameter coefficients on the base. Enumeration gives the upper bound. The topology statements below use the same arithmetic hypothesis.

For lines, degree four is sharp for the unbounded-dimension real hardness construction. Inertia decides quadrics. Cubics in at least four variables always have a real line by restriction to four variables, the odd 27 lines on a smooth cubic surface and passage to the limit in the compact real Grassmannian. Smaller dimensions have a fixed number of variables. Over $\mathbb Q$, [Brandes–Dietmann](https://arxiv.org/abs/2307.09449) guarantee a line on every cubic hypersurface of dimension at least 33. Thus in arbitrarily high dimension the universality with **no** line possible also distinguishes quartics arithmetically. This gives no algorithm for all smaller-dimensional rational cubics.

## 6. Connectedness of the rational closure

Write $c(V)$ for the number of connected components of the closure of $V(\mathbb Q)$ in $V(\mathbb R)$. Under the arithmetic hypothesis in Section 5 the following hold even on a **fixed pencil** as above with an integer input and local points. One can require a rational plane on every input.

* Connectedness of the rational closure is $\Pi^0_2$-complete. For every fixed $j\ge1$ the same holds for $c\le j$, allowing a different fixed pencil.
* Finiteness of $c$ is $\Sigma^0_3$-complete.

In particular the connectedness conclusion applies to general projective varieties too. The construction refines the [earlier component-count argument](../MazurFinitenessIsSigmaThreeComplete/Proof.md) by contracting one auxiliary fiber. We give the details because a fixed factor of two in a component count would lose the connectedness test.

### A projective family

Write $S_e$ for a uniformly computably enumerable family of sets of positive integers, with $1\in S_e$. By Davis–Putnam–Robinson–Matiyasevich and the arithmetic hypothesis there is a fixed list of polynomial equations over $\mathbb Q$ with parameter $e$, variable $n$ and affine witness variables, whose rational solutions project exactly to $S_e$ at every nonnegative integer $e$. In the witness vector $\omega$ include $n$. Introduce $x,h$ and a four-vector $q$ and impose
$$
 n(n+1)h=((n+1)x-1)(1-nx),\qquad h=\|q\|^2,\qquad h\ne0 .
$$
For rational solutions $1/(n+1)<x<1/n$ and $h=(x-1/(n+1))(1/n-x)$. Replace $\omega$ by
$$
 y=h\,\frac{(2\omega,\|\omega\|^2-1)}{1+\|\omega\|^2}.
$$
On the chart $h(h-y_{\rm last})\ne0$ use $\|y\|^2=h^2$ and the initial equations with $\omega=y_{\rm first}/(h-y_{\rm last})$, where the numerator omits the last coordinate. Homogenize all cleared equations in $b=[s:x:h:q:y]$ and independently on the parameter projective line. Include the homogenized norm equations. The desired rational chart is exactly $s h(h-y_{\rm last})\ne0$ at the specified parameters.

To exclude the boundary take the projective Châtelet family of [Poonen, proof of Proposition 6.2](https://arxiv.org/pdf/0712.1782#page=6), moving its exceptional point to 0. Its fiber there is smooth with real points and without rational points. On the other rational parameters the fibers have rational points and irreducible defining quartic, hence real density of rational points by the weak approximation theorem of Colliot-Thélène, Sansuc and Swinnerton-Dyer on Châtelet surfaces (J. reine angew. Math. 373 and 374, 1987, Theorem B). See also the [explicit variant by Viray](https://arxiv.org/abs/0908.4440). By proper smooth local triviality the real family over a sufficiently small interval around zero is a product with a nonempty compact smooth manifold $F$ having finitely many components. Use parameter
$$
     \epsilon\,s^2h(h-y_{\rm last})/N(b)^2,\qquad N(b)=\sum b_i^2 ,
$$
with a sufficiently small fixed positive rational $\epsilon$ so the entire real image lies in that interval, by compactness. Only existence of fixed rational coefficients is required. Encode this parameter by its graph equation in a projective line. Write $c$ for projective coordinates of the auxiliary data, including that line via Segre. Above real $b$ there is never indeterminacy.

For a fixed integer index let $B$ be the real closure of the rational points in the desired base chart, with “closure” here meaning ordinary topological closure. The closure of rational points of the resulting projective variety is exactly $B\times F$ in the trivialization. Indeed the boundary admits no rational lifts and above every rational point of the chart the rational lifts are dense in the real fiber. The product description then follows by taking closures.

### The chain and the contraction

For each $n\in S_e$ and fixed rational witnesses the closure contains the entire family for $x\in[1/(n+1),1/n]$, with $y$ as displayed and $\|q\|^2=h$. For rational interior $x$, four squares supply a rational point on the sphere by clearing square denominators, and projection from that point gives density. The family is connected since its compact fibers are connected and its base is an interval. All witnesses for this $n$ share the two endpoints $J_n,J_{n+1}$ where $J_i$ has $x=1/i$, $s=1$, all other entries zero. Their union and then its closure stay connected. Families meet across adjacent integers, and every missing interval gives a genuine gap in the $x$ projection. The bounds on $h,q,y$ show there are no other accumulation points as $n$ tends to infinity except $J_\infty$ with $x=0$. Thus $B$ is connected exactly for a single run of consecutive integers, and has finitely many components exactly for finitely many runs.

To eliminate the auxiliary component factor, contract over $J_1$. Keep $b$, and replace the auxiliary coordinates $c$ by projective coordinates $[w:A]$, with $A$ symmetric of rank at most one. Impose
$$
      N(b)\operatorname{tr} A=w L(b),\qquad
      L(b)=(x-s)^2+h^2+\|q\|^2+\|y\|^2 .
$$
Transfer the auxiliary equations via the second Veronese $[c]\mapsto [cc^{\mathsf T}]$, homogenizing to positive even degree in $c$ by all required monomial multiples. Retain all equations on the base. At every real point $w\ne0$, since a symmetric rank-one matrix has nonzero trace. Off $J_1$ the old auxiliary point is recovered uniquely, also rationally on rational points, by $[A]$. Over $J_1$ only $[1:0]$ occurs and it is rational. In the forward direction the formula is
$$
 [w:A]=[N(b)\|c\|^2:L(b)cc^{\mathsf T}].
$$
It is continuous everywhere on the real locus. The distinguished point lies in the image of the old closure because $1\in S_e$. Compactness and rational recovery away from this point now identify the new rational closure with the quotient of $B\times F$ collapsing $\{J_1\}\times F$ to one point. If $B$ is connected, each $B$ times a component of $F$ is connected and these images all meet. Conversely projection onto $B$ detects disconnection. Finiteness of the number of components is preserved in both directions. This construction uses projective equations uniform in $e$, so Section 4 applies to one family.

### Completeness

Use $S_e=\{1,3,5,\ldots\}\cup\{2i:i\in W_e\}$ for a standard enumeration of the computably enumerable subsets of the positive integers. Connectedness is equivalent to $W_e$ being all positive integers, and finiteness of the component count to cofiniteness. These are the standard $\Pi^0_2$- and $\Sigma^0_3$-complete index sets, respectively. For the latter hardness one can start with $\exists i\,\forall x\,\exists y\,R(e,i,x,y)$ for decidable $R$. At stage $s$ track the witnessed initial segments for $i\le s$ with $x,y\le s$. Maintain distinct reserved integers with indices $j\le s$. Whenever a segment for $i$ grows, enumerate and replace all current reserves with $j\ge i$. Introduce new reserves using consecutive fresh positive integers. If some segment grows infinitely often only finitely many reserves can survive forever. Otherwise one survives for each $j$. This gives the required reduction. The all-integers test is immediate by enumerating witnessed $x$. Adjoin $j-1$ disjoint rational points to treat the bound $j$.

For the upper bounds, embed real projective space effectively as the normalized rank-one projectors. A compact rational closure has more than $j$ components exactly when it can be covered by $j+1$ disjoint compact finite unions of rational closed boxes, each containing a rational point of the variety. Indeed components of a compact Hausdorff space are quasi-components, so one can first take a clopen partition and separate its compact pieces. Conversely it suffices that the closed boxes cover all rational points. Guess the boxes and witnesses, then test coverage universally on rational points. This is $\Sigma^0_2$. Negating and existentially bounding the count gives the asserted upper bounds. The passage to the quartic preserves the entire closure. No smoothness of that closure or of the plane scheme is used.
