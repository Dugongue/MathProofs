# Smooth integral models with unrestricted finite-fold images

Fix a totally real number field $K$ and its integer ring $R$. We use the presentation of $R$ by any integral basis. The input is the finite-fold theorem of Truth Mines, contribution 404, *Prove finite-fold Diophantine representation over all totally real integer rings*, theorem `finite_fold`. It asserts that every computably enumerable relation on a finite power of $R$ is the projection of one polynomial equation over $R$, with only finitely many full witness tuples for each input. We use this result as a theorem of the cited contribution. The question about rings of integers and the infinitude problem appear in [Ganz, Remark 11.11](https://hexagonmath.org/pdf/2612.00860v1#page=161).

## Theorem 1. Finite-fold projections with everywhere smooth reduction

For every computably enumerable $E\subseteq R^a$ there is a single hypersurface of total degree at most six projecting smoothly to $\mathbb A_R^a$, with the following properties.

* Its image on integral points is $E$, and every integral fiber is finite.
* Over every finite completion the projection on local integral points is surjective, and over every real completion the projection on real points is surjective.
* Every geometric fiber is integral. Each fiber over an integral parameter has a $K$-rational generic fiber with only constant geometric units, zero geometric Picard group and Brauer group equal to $\operatorname{Br} K$.

Thus whenever the integral fiber is empty, the full integral Brauer–Manin set is nevertheless nonempty.

**Construction.** Replace the witnessing equation by a system of quadratic or linear equations $f_j(x,w)=0$ by introducing the values at the intermediate additions and multiplications in its expression. These extra witnesses are unique given the old ones. Put $S=\sum_j f_j^2$. Use further coordinates $t,v_1,\ldots,v_4,z_1,z_2$ and set $u=1+2t$. The equation is

$$
2t(t+1)+S u^2+\sum_i v_i^2+\sum_{h=1}^2 z_h(z_h-1)=0. \tag{1}
$$

For $b\in R$, the trace of $b(b-1)$ is nonnegative and vanishes just at zero and one. Indeed the arithmetic mean of the conjugates of $(2b-1)^2$ is at least one by the integer norm, since $2b-1\ne0$. Equality requires all conjugates to be one. Apply this also to $-t$. Taking traces in (1) forces $t=0,-1$, both $z_h\in\{0,1\}$, all $v_i=0$ and $S=0$. Here $u=\pm1$ and total reality forces every $f_j=0$. Thus each witness lifts exactly eight times.

At a finite place over $p$, set $w=0,t=0,z=0$. At odd $p$ proceed as follows. Every residue in the finite residue field is a sum of two squares by intersecting two sets of cardinality greater than half the field order. Taking $v_3=1$ and $v_4=0$ therefore gives a nonsingular representation of $-S$ modulo the maximal ideal and Hensel lifting applies. At dyadic places choose $v_1$ with residue square equal to $-S$ by perfection, set the remaining $v_i$ to zero and lift in $z_1$ from zero by the unit derivative. At every real place take $t=-1/2$, $v_1=v_2=1/2$ and all other extra coordinates zero, which also gives a rational section over $K$.

In characteristic two the derivative in $z_1$ is a unit and one can eliminate $z_1$ by first replacing $v_1$ by $v_1+z_1$, which cancels the square in $z_1$. In every other characteristic it becomes

$$
(1+2S)u^2+2\sum_i v_i^2+2\sum_h(z_h-1/2)^2=2. \tag{2}
$$

Vanishing of all derivatives in $u,v,z$ would annihilate the left side. This proves smoothness. Over an algebraically closed field of odd or zero characteristic, a linear change in the six $v,z$ coordinates writes (2) in the form

$$
AB+CD+EF=2-(1+2S)u^2.
$$

This polynomial relation is irreducible by primitivity as a linear polynomial in $B$. The same argument in $D$ after setting $A=0$ shows that $A$ is prime in the coordinate ring. Inverting $A$ gives a Laurent polynomial ring with only scalar multiples of powers of $A$ as units. Hence the original ring has only constant units and is factorial by Nagata's criterion. This gives geometric integrality and the Picard assertion.

Over $K(w)$ the quadric (2) has the displayed rational point and is rational by projection from it. For the Brauer assertion pass first to $\bar K$. Restriction to $A\ne0$ is injective by regularity, and the Brauer group of a product of an affine space with the punctured affine line over $\bar K$ vanishes by homotopy invariance and Tsen's theorem. Finally the low-degree Hochschild–Serre sequence, with only constant geometric units and zero geometric Picard group, gives surjectivity from $\operatorname{Br}K$. The rational point gives injectivity. Reciprocity now gives the last assertion. ∎

## Theorem 2. A fixed family with a complete infinitude test even under guaranteed solubility

There exists one smooth family of degree at most six over the affine line over $R$ with all the geometric properties above such that every integral parameter has an integral point, but infinitude of integral points on its fiber is $\Pi^0_2$-complete. Even Zariski density of their image on one fixed coordinate line is equivalent to infinitude.

**Proof.** Use a standard enumeration $(W_e)$ of the computably enumerable subsets of $\mathbb N$, including zero in the natural numbers. Take

$$
E=\{(x,0):x\in R\}\ \cup\ \{(e,j+1):e\in\mathbb N,\ j\in W_e\}
\subset R^2 .
$$

Apply Theorem 1 with parameters $(x,y)$ and retain only $x$ as base coordinate. Smoothness follows by composition, and the geometric proof is unchanged with $y$ joined to $w$. The coordinate $y=0$ ensures existence. At a natural parameter $e$, every $y$ has only finitely many lifts, so infinitely many points occur precisely for infinite $W_e$. An infinite subset of the affine line is Zariski dense.

For completeness, infinitude is expressed by existence of arbitrarily large finite lists of distinct points passing a decidable equation test. Conversely any predicate $\forall i\ \exists j\ P(n,i,j)$ with decidable $P$ reduces to infinitude by enumerating each $m$ once every $i<m$ has received a witness. The enumeration index depends effectively on $n$. ∎

## Theorem 3. Uniform finite fibers exceeding every computable bound eventually

There is a smooth family as in Theorem 1 over a line with **nonempty finite** integral fibers everywhere. Along the positive rational integers $n$, both the cardinality of the fiber and the largest absolute value of one designated integer coordinate on it eventually exceed every total computable function of $n$. The same is true of the largest logarithmic height of that coordinate. In particular even restricting the family in advance to soluble finite fibers cannot give an effective uniform bound.

**Proof.** Fix a universal enumeration of partial computable functions $\varphi_i$ from natural numbers to natural numbers. Use the relation

$$
E= (R\times\{0\})\ \cup\
\{(n,j):n,j\in\mathbb N,\ \exists i\le n,\
\varphi_i(n)\text{ is defined and } j\le\varphi_i(n)\}.
$$

This is computably enumerable by simultaneous enumeration of the function graphs. Each section is finite because only finitely many indices are eligible, even though no stopping stage is supplied. Apply Theorem 1 as in Theorem 2 and designate the second parameter as the coordinate. For any total computable $g$, choose an index $i$ of $n\mapsto 2^{2g(n)+2}$. For every $n\ge i$ the coordinate image contains every integer from zero through this value. This proves all three claims, since the absolute logarithmic height of a positive rational integer is its natural logarithm. ∎
