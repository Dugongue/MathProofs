# Filtered class groups and the height-one obstruction

ProofAtlas 428 asks for pseudo-nullity over the compositum of all $\mathbb Z_p$-extensions of every number field. For background see [Nguyen Quang Do on families of number fields](https://arxiv.org/abs/2505.07529). We give an exact comparison, an existential test at a single finite layer, and a recovery formula for the elementary divisors at every height-one prime. The argument has no decomposition-rank hypothesis. It leaves open the universal existence of a layer passing the test.

## The comparison

Let $K/k$ be a $\mathbb Z_p^d$-extension of number fields in the sense that $k$ is a number field and $\Gamma=\operatorname{Gal}(K/k)\simeq\mathbb Z_p^d$, $d\ge1$. Write $k_n=K^{p^n\Gamma}$ and

$$
\Lambda=\mathbb Z_p[[\Gamma]],\qquad
\mathfrak m=(p,\gamma_1-1,\ldots,\gamma_d-1)
$$

for a basis $\gamma_i$. Let $M$ be the maximal abelian pro-$p$ extension of $K$ unramified at finite places, $X=\operatorname{Gal}(M/K)$ and $A_n$ the $p$-primary narrow ideal class group of $k_n$. Alternatively require real places to split in $M$ and use ordinary class groups throughout. This distinction can matter at two.

For each prime $v$ over $p$ let $I_v\subseteq\Gamma$ be inertia and $J_v=\Gamma\cap\mathbb Q_p I_v$ its saturation in the rationalized group. Fix an integer $b\ge0$ with $p^bJ_v\subseteq I_v$ for all $v$. Put

$$
T=\Gamma\big/\sum_v J_v,\qquad
\epsilon_p=\begin{cases}0&p\text{ odd},\\1&p=2.\end{cases}
$$

The group $T$ is finite. Indeed other finite places have trivial inertia by local reciprocity since away from $p$ the pro-$p$ image of the local units is finite and $\Gamma$ is torsion-free. Real places split for the same torsion reason. The quotient by the sum of inertia groups is finite by global class field theory.

**Theorem.** For $a\ge1$ and $n\ge b+a+\epsilon_p$ there is a $\Lambda$-module isomorphism

$$
A_n/\mathfrak m^a A_n
\simeq (X/\mathfrak m^a X)\oplus(T/p^aT),
$$

with trivial $\Gamma$ action on the second summand. The map from $X$ is restriction. The splitting at this precision is given by powers of arbitrary lifts in $\operatorname{Gal}(M/k)$.

### Power sections

Put $E=\operatorname{Gal}(M/k)$, an extension of $\Gamma$ by the abelian group $X$, since $M$ is invariant under conjugation. We use additive notation on $X$ and multiplicative notation on $E$. The subgroups $\mathfrak m^j X$ are closed, being sums of finitely many compact images. For any $g\in E$ with image $\gamma$,

$$
1+\gamma+\cdots+\gamma^{p^i-1}\in\mathfrak m^i
$$

by factoring into $i$ geometric sums of length $p$. Each factor has augmentation divisible by $p$. With commutator $[g,h]=ghg^{-1}h^{-1}$, expansion of a commutator of powers therefore gives

$$
[g^{p^i},h^{p^j}]\in\mathfrak m^{i+j}X .
$$

Indeed both geometric sums act on $[g,h]\in X$, and their operators commute. Also, if two elements agree modulo $\mathfrak m^u X$, their $p$th powers agree modulo $\mathfrak m^{u+1}X$ by the same norm identity.

Modulo $\mathfrak m^aX$ the map $g\mapsto g^{p^a}$ is multiplicative for odd $p$, and the analogous assertion holds with exponent $2^{a+1}$ at two. For odd $p$ the first step follows in the class-at-most-two quotient modulo $\mathfrak m X$, since the commutator has exponent dividing $p$ and $p$ divides $\binom p2$. At two the first squaring is multiplicative modulo $X$. Inductively, passing from $p^i$ to $p^{i+1}$ for $i\ge1$ raises the previous precision by one. Indeed the separate $p^i$ powers already commute modulo $\mathfrak m^{2i}X$, which is sufficient since $2i\ge i+1$. This proves both claims and they persist at larger exponents.

Consequently whenever $j\ge a+\epsilon_p$ the rule

$$
s_j(p^j\gamma)=g^{p^j}\bmod\mathfrak m^aX
$$

is a well-defined continuous homomorphic section over $p^j\Gamma$ in $E/\mathfrak m^a X$. Independence of lift follows from the norm identity, and continuity from the compact quotient map. Its image is central by the commutator estimate. These sections agree on common domains by taking powers.

### Removing inertia

The subgroup $E_n$ over $p^n\Gamma$ modulo $\mathfrak m^aX$ is thus the direct product of $X/\mathfrak m^aX$ and the central section. For any fixed prime of $M$ above $v$, inertia in $E$ maps isomorphically to $I_v$ by unramifiedness over $K$ and the inertia exact sequence. Its part in $E_n$ maps to

$$
I_v\cap p^n\Gamma=p^n J_v.
$$

For $z\in J_v$ lift $p^bz$ to inertia and take the $p^{n-b}$ power. Its image modulo $\mathfrak m^aX$ is exactly $s_n(p^nz)$ by compatibility of sections. Thus all inertia lies in that one central factor after reduction, including conjugates at all primes over $v$. Real inertia is either allowed or already trivial under the respective conventions.

The maximal abelian unramified pro-$p$ extension of $k_n$ with the chosen convention lies inside $M$, since base change to $K$ preserves the required properties. Thus $A_n$ is the quotient of $E_n$ by its closed commutator and the prescribed inertia by class field theory. The quotient further by the image of $\mathfrak m^aX$ is

$$
(X/\mathfrak m^aX)\oplus p^n\Gamma\big/p^n\textstyle\sum_v J_v
\simeq (X/\mathfrak m^aX)\oplus T.
$$

This comparison is equivariant by centrality of the section. Finally the image removed lies in $\mathfrak m^a A_n$ by equivariance of restriction, so reducing both sides modulo $\mathfrak m^a$ proves the theorem.

In particular $X/\mathfrak m X$ is finite and $X$ is finitely generated by compact Nakayama. Indeed the quotient by the closed span of lifted generators would equal its own $\mathfrak m$ multiple. Any nonzero such compact pro-$p$ module has a nonzero finite equivariant quotient by taking the intersection of the finitely many translates of an open subgroup, using continuity and compactness. Ordinary Nakayama excludes this.

## A sharp single-degree test

For $r\ge0$ choose any $n\ge b+r+1+\epsilon_p$ and put

$$
h_r=\dim_{\mathbb F_p}\frac{\mathfrak m^r A_n}{\mathfrak m^{r+1}A_n}
-\dim_{\mathbb F_p}\frac{p^rT}{p^{r+1}T}.
$$

**Criterion.** The module $X$ is pseudo-null if and only if for some such pair $r,n$,

$$
h_r<\binom{r+d-1}{d-1}.
$$

The correction can even be omitted in this existential statement since it eventually vanishes. For instance for $d\ge2$ an admissible layer with $\dim_{\mathbb F_p}(\mathfrak m A_n/\mathfrak m^2 A_n)<d$ suffices.

Indeed $h_r$ is exactly the degree-$r$ Hilbert function of $\operatorname{gr}_{\mathfrak m} X$ by the comparison. This graded module over a polynomial ring in $d+1$ variables is generated in degree zero. Its dimension equals $\dim X$ by [Hilbert–Samuel theory](https://stacks.math.columbia.edu/tag/00KD). Pseudo-nullity is equivalent to dimension below $d$ for a nonzero module over this regular local power series ring. Then the Hilbert function is eventually polynomial of degree at most $d-2$, eventually zero for dimension zero. The zero module is immediate.

Conversely in dimension at least $d$, choose a homogeneous prime in the graded support of quotient dimension at least $d$. Some degree-zero generator survives localization, so its annihilator lies in that prime. Its cyclic graded span therefore surjects onto the prime quotient. Among the degree-one variables at least $d$ have algebraically independent images there, by taking a maximal independent subset of the field generators. Their degree-$r$ monomials give the lower bound at **every** degree. Equality throughout occurs algebraically for $\Lambda/(p)$, so a non-strict test would fail at the module level.

## Recovering the local obstructions individually

Fix any irreducible $f\in\mathfrak m$ and integer $t\ge1$. Write $w$ for the $\mathfrak m$-adic order of $f$. Form $h_r(f,t)$ by the same formula for $h_r$, first replacing $A_n,T$ by their quotients by $f^t$. The comparison commutes with this further quotient. We obtain

$$
\lim_{r\to\infty}
\frac{h_r(f,t)}{\binom{r+d-1}{d-1}}
=w\,\operatorname{length}_{\Lambda_{(f)}}(X_{(f)}/f^t X_{(f)}).
$$

Indeed $X/f^tX$ has dimension at most $d$, and its only possible dimension-$d$ prime is $(f)$. The limit is the degree-$d$ Hilbert–Samuel multiplicity, zero in smaller dimension, by taking first differences of the length polynomial. The [associativity formula](https://stacks.math.columbia.edu/tag/0AZU) gives the displayed length times the multiplicity of $\Lambda/(f)$. The latter is $w$ since its graded ring is the polynomial ring modulo the degree-$w$ initial form, by multiplicativity of orders in the graded domain.

Divide by $w$ and difference in $t$, starting at zero. Over the discrete valuation ring $\Lambda_{(f)}$ the result is the free rank plus the number of cyclic elementary divisors of exponent at least $t$. Taking the eventual value and successive drops recovers all these data. This separates individual height-one contributions even when total growth alone does not distinguish them.

For the Atlas problem take $K=\widetilde k$. The one-layer criterion still needs a strict deficit for each field and prime. The comparison does not establish such a deficit universally, including in rank one where it asks for an eventual zero graded piece.
