# Resonant grades in periodic scalar Grothendieck games

Write $I=1/K$ for the reciprocal real Grothendieck constant. Use countably many independent standard Gaussian coordinates with positive integer grades $r_i$. Reversal $J$ negates exactly the odd grades. Write $\Pi_j$ for projection onto products of Hermite polynomials with total weighted degree $j$, and $T_t=\sum_{j\ge0}t^j\Pi_j$. A minimizing profile has $q_1=1$, $|q_j|\le1$ and
$$
 Q=\sum_{j\ {\rm odd}}q_j\Pi_j,\qquad \sup_{f,g}\langle f,Qg\rangle=I
$$
over odd signs. The bound holds also for odd bounded tests of absolute value at most one, by successive best responses. By [Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477) there exists an exact mixture of odd sign pairs satisfying
$$
 \mathbb E_\mu\langle f,T_tg\rangle=It,\qquad -1\le t\le1. \tag{1}
$$

Suppose $q$ has period $2m$ and nonzero mean $a$. On odd indices write
$$
 q_j=a+\sum_{k=1}^{m-1} b_k z_k^j,\qquad z_k=\exp(\pi i k/m).
$$
Call a grade $r$ resonant if $z_k^r=\pm1$ for some $k$ with $b_k\ne0$.

**Theorem.** For every exact mixture (1), for almost every pair, each of the two signs must depend on at least one **odd** resonant input. The inputs need not be the same. Consequently **no minimizing profile of power-of-two period has nonzero mean**. Indeed when $m$ is a power of two there is no odd resonant grade. In particular the obstruction applies with countably many inputs and unrestricted use of even grades.

The proof constructs an integrable primitive on the odd variables while retaining every even variable as a parameter. To keep the sign-change estimates, we use two systems of vectors on a triangulated strip. Their inner products agree on every edge although the even system approaches a single fixed input.

This leaves open periodic minimizers of zero mean and those with odd resonances, as well as general nonperiodic profiles. It does not determine $K$.

## 1. Cost of sign changes

Almost every pair attains $I$ against $Q$ by coefficient comparison in (1). Set $\sigma=\operatorname{sign}a$, $b=|a|$, $F=f$, $G=\sigma g$, $Q'=\sigma Q$, and
$$
 A=Q'G,\quad B=Q'F,\quad U=A-bG,\quad W=B-bF .
$$
Optimality gives $FA=|A|$, $GB=|B|$ almost surely. Use $X,Y$ coupled with independent coordinate pairs of correlations $(\cos h)^{r_i}$ for $0<h<1$. Including the mixture in expectations gives
$$
 \mathbb E[(|A(X)|+|A(Y)|)\mathbf1_{F(X)\ne F(Y)}]=I(1-\cos h), \tag{2}
$$
and similarly for $B,G$. Indeed the first endpoint contributes half the expectation of $(F(X)-F(Y))A(X)$, and the cross term follows from (1) and $q_1=1$.

We also have
$$
 \Pr\{F(X)\ne F(Y),\ G(X)\ne G(Y)\}\le (1-\cos h)/(2b). \tag{3}
$$
Use the original unoriented pair, realizing $Y$ by rotating each coordinate of $X$ towards a fresh copy of the same grade. This preserves weighted projections. The bounded tests $(f(X)+f(Y))/2,(g(X)+g(Y))/2$ have mean score $I(1+\cos h)/2$. Their unused magnitudes are the two even indicators $D,E$ of sign changes. On those sets respectively add the outputs of a fresh independent pair from (1), with all fresh grades multiplied by a fixed odd positive integer $l$. Mixed terms vanish by centering. Multiplying correlations on independent coordinates gives extra score after averaging the fresh pair
$$
 I\sum_{j\ge0}q_{l+2j}\langle\Pi_{2j}D,\Pi_{2j}E\rangle .
$$
Average $l$ uniformly over odd indices from one to $2m-1$, orienting the added right output by $\sigma$. The gain is $Ib\,\mathbb E[DE]$. Comparing with $I$ proves (3).

Finally for $\rho_n=1-4^{-n}$ we have
$$
 \mathbb E |A(X)|\,|F(X)-T_{\rho_n}F(X)|=I4^{-n}. \tag{4}
$$
Indeed the absolute error equals $1-FT_{\rho_n}F$. For almost every pair, on almost every line varying any one input, the Gaussian line integral in (4) is $o(2^{-n})$ by summability after multiplication by $2^n$. The smoothed function has Lipschitz constant at most $2^n$ along that line by the translated Gaussian density with variance $1-\rho_n^{2r_i}$. On any open interval where $|A|\ge b/2$ almost everywhere, $F$ must be constant almost everywhere. Otherwise a compact subinterval with both signs of positive measure forces a transition of the smoothed function from above $1/2$ to below $-1/2$. This costs error at least $1/2$ on an interval of length at least $2^{-n}$ with Gaussian density bounded below.

## 2. Local regularity

Suppose the event that the right sign $g$ ignores all odd resonant coordinates has positive mass. This event is measurable by conditional projection. Restrict the mixture to it, renormalize and retain all coordinates for $f$. The left sign follows by symmetry since $Q$ and $T_t$ are self-adjoint. Bounds (2) and (3) persist as upper bounds of order $O(h^2)$, and the almost sure implication of (4) still applies. Pad with grade-one inputs as needed.

On any finite block of odd variables $U$ is smooth at almost every fixed tail. No regularity of $W$ is needed. The resonant odd coordinates are absent from $G$ and therefore also from $U$ by the diagonal action on Hermite products. On these coordinates the derivatives vanish. On the remaining coordinates odd-coordinate derivatives of $U$ have uniformly integrable $L^p$ bounds for every $1<p<2$, with constants depending on the coordinate and profile. To see this, each nonconstant Fourier term acts on a nonresonant odd coordinate by the Mehler kernel of multiplier $w^j$ in ordinary degree $j$, $w=z_k^{r_i}$. Relative to standard Gaussian measure this is
$$
 K_w(x,y)=(1-w^2)^{-1/2}
 \exp\left(\frac{2wxy-w^2(x^2+y^2)}{2(1-w^2)}\right).
$$
Its modulus is $(2|\operatorname{Im}w|)^{-1/2}\exp((x^2+y^2)/4)$. The formula follows from the correlated normal density by continuation from inside the disk and radial limit. Indeed $\operatorname{Re}(1/(1\pm tw))\ge1/2$ for $0<t<1$, so the same exponential majorant works near the boundary, up to constants. Derivatives cost polynomial factors. Apply the unitary multiplier on the complementary coordinates first. Its output at fixed block inputs has tail $L^2$ norm at most one. Minkowski's inequality therefore gives an integrable envelope in the block integration variables, valued in tail $L^2$, uniformly on compact sets of the block arguments for each derivative. This identifies the version by strong $L^2$ convergence of the radial multipliers. In one coordinate the derivative has tail $L^2$ norm at most $C(1+|x|)e^{x^2/4}$, proving the claimed bounds.

At matched states an additional inequality holds,
$$
 U+W\ge0\text{ at }(+,+),\qquad U+W\le0\text{ at }(-,-). \tag{5}
$$
Indeed flip both signs on any reversal-invariant event $E$ of matched states. Optimality yields
$$
 \int_E (|A|+|B|)\ge 2\langle F\mathbf1_E,Q'(G\mathbf1_E)\rangle.
$$
If $E$ lies in a strip with a padded grade-one coordinate restricted to intervals of total length $\delta$ in a fixed compact set, the right side is $2b\Pr(E)+O(\delta\Pr(E))$. For each nonidentity term bound the continuous kernel in that coordinate and use unitarity in the rest and Cauchy–Schwarz over the strip. Any violation of (5) by a fixed positive amount on a set of positive measure could be restricted to arbitrarily thin such strips, including their reflections, a contradiction.

Choose a smooth odd function $\lambda$ bounded by one and equal to the sign outside $(-b/2,b/2)$, with derivative supported inside that interval. Write $Z=\lambda(U)$ and $M=\mathbf1_{\{F=G=-1\}}$. In the open region $|U|<b/2$ we have $F=G$ by the first sign condition, and $|A|>b/2$. By (4) on almost every finite odd-coordinate slice $M$ is locally constant almost everywhere in this region. Indeed on each rational box inside it, constancy on almost every coordinate line gives constancy by Fubini. Consequently on each such slice the field $M\nabla Z$ has a smooth version and is locally a gradient. Where $\nabla Z$ can be nonzero use local constancy, and elsewhere outside the support of $\lambda'$ use zero. On Euclidean space it has a primitive by integration along straight lines, since its mixed partials agree.

## 3. Integrable arc sums

Label the four states $(++),(+-),(--),(-+)$ cyclically by $0,1,2,3$. Write $w(X,Y)$ for the increment modulo four lifted to $-1,0,1$ when possible and zero on opposite states. At a single point define a real label $l$ by the list $0,1,2Z,-1$ in that order. Then
$$
 \begin{split}
 \mathbb E|w(X,Y)-l(Y)+l(X)+2M(X)(Z(Y)-Z(X))|&=O(h^2),\\
 \mathbb E|(M(Y)-M(X))(Z(Y)-Z(X))|&=O(h^2). \tag{6}
 \end{split}
$$
Exclude opposite states by (3) and flips having endpoint cost at least $b/4$ by (2). On equal states both expressions vanish. At $(+,-)$ we have $U\ge b$, and at $(-,+)$ we have $U\le-b$. On an adjacent step involving $(+,-)$ the matched endpoint is either $(+,+)$ with $|B|<b/4$, hence $W<-3b/4$ and $U\ge -W$ by (5), or $(-,-)$ with $|A|<b/4$, hence $U>3b/4$. Thus both values of $Z$ are one. Reversing signs gives minus one when the mismatch is $(-,+)$. The two expressions vanish in each case by the label definitions.

### A family of meshes keeping the even inputs nearly fixed

We need a primitive in the odd variables for almost every fixed choice of the even ones. Ordinary rotations of all coordinates would average out the even data in the calculation below. Instead, we arrange that the even inputs converge to one common sample throughout the mesh. The odd inputs follow a quarter circle. A small displacement in additional directions makes the two systems have exactly matching correlations on every edge used in the proof.

Let $h_n=(\pi/2)2^{-n}$, starting sufficiently late that $10h_n<1/2$. At level $n$ take vertices $p=(n,t)$ with $t=0,h_n,\ldots,\pi/2$. Join consecutive vertices. Between successive levels take the vertical edges at shared parameters and join each new midpoint to the two corresponding old endpoints. Each old edge and its two replacements now bound, with the vertical sides, a strip of three triangles. Add two fixed end vertices and join each to its corresponding endpoint on every level.

Write $\delta_p=10 h_n$, $d_p=\sqrt{1-\delta_p^2}$, $v_t=(\cos t,\sin t)$. Assign the following unit vectors to mesh vertices:
$$
 u_p=d_p v_t+\delta_p e_p,\qquad
 v'_p=d_p e_*+\delta_p e'_p .
$$
The $e_p$ are orthonormal and perpendicular to the plane. The unit vectors $e'_p$ are perpendicular to $e_*$ and their mutual inner products at distinct mesh vertices $p=(n,t)$, $q=(k,s)$ are
$$
 \langle e'_p,e'_q\rangle=
 \begin{cases}
 d_p d_q(\cos(t-s)-1)/(\delta_p\delta_q)&\text{on mesh edges},\\
 0&\text{otherwise}.
 \end{cases}
$$
Such vectors exist. Each entry has magnitude at most $1/100$ since adjacent spacings differ by at most a factor two and $|t-s|\le\max(h_n,h_k)$. Each row has at most eight off-diagonal neighbors. Every finite Gram matrix is positive by diagonal dominance, so the countable system is realized by completing its finite linear span. At the fixed end vertices take $v_0,v_{\pi/2}$ for the first system and $e_*$ at both ends for the second.

On every edge the two inner products agree. For a mesh edge they are $d_p d_q\cos(t-s)$ and for an edge to a fixed end they equal $d_p$. Take the Gaussian input at $p$ by evaluating independent standard Gaussian linear functionals on $u_p^{\otimes r_i}$ for odd grades, and on $(v'_p)^{\otimes r_i}$ for even grades. Here a standard Gaussian linear functional on a separable Hilbert space is defined in mean square from independent standard normals in an orthonormal basis. Denote the resulting sequence by $X_p$, and by $X_*$ the sequence at the fixed initial vertex. On an edge of level $n$ (or between $n$ and $n+1$) the two sequences have exactly the coupling of Section 1 at an angle $O(h_n)$. The same holds on the end edges. In particular (2), (3), and (6) are available with errors $O(h_n^2)$.

Sum the lifted increments $w$ along the level-$n$ path from the fixed initial to the fixed final vertex, including the two end edges. These sums converge in $L^1$ over the restricted mixture and Gaussian data. Indeed the lifted sum around any triangle is zero if no edge joins opposite labels, since it is divisible by four and has absolute value at most three. By (3) the expected absolute change from one level to the next is $O(h_n^2/h_n)=O(h_n)$ after summing over the strip triangles and the two triangles at the fixed ends. This is summable. By (6) and telescoping the real labels, the sums of
$$
 M(X_p)(Z(X_q)-Z(X_p))                                                 \tag{7}
$$
along the paths also converge in $L^1$, say to $V$. We may drop the two end edges in (7) without changing the limit. Their increments tend to zero in $L^1$ by approximation of the bounded $Z$ by cylinder functions, since every fixed coordinate has correlation tending to one.

## 4. Recovering a primitive with the even inputs fixed

Put $P=-\mathbb E[V\mid f,g,X_*]$, an integrable function of the pair and its input. We show that its weak derivatives on almost every finite **odd-coordinate** slice are $M\partial_i Z$. Expectations below can include an arbitrary bounded factor depending on the pair.

Take a smooth compactly supported test $\phi$ of a finite block $D$ of odd coordinates and a bounded smooth cylinder test $\psi$ of the even inputs. All variables outside $D$ are called the tail in this calculation. At a horizontal edge write $h=h_n$, $d=d_p=d_q$, $X=X_p$, $Y=X_q$ and let
$$
 \Psi=\mathbb E[\phi(X_*)\psi(X_*)\mid X,Y],\qquad
 \Psi^*(X,Y)=\Psi(Y,X).
$$
For $i\in D$ the correlations of $(X_{*,i},X_i,Y_i)$ are
$$
 c_i=(d\cos t)^{r_i},\quad c_i^+=(d\cos(t+h))^{r_i},\quad
 \rho_i=(d^2\cos h)^{r_i},
$$
where $\rho_i$ is the edge correlation. For even inputs both correlations with $X_*$ are $d^{r_i}$, so the conditional factor of $\psi$ is symmetric under the exchange. By (6) and exchange symmetry the expectation of (7) times $\phi(X_*)\psi(X_*)$ is
$$
 \tfrac12\mathbb E[M(X)(Z(Y)-Z(X))(\Psi-\Psi^*)]+O(h^2).
$$

Split the difference at $Z(X_D,Y_{D^c})$. The part from $Z(X)$ to this intermediate value contributes $o(h)$ uniformly in $t$. In fact condition on $X,Y_{D^c}$. The conditional mean of $\Psi-\Psi^*$ is the common bounded even factor times $(T_{d\cos t}-T_{d\cos(t+h)})\phi(X_D)$. For the exchanged term this follows by conditioning the initial test on the second endpoint instead of the first. The difference has $L^2$ norm $O(h)$ uniformly by the Hermite expansion since the sum of squared coefficients weighted by squared grade is finite for a smooth compactly supported cylinder test. The intermediate increment tends to zero in $L^2$ by strong continuity of tail noise.

For the remaining part, after dividing by $h$ we may replace the difference up to $o(1)$ in $L^1$ by
$$
 \sum_{i\in D}\partial_i Z(X)\,(Y_i-X_i)/h .                          \tag{8}
$$
Indeed rotate the finite block from $X_D$ to $Y_D$ through independent Gaussian companions with angles $\arccos\rho_i=O_D(h)$, keeping $Y_{D^c}$ fixed. Integrate the derivatives along this rotation. Velocities divided by $h$ have uniformly bounded moments of every fixed order. Each derivative converges in $L^p$, $1<p<2$, to its value at $X$ uniformly over the rotation fraction. The marginals are unchanged, each fixed coordinate converges in probability, and bounded continuous cylinder functions approximate the derivative in $L^p$. Hölder gives (8).

In (8) replace $Y_i-X_i$ by $N_i=Y_i-\rho_i X_i$ since $1-\rho_i=O_D(h^2)$. Conditional Gaussian integration by parts yields
$$
 \begin{aligned}
 \mathbb E[N_i\Psi\mid X]&=(c_i^+-\rho_i c_i)\,(T_{d\cos t}\partial_i\phi)(X_D)\,(T_d\psi)(X),\\
 \mathbb E[N_i\Psi^*\mid X]&=(c_i-\rho_i c_i^+)\,(T_{d\cos(t+h)}\partial_i\phi)(X_D)\,(T_d\psi)(X).
 \end{aligned}
$$
For the second line the exchanged endpoint correlations with the initial test are $c_i^+$ for $X_i$ and $c_i$ for $Y_i$. The even coordinates in $\psi$ are independent of the odd block and use the same conditional operator both times. Subtract the lines and divide by $2h$. Writing $C_i(t)=(\cos t)^{r_i}$, the result converges to $C_i'(t)(T_{\cos t}\partial_i\phi)(X_D)\psi(X)$ in every finite $L^p$, uniformly in the parameter by continuity. Taking Riemann sums therefore gives
$$
 \mathbb E[V\phi(X_*)\psi(X_*)]
 =\int_0^{\pi/2}\sum_{i\in D} C_i'(t)
 \mathbb E[M(X)\partial_i Z(X)(T_{\cos t}\partial_i\phi)(X_D)\psi(X)]\,dt . \tag{9}
$$

With tail and pair fixed take the local primitive $R$ of $M\nabla_D Z$ normalized to vanish at the block origin. It is integrable jointly. Indeed integrate on the straight segment from zero, using Section 2's bounds by a polynomial in the block norm times $C_D e^{\|x\|^2/4}$ in tail $L^2$ for each derivative of $Z$. These estimates also give joint $L^p$ for $1<p<2$. Smooth versions may be chosen measurably by local mollification and limits.

The integrand in (9) is the derivative of $\mathbb E[R(X)(T_{\cos t}\phi)(X_D)\psi(X)]$ in $t$. The derivative of the noise applied to $\phi$ with respect to $C_i$ is $(x_i-\partial_i)T_{\cos t}(\partial_i\phi)$ by differentiating the Gaussian integral. Integration by parts transfers this to $\partial_i R$. The stated growth bounds justify integration and the endpoint limits. Thus
$$
 \mathbb E[P\phi\psi]=\mathbb E[R(\phi-\mathbb E\phi)\psi],
$$
where the centering uses only the Gaussian block. Since we may include arbitrary bounded factors of the pair and $\psi$ is arbitrary, conditioning $P$ on the pair, all even inputs and the odd block gives weak derivatives equal to the corresponding conditional expectations of $M\partial_i Z$. Take a countable dense family of tests and use cylinder approximation for the even inputs. Letting the odd block grow, martingale convergence in $L^1$ on both sides yields the claimed derivatives on almost every finite odd slice. Specifically one can test against a smooth compactly supported function of that slice times a bounded cylinder function outside. For sufficiently large blocks the derivative identity applies. Pass to the limit and use Fubini, removing the Gaussian density on compact sets.

## 5. Reversal

For almost every pair use the global primitive $P$ just constructed. The phase
$$
 \exp\big(i\pi[P-M(Z-1)]\big)
$$
is constant almost surely given the even inputs. Indeed on finite odd-coordinate slices $P$ differs from the local smooth primitive by a constant. Where $|U|<b/2$, $M$ is locally constant and the corrected primitive is locally constant. Near any point with $|U|\ge b/2$, $Z$ is locally a constant equal to $1$ or $-1$ by the choice of cutoff. There $P$ is locally constant and the correction is an even integer. Thus the phase is almost everywhere constant on each connected slice. The tail zero-one law gives this constancy on the product of odd coordinates.

On the other hand $Z\circ J=-Z$ and $M\circ J=1-M$ wherever $\nabla Z$ can be nonzero, since the signs agree there. Hence every odd-coordinate partial derivative of $P\circ J-P+Z$ vanishes. This function is constant given the even inputs by the same slice and tail argument, and odd under $J$, so it vanishes. The corrected primitive at $JX$ minus its value at $X$ is therefore
$$
 -Z+(M\circ J)(Z+1)+M(Z-1).
$$
This is an odd integer wherever $Z=\pm1$, and equals $1-2M$ wherever $|Z|<1$ (take the cutoff with $|\lambda|\le1$ as above). The phase changes sign under reversal, contradicting its constancy. This proves the theorem.

A nonconstant Fourier term acting by identity or reflection on an odd coordinate can defeat the local regularity argument. The proof accommodates arbitrary behavior in the even coordinates because reversal fixes those coordinates.
