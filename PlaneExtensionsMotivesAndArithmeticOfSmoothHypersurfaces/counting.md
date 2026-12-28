# Brauer groups, terminal singularities and the arithmetic of lines

## Results and scope

For a degree-$d$ smooth hypersurface $X\subset\mathbb P^{m-1}$ over a number field write $F_{r-1}(X)$ for its scheme of projective $(r-1)$-planes. Use $d\ge3$, $r\ge2$ and $e=\binom{d+r-1}{r-1}$. Write $\operatorname{Br}$ for the torsion in étale $H^2(\mathbf G_m)$.

**Theorem 1.** Suppose $m\ge 2e+3$. Then $F=F_{r-1}(X)$ is geometrically integral, normal, locally factorial and a local complete intersection of dimension $r(m-r)-e$. Over an algebraic closure we have

$$
 \pi_1^{\mathrm{et}}(F)=1,\qquad
 \operatorname{Pic}(F)=\mathbb Z[\mathcal O_{\mathrm{Pl}}(1)],\qquad
 \operatorname{Br}(F)=0 .
$$

The same assertions hold on the smooth locus. Over the number field the Brauer group consists of constant classes. In particular the étale Brauer–Manin set equals the whole adelic set.

If $m\ge 3e(d-1)+2$ as well, then $F$ is a Gorenstein terminal Fano variety. The minimal log discrepancy along its singular locus is at least $m-3e(d-1)$. These are sufficient bounds. No optimality is asserted.

**Theorem 2.** There are smooth Fano sextics over $\mathbb Q$ with no rational line, such that their whole line schemes are geometrically integral, locally factorial, terminal Fano varieties of index one in the *arithmetic* sense (gcd of degrees of closed points). They have adelic points and every adelic point survives étale Brauer–Manin. The log discrepancy bound along the singular locus can be made arbitrarily large. All real points of the line schemes are singular. These conclusions use no undecidability input.

More generally, in this class, testing rational line existence is polynomial-time equivalent to existential polynomial feasibility over $\mathbb Q$, with smoothness and the indicated geometric and local conditions promised, dropping the negative-answer condition. A fixed desired discrepancy bound is allowed. Assuming the Diophantine definition of $\mathbb Z$ over $\mathbb Q$ in [Bhargava–Burungale](https://arxiv.org/abs/2611.16130), one smooth Fano sextic suffices with varying smooth hyperplane sections in this class. A fixed marked quartic version also holds, using a simple change to the quartic equation. In both cases smooth points on the parameter schemes exist at every finite place.

These are statements about possibly singular **parameter varieties**. The smooth hypersurfaces in the unmarked construction have a distinguished rational point. The line schemes here have no smooth real point, so their resolutions have no real point. In particular the examples leave the Brauer–Manin conjecture for smooth proper rationally connected varieties untouched.

## 1. Complete intersections of frames

Work over an algebraic closure in characteristic zero. For an equation $f$ of $X$ take $r$ vectors $v_1,\ldots,v_r$ of length $m$. In affine space of dimension $M=rm$ write $A$ for the scheme given by the $e$ coefficients $g_i$ of

$$
                        f\left(\sum_{j=1}^r T_j v_j\right).
$$

Every nonzero linear combination $g_\lambda$ of the coefficients restricts on some linear $m$-space to a nonzero multiple of $f$. Indeed substitute $v_j=c_j v$. The scalar is the functional applied to $(\sum c_j T_j)^d$, nonzero for some choice of the $c_j$ since pure powers span in characteristic zero. Thus the affine gradient-zero locus of $g_\lambda$ has codimension at least $m$. Its intersection with that linear space is only the origin, by smoothness and Euler's formula.

We give the argument more generally for a list $g_1,\ldots,g_e$ of homogeneous polynomials of positive degrees at most $d$ in $M$ variables. Suppose that in each degree, every nonzero coefficient vector on the equations of that degree gives a combination whose gradient-zero locus has codimension at least $b$. The empty locus satisfies every bound. For frames use $b=m$. We will use $b\ge2e+3$ and $M-e\ge5$.

Even mixing degrees, the common zero locus of the partial derivatives of a fixed combination has codimension at least $b$. Its leading homogeneous system contains the derivatives of the highest degree combination, in the sense that each nonzero such derivative is the leading form of the corresponding equation. Passing to highest forms preserves dimension for the full initial ideal and can only increase dimension if we keep fewer equations. Incidence with $[\lambda]\in\mathbb P^{e-1}$ now bounds the dimension of the locus where the Jacobian has rank less than $e$ by $M-b+e-1$. Every component of the common zero set has dimension at least $M-e$, so each meets the full-rank locus. The equations form a regular sequence, the singular locus has codimension at least $b-2e+1\ge4$, and Serre's criterion gives normality. The affine cone is connected because every component contains the origin. Hence it is integral. The same properties hold for its projectivization $Y$. The local rings, even after strict henselization, are factorial by the local complete intersection factoriality theorem [SGA 2, XI, Corollary 3.14](https://arxiv.org/pdf/math/0511279#page=113), since they are regular in codimension three. The codimension assertion persists on étale neighborhoods and on the strict localization by the dimension formula for étale local maps.

For frames, matrices of rank below $r$ have dimension at most $(r-1)(m+1)$. This follows by factoring a matrix of rank $h$ into two full-rank matrices with a change-of-basis ambiguity of dimension $h^2$. Their intersection with $A$ has codimension at least $m-r+1-e\ge4$. The full-rank open is the frame bundle of the tautological bundle on $F$, locally a product with $\mathrm{GL}_r$. This proves dimension, normality and geometric integrality for $F$. It is cut out in the Grassmannian by the section of $\operatorname{Sym}^d\mathcal S^\vee$ induced by $f$, with $\mathcal S$ the tautological bundle. The codimension equals the bundle rank. It is therefore a local complete intersection, smooth in codimension three and locally factorial by the same theorem. Adjunction gives

$$
                   -K_F=(m-de/r)\,\mathcal O_{\mathrm{Pl}}(1)
$$

in additive notation. Indeed the determinant exponent of the symmetric power is $de/r$ by symmetry of its $e$ monomials. This is Fano in the larger numerical range of Theorem 1.

## 2. A jet estimate and terminality

We prove the stronger discrepancy assertion. Continue with the general list of $e$ homogeneous forms in $M$ variables of degrees at most $d$, with the degreewise gradient bound $b$ of Section 1. Put $D=M-e$. For $s\ge1$ let $A[s]$ be the space of jets of length $s$, so the parameter ring is $K[t]/(t^s)$ over the algebraically closed ground field $K$. Let $A[s]_{\rm bad}$ consist of jets based at singular points. If $b>3e(d-1)$, then

$$
                  \dim A[s]_{\rm bad}\le sD-\big(b-3e(d-1)\big).             \tag{2}
$$

The bound is uniform in $s$. We prove it by separating the initial segment where a relation between the Jacobian rows persists from its subsequent lifts.

**Initial segment.** Fix $h\ge1$ and coefficients $\lambda_i(t)$ modulo $t^h$, with vector $\lambda(0)\ne0$. Consider all ambient jets $x(t)$ of length $h$ satisfying

$$
          \sum_i\lambda_i(t)\nabla g_i(x(t))=0\pmod {t^h}.                   \tag{3}
$$

This costs at least $b\lceil h/(d-1)\rceil$ dimensions. To see this, let $\delta$ be the largest degree represented by a nonzero coefficient at $t=0$ and let $g$ be that degree part of $\sum_i\lambda_i(0)g_i$. Give the jet variables of order $j$ weight $1+(d+1)j$. In the order-$a$ coefficient of (3), the term from $[t^l]\lambda_i$ has weight $\deg g_i-1+(d+1)(a-l)$ if nonzero. Thus each nonzero coefficient of $\nabla g(x(t))$ occurs as a highest-weight form of the corresponding equation. The associated graded ideal for this positive filtration contains all these coefficients. Its dimension equals that of the original quotient, by the weighted initial-ideal degeneration. If $\delta=1$, one equation already has nonzero constant term as its sole order-zero term and there are no solutions.

For $\delta\ge2$ the cone $\{\nabla g=0\}$ admits a linear subspace of dimension $b$ meeting it only at the origin, by a general projective linear section. Restrict the first $\lceil h/(d-1)\rceil$ coefficient vectors of $x(t)$ to this subspace, setting the rest to zero. For any nonzero such jet let $j$ be its first nonzero order. The leading coefficient of $\nabla g(x(t))$ occurs at $(\delta-1)j<h$ and is nonzero. The homogeneous initial system therefore meets this linear space only at the origin, proving the cost by the dimension theorem. This argument also works with a single common degree without any weighting of distinct degrees.

Allowing $\lambda(t)$ to vary costs at most $eh$ parameters. Hence the set of initial jets admitting any such relation has dimension at most

$$
                       Mh-b\lceil h/(d-1)\rceil+eh.                        \tag{4}
$$

**Lifting.** Stratify the jets of length $s$ by the largest $h\le s$ admitting (3). For singular centers $h\ge1$. In Smith form over $K[t]/(t^s)$, the largest exponent of the $e$ diagonal factors of the Jacobian is exactly $h$, counting zero factors with exponent $s$. Indeed a relation with a unit coordinate on the rows modulo $t^j$ exists exactly when some exponent is at least $j$.

With the first $h$ coefficients of $x(t)$ fixed, the fiber tangent vectors in the equations for $A[s]$ lie in the kernel of the Jacobian on $(t^h K[t]/(t^s))^M$. In Smith form, the $M-e$ free entries give $(s-h)D$ dimensions and each of the other entries gives at most $h$. Hence the fiber on this stratum has dimension at most $(s-h)D+eh$. This bound uses the tangent space of the full lifting fiber at points of the stratum, so no differentiability of the Smith stratification is required. Adding (4) gives

$$
                   sD+3eh-b\lceil h/(d-1)\rceil
                   \ \le\ sD-\big(b-3e(d-1)\big),
$$

which proves (2).

**Passage to discrepancies.** In the smooth affine ambient space, order at least $s$ along the ideal of $A$, with center in $A_{\rm sing}$, has arc codimension $sM-\dim A[s]_{\rm bad}$. This follows by truncation since higher ambient coefficients are unrestricted. By (2) this is at least $se+b-3e(d-1)$. Order zero as a lower bound requires only codimension of the center set, which follows from the same estimate at $s=1$. Apply the jet criterion and inversion of adjunction for the pair consisting of the affine space and $e$ times $A$ in [Ein–Mustaţă, Theorem 3.1 and Corollary 3.2](https://arxiv.org/pdf/math/0301164#page=6). The ambient space is smooth, so its Jacobian subscheme is empty and only order zero for that auxiliary condition need be considered. This proves

$$
               \operatorname{mld}(A_{\rm sing}; A)
                       \ge b-3e(d-1).
$$

The same estimate holds on the projectivization and, for frames, on $F$. Indeed restriction to an open can only improve (2), and on products with a smooth $q$-dimensional factor both the expected jet dimension and the dimension over singular centers increase by $sq$. Use the local products with $\mathbf G_m$ or $\mathrm{GL}_r$ and the same local criterion. A bound greater than one gives terminal singularities.

## 3. Fundamental groups, Picard and Brauer groups

Work geometrically. In $Y=\mathbf P(A)$ take the smooth locus and in the frame case additionally remove every rank-deficient matrix. Call the resulting open $U$. In this notation $\mathbf P(A)$ means the projectivization of the cone. The complement has codimension at least four. We first compute in low degrees over $\mathbb C$.

Cut $U$ by successive general hyperplanes down to dimension three. By [Hamm–Lê, Theorem 1.1.3](https://numdam.org/item/10.24033/bsmf.2023.pdf#page=5), at each step the larger smooth quasi-projective space is obtained up to homotopy from the section by attaching cells of dimension at least the larger complex dimension. We can and do choose the sections transverse on the smooth open and cutting down its boundary properly at each step, by general position. The final threefold misses the whole boundary, of codimension at least four, so it is a smooth projective complete intersection in the resulting linear space. The classical Lefschetz theorem on smooth complete intersections gives
$\pi_1(U)=0$ and $\pi_2(U)=\mathbb Z$, with the hyperplane class pairing to one with a generator. Indeed both homotopy groups are unchanged by all these cuts.

In the frame case let $T$ be the inverse image of $U$ in the punctured cone. The $\mathbb C^\times$-bundle $T\to U$ is the complement of the zero section of $\mathcal O(-1)$. Its connecting map from $\pi_2(U)$ to $\pi_1(\mathbb C^\times)$ is an isomorphism by that Chern number. Thus $\pi_1(T)=\pi_2(T)=0$. The frame bundle $T\to F_{\rm reg}$ gives

$$
 \pi_1(F_{\rm reg})=0,\qquad
 \pi_2(F_{\rm reg})\simeq\pi_1(\mathrm{GL}_r(\mathbb C))\simeq\mathbb Z .
$$

The determinant induces the last isomorphism, so the Plücker class again pairs to one up to sign. For $Y$ itself in the general complete intersection case use its smooth locus for $U$ directly. These arguments only use the boundary bound and the complete intersection description.

For either target, write $V$ for its smooth locus and $L$ for the indicated hyperplane or Plücker bundle. Hurewicz, universal coefficients and comparison for finite étale coefficients now give $\pi_1^{\rm et}(V)=1$ and $H^2_{\rm et}(V,\mu_n)=\mathbb Z/n$ generated by $c_1(L)$ for every positive $n$. We use the usual Riemann existence and finite-coefficient comparison theorems, and invariance under extension of algebraically closed fields in characteristic zero. Kummer therefore gives $\operatorname{Br}(V)=0$.

Here are details for the integral Picard calculation, so that no assumption on a divisible subgroup of $\operatorname{Pic}(V)$ is required. The projective complete intersection $Y$ has Picard group generated freely by $\mathcal O(1)$ by [SGA 2, XII, Corollary 3.7](https://arxiv.org/pdf/math/0511279#page=129). Removing the boundary does not change it, since $Y$ is locally factorial and the boundary has codimension at least two. In the frame case $\operatorname{Pic}(T)=0$. Indeed divisor classes on the total space of the tautological line over $U$ come from the base. Restriction to the generic affine line is principal, and after subtracting a principal divisor the remaining vertical prime divisors are pullbacks of prime divisors on $U$. Removing the zero section kills the generator. Units on $T$ are constant since it is an open in the normal affine cone with complement of codimension at least two, and the cone has a positive grading with constants in degree zero.

Every line bundle on $F_{\rm reg}$ therefore pulls back to a trivial bundle on $T$. Its descent datum is an invertible function on $T\times\mathrm{GL}_r$ which, for each group element, is constant along $T$. Fixing one geometric frame shows it comes from the group, and the cocycle identity makes it a character. Characters of $\mathrm{GL}_r$ are powers of the determinant. This proves generation by the Plücker bundle, of infinite order by its Chern number. Again local factoriality gives the same Picard group on the whole target.

For either whole target $H$, a connected finite étale cover remains connected on $V$ by normality and integrality, hence has degree one. Also $\operatorname{Br}(H)$ injects into $\operatorname{Br}(V)$. For the open inclusion $j$ one has $j_*\mathbf G_m=\mathbf G_m$ by normality. The stalks of $R^1j_*\mathbf G_m$ are Picard groups on the corresponding opens of strict local schemes. They vanish by the factoriality in Section 1, since the removed subsets have codimension at least two. The Leray spectral sequence gives the injection. This completes the geometric assertions.

Over a number field $k$, geometric units are constant and the geometric Picard group is generated by a class defined over $k$, so its first Galois cohomology vanishes. Hochschild–Serre gives $\operatorname{Br}(H)=\operatorname{im}\operatorname{Br}(k)$, also on the smooth locus. All adelic points are therefore orthogonal by global reciprocity. Every torsor under a finite étale $k$-group on $H$ comes from $k$ by the fundamental group exact sequence. Twisting to a torsor with a section lifts any adelic point through that section, orthogonal to every Brauer class upstairs by functoriality. Thus

$$
                  H(\mathbb A_k)^{\rm et,Br}=H(\mathbb A_k).
$$

This proves Theorem 1 and the analogous assertions for the projective complete intersections of Section 1.

## 4. Audit and strengthening of the sextic construction

We apply the previous results to [the ordered-field line construction, Sections 1–4](../UniversalIncidenceOnSmoothFanoHypersurfaces/counting.md). We give the checks for degree six and four explicitly. We increase all ambient dimensions as necessary. Throughout, $e_0\ge1$ is a prescribed congruence precision, distinct from the equation count $e$.

### The common lift

Write $Z=(x,u)$, $Y=(y,v)$, each of length $2n$. For $p=5$ or $3$ take

$$
 F_0=R(Z)+\sum_i(Z_i^pY_i-Y_i^pZ_i),\qquad
 R=P(x)+\sum_i x_i^p u_i
$$

with integral $P$ of degree $p+1$. Every integral form congruent to this modulo $p^{e_0}$ gives a smooth projective hypersurface over $\mathbb Q$. Indeed in characteristic $p$ the $Y$ derivatives first force $Z=0$ and the $Z$ derivatives then force $Y=0$. Properness closes the relative projective singular locus down to the base. It cannot meet the generic fiber over $\mathbb Z_{(p)}$ while missing the closed fiber.

### The sextic and the ordered-field argument

Let $W$ be any projective scheme over $\mathbb Q$, written with homogeneous quadratic equations $q_j(t)=0$ in a projective embedding. We can clear denominators and assume the equations integral. Allocate two $Y$ slots $a,b$ and an independent slot for each upper triangular entry of a symmetric matrix $U$ of size the length of $t$. Write $z$ for the remaining coordinates including $Z$, and $w=(U,z)$. Set

$$
 N(w)=\operatorname{tr}(U^2)+\|z\|^2,\qquad S=a^2+N(w),\qquad
 G=\sum_\Delta\Delta^2+a^2(\operatorname{tr}U-a)^2+
          a^2\sum_j L_j(U)^2+S\|z\|^2
$$

where $\Delta$ runs over the two-by-two minors of $U$ and $L_j(tt^t)=q_j(t)$. For $p=5$ use

$$
                    F=F_0+M_0(S^3-8a^6+b^2G).
$$

Write $F_0=E(a,w)+s^5 b-b^5s$ where $s$ is paired with $b$. Let $C$ be the sum of absolute coefficients of $E$ and take $M_0>64C+6$ divisible by $5^{e_0}$.

Over an ordered field the codimension-two subspace $a=b=0$ misses the hypersurface because $|E(0,w)|\le C N(w)^3$. Every line thus projects isomorphically onto the $(a,b)$ plane in vector coordinates. Write the line as $w=ac+bd$ and put $S_0=1+N(c)$, $G_0=G(1,c)$. At $a=1$, the coefficient of $b^2$ in $S^3$ is at least $3S_0^2 N(d)$. The contribution of $E$ has absolute value at most $15 C S_0^2 N(d)$ by selecting two factors in a monomial. The contribution of $s^5b$ has absolute value bounded by

$$
       5|s(c)|^4|s(d)|\le \tfrac52\big(S_0 s(c)^2+S_0^2 N(d)\big).
$$

This follows by squaring or passing to a real closure. The term $-b^5s$ contributes zero. Since $G_0\ge S_0 s(c)^2$, the coefficient is bounded below by

$$
       (3 M_0-15 C-5/2)S_0^2 N(d)+(M_0-5/2)G_0 .
$$

Thus $d=0$, $z(c)=0$, $U(c)$ has rank one and trace one, and $L_j(U(c))=0$. A nonzero column $t$ recovers the unique projective point with $U(c)=tt^t/(t^tt)$. Conversely such a matrix squares to itself and the resulting line has $Z=0$, $S=2a^2$, $G=0$, so lies on the sextic. All these lines pass through the coordinate point $e_b$.

For use over other fields, the **forward** map from $W$ is homogeneous everywhere. Send $[t]$ to the line spanned by $e_b$ and $(a,b,U,z)=(t^tt,0,tt^t,0)$. Its restriction polynomial is zero even if $t^tt=0$, by $\operatorname{tr}((tt^t)^2)=(t^tt)^2$. This gives a closed immersion into the line scheme by the quadratic Veronese embedding into the space of directions. Only the reverse implication on points uses the ordering.

### Hyperplanes and the check at five

For a projective family over $B\subset\mathbb P(V)$ use the total space as $W$ with a Veronese of a Segre embedding. Take coordinates $t=(\eta\otimes h)^{\otimes k}$, duplicating symmetric entries. For a primitive integral representative $\xi$ of a rational base point set

$$
 J_\xi(U)=\operatorname{tr}\big(((\xi^t\xi)I-\xi\xi^t)\otimes I\,\cdot U\big)
$$

acting on the first base factor. Reserve $y_1,v_1$ in $z$ and impose
$y_1+h_0v_1+5^{e_0}J_\xi(U)=0$ with $P(e_1)+h_0\ne0\bmod5$. On the embedded fiber the functional vanishes identically. Conversely on an ordered-field line its vanishing demands proportionality of $\eta$ and $\xi$, by the sum of squares of the two-coordinate minors and nonvanishing of the norms of the other factors.

Modulo five the allowed $Y$ derivatives force $Z$ proportional to $(e_1,h_0e_1)$ since Frobenius is injective over the algebraic closure. Pairing the $Z$ derivatives with $Z$ gives $6R(Z)-Y^{[5]}\cdot Z=R(Z)$ there, as the hyperplane kills the pairing. Thus $Z=0$ and then $Y=0$. Each section is smooth and the eliminated equations agree modulo $5^{e_0}$. For $\xi=(1,r)$ with integral $r$ the path is quadratic in $r$.

### Local points, zero-cycles and singularity

Allow sufficiently many spare $Y$ slots in $z$ away from the two reserved hyperplane slots. Over $\mathbb Q_l$ there is a nonzero isotropic vector $u'$ for five squares. For odd $l$, two translates up to sign of the square set have sizes summing to more than $l$, giving $a_1^2+a_2^2=-1$ modulo $l$. The third coordinate one permits Hensel lifting. At $2$ use $(\sqrt{-7},1,1,1,2)$ since $-7\equiv1\bmod8$.

In fact there are **smooth points of the line scheme** at every finite place. Use six disjoint groups of five spare slots. Put $(A+jB)u'$ in group $j=0,\ldots,5$ and all other coordinates zero. This is a line in every indicated section since $a=b=0$, $S=0$, $Z=0$. Vary the paired $Z$ slots by arbitrary linear forms in $A,B$. The derivative of the sextic restriction in these variations consists of multiples of $(A+jB)^5$ by those linear forms, since only $-Y_i^5Z_i$ contributes. These variations respect the hyperplane. The six fifth powers span all binary quintics by the Vandermonde determinant in characteristic zero. The derivatives consequently span the whole space of binary sextics, proving smoothness by the frame Jacobian criterion.

Adjoin to $W$ two constant disjoint components over the base with fields $\mathbb Q(\sqrt2)$ and $\mathbb Q(\sqrt[3]2)$. Neither contributes a rational point. Each has a real place. The closed immersion above gives closed points of degrees two and three, hence a zero-cycle of degree one on every line scheme. For an unconditional negative example use just these two components, with the base a point. Theorem 1 applies with $d=6$, $r=2$, $e=7$ and $m=4n$ or $4n-1$. The bound is $m-105$, so padding gives the asserted singularity estimate.

Every real line passes through $e_b$. The set of lines through that point in the ambient projective space has dimension $m-2$, whereas the line scheme has dimension $2m-11$. For large $m$, a smooth real point would admit a real manifold neighborhood of this latter dimension inside the former space, impossible by the tangent dimension bound. Thus all real points are singular, including in the hyperplane sections. A smooth proper birational model cannot have any real points. Indeed on a smooth integral variety a real point gives a Zariski dense real locus by local coordinates, and hence a real point on the common birational open. This shows exactly why the smooth rationally connected conjecture, for instance [Conjecture 1.1 in Harpaz, Wei and Wittenberg](https://www.math.univ-paris13.fr/~wittenberg/hww.pdf#page=1), is unaffected.

## 5. Marked quartics with terminal direction schemes

For the marked quartic in [the ordered-field construction, Section 2](../UniversalIncidenceOnSmoothFanoHypersurfaces/counting.md) take its symmetric block $a$, trace $\ell$, matrix $w$, and all other coordinates $z$. With $p=3$ add a term using spare paired coordinates $u_j,v_j$ outside those blocks. With $M_0>3$ divisible by $3^{e_0}$ and quadrics cleared of denominators use

$$
 F=F_0+M_0\Big[
 \ell(a)^2\big(\ell(a)^2-\operatorname{tr}(a^2)-\|z\|^2\big)
 +\sum_i q_i(w)^2-\sum_{i<j,h}(a_i w_{jh}-a_j w_{ih})^2
 +\ell(a)\sum_{\nu=1}^b u_\nu v_\nu^2
 \Big].
$$

We may relabel spare pairs to use the indices in the display. The first two blocks are in $Y$. At a rational mark $c$ in the base Veronese image normalize $\ell(c)=1$, so $\operatorname{tr}(c^2)=1$. Write a direction as $(r,w,z)$ with $\ell(r)=0$. The modification has order three along the mark. The quadratic coefficient on the candidate line is

$$
 -M_0\left[\operatorname{tr}(r^2)+\|z\|^2+
             \sum_{i<j,h}(c_i w_{jh}-c_j w_{ih})^2\right]
       -3\sum_{i\ {\rm in}\ a}c_i^2r_i Z_i .
$$

Since $|c_i|\le1$, the last sum with its factor has absolute value at most $3(\operatorname{tr}(r^2)+\|z\|^2)/2$. Thus every direction over an ordered field must have $r=z=0$ and $w=c\otimes h$. On that candidate line only the sum of the squared fiber quadrics remains, multiplied by the fourth power of the direction parameter and by $M_0$. The modification preserves the earlier exact point bijection, and the forward map realizes a closed immersion over the ground field by $h\mapsto c\otimes h$.

The direction scheme is cut out in the projective direction space by four homogeneous coefficients of degrees $1,2,3,4$. The first is nonzero by smoothness at the mark. On the spare variables alone the quadratic is a nondegenerate scalar multiple of the sum of squares, the cubic restricts further on $u_\nu=v_\nu$ to a scalar multiple of the Fermat cubic in $b$ variables, and the quartic on the spare pairs is

$$
                    \sum_\nu (u_\nu^3 v_\nu-v_\nu^3 u_\nu).
$$

The last form has gradient vanishing only at the origin by reduction modulo three. Thus the general degreewise bound of Section 1 holds with parameter $b$. Sections 1–3 give geometric integrality, local factoriality, trivial geometric Brauer group and étale fundamental group, and minimal log discrepancy at least $b-36$. For large $b$ the projective complete intersection is terminal Fano by adjunction, since the sum of degrees is ten. All real points are singular by the dimension argument in Section 4, keeping the size of the fiber encoding fixed and padding the spare pairs. Alternatively the quadratic coefficient has zero differential at every ordered-field solution, so the Jacobian drops rank there.

There are smooth local points at every finite place. In the spare $v$ slots put two disjoint copies of an isotropic five-vector as above, scaling one by two, and all other direction entries zero. This is a solution of the four equations. Their gradients are independent. The linear equation involves a $Z$ coordinate paired with a nonzero mark entry, and uses no spare slots. The quadratic has nonzero derivative in a spare $v$ slot. On the spare $u$ slots the cubic and quartic derivatives are $M_0 v_\nu^2$ and $-v_\nu^3$, independent since there are at least two distinct nonzero values among the $v_\nu$. The same two number fields as above give arithmetic index one by adding those components.

## 6. The rational input and the scope of undecidability

The compactification in [the previous reduction, Section 4](../UniversalIncidenceOnSmoothFanoHypersurfaces/counting.md) uses precisely [Poonen, Proposition 6.2](https://arxiv.org/pdf/0712.1782#page=6). We record the relevant checks.

Fix the projective Châtelet surface bundle $D\to\mathbb P^1$ with image of rational points exactly $\mathbb A^1(\mathbb Q)$. Use coordinates $[s:t]$ with $s=0$ at infinity. For each affine variable, including each circuit wire, use a separate block of coordinates of the Segre and then quadratic Veronese image of its graph, with graph vector $d\otimes(s,t)$ before the squaring. Impose the fixed graph equations, the rank-one minors and a common homogenizing coordinate equal to the trace of each symmetric block. For rational points, trace zero on a symmetric matrix of rank at most one forces the entire block to vanish. Thus all blocks have nonzero trace and can be scaled independently to trace one. With $A$ denoting one block, the quotient

$$
                \frac{\sum_j A_{js,jt}}{\sum_j A_{js,js}}
$$

is $t/s$ with nonzero denominator by the exclusion of infinity and the nonzero sum of squares of the entries of $d$. Hence clearing these denominators gate by gate adds no rational points. Conversely every rational assignment lifts by the asserted image of $D(\mathbb Q)$. We need existence, with no uniqueness assertion. Disjoint constant components can be added in separate coordinate blocks by setting every mixed product to zero. Two such blocks can use the homogeneous forms $T^2-2S^2$ and $T^3-2S^3$.

All equations have bounded degree, and the simultaneous trace normalization avoids a Segre product of unboundedly many factors. A fixed-degree Veronese makes this a quadratic system with polynomial cost. Indeed multiply each equation by all monomials raising the total degree to twice the Veronese degree, then split these monomials and include the quadratic relations of the Veronese. At least one multiplier is invertible on each projective coordinate chart. In a fixed family homogenize base coefficients separately. In the marked case the resulting biforms after suitable reembeddings have bidegree $(2,2)$ and so are quadrics in the pair products $c_i h_j$, as required in Section 5. For a single instance the base can be a point. Ambient padding needed for a fixed discrepancy bound is polynomial. Conversely existence of a line is given by two spanning vectors with a left inverse, the vanishing of the coefficients of the restriction and the marking condition where required. This proves the complexity equivalence in Theorem 2.

Finally, the assumed Diophantine definition and the Davis–Putnam–Robinson–Matiyasevich theorem give a fixed polynomial system over $\mathbb Q$ with external integer parameter $r$ and computably enumerable complete rational feasibility for $r\ge0$. Apply the construction over the parameter projective line, including both constant components. Section 4 gives one fixed sextic with the stated sections for $(1,r)$, and Section 5 one fixed quartic with the moving mark. Enumeration of rational lines gives the upper bound. The dimension and the lower bound on discrepancies can be fixed in advance after choosing this system. Thus even under the local, index and singularity promises, these two families admit no computable decision procedure, subject to that arithmetic input. The negative examples themselves, the geometric assertions and the polynomial-time reductions do not require the input.
