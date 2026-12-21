# Counting ideals with a two-dimensional middle layer

**Status:** Informal, for review; proved, using standard Las Vegas root-finding for univariate polynomials over finite fields. This gives an exact randomized polynomial-time algorithm for a nontrivial nilpotence-four class. No originality claim is made.

Let $F$ be a finite local Gorenstein algebra over $k=\mathbb F_q$ with maximal ideal $\mathfrak m$, socle $S$, and $\mathfrak m^4=0$. Suppose $w=\dim(\mathfrak m^2/S)\le2$. The input is its multiplication table over an explicitly represented finite field, and $q$ may vary. Let $I_d(F)$ count its $d$-dimensional ideals.

**Theorem.** Every $I_d(F)$ can be computed exactly by a Las Vegas algorithm with expected running time polynomial in the multiplication-table size and $\log q$. For fixed $q$ the algorithm is deterministic polynomial-time. Consequently the corresponding optimal zero-rectangle counts for the Frobenius multiplication tensor have the same bound.

**Proof.** Put $V=\mathfrak m/\mathfrak m^2$, and let $B:V\times V\to W=\mathfrak m^2/S$ be multiplication modulo $S$. For each subspace $Z\le W$ set $K_Z=\{u\in V:B(V,u)\subseteq Z\}$. The ideal-to-submodule correspondence and the projection/intersection/graph count give
\[
I_d(F)=\sum_{Z\le W}q^{(d-1-\dim Z)(w-\dim Z)}
\binom{\dim K_Z}{d-1-\dim Z}_q,
\]
where out-of-range Gaussian coefficients are zero. The terms $Z=0$ and $Z=W$ require only ordinary linear algebra. If $w=0$ or $1$, there are no other terms.

For $w=2$, choose a basis of $W$ and write $B=(B_1,B_2)$ as two symmetric matrices on $V$. A line $Z\le W$ is the kernel of a nonzero linear functional $\phi_{\lambda,\mu}$, unique up to scale; thus $K_Z$ is the radical of the scalar matrix $\lambda B_1+\mu B_2$. There are $q+1$ such lines. Their rank distribution can be computed without enumerating all field elements. Consider the pencil $P(t)=B_1+tB_2$ over $k(t)$ and compute its generic rank $r$ by Gaussian elimination over rational functions. If $r>0$, that elimination supplies a nonzero $r\times r$ minor $h(t)$ of degree at most $r$. For every $a\in k$ with $h(a)\ne0$, $P(a)$ has rank exactly $r$: it cannot exceed its generic rank, since every larger minor vanishes identically. Find all roots of $h$ in $k$, at most $r$ of them, and evaluate the rank separately there. Evaluate $B_2$ for the one point at infinity. If $r=0$, all finite pencil matrices vanish and only the point at infinity needs a separate check. This computes, for each rank value, the number of projective lines giving that rank, and hence the sum of all line terms in the displayed formula.

Arithmetic with degree-$O(\dim V)$ rational functions and Gaussian coefficients is polynomial. Standard finite-field polynomial root finding is Las Vegas polynomial-time in the polynomial degree and $\log q$; see [MIT finite-field arithmetic notes](https://ocw.mit.edu/courses/18-783-elliptic-curves-spring-2021/b6d0aef71278ad8c1d8b5144c4138cb7_MIT18_783S21_notes3.pdf#page=28). To certify completeness of the root list, compute $g=\gcd(h,t^q-t)$ by modular exponentiation and Euclidean division, then check that the product of the distinct listed linear factors equals $g$ up to a unit. Thus the answer is exact. When $q$ is fixed, simply evaluate all $q+1$ pencil points deterministically. The endpoint counts $I_0=I_{\dim F}=1$ are immediate. ∎

**Remaining threshold.** With unbounded $w$, the subspaces $Z\le W$ have higher-dimensional moduli and the pencil argument does not apply. The computational complexity of general $\mathfrak m^4=0$ ideal counting remains unresolved by this result.
