# Terminal coefficient schemes on every smooth domain

Let $C$ be **any** smooth projective connected curve of genus $g\ge1$ over an algebraically closed field of characteristic zero, and let $L$ be **any** line bundle of degree $e\ge2g+1$. For a smooth hypersurface $Y=V(f)\subset\mathbb P^{n-1}$ of degree $d\ge3$, put
$$
 Z(C,L)=\{x\in H^0(C,L)^n\mid f(x)=0\text{ in }H^0(C,L^d)\}.
$$
This is the full affine scheme, including tuples with common zeros. We give an alternative to the general-pair argument of [Higher-genus parametrizations](README.md). The number of variables in our bound grows with $g$ and is independent of $e$. For results on terminal singularities with other ranges of variables and degrees, see [Glas and Hase-Liu, Theorem 1 and Table 1](https://arxiv.org/pdf/2412.14923#page=2).

## 1. Statement

Set
$$
 c=d(2g+1)+1-g,\qquad B=(d-1)(dc+3d-1).
$$

**Theorem.** If $n\ge B+1$, then $Z(C,L)$ is an integral complete intersection of dimension
$$
 D=n(e+1-g)-(de+1-g)
$$
with rational singularities, and all its ordinary jet schemes are integral. If $n\ge B+2$, its singularities are terminal and all its ordinary jet schemes are normal.

The projective coefficient scheme and the space of morphisms with pullback hyperplane bundle isomorphic to $L$ have the same singularity properties and dimension $D-1$. Allowing $L$ to vary, $\operatorname{Hom}_e(C,Y)$ has the same properties and dimension $D+g-1$. The stack of degree-$e$ maps from variable **smooth** genus-$g$ domains has these properties in smooth charts and dimension $D+4g-4$.

For cubics $c=5g+4$, so the two sufficient bounds are respectively
$$
 n\ge30g+41,\qquad n\ge30g+42 .
$$
For the single degree $e=2g+1$ one may replace $B$ throughout by $(d-1)(3c-1)$, giving the cubic bounds $30g+23$ and $30g+24$. The argument does not address the full nodal compactification in positive genus.

## 2. Two jet estimates

Write $B_N=k[t]/(t^N)$ for $N\ge1$. Cost means codimension in the affine space of vector coefficients. All jets in the following counts have length $N$. We use the homogeneous dimension comparisons and the Smith lifting argument of [the graph proof, §§1–3](README.md).

First, suppose a coefficient system in several vectors has $s$ specified scalar rows. Take derivatives of these rows in a designated list of variables. Assume the following condition on the resulting matrix. For every nonzero linear combination of its rows over $k$, one can restrict all the vectors occurring in the rows to constant scalar multiples of one vector $w\in k^n$ so that some block of $n$ entries of the combination restricts to a nonzero scalar times $df_w$.

For a solution let $b$ be the largest Smith order of this row matrix, with a missing pivot counted as $N$. If $b\ge1$ the prefixes through length $b$ of all vectors occurring in the matrix satisfy a primitive relation on its rows over $B_b$. Normalizing one unit coefficient to one costs at most $(s-1)b$ parameters. For a fixed such relation, choose scalar multiples as above for its reduction modulo $t$. In our applications all entries are polar derivatives of $f$, so after this restriction the same block of the relation is a unit series times $df_w$ over $B_b$. Smoothness of the projective hypersurface and Euler's identity imply that the gradient has no nonzero affine zero. Hence the restricted equation is equivalent on points to
$$
 \operatorname{ord} w\ge\left\lceil b/(d-1)\right\rceil .
$$
The equations of the relation are homogeneous in the vector coefficients. Restriction to a linear subspace can only decrease the cost, because every component contains zero. We obtain a joint prefix cost at least
$$
 n\left\lceil b/(d-1)\right\rceil-(s-1)b .
 \tag{1}
$$

Second, fix all variables except the designated ones and fix the first $b$ coefficients of the designated vectors. On the stated Smith stratum the remaining coefficients cost at least $s(N-2b)_+$ for the $s$ rows. Indeed when $N>2b$ write the variable vectors as $x_{<b}+t^b z$ and diagonalize the derivative at $x_{<b}$ on power-series lifts. Its Smith orders truncated at $b$ equal the orders $a_i$ at the solution since none exceeds $b$. After the row operation, divide row $i$ of the equations by $t^{b+a_i}$. The linear terms permit the division, higher Taylor terms are multiples of $t^{2b}$, and the constant term must permit it if a solution exists. Retaining the common length $N-2b$ gives full derivative rank modulo $t$ at the solutions of this stratum, since the transformed derivative at a solution has lost precisely the row powers $t^{a_i}$. Equivalently the least valuation of its original maximal minors on power-series lifts was $\sum a_i$. This is the argument of the cited §3, which only requires Taylor terms of order at least two beyond the linear term. The cost follows by ordinary smooth lifting.

For $n\ge B+1$ set $\epsilon=1$ and for $n\ge B+2$ we may take $\epsilon=2$. The elementary inequality used below is
$$
 n\left\lceil b/(d-1)\right\rceil-(dc+3d-1)b\ge\epsilon
 \qquad (b\ge1).
 \tag{2}
$$
Indeed $b\le(d-1)\lceil b/(d-1)\rceil$.

## 3. A core of bounded degree

Take a line bundle $A$ of degree $2g+1$ on $C$. It is generated by global sections and the multiplication map
$$
 \operatorname{Sym}^d H^0(C,A)\longrightarrow H^0(C,A^d)
$$
is surjective. Here is a proof of the latter assertion. Choose a general effective divisor $D_0$ of degree $g$. Then $\mathcal O(D_0)$ is nonspecial and $A(-D_0)$ is a nonspecial basepoint-free pencil of degree $g+1$. Indeed degree-$g$ effective divisors dominate the Picard variety by Riemann–Roch. A general degree-$g$ bundle is nonspecial since the dual series has degree $g-2$. A general degree-$(g+1)$ bundle is nonspecial for the same reason and has no basepoint, since the special degree-$g$ locus has dimension at most $g-2$ and allowing one additional point increases this by at most one. Negative-degree dual series give empty loci.

The pencil trick and $H^1(\mathcal O(D_0))=0$ give surjectivity of
$$
 H^0(A(-D_0))\otimes H^0(A)\longrightarrow H^0(A^2(-D_0)).
$$
The evaluation of $H^0(A)$ on $D_0$ is onto by nonspeciality of $A(-D_0)$. Multiplying by a section nonzero on the support supplies every remaining value on $D_0$. This proves surjectivity for the square. A basepoint-free pencil in $H^0(A)$ and $H^1(A^j)=0$ for $j\ge1$ give the higher multiplications.

The core coefficient scheme $Z(C,A)$ has $c$ rows. The derivative matrix in all its vector variables meets the condition of §2. Indeed let $\lambda$ be a nonzero functional on $H^0(A^d)$. Since pure powers span the symmetric power in characteristic zero, some section $u$ satisfies $\lambda(u^d)\ne0$. Restrict the tuple to $u\otimes w$ and vary it in directions $u\otimes\delta w$. The derivative of the combined row is $\lambda(u^d)df_w(\delta w)$. Equivalently at least one basis block of the derivative is a nonzero scalar times $df_w$.

At centres with full Jacobian rank the jet cost is $cN$. Over deficient centres apply (1) and the lifting estimate of §2 to all $c$ rows. The cost is at least
$$
 cN+n\lceil b/(d-1)\rceil-(3c-1)b .
$$
This is at least $cN+\epsilon$ under (2), since $dc+3d-1\ge3c-1$. For the core alone this calculation works with $n\ge(d-1)(3c-1)+\epsilon$ in every degree.

## 4. Adding a path without a degree-dependent bound

Fix $P\in C$ and a trivialization of $A$ at $P$. Put $x_0=x(P)$ for the core tuple $x\in H^0(A)^n$. Attach $q\ge0$ successive free vectors $x_1,\ldots,x_q$. Let $T$ be the symmetric $d$-linear form for $f$. At step $j$ add the $d$ rows
$$
 T(x_{j-1}^{\,d-i},x_j^{\,i})=0,\qquad 1\le i\le d ,
$$
where powers denote repeated arguments. The value $f(x_{j-1})$ has already been imposed. Let $c_j=c+dj$.

We prove by induction that the finite path through $j$ has jet cost at least $c_jN$, with gain at least $\epsilon$ when the centre has deficient full Jacobian rank. Section 3 is the initial step. At the final step use the derivative of the $d$ new rows with respect to $x_j$ alone. If it has full rank modulo $t$, the new rows cost $dN$ by smooth lifting. Deficiency of the full Jacobian then implies deficiency on the preceding system by the block triangular form.

Otherwise write $b\ge1$ for its largest Smith order. The derivative rows have the polar arguments $x_{j-1}^{d-i},x_j^{i-1}$ with nonzero scalar factors. Setting the two vectors equal to scalar multiples of $w$ makes any primitive relation a unit times $df_w$ after a suitable choice of multipliers, since the monomials in those multipliers are distinct. At $j=1$ the first vector is the value of the core tuple. Evaluation is onto since $A$ is generated. We may fix prefixes of **all** core variables in this case, using the restriction of the core tuple to a scalar section times $w$ with the prescribed multiplier at $P$. Thus (1) costs at least
$$
 n\lceil b/(d-1)\rceil-(d-1)b
$$
on the prefixes of the two final vectors, or on the core and the first new vector if $j=1$.

We next impose the preceding rows with those prefixes fixed. At $j=1$ their cost on the remaining coefficients is at least $cN-dcb$. Indeed substituting the fixed prefixes plus $t^b$ times free vectors gives, among the highest homogeneous parts in the free variables, all the old equations through length $(N-db)_+$. Use §3 at that length and leave unused coefficients free.

At $j>1$ only the prefix of $x_{j-1}$ has been fixed among the old variables. It occurs in its own vertex row $d$ times and in the mixed rows of the preceding edge a total of $1+2+\cdots+(d-1)$ times. The highest homogeneous parts after substitution therefore cost at least
$$
 c_{j-1}N-\frac{d(d+1)}2 b .
$$
Indeed each row with $i$ occurrences loses at most $ib$ scalar equations, and the unequal-length bound follows by adding the omitted homogeneous scalar equations back to the system of the preceding step. The freely restored coefficients beyond the tail length $N-b$ of the last vector are unused in these shortened equations. As $c\ge(d+1)/2$, the cost in both cases is at least $c_{j-1}N-dcb$.

Finally with all earlier variables fixed the rest of $x_j$ costs at least $d(N-2b)_+$ by §2. Adding the three costs gives at least
$$
 c_jN+n\lceil b/(d-1)\rceil-(dc+3d-1)b\ge c_jN+\epsilon .
$$
This bound uses no hypothesis on the earlier values of the vectors. In particular a zero at the attachment point is allowed.

## 5. From the path to the original smooth curve

For the given $L$ set $q=e-(2g+1)$ and $A=L(-qP)$. If $q=0$ use §3. Otherwise blow up $C\times\mathbb A^1$ at $(P,0)$ and on the resulting family take the pullback of $L$ twisted by $-q$ times the exceptional divisor. Away from zero the family is the given constant pair. Over zero it is $C$ with an attached projective line, carrying $A$ on $C$ and $\mathcal O(q)$ on the line. This is a flat nodal family. The line bundle and its $d$-th power have vanishing $H^1$ on the special fibre by normalization and surjectivity of evaluation at the node. Formation of sections therefore commutes with base change near zero, giving vector bundles of ranks $e+1-g$ and $de+1-g$.

On the special fibre write the tuple on the tail in binary coefficients $x_0,\ldots,x_q$ with $x_0=x(P)$. The rows consist of the core equations and the remaining $dq$ binary rows. Give the core weight zero and $x_i$ weight $i^2$. In the binary row of index $h$ the minimum-weight products are precisely the $d$-tuples of indices summing to $h$ whose entries differ by at most one. Indeed moving two indices differing by at least two towards each other decreases the sum of squares. These products give the rows of §4 up to nonzero scalars. The scaling degeneration is invertible off its special parameter and leaves the core unchanged.

At any jet length the equations are homogeneous in the tuple coefficients. The full-rank failure at the centre is likewise given by homogeneous maximal minors. For each of the two degenerations, projectivization and upper semicontinuity bound the dimensions of both loci on the general fibre by those on the special fibre. In the scaling degeneration take the minors of the rescaled equations themselves, so that at the limit they are the Jacobian minors of the path system. The affine origin is retained. Since the first family is constant off zero, we have proved for the actual pair $(C,L)$, at every length, cost at least $(de+1-g)N$ and gain at least $\epsilon$ over rank-deficient centres. No genericity of either member of the pair was used.

## 6. Singularities and varying the line bundle or curve

At length one the number of equations and the bound give a pure complete intersection. At length two every singular centre has tangent fibre dimension at least $D+1$, so the gain over singular centres gives singular codimension at least two. Serre's criterion proves normality and the cone is connected, hence integral. At each length the smooth-centre jets are irreducible and the gain excludes any other component. The jet schemes are generically smooth complete intersections, hence reduced. By [Mustaţă's criterion](https://arxiv.org/abs/math/0008002) the scheme has rational singularities. With gain two the jet schemes themselves are normal by Serre's criterion since they are smooth over the smooth locus. The [terminal criterion of Ein and Mustaţă, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=2) proves terminality.

The punctured cone is locally a product with the multiplicative group over the projective scheme, so the conclusions descend by smooth local comparison. The morphism open is nonempty. Two general sections of the generated bundle $L$ have no common zero and give a map to a projective line. The smooth hypersurface contains such a line because at any fixed point its directions in the projective tangent space are cut out by the remaining $d-1$ homogeneous conditions in projective dimension $n-3$, at least $d-1$ in our range. The open represents the fixed pullback bundle condition after quotienting tuples by scalar multiplication.

We detail the relative assertion to account for jets that move in the base. Take a smooth irreducible base chart carrying the curve and line bundle, with smooth curves of genus $g$ and bundles of degree $e$. The section spaces again form vector bundles. For a fixed length-$N$ jet of the base, trivialize both bundles on its pullback. The coefficient equations have coefficients in $B_N$. Replace $t$ in those coefficients by $\lambda t$. For $\lambda\ne0$ scaling the section jet variable by the corresponding ring automorphism gives an isomorphism of zero schemes. At $\lambda=0$ the system becomes the ordinary jets on the fixed fibre. The rank-deficiency condition on the **vertical** Jacobian at the centre is unchanged. Both systems are homogeneous in the section coefficients, so projectivization again transfers both dimension bounds. A singular centre of the total complete intersection necessarily has deficient vertical Jacobian. Allowing the base jet to vary adds exactly $N$ times the base dimension to the ambient dimension bound. Thus the same gain holds on the total scheme over the chart.

This total scheme has expected codimension, is flat by the complete intersection and fibre dimensions over a smooth base, and has integral fibres. It is integral by flatness and geometric integrality of the generic fibre. The preceding singularity arguments apply on this chart and on its projective and morphism opens. For fixed $C$ take the degree-$e$ Picard variety with a Poincaré bundle and use projective tuples, adding $g$ dimensions to the fixed-$L$ morphism scheme. For variable smooth curves work locally with a curve and a line bundle, equivalently on smooth charts for the relative Picard stack. The stack of line bundles on the curves has relative dimension $g-1$ including scalar automorphisms, and the smooth curve stack has dimension $3g-3$. Using affine basepoint-free tuples over this stack therefore gives dimension $D+4g-4$. Irreducibility follows from that of smooth curve moduli and the connected smooth Picard fibres together with flatness and irreducibility of the coefficient fibres. These statements concern the stack in smooth charts. We do not infer terminality of a coarse quotient with nontrivial stabilizers.
