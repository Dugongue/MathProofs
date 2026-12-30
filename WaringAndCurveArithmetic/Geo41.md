# A fixed branch pair and rational source curves for universal point tests

Put $F=\mathbb Q(t)$. There is a constant $p_0$ such that for the sequence $p_i$ of **all** primes above $p_0$, the fields
$$
          F_J=F(\sqrt{p_i t}:i\in J),\qquad J\subseteq\mathbb N_{>0},
$$
have the following property.

**Theorem.** The predicates $Y(F_J)\ne\varnothing$, as $Y$ ranges over smooth projective geometrically integral varieties over $F$, are exactly the tests
$$
             \exists I\in\mathcal W\quad I\subseteq J                 \tag{1}
$$
for computably enumerable families $\mathcal W$ of finite subsets. One fixed algebraic family with an integer parameter suffices. Its members have index one, points over every completion of $F$ at a nontrivial absolute value and points over every $\mathbb Q_v(t)$.

In particular, for any computably enumerable set $S$ there is one such variety for which
$$
    Y(\mathbb Q(u))\ne\varnothing\quad\text{via }t=u^2/p_i
                    \quad\Longleftrightarrow\quad i\in S.               \tag{2}
$$
For (2) we may further require ample canonical bundles on $Y$ and on a smooth projective total space over $\mathbb Q$ mapping onto the line with generic fibre $Y$. Each closed fibre has a point over its residue field. Thus even for one fixed such $Y$, existence after these base changes can be complete computably enumerable, although all the pullbacks have local points and index one. Inclusion and equality of the sets of successful indices are $\Pi^0_2$-complete on the integer parameters.

Every source in (2) is the rational line itself. Both the branch pair $\{0,\infty\}$ and the ramification points are fixed, and the degree-two maps become isomorphic as covers over $\overline{\mathbb Q}$. The structure map from $F$ is crucial. The question is about points after base change of a variety over $F$, equivalently rational lifts of the specified maps to a proper model.

We use [Yangcheng Li, Sections over Constant Field Extensions and Local Solubility](https://hexagonmath.org/2612.12118v1) as a preprint input, in particular Lemmas 3.1, 4.1 and Proposition 4.2. Compare the [conic product construction](../CurveTestsAndOptimalLists/Geometry40.md) and [variable branch covers](../CurveTestsAndOptimalLists/GenusZero40.md). Fixing the branch pair produces new algebraic constants in composita. We account for these in both the elliptic descent and the square-class test.

## 1. Separating the two scalar arguments

Take the data of §1 of the conic product construction, with two elliptic coordinates and the prime three. Fix the curve $C$, elliptic curve $E$, function $x$, marks $Q_j$ with distinct integer coordinates $a_j=x(Q_j)$, interpolators $\lambda_j(x)$, and the degree-three algebra $\Delta$ ramified only at two large odd primes $r_1,r_2$. Put $K=\mathbb Q(C)$. Use the universal program relation on an integer parameter and a positive integer output $m$, with the standard affine and square rows and spare elliptic map. The only scalar-root row at a designated mark $Q_*$ is $\xi=m$. This relation does not need to know the primes $p_i$ in advance. Given $\mathcal W$, the program will output precisely the products $M_I=\prod_{i\in I}p_i$ for $I\in\mathcal W$.

Identify $F$ with a subfield of $K$ using
$$
                  t=1+c(x-a_*),
$$
where the nonzero integer $c$ is divisible by both $r_1,r_2$, chosen so that zero is a regular value of $t$ on $C$. The finitely many branch values of $x$ exclude only finitely many choices. The function $t$ is a unit at each mark, is one at $Q_*$ and is an integral unit on every marked disk at the two selected primes.

Use $A$ a unit and noncube modulo the two primes and $\delta>0$ congruent to one there and of valuation one at a third prime. With the normalized marked tests $H_j$ of that construction and one affine coordinate $X$ set
$$
 \xi=X^2/t,\qquad h(v)=\frac{(v^4-\delta)^3}{(v^3-A)^4},
 \qquad H=h(X^2)\sum_j\lambda_j(x)H_j(Z_1,Z_2,\xi).
$$
It matters that the prefactor sees $X^2$ but the reading sees $X^2/t$. With Li's pole function $R$ of order $a$ at each mark, $3\nmid a$, and $3N>a$, impose
$$
     \operatorname{Nrd}_\Delta(z)=f(H)=1+RH^{3N}+(r_1r_2)^{-1}H^{6N}.
$$
Use the open over $E^2\times\mathbb A^1$ with all denominators and $f(H)$ nonzero. At $Z_1=Z_2=O$, $X=0$, marked regularity gives a pole or value one for $f(H)$, proving nonemptiness. After splitting the algebra this is a product of the open base with $\mathrm{SL}_3$, by scaling one row. Thus the variety is smooth geometrically integral of dimension eleven. Compactify retaining the projective base and projectivized norm coordinates $[z:w]$ and resolve preserving the smooth open as in Li §5.3. This gives smooth geometrically integral projective models $V/K$ in one family away from finitely many parameter values, removable by padding the program code. The norm identity with right side $w^3 f(H)$ persists wherever the coefficients are regular.

## 2. What the new constants permit

Use finite $J$ first. The square classes $p_i t$ are independent over $K$ since $t$ has simple zeros and $K$ has constants $\mathbb Q$. Thus $K\otimes_F F_J$ is a field $K_J$. For $J$ nonempty its constant field is
$$
              k_J=\mathbb Q(\sqrt{p_i p_j}:i,j\in J).
$$
Indeed after these constants one has just one geometrically connected double cover, by simple branching. Each mark is unramified. The residues are multiquadratic number fields, and at $Q_*$ the residue is exactly $\mathbb Q(\sqrt{p_i}:i\in J)$ since $t=1$ there.

Let $D$ be the curve of $\sqrt t$ over $C$. Choose $p_0$ so that $C,D,E$ have good reduction at every larger prime. The key identity for nonempty $J$ is
$$
                    E(K_J)=E(k_J(C)).
$$
Indeed view the source as a double cover over $k_J$ given by $\sqrt{p_i t}$ for one $i\in J$. Its Jacobian's anti-invariant part is the quadratic twist by $p_i$ of that for $D$. Over $\mathbb Q$, the latter has good reduction in the sense of unramified rational Tate module at every $p_j$ for auxiliary Tate prime different from $p_j$. Any $k_J$-homomorphism from the twisted part to $E$ is a sum up to rational coefficients of character components under $\operatorname{Gal}(k_J/\mathbb Q)$. Each character is the square-class character of an even subproduct of the $p_j$. On untwisting the source, the corresponding character on the homomorphism is consequently an odd subproduct. More explicitly, identify the twisted Tate module with the original one tensored by the character of $p_i$. An eigenmap in the Hom space with character $\chi$ then gives a linear map between the original Tate modules transforming by $\chi\chi_{p_i}$. At some prime in this odd subproduct inertia acts trivially on both original modules by good reduction and nontrivially on that character. The map is zero, and faithfulness of Tate modules excludes the homomorphism.

A map of the covering curve to $E$ therefore differs from its transform by the deck involution by a constant. At a geometric branch point the constant is zero, proving descent. Li Lemma 3.1 now describes the maps as the original integer combinations plus translations over $k_J$. The requirement $Z_i=O$ at the marks eliminates the translations. For $J$ empty use Li's result directly.

## 3. Necessity and the parity adjustment

At every place over a mark the residue field has degree a power of two. Thus the residual algebra remains division, $A$ has no cube root and $\delta$ has no fourth root. For the last claim, a root of $T^4-\delta$ generates a nonnormal quartic field by Eisenstein and the nonreal conjugates of the positive real root. A multiquadratic extension has only normal subfields. The same exclusions hold in the constant field. Consequently Li's normalized expressions remain defined at points over $K_J$ and regular at these places by scaling to primitive blocks, and $h(X^2)$ is a unit including at infinity.

If $H$ is a unit at any such place, $f(H)$ has pole order $a$, impossible for a norm since the valuation is three times the minimum coordinate valuation by residual division. If $H$ vanishes the right side takes value one. In particular it never vanishes identically and $w=0$ in the compactified equation is impossible by division. Thus every point imposes all marked tests. By elliptic descent and Li §3.3 these recover the integer witness. At $Q_*$ this forces $X^2$ to reduce to $M_I$ for some listed $I$. The square classes becoming squares in the residue are exactly the span of the $p_i$ for $i\in J$. Hence $I\subseteq J$.

Conversely, given a listed $I\subseteq J$, take the corresponding elliptic coordinates over $K$ and prescribe
$$
 X^2=M_I t^{e}\left(1+l\prod_j(x-a_j)\right)^2,
 \qquad e=|I|\bmod 2,\quad l\in\mathbb Z.
$$

This is a square in $K_J$ by multiplication of the indicated square roots, and $\xi$ has the required residue at $Q_*$. Crucially $H$ belongs to $K$. The disk estimate in Li (4.3) holds over $\mathbb Q$ exactly as in the conic product proof. Both $X^2$ and $\xi$ are integral power series on the marked disks since $t$ is a unit there. All normalized denominators are units on primitive blocks over extensions of degree prime to three by residual anisotropy. The elliptic formal group supplies integral readings at the assigned mark, the other marked parameters are units, and the vanishing constant term gives divisibility by the marked parameter. Thus Li Proposition 4.2(ii) supplies the reduced norm over $K$ itself. This gives the desired point. The equivalence passes to infinite $J$ by finite presentation.

## 4. Index and all completions

The cubic field $\mathbb Q(\sqrt[3]{A})$ splits $\Delta$ by the local invariants. Over $\mathbb Q(\sqrt[8]{\delta})$ take $Z_i=O$ and $X=\sqrt[8]{\delta}$, giving $h(X^2)=0$ and $f=1$. The denominators are nonzero since $X^2$ is not a cube root of $A$ and $X^2/t$ is nonconstant. The degrees three and eight give index one. At the two nonsplit constant places the eighth root exists by Hensel lifting. At the others use the split norm. This supplies points over every $\mathbb Q_v(C)$ and every completion nontrivial on the constants.

At a horizontal place with split residual algebra use the split norm again. Otherwise the number-field residue has no cube root of $A$ by the local invariants. At a mark use rational elliptic slopes solving just that row as in Li §5.4 and $X=1$. At the scalar mark $t=1$ so the required free reading can indeed be one. This gives a unit right side.

Elsewhere set $Z_i=O$ and vary $X$ over nonzero rational constants. The residual right side is nonzero as a rational function in $X$. Indeed $R$ and the interpolators are integral, and a geometric root of $(X^2)^4=\delta$ gives value one provided the denominators are nonzero. For finite nonzero residual $t$, at most three of the four candidate values of $X^2$ can have $(X^2/t)^3=A$. None has $(X^2)^3=A$ by coprimality. At a zero or pole of $t$ the residual scalar reading is respectively infinity or zero, both allowed by the projective normalization. Thus a rational choice gives a unit. As in Li §5.4 residual units are norms by the number-field norm theorem and absence of real ramification, and Hensel lifting finishes the local argument.

## 5. Descent to the line

Use $Y=\operatorname{Res}_{K/F}V$ as in Li Corollary 6.1. The field tensor identity in §2 gives the required equivalence, and the local conditions follow by decomposition into completions. The same two coprime constant extensions give index one. These properties persist under the individual quadratic base changes. Conversely every point test is enumerable at finite stages by field arithmetic and every witness occurs at a finite stage. Singleton lists give (2), and comparing with all singleton indices reduces totality to inclusion or equality. The upper bound follows from uniform enumerability and, for the full family of subsets, reduction to finite stages.

For the ample canonical bundle version of (2) use [the complete intersection interpolation](../ExactRankAndFieldTests/Arithmetic39.md) on a projective model of this Weil restriction. Every auxiliary curve of genus at least two with a rational point has just its finite set of rational points over $\mathbb Q(u)$, by Faltings and the absence of nonconstant maps from the line. Prescribing the model over the distinguished tuple and the empty scheme over the other tuples therefore preserves exactly these tests. The closed embedding carries the coprime cycles and local witnesses, and properness gives the closed-fibre assertion. Uniformity by spreading out is as in [the genus-zero construction, §4](../CurveTestsAndOptimalLists/GenusZero40.md). This last interpolation is asserted only on singleton inputs since larger composita acquire new constants.
