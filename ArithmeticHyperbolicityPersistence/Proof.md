# Bounded-degree height inequalities and absolute arithmetic hyperbolicity

*Conditional research note. Independent verification is pending.*

Let $V$ be quasi-projective over a number field $k$, with projective closure in $\mathbf P^N$ and closed boundary $B$. Assume the inequality
$$
h(P)\le C_r\big(1+\delta(k(P))+N_B^{(1)}(P)\big)
$$
for every $P\in V(\bar k)$ of degree at most $r$ over $k$, for each $r$. We use the absolute normalized log discriminant and truncated boundary count of *Integral points and the local zero classes of Kobayashi distance*. Under the two hypotheses of that note this applies whenever one complex realization of $V$ is Kobayashi hyperbolic.

**Proposition.** On any fixed separated model of $V$ over a ring of $S$-integers, there are only finitely many points over each finitely generated domain containing that ring. In particular this gives absolute arithmetic hyperbolicity in the sense of [Javanpeykar and Levin](https://arxiv.org/abs/2002.11709), by base change of the model.

**Proof.** The inequality persists after any fixed finite extension of $k$, by increasing $r$ by the extension degree, monotonicity of normalized discriminant in towers, and the following detail concerning counts. Above primes unramified in the change from $k(P)$ to the compositum with the fixed extension, the normalized count is unchanged. Ramification can occur only above the finitely many rational primes ramifying in the fixed extension. Their normalized truncated contribution is bounded.

First take a smooth geometrically integral projective curve $C/k$ of genus $g$, a reduced divisor $D$ of degree $d$, and a map $p:C\to\mathbf P^1$ of degree $m>0$. Every morphism $f:C\setminus D\to V$ over $k$ extends to the projective closure. Its projective degree is bounded in terms of $k,V,g,d,m$.

Indeed take $b=2g+1$. The system $|bp^*(\infty)|$ is very ample, so one can take a function $z$ with poles bounded by $bp^*(\infty)$ generating $k(C)$ over $k(p)$. A general linear combination of affine coordinate functions of the embedding separates the generic sheets. The monic polynomial of $z$ has coefficients in $k[p]$, the coefficient of order $j$ of degree at most $bj$, by regularity away from infinity and integrality of $z/p^b$ at infinity. After scaling $z$ by a fixed integer the coefficients are integral.

For integers $t\to+\infty$ take $P\in p^{-1}(t)$ outside the finitely many exceptional fibers, so $k(P)=k(z(P))$ has degree at most $m$ over $k$. All conjugates of $z(P)$ are $O_C(t^b)$ by the polynomial bound. The discriminant of its minimal polynomial over $k$ bounds the relative field discriminant by divisibility. Thus
$$
\delta(k(P))\le b m(m-1)\log t+O_{C,p,z}(1).
$$
The discriminant of $k(f(P))$ in the normalized convention is no larger. The truncated count for $f(P)$ may be computed over $k(P)$ up to an upper bound by a factor $m$, since all ramification indices are at most $m$. Spreading out the extended map of projective curves outside finitely many places depending on $f$ gives
$$
N_B^{(1)}(f(P))\le m h_D(P)+O_f(1),
$$
by the usual height bound on counting and the containment of the inverse image of the boundary in $D$. On the fixed curve the ratio of a divisor height to $\log t$ tends to its degree divided by $m$. This follows by comparing rational multiples of $p^*(\infty)$ using ampleness of positive-degree divisors. Apply the assumed inequality to $f(P)$ and divide by $\log t$. This gives
$$
\deg f^*\mathcal O(1)\le m C_m\big(bm(m-1)+d\big).
$$

Now let $R$ be such a finitely generated domain. Restrict points to the characteristic-zero generic base $\operatorname{Spec}(R\otimes k)$, where tensoring is over the given ring of integers with places inverted. This restriction is injective by separatedness. After a finite constant extension and choice of a geometric component, take a smooth projective model $T$ with a common nonempty open $T^\circ$ mapping dominantly to the original base. The field may be enlarged again to define all fixed data, and we continue to denote it by $k$. We have morphisms $f:T^\circ\to V$ over $k$. At each fixed algebraic point of $T^\circ$ the values across all these morphisms form a finite set. Indeed that point of the original base extends over some ring of integers with finitely many places inverted in a fixed number field. The assumed inequality and Northcott give finiteness there. Different models agree after further localization.

If $\dim T=0$ this finishes the proof. Otherwise choose a very ample $H$ on $T$. The degree of the divisorial poles of each affine ratio of homogeneous coordinates of $f$, measured against $H^{\dim T-1}$, is uniformly bounded. To see this take a general complete intersection curve of members of $|H|$ over $k$, allowed to depend on $f$. It avoids the indeterminacy set of the projective rational map, of codimension at least two, and meets the pole divisors properly. On the curve the genus and $H$-degree are fixed and the number of punctures from $T\setminus T^\circ$ is bounded. A general pencil of hyperplanes gives a map to the projective line of fixed degree. Apply the curve bound, using that the poles of any coordinate ratio are bounded by its denominator divisor. For $\dim T=1$ use $T$ itself.

Consequently the projective coordinate tuples admit representations by sections of a common fixed multiple $aH$. In detail, for a given tuple take a coordinate nonzero generically as denominator and sum the pole divisors of all ratios. Under a finite linear projection $T\to\mathbf P^{\dim T}$ defined by $H$, the pushforward is an effective divisor of bounded degree by the projection formula. Its pullback dominates the original divisor including multiplicities. Multiplication by its equation clears all poles, so normality gives global sections. Pad the degree with an additional nonzero section to obtain $aH$.

Choose finitely many algebraic points of $T^\circ$ at which joint evaluation is injective on sections of $2aH$, possible by finite dimension and density. Two morphisms agreeing there have all cross-products of their representing tuples equal there, even at simultaneous zeros of a tuple, since these tuples represent the morphisms wherever nonzero. Hence they agree generically and everywhere. Pointwise finiteness at the chosen points now proves the assertion. $\square$

The bound on curve maps is for maps over the fixed number field. No uniformity in arbitrary fields of definition of maps is asserted.
