# Exact degree for making rational paths integral together

Consider a monic separable $f\in\mathbb Z[t]$ of degree $r\ge3$ with geometric roots $\alpha_1,\ldots,\alpha_r$. Remove their horizontal closure from the projective line and mark infinity. At each rational prime $\ell$ normalize $v_\ell(\ell)=1$ in an algebraic closure. Define
$$
 T=\{x\in\mathbb Q:f(x)\ne0,\quad
 v_\ell(x-\alpha_i)\text{ is independent of }i\text{ for every }\ell\}.
$$
The condition uses all roots, so is independent of the local labeling. Write the common value as $h_\ell(x)$. For any subset $S\subseteq T$, even infinite, let $d$ be the least common multiple of the reduced denominators of all $h_\ell(x)$ for $x\in S$, with empty value one.

**Theorem.** The possible degrees of number fields over which one projective coordinate change makes infinity and **all** points of $S$ integral simultaneously are exactly the multiples of $d$. Here integrality means that their sections miss the closure of the transformed punctures at every finite place. A single affine coordinate suffices at degree $d$, with a totally real field whose normal closure has group $S_d$ and can be taken linearly disjoint from any prescribed number field. One may also prescribe any unramified splitting types at finitely many primes where all common values are nonpositive. No finite rational point outside $T$ can be included over any number field.

The elementary degree assertion is independent of the Selmer interpretation. For that interpretation see [D. Ganz, A regular cubic boundary and a counterexample to integral Chabauty–Kim equality, Theorem 4.1 and Proposition 4.2](https://hexagonmath.org/pdf/2612.11541v1). With that paper's conditions, at a good odd prime $p$, among points integral at $p$ the set $T$ describes the finite rational points passing by their own global path at every depth. At $p$ the equalities hold automatically by integrality. We concern ourselves with changing the model after extension, without any identification of Selmer sets over different fields.

## Necessity

Fix a place of the proposed field $K$ over $\ell$, of ramification index $e$. Postcompose locally by an integral projective transformation taking the image of infinity back to infinity. This is possible by completing a primitive vector over the valuation ring to a basis. Such a change preserves disjointness of reductions. The resulting coordinate is $(t-b)/a$. All transformed roots must be integral because they avoid infinity. If $y=(x-b)/a$ is integral it must differ from each transformed root by a unit. Otherwise the difference has valuation $v_\ell(y)$. Thus
$$
 v_\ell(x-\alpha_i)=v_\ell(a)+\min(0,v_\ell(y))\in e^{-1}\mathbb Z .
$$
This proves membership in $T$ and forces every denominator to divide each corresponding local ramification index, hence the global degree by the local degree formula.

## One coordinate for the entire set

We have $rh_\ell(x)=v_\ell(f(x))\in\mathbb Z$. A positive value implies $x$ is locally integral and each difference of roots has valuation at least that value. Consequently positive values occur only over primes dividing the discriminant, and are bounded there. Negative values are integers, since the roots are integral. Define $H_\ell$ to be the maximum of zero and the values on $S$. The discreteness just proved ensures every positive maximum is attained. If $h_\ell(x)<H_\ell$ with $H_\ell>0$, subtract the two root differences for $x$ and a maximizing rational point to see that $h_\ell(x)$ is integral. Thus the reduced denominators of the maxima alone have least common multiple $d$.

Choose $b\in\mathbb Z$ approximating a maximizing point at every positive maximum to valuation strictly above $H_\ell$, by the Chinese remainder theorem. Put
$$
 D=\prod_\ell \ell^{dH_\ell}.
$$
Take $a$ with $a^d=D$. At every place the transformed roots $(\alpha_i-b)/a$ are integral. If $h_\ell(x)=H_\ell$, the transformed point differs from them all by units and is integral in the affine chart. If it is smaller, the transformed point reduces to infinity and still avoids them. This also covers primes with $H_\ell=0$. Hence $\mathbb Q(a)$ works, and necessity forces its degree to be exactly $d$. Larger multiples follow by taking extensions of arbitrary degree, for instance by Eisenstein over that field.

## Totally real choices and disjoint normal closures

It suffices that $a$ have valuations $H_\ell$ at every finite place. For $d=1$ the rational choice already works. For $d\ge2$ take a monic polynomial of degree $d$ with constant $c=(-1)^dD$. At each prime dividing $D$ require the intermediate coefficients to be divisible by $\ell^{v_\ell(D)+1}$. Every root then has valuation $H_\ell$ by comparing the constant and leading terms, since roots are integral. At all other primes all roots are units. Every root field therefore works by the same coordinate argument, so necessity forces irreducibility.

We impose two more finite congruences on the intermediate coefficients. Choose distinct sufficiently large odd primes not dividing $D$ and unramified in the normal closure of the field to be avoided.

* For $d\ge3$, at the first prime choose a squarefree reduction of type $(d-1,1)$. Choose any monic irreducible of degree $d-1$ and use the nonzero linear root to adjust the constant. Frobenius gives a $(d-1)$-cycle.
* At the second prime $p$ require discriminant valuation exactly one with one double root and all remaining roots simple modulo $p$ over the algebraic closure. For $d\ge4$ use $(t-1)^2(t^{d-2}+u t+c)$, choosing $u$ to avoid a repeated root and a root at one. Only boundedly many values are excluded, since a repeated root $z$ must satisfy $(d-3)z^{d-2}=c$. For $d=3$ use $(t-v)^2(t+c/v^2)$ with $v\ne0$ and $v^3\ne-c$. For $d=2$ choose $p$ with $c$ a nonzero square modulo $p$ and take the corresponding square of a linear factor. There are infinitely many such primes by the splitting theorem or by taking prime divisors of $n^2-c$. In all cases the double root $v$ is nonzero. Lift with constant fixed and adjust the linear coefficient by a multiple of $p$ so that the value at an integral lift of $v$ has valuation exactly one. Hensel factorization separates a monic quadratic reducing to the double factor. After translation its constant has valuation one and linear coefficient valuation at least one. Its discriminant therefore has valuation one. All other factors are unramified and coprime to it modulo $p$, so inertia acts by a transposition.

At any additional prescribed prime outside $D$, choose a product of unramified local fields of the required degrees. Choose in this algebra a generating unit of norm $(-1)^d c$. Such a unit exists because unramified unit norms are surjective and the fixed-norm locus has a dense open set with distinct conjugate coordinates. Indeed over an algebraic closure this locus is a product-one torus translated by a point, and no coordinate equality holds identically for $d\ge2$. Its local unit points are Zariski dense by the implicit function theorem at a smooth unit point (a polynomial vanishing on an analytic open chart vanishes identically there and hence on the irreducible variety). The characteristic polynomial of this generator has constant $c$ and is separable. Sufficiently close coefficients give the same local algebra by Hensel's lemma and Krasner's lemma. Impose the resulting congruences, choosing the two auxiliary primes away from this list.

Combine the congruences by the Chinese remainder theorem, with modulus $M$. They permit all roots to be real. Start with
$$
 t\prod_{j=1}^{d-1}(t-jL)+c
$$
for large multiples $L$ of $M$, adding bounded integral corrections to the intermediate coefficients. After $t=Lz$ and division by $L^d$ these polynomials tend coefficientwise to a polynomial with $d$ distinct real roots. Its simple sign changes persist.

For $d\ge3$ the transitive group containing a $(d-1)$-cycle is doubly transitive. The conjugates of the inertia transposition generate $S_d$, also clear for $d=2$. The intersection with the prescribed normal closure is Galois and unramified at $p$. Its fixing subgroup contains inertia and all conjugates, so the intersection is trivial. This proves the disjointness assertion.

For a regular monic boundary every positive common valuation equals $1/r$ by the translated Eisenstein argument of Ganz, Section 4. Thus a single extra rational path forces degree $r$, and degree $r$ suffices for all of them together. For $t^3-5t-5$ the point zero forces degree three. With $b=0$ and $a=\sqrt[3]{5}$ the coordinate $t/a$ works for infinity, zero and $-1$. The totally real construction gives further choices by the preceding argument.
