# The degree spectrum without a local center hypothesis

Let $K$ be a number field. Use a monic separable polynomial of degree at least three over $\mathcal O_K$ with geometric roots $\alpha_i$. Mark infinity and a nonempty, possibly infinite family $S$ of finite $K$-points outside the roots. A degree is successful if over some extension of that degree a single change of coordinate makes every marked section disjoint from the closure of the roots at every finite place.

Use either affine or projective changes throughout. At each finite place $v$ normalize the base value group to $\mathbb Z$. Require that $h_v(x)=v(x-\alpha_i)$ be independent of $i$ for each mark $x\in S$. Otherwise no degree works. Put
$$
 H_v=\max_{x\in S} h_v(x),\quad R_v=\min_{i\ne j}v(\alpha_i-\alpha_j),\quad
 P=\{v:H_v<R_v\}.
$$
The maximum exists since the values have bounded denominators and are bounded above by $R_v$. Both profiles are supported on a finite set by integrality, the discriminant and one fixed mark. Let $d$ clear the denominators of $H$ minimally. Write $C=\operatorname{Cl}(K)$ for affine changes and $C=\operatorname{Cl}(K)/2\operatorname{Cl}(K)$ for projective ones. Define
$$
 m=d\cdot\operatorname{ord}\left([dH]\text{ in } C/\langle [v]\mid v\in P\rangle\right).
$$

**Theorem.** Every successful degree is a multiple of $m$. Every sufficiently large multiple of $m$ works. The successful degrees are closed under addition. Each can be realized with full symmetric normal closure disjoint from any prescribed finite extension, with all real places splitting completely. In particular they have gcd $m$ and natural density $1/m$.

An exact criterion for **every** degree follows below. It uses local field data and one global norm value. The eventual formula needs only the profiles and ideal classes. No assumption on centers of root disks at wild primes is made.

## An exact local and global test

Let $T$ contain the finite supports of $H,R$. Include all of $P$. For degree $n$ make the following choices.

1. For each $v\in T$ choose a degree $n$ étale $K_v$-algebra, a product of fields $L_w$. In each field use its integer valuation $w$ with $w|_K=e_w v$ and residue degree $f_w$. Choose an element $a_w\ne0$ of valuation $s_w$ and a center $b_w\in L_w$ such that
$$
 e_w H_v\le s_w\le e_w R_v,\qquad
 w(b_w-\alpha_i)\ge s_w\quad\text{for all }i .
$$
2. Put $D_v=\sum_{w\mid v} f_ws_w$ on $T$ and zero elsewhere. Require $u\in K^\times$ with
$$
 u=\prod_{w\mid v}N_{L_w/K_v}(a_w)\quad(v\in T),\qquad
 \operatorname{div}(u)=D-2J ,
$$
where $J$ is an effective divisor away from $T$, zero in the affine case.

These conditions are necessary and sufficient. The norm equalities for given valuations only ask for membership in a coset of the product of local unit norm groups, which are open of finite index. Indeed they contain the corresponding powers of base units, open by Hensel's lemma.

To see necessity, restore infinity by an integral projective motion locally. In affine coordinates $(t-b)/a$ the roots must be integral. A mark misses them exactly when the transformed differences have common valuation at most zero, giving the conditions above. In particular if $s_w>e_wH_v$, subtracting the center from a maximizing mark shows $e_wH_v$ is integral. The same conclusion holds at equality. Thus the denominator of $H_v$ divides every $e_w$ and hence $n$.

As in the [ideal-class argument](../SingleTests/ClassGroups.md), the divisor $I$ of local slopes in the extension must be principal for affine coordinates and twice a class for projective coordinates. Indeed local integral postcomposition preserves the determinant valuation of an affine matrix modulo two up to scaling. Conversely approximate the finitely many centers simultaneously with one $b$ integral elsewhere. In ideal notation the row lattice
$$
 I^{-1}(1,-b)+\mathcal O_L(0,1)
$$
becomes free after multiplication by a fractional ideal of class half that of $I$, by the determinant criterion over a Dedekind domain. A basis gives the projective matrix. For the affine case use a generator directly. At places outside $T$ the slope is zero and center zero works.

Consequently write $I=\operatorname{div}(a)+2J'$ with $J'$ effective away from $T$ by moving an ideal representative by approximation, or zero in the affine case. Norms give the two requirements with $u=N(a)$ and $J=N(J')$. Moreover $D-nH$ is supported on $P$. Passing to $C$ proves the divisibility by $m$.

## Preserving the local algebras

For sufficiency when $n=1$ use the lattice criterion. Otherwise we construct the global field as a root field of a monic polynomial of degree $n$ and constant $(-1)^nu$.

In each local product the element with entries $a_w$ can be perturbed, preserving the norm and all valuations, to generate the étale algebra. For detail, over a splitting field generation means pairwise distinct coordinates. In the norm-one torus the tangent space at one is the hyperplane of coordinate sum zero. For every coincident pair the differential of their difference after multiplication by the given element is nonzero on that hyperplane. Choose a base-field tangent vector avoiding the finitely many kernels, possible by scalar extension and infinitude. If this trace-zero vector is $z$, use
$$
 (1+tz) N(1+tz)^{-1/n}
$$
for sufficiently small base-field $t$, taking the root near one by the local inverse function theorem. Its derivative is $z$, so it breaks the coincidences. Multiply by the original element.

Approximate the resulting separable characteristic polynomials at $T$. Simple-root continuity and Krasner's lemma preserve the field factors and valuations, hence also the available centers via local isomorphisms. At a place of $J$ of coefficient $j$, prescribe distinct split roots with product $u$, all units except one of valuation $-2j$. At real places prescribe distinct real nonzero roots of product $u$. We explain how to ensure the real condition below.

Require intermediate coefficients integral away from the finite specifications. Impose the auxiliary reductions of [the symmetric-group construction](../SingleTests/ClassGroups.md) at fresh primes. These are an irreducible reduction, a squarefree type $(n-1,1)$ for $n\ge3$, and a double nonzero root with simple remaining roots and evaluation of valuation one at a lift of the double root. Use odd residue characteristic for the last prime, split in $K(\sqrt u)$ and unramified in the normal closure to be avoided. All use the prescribed constant. The first two give transitivity and, in degree at least three, double transitivity. The last gives an inertia transposition, whose conjugates generate $S_n$ and act trivially on the intersection with the field to be avoided.

For the archimedean condition, first solve the finite congruences by fractional-ideal approximation. The intermediate coefficients can then be chosen within **bounded absolute error** of arbitrary targets simultaneously at all archimedean embeddings, by the full lattice of allowable changes. At each real embedding take target roots $t,t^2,\ldots,t^{n-1}$ and the remaining root $u/t^{n(n-1)/2}$ as $t\to+\infty$. At the two endpoints of $[3t^i/4,5t^i/4]$ the target polynomial has opposite signs and absolute value at least a constant times $(t^i)^n$, by the separation of scales. Perturbation costs only $O((t^i)^{n-1})$. Thus $n-1$ real roots persist and the last is real. This argument avoids requiring arbitrarily accurate approximation at infinity.

In the root field the root divisor differs from the prescribed slope divisor only by the negative even contributions over $J$. At all unspecified places the roots are units. This proves sufficiency with the asserted Galois and real conditions. Taking direct products of local data, multiplying norm targets and adding divisors proves additivity.

## One extra valuation step at a wild prime

Fix $v\in P$ and write $H_v=a/b$ in lowest terms, with $b>0$. For a maximizing mark $x$, all $\alpha_i-x$ have the same leading term since their differences have valuation strictly larger. We claim there is a totally ramified extension of degree $b$ containing a center $c$ with
$$
 \min_i v(c-\alpha_i)>H_v .
$$

For a uniformizer $\pi$ the residues of $(\alpha_i-x)^b/\pi^a$ agree and are nonzero. They are fixed by the absolute Galois group, hence belong to the base residue field. Lift that residue to a unit $h$. Among the roots of $X^b-\pi^a h$ choose $y$ with $v(y-(\alpha_1-x))>a/b$. Indeed the quotient of the two quantities has residue a $b$th root of unity, and all such residue roots lift to roots of unity of order prime to the residue characteristic. Adjust $y$ by such a root. Its valuation forces ramification index at least $b$, so the generated field has degree and ramification index exactly $b$. Take $c=x+y$.

Choose a multiple $q_v$ of $b$ large enough that $H_v+1/q_v\le\min_i v(c-\alpha_i)$. In a totally ramified extension of degree $q_v$ obtained by further Eisenstein extension we may prescribe slope $q_vH_v+1$. Since the residue degree is one, this increases the norm divisor by **one** over the baseline. This works without a base-field center at radius $R_v$.

## Padding with arbitrary norm

At any $v\in T$ a block of degree $b$ can have baseline slope $a$ and **any** norm target of valuation $a$. Use the maximizing mark as center. For a target $\pi^a h$ choose integers $j,k$ with $aj+bk=1$. A root $z$ of the Eisenstein polynomial $X^b+(-1)^b\pi h^j$ has norm $\pi h^j$. The element $z^a h^k$ does the job, also for negative $a$ or $a=0$.

Now let $m\mid n$. Choose integers $0\le t_v<\operatorname{ord}_C([v])$ on $P$ so that
$$
 D=nH+\sum_{v\in P}t_v[v]
$$
is zero in $C$. Choose $J,u$ as in the exact test by moving the half-class away from $T$ if necessary. At $v\in P$ take $t_v$ of the extra-step blocks, and fill the remaining degree with baseline blocks. Off $P$ use just baseline blocks. In each place leave one baseline block to correct the norm exactly to $u$. Thus it suffices to have
$$
 n\ \ge\ b_v+(\operatorname{ord}_C([v])-1)q_v \quad(v\in P),
$$
where $b_v$ is the denominator of $H_v$. This proves the theorem with a threshold. With no strict places it recovers the entire progression from the first multiple.
