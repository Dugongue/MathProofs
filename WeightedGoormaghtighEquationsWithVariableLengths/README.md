# Weighted Goormaghtigh equations with both lengths variable

Put $P_m(X)=1+X+\cdots+X^{m-1}$. Given coprime positive integers $a,b$, consider

$$
aP_m(x)=bP_n(y),\qquad x,y\ge2,\qquad m,n\ge3 \tag{1}
$$

in integers. Write $B=1+\log\max(a,b)$.

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). There is an effective absolute constant $C$ such that all solutions except the following two explicit families satisfy

$$
m\log x+n\log y\le C B. \tag{2}
$$

* **Common-power families.** For integers $z\ge2$ and relatively prime $u,v\ge1$ with $a=P_u(z)$ and $b=P_v(z)$, take $x=z^u,\ y=z^v,\ m=vt,\ n=ut$ for every positive $t$ giving admissible lengths. This includes the ordinary diagonal and identities such as $3P_t(4)=P_{2t}(2)$.
* **The quadratic pair.** For $m=n=3$ the solutions are given by $aX^2-bY^2=3(b-a)$ with odd $X,Y\ge5$, under $X=2x+1,\ Y=2y+1$.

Thus one can effectively list the finite remainder across both variable lengths. Deciding whether the remainder is nonempty belongs to NP, with linear-bit certificates including the bases and lengths. The infinite families are themselves effectively describable. The same bounds hold if one additionally requires the digit conditions $a<x,\ b<y$.

This is a written conditional proof. The unweighted problem and fixed-parameter background are discussed by [Bennett, Garbuz and Marten](https://publi.math.unideb.hu/paper/2353). The moving-form method below uses effective truncated Vojta to control both a variable-length side and an arbitrary moving ratio $a/b$. Its fixed-degree height inequality is a one-parameter effective version of the estimate in [OpenAI, *The abc conjecture*, Theorem B](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).

## A moving set of marks on the line

Fix a polynomial $G(T,\lambda)\in\mathbb Q[T,\lambda]$ of positive generic $T$-degree. Suppose that generically the roots, taken without multiplicities, together with $\infty$ give $r\ge3$ marks. Let $N_\lambda(t)$ count finite primes where an integer $t$ meets a root in reduction, using the squarefree part of the specialized form and locally primitive coefficients. Outside a computable finite set of parameter values, for rational $\lambda$ and integers $t$ off the marks,

$$
(r-2-\eta)\log\max(1,|t|)
\le N_\lambda(t)+C_{G,\eta}(1+h(\lambda)) \tag{3}
$$

with computable constant for positive rational $\eta$. We can include any exceptional parameter individually with its actual number of distinct marks if that number is at least three. Here $h$ is absolute logarithmic height.

To see effectivity, use $\mathbb P^1_T\times\mathbb P^1_\lambda$ with the reduced horizontal closure of the generic roots and infinity. Resolve singularities and crossings over the finitely many bad fibers, writing $D$ for the reduced total boundary and $H_T,H_\lambda$ for the pulled-back hyperplane classes. Then

$$
K_X+D\ \sim\ (r-2)H_T+V
$$

for a divisor $V$ supported on fibers, up to a further integral multiple of $H_\lambda$ which can be included in $V$. Indeed the class on the product has first degree $r-2$, and all exceptional divisors are vertical. Adding a sufficiently large computable multiple $cH_\lambda$ makes $V$ effective up to linear equivalence by adding complete fibers over its negative components.

This gives the effective height comparison $h_{K_X+D}\ge(r-2)h(t)-c h(\lambda)-O(1)$ outside the chosen fibers. For clarity, multiply the section of $K_X+D+cH_\lambda-(r-2)H_T$ by the coordinate powers for $(r-2)H_T$ and a generating basis of a high twist $L$. Include these products among the generators of $L+K_X+D+cH_\lambda$. Present $K_X+D$ by subtracting $L+cH_\lambda$ with product generators. Off the section zeros the subtuple gives the claimed lower bound by the projective maximum norm.

Apply the assumed theorem in degree one with big bundle $H_T+H_\lambda$ and tolerance $\eta$. Away from a fixed finite set of model primes and the reductions of the bad parameter fibers, contact of $(t,\lambda)$ with $D$ is counted by $N_\lambda(t)$, since $t$ is integral. Primes reducing $\lambda$ into those fibers cost at most $O_G(1+h(\lambda))$ by evaluating a fixed homogeneous polynomial vanishing on the bad parameter set on primitive coordinates. All exclusions and constants are computable by spreading out the equations, charts and isomorphisms.

The computed proper closed exceptional set contributes finitely many curves and points. For a curve dominant over the parameter line, an equation of its projected image gives $h(t)\ll 1+h(\lambda)$ by the univariate root bound, except at finitely many parameters of identically zero specialization. Vertical exceptions contribute only finitely many more parameters. On each necessary individual rational fiber apply the same assumed theorem on $\mathbb P^1$ with its actual reduced marks and solve its finite exceptional set. This proves (3). All applications below use only finitely many fixed polynomials and tolerances.

## Reducing the lengths

By symmetry suppose $m\le n$. Set $L=\log x+\log y$ and

$$
G_0=a(y-1)-b(x-1).
$$

Cross multiplication gives

$$
a(y-1)x^m-b(x-1)y^n=G_0. \tag{4}
$$

If $G_0=0$ then $x^m=y^n$. Write $x=z^u,y=z^v$ with $\gcd(u,v)=1$. Since $\gcd(z^u-1,z^v-1)=z-1$, the ratio condition forces $a=P_u(z), b=P_v(z)$ and gives exactly the common-power families. If at least one of $u,v$ exceeds one, $z$ and the exponents $u,v$ are bounded effectively by those repunits. If $u=v=1$ this is the ordinary diagonal.

Suppose $G_0\ne0$. For $m\ge9$ apply the effective three-term $abc$ consequence of Theorem A to (4) after dividing by the gcd and arranging signs. The gcd is at most $|G_0|$, whose logarithm is at most $B+L+O(1)$. The radical divides the radical of $abxy(x-1)(y-1)G_0$, with log at most $3B+3L+O(1)$. Thus with exponent $1+1/12$,

$$
\max(m\log x,n\log y)\le \tfrac{17}{4}L+O(B).
$$

The left side is at least $9L/2$, proving (2) in this range.

For $3\le m\le8$ put $d=m-1$ and $\lambda=a(y-1)/b$. Then

$$
1+\lambda P_m(x)=y^n.
$$

For every positive $\lambda$, $1+\lambda P_m(T)$ has at least two distinct roots. For $d=2$ this follows from $P_3(-1/2)=3/4$. For $d\ge3$ a single root would make $P_m'$ a power of one linear factor, whereas its roots are simple as shown below. Apply (3) with $\eta=1/2$ to this polynomial and infinity, including any exceptional positive fibers using their actual marks. The contact sum is at most $\log y+O(B)$, since the integral polynomial $b+a(y-1)P_m(T)$ evaluates to $b y^n$, and its primitive squarefree part divides it over the integers up to sign by Gauss's lemma. As $h(\lambda)\le O(B)+\log y$,

$$
\log x\ll B+\log y,\qquad n\log y\ll B+\log y .
$$

Thus either (2) holds or $n$ is bounded by an effective absolute constant. It remains to treat finitely many fixed pairs of lengths while allowing $a/b$ to vary.

## Critical values for fixed lengths

Write $d=m-1,\ e=n-1$ with $2\le d\le e$. Exclude $(d,e)=(2,2)$ and, if $d=e$, exclude $a=b$ since strict monotonicity forces the common-power diagonal. At a critical point $\alpha$ of $P_m$,

$$
P_m(\alpha)=m\alpha^{m-1}=\frac{m}{m-(m-1)\alpha}.
$$

Indeed $(T-1)^2 P_m'(T)=(m-1)T^m-mT^{m-1}+1$, whose derivative has roots only at $0,1$. Neither is a critical point of $P_m$. Thus all critical points are simple, their values are distinct and nonzero, and a rational critical value requires a rational critical point.

For $m\ge4$ there is no rational critical point. The rational root theorem and the positive coefficients of $P_m'$ require a negative root $-1/k$ with $k\ge1$. Even $m$ is impossible by substitution in the numerator. For odd $m\ge5$ one would need $k^m=mk+m-1$, impossible at $k=1$ and already strictly exceeded by the left side at $k=2$, with the difference increasing thereafter. This also shows that the critical value of $P_3$ never coincides with a rational multiple of a critical value at any larger length.

Let $R_m$ be the squarefree polynomial over $\mathbb Q$ with roots the critical values, and similarly define $R_n$. Put $\mu=a/b$ and $t=P_m(x)$, so $\mu t=P_n(y)$. Except for finitely many nonzero ratios $\mu$ the polynomial

$$
R_m(T)R_n(\mu T)
$$

has $d+e-2$ distinct roots. Apply (3) with the additional mark at infinity. Its contact count is bounded by

$$
(d-1)^2\log x+(e-1)^2\log y+O_{d,e}(B).
$$

Indeed away from primes dividing $ab$ and fixed coefficient denominators, a contact forces divisibility of $R_m(P_m(x))$ or $R_n(P_n(y))$ after clearing fixed denominators. The squarefree part of the first composite has degree $d(d-1)-(d-1)=(d-1)^2$, since each critical value has exactly one double preimage and all others simple. The second is analogous. Positive arguments $x,y\ge2$ cannot themselves map to critical values. For example all critical points lie in the closed unit disk by Gauss–Lucas, so their image moduli are at most the corresponding length, strictly below the value at an integer at least two.

Using $d\log x\le\log t$ and $e\log y\le\log t+O(B)$ gives

$$
\left(1-\frac1d-\frac1e-\eta\right)\log t\ll_{d,e,\eta}B .
$$

The coefficient is positive for a sufficiently small fixed tolerance. This proves (2) outside the finite set of critical-value collisions.

## The collision fibers

Each remaining rational ratio $\mu$ is one of a computable finite set. We check integral finiteness with effectivity on the affine curve

$$
\mu P_m(X)=P_n(Y).
$$

Let $j$ count common finite critical values of the two polynomials. Here $d\ge3$ by the rational critical value test. If $d<e$, the larger polynomial has an unmatched critical value and $j\le d-1$. If $d=e$, the positive scaling $\mu\ne1$ cannot permute a finite set of nonzero critical values by comparing maximum moduli. Thus again there is an unmatched critical value on the second side and $j\le d-2$.

The curve is geometrically irreducible. Over the common value line the two individual monodromy groups are $S_d,S_e$. Each is transitive and generated by simple finite branch transpositions, since the loop at infinity is the inverse of their product. The joint monodromy projects onto both groups and contains $(1,\tau)$ for a transposition at an unmatched branch value of the second cover. Conjugation gives the entire second symmetric group in the kernel of the first projection. The joint action on the product of sheets is therefore transitive.

On the smooth projective normalization let $g$ be the genus and $s$ the number of points over infinity. The degree-$de$ map to the value line has finite ramification contribution

$$
e(d-1)+d(e-1)-2j.
$$

An unmatched transposition on one side contributes the degree of the other. At a shared value the product of two transpositions acting on pairs has $e+d-2$ transpositions, saving two. Infinity contributes $de-s$. Riemann–Hurwitz gives

$$
2g-2+s=de-d-e-2j>0 .
$$

For $e>d$ the lower bound is $(d-1)(e-3)-1>0$, and for $e=d$ it is $(d-2)^2>0$.

Effective truncated Vojta on this fixed normalization, marked over infinity, now lists all integral points. The log canonical bundle is ample by the displayed degree, so use it also as the big error bundle with tolerance $1/2$. The contact count vanishes outside a computable finite set of primes because the common value $P_n(y)$ is integral. Singular points can be solved separately. The resulting effective height cutoff and the finite exceptional set give a finite list by projective enumeration, using a very ample multiple of the log canonical bundle. This gives (2) on the finitely many remaining fibers as well.

## Output and the quadratic family

The estimates above give an algorithm for the finite remainder. The bit bound makes (1) directly verifiable in polynomial time there, including the condition $G_0\ne0$.

For the omitted quadratic pair, multiplying by $a$ gives

$$
(aX)^2-abY^2=3a(b-a).
$$

When $a=b$ this is the diagonal. For $a\ne b$ and square $ab$ factor the left side over the integers. For nonsquare $ab$ the standard generalized Pell algorithm gives finitely many unit orbits. Explicitly, use a positive norm-one unit $\epsilon>1$ in $\mathbb Z[\sqrt{ab}]$. By multiplying by powers of $\epsilon$ move the absolute value in one real embedding into $[1,\epsilon)$. The fixed nonzero norm bounds the other embedding, giving finitely many starting elements by enumeration. Powers of the unit are periodic modulo $2a$, so integrality of $X$ and the two parity conditions select residue classes of powers. The remaining lower bounds on the real coordinates are eventually constant in truth value on each tail by the two real embeddings. This describes all quadratic solutions effectively.
