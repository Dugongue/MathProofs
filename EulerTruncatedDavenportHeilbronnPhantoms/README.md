# Euler-truncated Davenport–Heilbronn phantoms

**Status: informal, not independently audited.**

The ghost hierarchy ranks a problem by its *ghosts*: normalised linear functionals on an observer's filtered observables that are non-negative on a sound cone (definitions as corrected in the package GhostFramesFoundations). A *phantom* is a ghost at every level when there is no witness. The ghost hierarchy lists the Riemann hypothesis as phantom-locked "in the frame of the functional equation alone" (Davenport–Heilbronn) and "in the frame of the Euler product alone" (Beurling primes). This package builds phantoms that have **both** structures at once up to a level, and shows exactly how far the level can go.

## Theorems

Let $n_2(q)$ be the least quadratic non-residue mod a prime $q$, and $n(q)$ the largest, over non-principal characters $\psi$ mod $q$, of the least prime $p$ with $\psi(p)\ne1$.

**Theorem 1 (phantoms with a functional equation and exact Euler factors).** For every $y\ge2$ there are infinitely many primes $q\equiv1\pmod8$ with $n_2(q)>y$, and for each such $q$ an entire Dirichlet series $f(s)=\sum a(n)n^{-s}$ with real coefficients, periodic mod $q$, $a(1)=1$, such that
1. $\Lambda_f(s)=(q/\pi)^{s/2}\Gamma(s/2)f(s)$ satisfies $\Lambda_f(s)=\eta\,\Lambda_f(1-s)$ with $\eta\in\{\pm1\}$ (the functional equation of an even primitive Dirichlet $L$-function of conductor $q$);
2. $f(s)=\prod_{p\le y}(1-\chi(p)p^{-s})^{-1}\,g(s)$ with $\chi(p)\in\{\pm1\}$ and $g$ supported on integers coprime to every $p\le y$, i.e. $f$ has an exact degree-one Euler factor at every prime $p\le y$;
3. $a(m)=\pm1$ for every $y$-smooth $m$, and $a(mk)=a(m)a(k)$ for $y$-smooth $m$ and all $k$;
4. $f$ has infinitely many zeros in $1<\mathrm{Re}\,s<1+\delta$ for every $\delta>0$.

Explicitly $f=(c\,L(s,\chi)+\bar c\,L(s,\bar\chi))/(2\,\mathrm{Re}\,c)$ for a quartic character $\chi$ mod $q$ and a unimodular $c$ fixed by the root number of $\chi$.

**Theorem 2 (ceiling for periodic phantoms).** Let $q$ be prime and $f=\sum_{\chi\in S}c_\chi L(s,\chi)$ with $S$ a set of non-principal characters mod $q$ and all $c_\chi\ne0$.
(a) If $f$ has an exact Euler factor at a prime $p\ne q$, then all $\chi\in S$ take the same value at $p$.
(b) Hence if $|S|\ge2$ and $f$ has exact Euler factors at all primes $p\le y$, then $y<n(q)$.
(c) By Burgess's bound (classical; not opened), $n(q)\ll_\varepsilon q^{1/(4\sqrt e)+\varepsilon}$. So no phantom of this shape has exact Euler factors at all primes up to $q^{0.1517}$; with $|S|=1$ the function is $L(s,\chi)$ itself.

**Theorem 3 (frame form).** Let $\mathfrak E_y$ be the frame for the degree-one Riemann hypothesis whose observables are bounded functions of the "level-$y$ datum" (gamma factor, root number, Euler factors and their exactness at $p\le y$, and the indicator of an off-line zero) and whose cone is *everything* valid on all degree-one functions with a functional equation and exact Euler factors at $p\le y$ (the strongest sound cone at that level).
(a) $\rho=\infty$ at every finite level $y$: the evaluation at the function of Theorem 1 is a ghost.
(b) A phantom exists in the inverse limit (order-unit compactness); in non-standard terms it is an internal $L$-like function of non-standard conductor with an exact Euler factor at every standard prime and an off-line zero.
(c) If the level is measured relative to the conductor, $y=q^\theta$, then periodic phantoms exist only for $\theta<1/(4\sqrt e)$, and under Vinogradov's least-non-residue conjecture only for $\theta=0$. At level $y=\infty$ the cousin class contains the real primitive Dirichlet $L$-functions, so emptiness of $G_\infty$ would imply GRH for them; the converse needs the classification of degree-one functions with an Euler product and functional equation (Kaczorowski–Perelli; not opened).

## Results

| Statement | Status |
|---|---|
| Theorem 1 (construction; zeros in $\sigma>1$ by a self-contained Davenport–Heilbronn argument) | proved (standard facts on Gauss sums and functional equations of primitive characters used) |
| Theorem 2(a),(b) | proved |
| Theorem 2(c) | proved modulo Burgess's bound (not opened) |
| Theorem 3(a),(b) | proved |
| Theorem 3(c) | proved modulo Burgess; the Vinogradov clause is conditional on that named conjecture |
| Phantoms at Euler level $y\gg\log q$ | proved modulo Linnik's theorem (not opened) |

## Relation to the ghost hierarchy

**Confirms, and sharpens one row.** The RH row of the ghost hierarchy says a proof needs "a positivity cone using both structures at once". Theorem 1 shows that *finitely many* exact Euler factors together with the full functional equation are still not enough: the phantom survives every observable that sees only primes below the least quadratic non-residue of the conductor. Theorem 2 shows that periodic phantoms die above $n(q)$. So the rank of degree-one RH along the Euler-level filtration is $\infty$ throughout the window $y<n_2(q)$, and the boundary of the window is a different famous problem (the least non-residue problem, Vinogradov's conjecture). This is the kind of statement the hierarchy promised: a frame, a level, an explicit phantom, and a precise description of which observables kill it (one Euler factor at a prime $p\ge n(q)$).

It also refines the "work order": a proposed proof of RH that uses the Euler product only through the primes up to $C\log q$ (as do many explicit-formula and zero-density arguments that truncate at $\log q$-scale primes) cannot work, since it would also apply to $f$.

## Prior art

Davenport–Heilbronn (1936) for the original function with a functional equation and zeros off the line; Bombieri–Ghosh, *Around the Davenport–Heilbronn function* (2011) for a survey; Diamond–Montgomery–Vorhauer (2006) for Beurling zeta functions with an Euler product and zeros off the line; Saias–Weingartner (2009) on zeros of Dirichlet series with periodic coefficients; Burgess (1957/1962) and Vinogradov on the least non-residue; Linnik on the least prime in a progression. We did not find the Euler-truncated variant or the ceiling of Theorem 2 stated in these sources (we did not open them here); the construction is simple enough that it may be folklore.

## Open questions

1. Non-periodic phantoms: is there a function in the cousin class with exact Euler factors at all $p\le q^{\theta}$ for a fixed $\theta>0$ (or for $\theta=1$) and an off-line zero? Theorem 2 rules out finite combinations of Dirichlet $L$-functions to a prime modulus only.
2. Degree two: pairs of holomorphic newforms of the same weight and level whose Hecke eigenvalues agree at all $p\le y$ give phantoms by the same recipe. How large can $y$ be in terms of the analytic conductor (Sturm-type bounds give a ceiling)?
3. Can the phantom be made to have all its off-line zeros inside the critical strip (as Davenport–Heilbronn's function does) while keeping the Euler factors?

## Credits

Davenport, Heilbronn, Bombieri, Ghosh, Burgess, Vinogradov, Linnik, Diamond, Montgomery, Vorhauer, Saias, Weingartner (cited). Definitions from the package GhostFramesFoundations. Project context: D. Ganz, Hexagon 2612.00734.

Files: [Proof.md](Proof.md).
