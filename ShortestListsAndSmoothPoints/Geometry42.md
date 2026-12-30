# Independent multisection degrees over all composita of quadratic covers with the same branch pair

Fix $B\ge 2$. Write $F=\mathbb Q(t)$ and, with $p_i$ the increasing list of all primes above a sufficiently large bound depending only on $B$, put
$$
      F_J=F(\sqrt{p_i t}:i\in J),\qquad J\subseteq \mathbb N_{>0}.
$$
Call a predicate on $J$ an **enumerable positive test** if it has the form
$$
           P(J)\iff \exists I\in\mathcal W\quad I\subseteq J
$$
for a computably enumerable collection of finite sets. A closed point is primitive if its residue field has no proper intermediate extension.

**Theorem.** Prescribe independent enumerable positive tests $P_2,\ldots,P_B$. There exists a smooth projective geometrically integral variety $X$ over $\mathbb Q$ with a flat surjection to $\mathbb P^1_t$ and smooth geometrically integral generic fibre $V$ such that both $X$ and $V$ have ample canonical bundle. Simultaneously for every $J$, finite or infinite,

* $V$ has no $F_J$-point.
* $V_{F_J}$ has a primitive point of degree $m$ exactly when $P_m(J)$ holds, for each $2\le m\le B$. All such points of degree $m$ have isomorphic residue fields over $F_J$, of the form $F_J M_m$ for a fixed degree-$m$ number field $M_m$.

In a separate rational-point version, **every** enumerable positive test occurs for $V(F_J)\ne\varnothing$ with both canonical bundles ample. In the primitive version, if only $m>B/2$ are activated, meaning all smaller tests are identically false, the prescribed tests hold exactly for ordinary closed points of degrees $2,\ldots,B$ as well.

In all versions $V$ has index one, points over every completion of $F$ at a nontrivial absolute value and points over every $\mathbb Q_v(t)$. Index one and the completion assertions persist over each $F_J$. Each closed fibre of $X$ has a rational point over its residue field. The dimensions can be taken arbitrarily large.

On singleton inputs this gives independent tests for primitive multisections after the substitutions $t=u^2/p_i$, even though all the sources are rational curves. For example, for $B\ge3$ one can arrange that primitive degree two exists on a complete computably enumerable set of indices, and degree three exists everywhere. Then the least degree is either two or three, and deciding which is undecidable.

We use [Yangcheng Li's preprint on sections](https://hexagonmath.org/2612.12118v1), especially Lemma 3.1 and Proposition 4.2. We combine the [fixed branch construction](../WaringAndCurveArithmetic/Geo41.md) with the [interpolation for primitive degrees](../ExactRankAndFieldTests/Arithmetic39.md). The main issue is that the constants in $F_J$ have unbounded degree. The new interpolation uses twists whose low-degree divisors must be supported on finitely many sections even after *arbitrary* constant extensions of the quadratic sources.

## 1. The component for a degree

Choose fields $M_m$ of degree $m$ with normal closure group $S_m$ in its natural action, by Hilbert irreducibility for the generic polynomial. Use $M_1=\mathbb Q$ when needed. Choose an odd prime $\ell>B$. We first construct projective $F$-schemes $Y_m$ satisfying
$$
              Y_m(F_J M_m)\ne\varnothing\iff P_m(J).             \tag{1}
$$
Smoothness of these auxiliary schemes is unnecessary.

Here are the changes to §§1–3 of the fixed branch construction. Use Li's data with norm prime $\ell$ in place of three. Thus one takes a universal integer program relation with input code and positive integer output, affine and square rows, two elliptic coordinates, and one scalar row equating $\xi$ to the output at $Q_*$. The rows and hence the geometric data are fixed before choosing the bound on primes. As in Li §3.3, the common integer vector is enforced by block comparisons. Write $C,E,x,Q_j,a_j=x(Q_j)$ for the data of Li Lemma 3.1 and $K=\mathbb Q(C)$. Take the two good auxiliary primes $r_1,r_2$ as in Li §5, and realize
$$
                t=1+c(x-a_*)
$$
with $c$ a nonzero integer divisible by both primes, with simple zeros of $t$ and with $t$ nonzero at every mark. This is possible by excluding finitely many choices. Put $D$ equal to the smooth curve of $\sqrt t$ over $C$.

Increase the lower bound on the $p_i$ beyond all ramified primes of the normal closures of the $M_m$, the bad primes of $C,D,E$, and the prime two. The program used for $m$ now outputs precisely the products $M(I)=\prod_{i\in I}p_i$ for the sets $I$ listed for $P_m$.

Use finite $J$ first. For $J\ne\varnothing$ the constants of $F_J$ are $k_J=\mathbb Q(\sqrt{p_i p_j}:i,j\in J)$ and $F_J=k_J(u)$ with $u^2=p_i t$ for one $i\in J$. For empty $J$ use $k_J=\mathbb Q$. The normal closures chosen above are linearly disjoint from the multiquadratic field of the $\sqrt{p_i}$ for $i\in J$, since every nontrivial subextension of the latter contains a quadratic field ramifying at one of the $p_i$. Consequently $F_J M_m/F_J$ is primitive of degree $m$ when $m\ge2$. The tensor $K\otimes_F F_J M_m$ is a field $K'$ by geometric integrality and simple branching. Its constants are $k_J M_m$.

For nonempty $J$ the elliptic descent reads
$$
                 E(K')=E((k_J M_m)(C)).
$$
Indeed apply the inertia argument of §2 of the fixed branch construction over $M_m$. The anti-invariant Jacobian factor of the cover defined by $\sqrt{p_i t}$ is the twist by $p_i$ of the anti-invariant factor for $D$. A homomorphism to $E$ over $k_J M_m$ decomposes rationally into characters of the multiquadratic group over $M_m$. After undoing the twist these are characters of odd subproducts of the $p_j$ on the untwisted Hom space. At a prime in the odd subproduct, inertia over $M_m$ acts nontrivially on the character by unramifiedness of $M_m$ there. It acts trivially on the untwisted Tate modules at an auxiliary prime different from that residue characteristic by good reduction. Faithfulness on homomorphisms forces zero. Thus the difference of a map and its deck transform is constant and vanishes at a geometric branch point. This proves descent. Li Lemma 3.1(ii) then applies over the enlarged constant field, also directly when $J$ is empty.

Take the projective base $E^2\times\mathbb P^1_X$ over $K$ with scalar reading $\xi=X^2/t$. Use
$$
     H=\sum_j\lambda_j(x)H_j(Z_1,Z_2,\xi),\qquad
     \operatorname{Nrd}_\Delta(z)=
              w^\ell\big(1+R H^{\ell N}+(r_1r_2)^{-1}H^{2\ell N}\big).
$$
Here the normalized rows $H_j$ and interpolators are those of Li §5.1, $R$ is Li's pole function of order $a$ prime to $\ell$ at the marks, $\ell N>a$, and $\Delta$ is the degree-$\ell$ algebra ramified at $r_1,r_2$. Use projective norm coordinates $[z:w]$. Omit the extra prefactor in $H$ because separate components below supply all local points. Take the projective closure from the open where the normalized expressions are defined. Let $Y_m$ be its Weil restriction from $K$ to $F$, projective by finite separability and descent of the exterior product polarization.

Every place over a mark is unramified, with residue field of degree $m$ times a power of two over $\mathbb Q$ since it is a multiquadratic extension of $M_m$. This degree is prime to $\ell$. Thus the residual algebra stays division and Li's normalizing forms stay anisotropic, also over the constants and hence for the normalizers over $K'$ by regularity. In particular the projective closure still satisfies the identity at every $K'$-point. At a mark the normalized expressions are integral by primitive scaling. A unit $H$ gives pole order $a$ on the right after setting $w=1$, impossible for a reduced norm by residual division. The same division excludes $w=0$. Thus all marked conditions hold. The maps have zero translations since they take the value $O$ at the marks. At $Q_*$ the residue field is $M_m(\sqrt{p_i}:i\in J)$ and the scalar equation forces $M(I)$ to be a square there for a listed $I$. This forces $I\subseteq J$, since any additional prime in the product is unramified in this field and gives odd valuation.

Conversely choose the prescribed elliptic maps over $K$ and take $X^2=M(I)t^{|I|\bmod 2}$ for a listed $I\subseteq J$. This is a square in $K'$. Then $H$ belongs to $K$ and vanishes at all marks. Li's disk condition (4.3) holds over the original field. Indeed $t$ is a unit on each marked disk at $r_1,r_2$, so the scalar reading has integral power series there. The elliptic maps have integral formal expansions, the designated readings divide by their own parameter after vanishing, and the other parameters are units. The normalized denominators are units by Li §5.1 over residue extensions of degree prime to $\ell$. The constant term vanishes, giving divisibility by the parameter. Li Proposition 4.2(ii) supplies the norm over $K$ itself. This proves (1). Finite presentation gives (1) over infinite unions as well.

## 2. A union with exactly the required small degrees

Take the disjoint union of projective models over the line of the schemes $Y_m\times_F M_m(t)$, viewed as $F$-schemes, using only the desired indices. A point over $F_J$ of closed degree $d$ in this component requires a residue field containing a copy of $F_J M_m$, hence $m\mid d$. If $d=m$ such a point exists precisely under (1), since a point over that field cannot descend to smaller degree. When $m>1$, primitivity forces $d=m$. These arguments prove the required primitive assertions for the union without the $m=1$ component.

For rational points alone use only $m=1$. For ordinary degrees in the upper-half assertion omit all components for $m\le B/2$. Then divisibility and the bound $d\le B$ force equality. One cannot infer this for unrestricted ordinary degrees merely by controlling points of degree $m$ on the component indexed by $m$.

Add the constant and norm components of [§2 of the primitive interpolation](../ExactRankAndFieldTests/Arithmetic39.md) for odd primes $p,q>2B$. Recall that the constants are all degree-$p$ and degree-$q$ subfields from two elementary abelian extensions of rank two and disjoint ramification. They give index one and points over all constant completions by cyclic decomposition groups in at least one extension. The two projective norm components use a constant division algebra of degree $p$ split at infinity and right sides $t,(t-1)/(t+1)$. At every closed parameter one is finite and nonzero, giving a smooth point in that fibre by the number-field reduced norm theorem and hence a point over the corresponding completion.

These additions give no closed points of degree $\le B$ over $F_J$. Indeed for finite $J$, the total extension degree to a proposed witness over $F$ is a power of two times $d\le B$, hence prime to $p,q$. This excludes the constant components. The division algebra stays division by the degree, excluding norm points at infinity. Over the simple zero of either right side choose a place with ramification index and residue degree both prime to $p$, possible since the sum of their products is the total degree. The residual algebra is division and the right side has valuation prime to $p$, again impossible. For infinite $J$ a witness over an extension of degree $d$ descends to a finite stage by descending a primitive polynomial and the coordinates. The polynomial stays irreducible there. The other degree and primitivity arguments above work directly for infinite $J$ by linear disjointness at every finite stage. Local points persist since nontrivial absolute values restrict nontrivially across algebraic extensions.

Denote the resulting projective union over the line by $W$.

## 3. Twisted curves with finitely many possible small points

Choose a prime $q_0>B$ and a multiple $L$ of $q_0$ with $L-1>2B$. For distinct nonzero rational $a,b$ put $s^{q_0}=(t-a)/(t-b)$. Take the twist of the Fermat curve
$$
                  H: \quad U^L+V^L=W_0^L
$$
given by replacing $U$ by $sU$ in the equation. Denote the twist by $H_{a,b}$. The points $U=0$ form a finite constant étale subscheme with a rational point $o$.

**Claim.** Over every $F_J$ all closed points of degree $\le B$ on $H_{a,b}$ lie on this subscheme.

Pass to algebraically closed constants. The base is either the $t$-line or a rational line with $u^2=p_i t$. The splitting curve obtained by adjoining $s$ is connected, since the radicand has a simple zero above $a$. It has a map of degree at most two to the $s$-line since $t$ is rational in $s$. Pulling a point of degree $d\le B$ as an effective divisor to this splitting curve and trivializing gives a map to $\operatorname{Sym}^d H$, extended by properness.

Sum along the fibres of the map to the $s$-line, of degree $e\le2$. This gives a map from the projective line to $\operatorname{Sym}^{ed} H$ by taking the sum generically and extending. Its Abel image is constant, since an abelian variety contains no rational curves. By the smooth plane curve gonality theorem the gonality of $H$ is $L-1>ed$, so no two distinct such effective divisors are linearly equivalent. The sum is therefore constant, and the original map is constant too, since its values are subdivisors of a fixed effective divisor. Descent forces this constant divisor to be invariant under $U\mapsto\zeta_{q_0} U$. Any orbit outside $U=0$ has size $q_0>d$, proving the claim.

## 4. Interpolation on smooth total spaces

Choose arbitrarily many such twists with mutually disjoint branch pairs. Each has a smooth projective surface model over the line, smooth as a morphism away from its pair, by resolving a projective closure while preserving the smooth open family. After base change to split the fixed locus each fixed point extends to a section by properness. Make all these sections disjoint by successive blowups of collisions, performed on the Galois-stable sets of geometric collision points. This terminates since pairwise local intersection multiplicities decrease at each collision. The sections remain in the relative smooth locus since the differential to the base splits there.

Let $P$ be the fibre product of $h$ such surfaces over the line. It is smooth since at each base point at most one factor can fail to be smooth over the base, and all factors are flat by integrality and dominance over a smooth curve. The product is geometrically integral by flatness and geometric integrality of the generic fibre. All tuples of fixed points give a finite étale union $T$ of disjoint geometric sections, including $o^h$. The claim shows that every point of the generic fibre over an extension of $F_J$ of degree $\le B$ must lie in $T$.

Embed $W$ over the line into $Z=\mathbb P^1\times\mathbb P^N$. On $P\times\mathbb P^N$ choose a very ample external product line bundle $\mathcal L$ with $K_{P\times\mathbb P^N}\otimes\mathcal L$ ample. We explain the order of choices to avoid any dependence between $h$ and the number of equations.

First choose $r>N+1$ equations of bidegree $(a_0,b_0)$ cutting out $W$ on $Z$ by global generation of the twisted ideal, padding if necessary. Choose $h$ so $h-r+1>N+1$ and $h+N-r\ge2$. Now choose $\mathcal L$ as above. For large $n$ the restriction of $\mathcal L^n$ to the distinguished section times $\mathbb P^N$ has bidegree $(a',b')$ with $a'\ge a_0,b'\ge b_0$. We may need more equations to generate the ideal in this degree. Instead take $r$ general linear combinations with multiplier sections of bidegree $(a'-a_0,b'-b_0)$ of the original equations. Their common zero set is exactly $W$ set-theoretically since they vary independently at every point outside $W$ and $r>\dim Z$. This suffices for all field-valued assertions.

On all other geometric sections times $\mathbb P^N$ prescribe $r$ sections with no common zero, possible for the same dimension reason. These open conditions can be met over $\mathbb Q$ by density. Lift these prescriptions to $r$ global sections of $\mathcal L^n$. Serre vanishing permits arbitrary restrictions to $T\times\mathbb P^N$ and independent first normal derivatives along it, with the corresponding twisted conormal sheaf globally generated, by taking $n$ large before the prescriptions. Off this locus the space of variations generates every fibre by the same twisting argument.

For general lifts the common zero scheme $X$ is smooth of codimension $r$ off the prescribed locus by generic smoothness applied to the universal intersection. On the distinguished slice the normal derivatives vary through all $r\times h$ matrices at each point. Rank loss costs $h-r+1>\dim Z$, so a general choice avoids it everywhere. Thus $X$ is smooth. Its projection dominates the line by the auxiliary components. The total space and generic fibre are geometrically connected by ample complete intersection connectedness, and both are smooth by the preceding argument and generic smoothness. They are geometrically integral and have ample canonical bundles by adjunction, using restriction to the generic fibre for its canonical bundle. The map is flat by dominance and integrality.

The closed embedding of the reduction of $W$ on the distinguished slice preserves residue fields and all the auxiliary witnesses. Conversely every point of degree $\le B$ over $F_J$ lies on this slice by the claim and the prescribed empty intersections. This proves the theorem.
