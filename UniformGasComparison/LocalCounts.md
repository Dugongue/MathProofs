# A deterministic local count estimate for Lieb–Oxford optimizers

Let $u$ denote the cube root of the summed density of a Euclidean fixed-count optimizer, or a limiting profile as in [Limiting fields](LimitingFields.md). Write $\xi$ for the counting measure of a sampled configuration. There is a universal finite $K$ such that almost surely, simultaneously for all balls $B$,

$$
\xi(B)\le 1+K\int_{5B}u^3 .
$$

Here $5B$ has the same center and five times the radius. No global bound on the profile is needed. This informal estimate uses the contact inequality and the distributional subsolution bound of [Gradient moments](GradientMoments.md). Constants denoted by $c$ can change from line to line.

## Small mass

Write $\rho=u^3$. For $M_s=\int_{B_s(x)}\rho$ sufficiently small,

$$
s\sup_{B_{s/2}(x)}u\le c M_s^{1/3}.
$$

Indeed maximize $u(q)(s-|q-x|)$ in the closed ball. For positive maximum write $\lambda=u(q)$ and $d=s-|q-x|$. On $B_{d/2}(q)$ we have $u\le2\lambda$. Since $\Delta u\ge-c u^3$, the mean of $u$ over the ball of radius $h=\min(d/2,c_0/\lambda)$ at $q$ is at least $\lambda-c\lambda^3 h^2\ge\lambda/2$ for a sufficiently small absolute $c_0$. This follows by adding a quadratic and using subharmonicity. Hence $M_s\ge c_1\min((d\lambda)^3,1)$ by Jensen, proving the claim.

## Comparison of potentials

Let $B=B_r(x)$, $M=\int_{5B}\rho$, $W(z)=1/|z|$, $v=W*(1_{5B}\rho)$, and $A=\xi\cap B$ with $n\ge2$. For $a\in A$ let $d_a$ be its nearest neighbor distance in $A$ and put $S_a=\sum_{b\in A\setminus\{a\}} W(a-b)$.

Average the one-point replacement inequality at $a$ over a sphere centered there of radius $t\in[3r,4r]$. Choose $t$ with spherical average of $u$ at most $cM^{1/3}/r$, by integration over the shell and Jensen. Newton's theorem gives

$$
S_a/3\le\sum_{b\in A\setminus\{a\}}(W(a-b)-1/t)
\le v(a)+cM^{1/3}/r.
$$

Indeed all other particles contribute nonnegative differences, the density contributes only within distance $t$, and the old value of $u$ can be dropped. In the infinite case the field outside the sphere contributes a harmonic term whose average cancels, by local convergence of the anchored potentials.

Call a site heavy if $\int_{B_{d_a/2}(a)}\rho>\delta$ for a small absolute $\delta>0$. These open balls are pairwise disjoint and inside $5B$, so at most $M/\delta$ sites are heavy. Let $G$ be the remaining sites. For $a\in G$ and $|y-a|=d_a/4$, the small mass estimate gives

$$
v(a)\le c\delta/d_a+2v(y).
$$

In fact the density on $B_{d_a/4}(a)$ is at most $c\delta/d_a^3$ and outside it $|y-z|\le2|a-z|$. Since $1/d_a\le S_a$, choosing $\delta$ small absorbs the first term in the preceding contact estimate. On this same sphere,

$$
V_G(y)=\sum_{b\in G} W(y-b)
\le 4/d_a+(4/3)S_a\le c(v(y)+M^{1/3}/r).
$$

The nearest neighbor used to pay for the singular term may itself be heavy. This is why $S_a$ was computed before discarding any sites.

Outside the balls of radius $d_a/4$ for $a\in G$, $V_G$ is harmonic and $v$ superharmonic. Both decay at infinity. The maximum principle extends the final comparison to that exterior. Averaging on the sphere of radius $6r$ about $x$ gives $|G|\le c(M+M^{1/3})$. Including the heavy sites proves $n\le c(M+M^{1/3})$ whenever $n\ge2$. In particular $n\ge2$ requires a fixed positive minimum mass, so $M^{1/3}$ can then be absorbed into a constant times $M$. This proves the stated bound.
