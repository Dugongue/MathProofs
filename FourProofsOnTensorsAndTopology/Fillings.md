# Universal mapping degrees along one line of hyperbolic Dehn fillings

Let $Y$ be the oriented circle bundle of Euler number one over the two-torus. Write $D(M,Y)$ for the degrees of continuous maps from a closed connected oriented three-manifold $M$ to $Y$.

**Theorem.** Fix any integer $l\ge2$. There is one orientable finite-volume hyperbolic three-manifold with five torus cusps, with fixed peripheral bases, whose simultaneous fillings along slopes

$$
(1/n,-1/n,1/n,-1/n,1/n)
$$

are closed hyperbolic manifolds $M_n$ for all sufficiently large positive integers $n$. Their first homology groups are free of the same rank. Their volumes are bounded above by the unfilled volume and converge to it. On positive integers free of $l$th powers of primes, the sets $D(M_n,Y)$ realize every computably enumerable subset of that domain closed under multiplication by squares within the domain. Every such set occurs infinitely often. In particular for $l=2$ one gets **all computably enumerable subsets of the squarefree numbers**.

Using additionally the simultaneous rational and integral representation of [Peng, Lemma 6.1](https://hexagonmath.org/pdf/2612.03117v1#page=10), a single such family realizes all computably enumerable subsets of the integers containing zero and closed under multiplication by squares, without restricting the tested degrees. This last assertion depends on the arithmetic input in that lemma. The bounded-power statement uses only classical Diophantine representation.

The construction builds on [Xuyang Peng, §§2–4](https://hexagonmath.org/pdf/2612.03117v1) and the earlier degree and extension problems of [David Ganz, §10](https://hexagonmath.org/2612.00860v1). The point is to put the arithmetic parameter into slopes on one fixed exterior, while retaining control of rational witnesses.

## 1. A polynomial system with a variable input

Choose an enumeration $W_j$ of computably enumerable sets of positive integers. On input $n>0$ use $W_{v_2(n)}$, so every index occurs infinitely often. Restrict the outputs to the $l$th-power-free domain. By the Davis–Putnam–Robinson–Matiyasevich theorem there is a single integral polynomial system with input variable $N$ and output variable $t$ whose integral outputs at $N=n$ are just these filtered outputs. Use four squares to impose nonnegativity where needed. Adjoin

$$
t=2x+1+y^2 .
$$

This retains every integral output by choosing $y=0$ or $1$. Write the system using integral affine equations and multiplications, with intermediate variables. For every variable of this system additionally adjoin successive powers through exponent $l$, using multiplication equations. This finite augmentation imposes no restriction on solutions in either field or ring.

For the unrestricted conditional assertion start instead from Peng's Lemma 6.1 for an enumeration of subsets of $\mathbb Z$. Apply its representation to the padded enumeration, or encode the change of index in the enumeration before applying the lemma. Its proof applies to any uniformly computably enumerable relation between index and output. Retain the parity equation.

## 2. The lattice and the degree

Use a free lattice $L$ with generators $r,s,p_i,q_i$ for the reference pair and the two copies of each variable, and further generators below. For a pair of covectors $a,b$ put $w_u=(a(u),b(u))^{\mathsf T}$ and $[u,v]=\det(w_u,w_v)$. Write $k=[r,s]$, $h_i=[p_i,s]$. Impose

$$
[r,p_i]=[q_i,s]=0,\quad h_i=[r,q_i],\qquad
c_0k+\sum c_i h_i=0,\qquad [p_i,q_j]=h_f
$$

for the axis constraints, affine equations and products $t_it_j=t_f$, respectively. For each equation expressed as a bivector $R_\alpha$ introduce a fresh generator $z_\alpha$ and set $\Phi=\sum_\alpha R_\alpha\wedge z_\alpha$. Now take

$$
L_n=L/\langle p_N-nr\rangle,\qquad \Phi_n=\text{image of }\Phi.
$$

The condition $\Phi_n(a,b,-)=0$ implies all the equations by testing the duals of the $z_\alpha$. Conversely solutions of the minor equations extend by zero on those generators.

If $k=0$ all $h_i$ vanish, by the axis constraints and collinearity with $w_r$ when it is nonzero. Otherwise $w_{p_i}=t_i w_r$ and $w_{q_i}=t_i w_s$ for rational $t_i=h_i/k$, with $N=n$. The normalized values solve the system. Every integral solution lifts with $k=1$ by using the standard basis for the reference pair.

Prescribe the three signed pairs $(p_x+r,s),(p_x,s),(p_y,s)$ with signs $+,-,+$. Peng's degree construction gives

$$
(h_x+k)^2-h_x^2+h_y^2=k^2t
$$

for $k\ne0$, and zero otherwise. To see the effect of the added powers, suppose some original variable has denominator divisible by a prime $p$, and let $a_0>0$ be the largest denominator valuation among variables before adjoining powers. The $l$th power of a variable attaining it forces every entry of both reference columns to be divisible by $p^{la_0}$. Thus $v_p(k)\ge2la_0$ and $v_p(t)\ge-a_0$. A nonzero degree then has valuation at least $(4l-1)a_0$. This excludes rational nonintegral witnesses throughout the tested domain.

Consequently the tested degrees are exactly the square closure of the integral outputs within that domain. All square multiples occur because the base map $\operatorname{diag}(c,1)$ lifts with fiber degree $c$ and total degree $c^2$, by naturality of the Euler class. In the conditional version rational outputs are already in the prescribed set, giving its full square closure together with zero.

## 3. Making the parameter a filling slope

First realize the fixed lattice $L$ and triple cup form $\Phi$ by a closed manifold $B$. Concretely take a connected sum of one $S^1\times S^2$ per generator and one oriented three-torus per signed elementary wedge in $\Phi$, with repetitions. Identify each torus generator with the required basis element by integral surgery on their difference. The differences extend to a basis since they have distinct new coordinates. By [Peng, Lemma 3.1](https://hexagonmath.org/pdf/2612.03117v1#page=4) this takes the indicated quotient in first homology and restricts the triple cup form, as required.

Represent $p_N,r$ by simple curves crossing once on an embedded punctured torus. Indeed choose based loops forming an embedded bouquet with interiors disjoint by general position, then thicken the vertex to a disk with alternating ends and use oriented bands along the loops. Keep representatives of the remaining basis and parallel representatives for use in later identifications outside a small product neighborhood. For the remaining basis this is possible by choosing its loops disjoint from the bouquet before thickening. Copies of $r$ used in later identifications can be taken just beyond the product neighborhood.

Inside the product put $p_N$ at the middle level and parallel copies of $r$ on levels above and below. On the outer two perform opposite $1/n$ and $-1/n$ surgeries relative to the surface framings. This restores the product relative to its ends while carrying the middle curve to class $p_N-nr$, choosing the sign order appropriately. In detail, surgery of slope $\mu\pm n\lambda$ on a level curve is cutting the product at that level and regluing by an $n$-fold twist of the corresponding sign. On the annular neighborhood times an interval the twist shears the meridional boundary by $\pm n$ longitudes, which is exactly this replacement of a solid torus. The two gluing maps are inverses. The identification on the slab between them acts by one twist power, whose homology action adds the algebraic intersection number times $\pm nr$.

Do one fixed integral surgery on the middle curve. After the outer fillings this kills the primitive class $p_N-nr$ and gives a manifold $B_n$ with the data $L_n,\Phi_n$. The transported framing may vary, which is harmless since the primitive surgery assertion holds for every integral framing.

Perform this operation in both $B$ and its oppositely oriented copy, using mirrored framings. Add the three signed copies of $Y$ by connected sum. Make the remaining surgeries of Peng's Proposition 3.2 away from the two twist neighborhoods. Identify corresponding surviving basis elements in the two copies with opposite signs, omitting $p_N$, and identify the base generators of the bundle summands with the three prescribed pairs. These are fixed links, since the surviving generators and prescribed pairs use no $p_N$. Representatives of differences can be joined by disjoint bands outside the two neighborhoods. Fixed surgeries and the four fillings commute because all components are disjoint.

Call the four-boundary compact manifold before those fillings $P$, and the filling $P_n$. To spell out the degree verification, the final attaching classes extend to a basis by projection to the second copy and the new bundle coordinates. Thus $H_1(P_n)=L_n$ and the triple form is $2\Phi_n$ by the opposite orientation and negation on the second copy. Pairs of base classes lift to $Y$ exactly when their cup product vanishes by the Euler class obstruction, equivalently here when $\Phi_n(a,b,-)=0$ by duality. On the two copies use a realizing map and its counterpart followed by the lift of $-I$ on the base, so their degrees cancel. On each bundle summand use the base matrix of the corresponding pair and fiber degree its determinant. The signed degrees are exactly the three signed squares above. The maps after pinching extend over the traces as in Peng's Lemma 3.1. For a fixed lifting pair the degree is unique by Peng's Lemma 2.1. This proves both directions of the degree description.

## 4. A single hyperbolic parent

By [Myers's excellent one-manifold theorem](https://doi.org/10.1016/0166-8641(93)90038-F), homotope an interior unknot in $P$ to a knot $K$ with excellent exterior. The boundary hypotheses hold since all boundary components are tori. By hyperbolization its exterior has finite-volume hyperbolic interior. Use the Seifert longitude of this nullhomotopic knot and fill the fifth cusp by $\mu+n\lambda$.

After the other four fillings the knot is still nullhomotopic and the longitude still bounds in its exterior. The last filling preserves first homology since it kills exactly the meridian in homology. There is a degree-one map from the result $M_n$ to $P_n$ equal to the identity on the exterior away from a boundary collar. Indeed the inclusion of the peripheral torus into $P_n$ factors through the original solid torus and is nullhomotopic since its core is. Use that homotopy on the collar and a constant on the new solid torus. A point outside the old solid torus and the image of a piecewise smooth nullhomotopy disk for the core has one positive preimage.

Pullback is an isomorphism on first cohomology and injective on second cohomology by degree one and duality. Thus the lifting pairs correspond exactly. Their degrees agree by composition and uniqueness, so $D(M_n,Y)=D(P_n,Y)$. All five slopes go to infinity on their respective tori. Thurston's hyperbolic Dehn filling theorem gives the claimed hyperbolicity and volume statements. Padding the indices by $v_2(n)$ ensures every requested spectrum occurs infinitely often beyond any finite exceptional range.

## 5. Orbit hitting from incomplete prime data

Here is a consequence connecting the squarefree theorem to arithmetic dynamics. Assume the radical bound of [justin, Theorem on four consecutive integers](https://hexagonmath.org/2612.04228v2),

$$
\operatorname{rad}(y(y+1)(y+2)(y+3))>y^{1001/1000}\quad(y\ge1).
$$

We use that bound as a separate input. No verification of its numerical certificates is needed for the preceding sections.

Write $P(x)$ for the four sets of prime divisors of $x,x+1,x+2,x+3$ in order. For any four finite sets $F$ of primes define the cost of changing $P(x)$ to $F$ as the product of the primes whose membership changes in at least one position, counting a prime once. Permit both additions and deletions, of total cost at most $x^{1/2000}$.

**Claim.** Every computably enumerable predicate on positive $x$ is represented by one member of the above squarefree family, even when only such a corrupted record $F$ is supplied. The degree to query depends only on $F$, by a single fixed rule for all predicates.

Indeed, suppose $x<y$ give the same allowed record. Every prime of the four-term block at $y$ outside the two error sets divides $y-x$ by comparing its position. The radical is then at most $(y-x)(xy)^{1/2000}<y^{1001/1000}$, a contradiction. Thus the permitted records are disjoint across inputs.

Label the primes in increasing order starting at index one. Encode membership of the $j$th prime at position $i\in\{0,1,2,3\}$ by the prime of index $4(j-1)+i+1$. Multiply all these distinct labels to obtain a squarefree integer $d(F)$. The set of encodings of allowed records of accepted inputs is computably enumerable, since the cost test is decidable. Apply the theorem for $l=2$ to this set. Disjointness gives the claimed equivalence on every permitted record.

For example take the predicate that the $x$th starting point in an effective list hits a prescribed subgroup under some tuple of nonnegative iterates of fixed commuting maps. This is computably enumerable whenever the maps and membership tests are effective. In particular, taking the fixed nine-map family of [Dave Goel, Theorem 4.9 and Remark 4.10](https://hexagonmath.org/pdf/2612.00876v2#page=21) with the starting points from its undecidability construction transfers that orbit problem to a single closed hyperbolic source. The transfer of undecidability assumes the cited orbit result. The squarefree realization theorem alone already allows the ordinary halting predicate.
