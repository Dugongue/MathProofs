# Ordered fields, moving points and all lines in bounded degree

The arithmetic assertions here are about sets of lines defined over a field. The geometric scheme of lines can be much larger. In particular an ordered field need not be real closed. The constructions work simultaneously over all ordered extensions of $\mathbb Q$.

## 1. Statements

* **One fixed target, degree four.** For any projective morphism $W\to B$ with $B$ projective over $\mathbb Q$ there are a smooth Fano quartic $X$ and a closed immersion $j:B\to X$ for which the lines through $j(t)$ defined over an ordered field $K$ correspond bijectively to $W_t(K)$ for every $t\in B(K)$. This holds also in degree $p+1$ for every odd prime $p$.
* **All lines, degree six.** For any projective scheme $W/\mathbb Q$ there is a smooth Fano sextic $X$ whose **entire set** of $K$-lines corresponds bijectively to $W(K)$ for every ordered field $K$. Every such line contains one prescribed rational point. The same holds in degree $p+1$ for primes $p\ge5$. The construction works with varying equations of $W$ in the same ambient dimension.
* The bijections commute with extensions of ordered fields and induce semialgebraic homeomorphisms on real points. One can take arbitrarily large Fano index in both results. In each case the defining equation can be prescribed modulo $p^e$, for any positive $e$, to be the same integral lift of a smooth tensor comparison form of sufficiently large format from [the finite-field construction](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md). All nonarchimedean completions of $\mathbb Q$ admit lines, through the given mark for rational marks in the first result.

A related [moving-point construction in arbitrary degree](../OneSmoothHypersurfaceWhereRationalLinesThroughAMovingRationalPointAreUniversal/README.md) asks about the Fano range. The [earlier marked quartic theorem](../RationalLinesOnSmoothFanoQuartics/README.md) already gives the ordered-field quartic realization and the fixed-target consequence with local lines. Here we give an explicit lift of the tensor form with controlled reduction, a polynomial-size construction, and a separate unmarked theorem in degree six. Compare [Ganz on schemes of lines](https://hexagonmath.org/2612.00619) and the [scheme-level construction with a larger marked plane](algebra.md).

### Common equation

Split the $4n$ coordinates into $Z=(x,u)$ and $Y=(y,v)$, each of length $2n$. Write

$$
 F_0=R(Z)+\sum_i(Z_i^pY_i-Y_i^p Z_i),\qquad
 R(Z)=P(x)+\sum_i x_i^p u_i .
$$

Here $P$ is any integral form of degree $p+1$, including an integral representative of the tensor construction. This freedom includes $P=0$. Modulo $p$, the $Y$ derivatives kill $Z$ at a critical point and the $Z$ derivatives then kill $Y$, even geometrically. Every integral form congruent to $F_0$ modulo $p$ defines a smooth hypersurface over $\mathbb Q$. Indeed the relative projective singular locus over $\mathbb Z_{(p)}$ is proper and its image misses the closed point. Geometric integrality follows from smoothness in these dimensions by projective intersection. Adjunction gives index $4n-p-1$ for large $n$ by the hyperplane theorem on Picard groups. We increase $n$ whenever necessary. For tensor inputs this is done using the uniform padding parameter in the cited construction.

## 2. One quartic, varying mark

Take an embedding of $B$ into projective space, a sufficiently high Veronese reembedding, and then the quadratic Veronese written as the symmetric matrix $a=tt^{\mathsf T}$. Write $A$ for the symmetric matrix space with one coordinate per upper triangular entry. Put

$$
 \ell(a)=\operatorname{tr}a,\qquad Q(a)=\ell(a)^2-\operatorname{tr}(a^2).
$$

All these marks have $Q=0$ and over an ordered field every nonzero symmetric matrix with $Q=0$ has nonzero trace.

After a relative Veronese embedding in $B\times\mathbb P(U)$, there are quadrics $q_j$ on $A\otimes U$ such that for $[c]\in B$, the equations $q_j(c\otimes h)=0$ cut out the fiber in $\mathbb P(U)$. To see this, start with finitely many bihomogeneous equations of a closed embedding over the original projective base. If the two Veronese degrees including the final squaring are $d_1,d_2$, raise bidegrees to $(2d_1,2d_2)$ by all complementary monomials. On each standard chart one such multiplier is a unit. Split monomials into blocks of the new degrees. Add the relative Veronese quadrics multiplied by all base quadrics. Each biform of degree $(2,2)$ is a quadric in pair products. The usual Veronese binomials suffice because any two partitions of a monomial into equal-sized blocks are connected by pairwise exchanges.

Allocate $a$ and $w\in A\otimes U$ to disjoint slots of $Y$. Write $z$ for **all** remaining variables, including $Z$. Put $D_{ijh}=a_i w_{jh}-a_j w_{ih}$, using flattened matrix indices $i,j$ and column index $h$. Use the equation

$$
 F=F_0+M\left[
 \ell(a)^{p-1}(Q(a)-\|z\|^2)
 +\ell(a)^{p-3}\left(\sum_j q_j(w)^2-\sum_{i<j,h}D_{ijh}^2\right)\right].
$$

All unqualified squared norms are sums of coordinate squares. Choose a positive integer $M>p$ clearing denominators with the added coefficients divisible by $p^e$. The mark is $[c,0,0]$ in $(a,w,z)$ order.

**Proof.** Normalize $\ell(c)=1$. Modulo the radial vector any line through the mark has direction $(r,w,z)$ with $\ell(r)=0$. The coefficient of $T^2$ at $(c+Tr,Tw,Tz)$ is

$$
 -M\left[\operatorname{tr}(r^2)+\|z\|^2+\sum_{i<j,h}(c_i w_{jh}-c_j w_{ih})^2\right]
 -p\sum_{i\ \mathrm{in}\ a}c_i^{p-1}r_i Z_i .
$$

Only $-Y_i^pZ_i$ contributes from $F_0$. Since $\operatorname{tr}(c^2)=1$, each $|c_i|\le1$. The last sum with its factor has absolute value at most $p(\operatorname{tr}(r^2)+\|z\|^2)/2$. Vanishing forces $r=z=0$ and $w=c\otimes h$ for some nonzero $h$. On that line the entire polynomial in $T$ is $MT^4\sum_j q_j(c\otimes h)^2$. This gives both implications, including the linear coefficient, and uniqueness up to scaling of $h$. The map from the fiber is the projective linear embedding in direction space given by $h\mapsto c\otimes h$. Its inverse on this locus divides a row by a nonzero entry of $c$.

For rational $[c],[h]$ in primitive integral coordinates the Plücker coordinates, up to order, zeros and signs, are $c_i c_j h_k$. Their gcd is one. The maximum-coordinate height of the line is exactly $H(c)^2 H(h)$ in these embeddings.

## 3. Every line on a smooth sextic

Write the input in a projective embedding with quadratic equations $q_j(t)=0$ as above. Allocate two scalar slots $a,b$ of $Y$, then the independent entries of a symmetric matrix $U$ of size equal to the length of $t$ in other $Y$ slots. Put all remaining variables, including $Z$, into $z$. Write $w=(U,z)$ and

$$
 N(w)=\operatorname{tr}(U^2)+\|z\|^2,\qquad S=a^2+N(w),\qquad m=(p+1)/2 .
$$

Let $L_j$ be linear with $L_j(tt^{\mathsf T})=q_j(t)$. Clear denominators in each input quadric. For $\Delta$ ranging over all two-row two-column minors of $U$, define

$$
 G(a,w)=\sum_\Delta\Delta^2
    +a^2(\operatorname{tr}U-a)^2+a^2\sum_j L_j(U)^2+S\|z\|^2.
$$

Use the single form

$$
 F=F_0+M\big[S^m-2^m a^{2m}
                  +b^2 S^{m-3}G(a,w)\big].
$$

Here $M$ is a positive multiple of $p^e$. Write $F_0$ in these coordinates as $E(a,w)+s^p b-b^p s$ where $s$ is the $Z$ coordinate paired with $b$. If $C$ is the sum of absolute coefficients of $E$, take $M>2^{p+1}C+p+1$.

**Proof of exhaustion.** There is no point with $a=b=0$ over an ordered field. For nonzero $w$ we have $|E(0,w)|\le C N(w)^m$. For inequalities involving square roots we may pass to a real closure. Every line therefore projects isomorphically onto the $(a,b)$ coordinates, and has a unique graph $w=ac+bd$.

At $a=1$, set $S_0=1+N(c)$ and $G_0=G(1,c)$. The coefficient of $b^2$ in $S^m$ is at least $mS_0^{m-1}N(d)$ by binomial expansion. The absolute contribution of $E$ is at most

$$
 {p+1\choose2} C S_0^{m-1} N(d)
$$

by choosing the two differentiated factors in each monomial. The term $s^p b$ contributes $p s(c)^{p-1}s(d)$. We have

$$
 p |s(c)|^{p-1}|s(d)|
 \le \frac p2\big[ S_0^{m-2}s(c)^2+S_0^{m-1} N(d)\big]
$$

by $|s(c)|^{p-2}\le S_0^{(2m-3)/2}$ and the arithmetic-geometric mean inequality. The other term $-b^p s$ contributes zero. Since $S_0^{m-3}G_0\ge S_0^{m-2}s(c)^2$, the coefficient can vanish only when $d=0$ and $G_0=0$. In particular $z(c)=0$, so $Z$ vanishes on the line.

The remaining constraints are $\operatorname{tr}U(c)=1$, $\operatorname{rank}U(c)=1$ and $L_j(U(c))=0$. A symmetric rank-one matrix of trace one has the unique expression

$$
 U(c)=tt^{\mathsf T}/(t^{\mathsf T}t)
$$

up to projective choice of $t$. Take any nonzero column for $t$. Since $U(c)^2=U(c)$ we have $N(c)=1$. Conversely such a matrix with $z(c)=d=0$ satisfies the full equation identically. Every line contains $e_b$. The displayed maps and column inverses on charts prove functoriality and the assertion on real topology. No square root is needed to recover $[t]$.

### One fixed variety and varying smooth hyperplane sections

For any $W\to B$ as in Section 1, embed $B\subset\mathbb P(V)$ and $W\subset B\times\mathbb P(T)$, using coordinate bases. Apply Section 3 to **the total space** $W$, using a high Veronese of the Segre embedding. Its coordinate vector $t$ can be taken in $(V\otimes T)^{\otimes k}$ with all ordered coordinates by duplicating symmetric entries. Include the corresponding linear equations as quadrics by multiplication by all coordinates.

For a rational base vector $\xi\ne0$, take primitive integer coordinates and set

$$
 D_\xi=(\xi^{\mathsf T}\xi)I-\xi\xi^{\mathsf T},\qquad
 J_\xi(U)=\operatorname{tr}((D_\xi\otimes I) U)
$$

where $D_\xi$ acts on the first $V$ slot. On a line encoded by $t=(\xi'\otimes h)^{\otimes k}$, $J_\xi$ is identically zero precisely when $[\xi']=[\xi]$. This follows from the sum of squared two-coordinate minors of $(\xi,\xi')$ and positivity of the other factors.

Reserve the $Y$ slots $y_1,v_1$ paired with $x_1,u_1$ in $z$. Put $\lambda=P(e_1)$ and choose an integer $h_0$ with $\lambda+h_0\not\equiv0\bmod p$. Use the hyperplane

$$
 y_1+h_0 v_1+p^e J_\xi(U)=0.
$$

On every ordered-field line $y_1=v_1=0$. The lines on this section therefore correspond precisely to $W_{[\xi]}(K)$. All sections have the same reduction modulo $p^e$ after eliminating $y_1$. They are smooth. Indeed in characteristic $p$ a singular point of the section must have $Z$ proportional to $(e_1,h_0e_1)$ by differentiation in the allowed $Y$ directions. Pairing the $Z$ derivative with $Z$ gives $R(Z)=0$ since $Y^{[p]}\cdot Z=0$. By choice of $h_0$ this kills $Z$ and the $Z$ derivative now kills $Y$. This works over the algebraic closure. The sections are Fano for large $n$.

Over $B=\mathbb P^1$ on $\xi=(1,r)$ with integral $r$, the hyperplane coefficients have degree at most two in $r$. Thus one fixed smooth sextic and a quadratic path of hyperplanes suffice. We assert smoothness at all these integer inputs. There is no assertion about arbitrary parameter values in the algebraic closure.

## 4. Local points and algorithms

Reserve at least ten further unrestricted $Y$ coordinates in $z$. Over every $\mathbb Q_l$, five squares have a nontrivial zero. For odd $l$ the square set and minus one minus the square set intersect modulo $l$ by cardinality, and the extra coordinate $1$ allows Hensel lifting. For $l=2$, use $-7=1\bmod 8$ and a square root of $-7$ together with $1,1,1,2$. In Section 2 an isotropic direction supported on these slots gives a line through every rational mark. In Section 3 two such vectors on disjoint supports span a line in every indicated hyperplane section as well as on the ambient hypersurface. At real places solubility can also be guaranteed, without introducing rational solutions, by adjoining to the input a disjoint copy of $\operatorname{Spec}\mathbb Q(\sqrt 2)$ or its product with the base. For example the latter component alone gives failures of the local-to-global principle on every fiber. Here the local-to-global question concerns lines.

### Deterministic reductions

Use dense forms of fixed degree. Over $\mathbb R$ both the marked quartic and the unmarked sextic line questions are $\exists\mathbb R$-complete, with smooth Fano inputs promised. Over $\mathbb Q$ both are polynomial-time many-one equivalent to existential feasibility of polynomial equations over $\mathbb Q$, even on instances with the specified lines over every completion. These are promise statements. The reductions produce smooth inputs and the upper bounds test lines on promised inputs. Line existence is expressed by a pair of vectors, a left inverse for their column matrix, vanishing of all binary restriction coefficients, and membership of a given point in the span when required.

For real hardness use [Schaefer, Cardinal and Miltzow, Problem A1](https://arxiv.org/pdf/2407.18006#page=40) on quadratic feasibility in a closed cube. Homogenize with $h$, adding $x_i^2+y_i^2=h^2$ for each bounded variable. This excludes real points at infinity. For the marked construction use a single base point, e.g. $c=e_1 e_1^{\mathsf T}$, evaluating each quadric on the first row of $w$. For the unmarked construction use Section 3 directly. All expansions have polynomial size, including the bound for $M$.

For rational hardness the size of compactification matters. Fix once and for all [Poonen's Châtelet surface bundle, Proposition 6.2](https://arxiv.org/pdf/0712.1782#page=6), written $\pi:D\to\mathbb P^1$ over $\mathbb Q$ with $\pi(D(\mathbb Q))=\mathbb A^1(\mathbb Q)$. Use the following size argument.

1. Use gate equations for addition, multiplication and constants with one scalar per wire, including at least one wire.
2. Take the graph of $\pi$ in $\mathbb P^k\times\mathbb P^1$ for a fixed embedding of $D$. Embed by the Segre map followed by quadratic Veronese. Use a separate symmetric coordinate block $U_i$ for this same fixed projective scheme for each scalar. Impose its fixed homogeneous equations including all rank-one minors and impose $\operatorname{tr}U_i=h$ for **one common** homogenizer. If $h=0$ every block vanishes at a rational solution, which is impossible in projective space. Conversely all chosen graph points can be scaled to trace one independently.
3. In a block proportional to $(d\otimes (s,t))(d\otimes (s,t))^{\mathsf T}$, where $[s:t]=\pi(d)$, the scalar $t/s$ is the ratio $\sum_j U_{js,jt}/\sum_j U_{js,js}$. The denominator is nonzero at every rational block since infinity has no rational preimage. Clear these denominators separately in each gate relation. The resulting equations are homogeneous of bounded degree.
4. Append a disjoint real component at the projective stage. Use two extra coordinates $r,s$ with $r^2=2s^2$ and every product of an extra coordinate with an old one zero. This gives the required real point with no new rational point.

All degrees are bounded independently of the input. One common constant-degree Veronese gives projective quadrics of polynomial total size, since the number of monomials of fixed degree is polynomial. The two constructions finish the reductions. In particular this avoids an exponentially large Segre embedding of the product of all the graphs.

### Counts and fixed targets

For a Boolean circuit use homogeneous coordinates $h,x_i$, impose $x_i(x_i-h)=0$ on all wires, $x_ix_j=h x_k$ for AND, $h(x_i+x_k-h)=0$ for NOT and $h(x_{\rm out}-h)=0$. There are no points with $h=0$ over a field. Each accepting assignment gives exactly one point. Hence computing the finite number of lines in either construction over $\mathbb Q$ or $\mathbb R$ is $\#\mathsf P$-hard by a count-preserving reduction, with finiteness promised.

**Fixed-target corollary with stated arithmetic input.** Assume that $\mathbb Z$ has a Diophantine definition in $\mathbb Q$, as asserted in [Bhargava and Burungale, arXiv:2611.16130](https://arxiv.org/abs/2611.16130). This use of the preprint is separate from the preceding results. By the Davis–Putnam–Robinson–Matiyasevich theorem, encoding nonnegative integers by sums of four squares, there is a fixed polynomial system with external integer parameter $r$ whose rational solvability for $r\ge0$ is computably enumerable complete. Apply the graph construction to the unknowns, homogenizing parameter coefficients separately in $[1:r]$. This produces one projective family over $\mathbb P^1$ with the required rational-point test, with real points in every fiber. Apply Sections 2 and 3. Each of the following is computably enumerable complete, with local lines everywhere.

* On **one smooth Fano quartic**, does the point $j([1:r])$ lie on a rational line?
* On **one smooth Fano sextic**, does its indicated smooth hyperplane section at $r$ contain any rational line?

Both tests are computably enumerable by listing rational vector pairs. All integral parameter sections in the second test agree modulo a prescribed power of five in common coordinates. The first test recovers the earlier Fano-range result over $\mathbb Q$ with additional control over the defining equation. The cubic moving-point case is left open.

**Integral version independent of this input.** Instead take a fixed universal integer polynomial in circuit form, homogenize its gate equations with $h$, and homogenize the parameter coefficients separately. Keep the direction chart $h\ne0$ and require every recovered wire divided by $h$ to be integral. Section 2 identifies precisely those lines with integer solutions. Here the equations already have relative degree two, so the relative embedding may be left unchanged. This fixed quartic problem with the additional integral condition is computably enumerable complete by the classical integer theorem alone. For any fixed nonzero integer bilinear map, use its system of bilinear equations in the chart and [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.00484v2) for the source problem. In the latter reduction the system and hence the format may vary.
