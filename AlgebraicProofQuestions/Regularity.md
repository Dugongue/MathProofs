# IPS degree, affine charts and Castelnuovo–Mumford regularity

[Grochow and Pitassi, General Question 7.7](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=41) asks for a formal connection between proof complexity and the regularity of syzygies or zero certificates. Here we relate certificate **degree** to both objects. We specify the homogenizations since the ungraded ideal of an inconsistent affine system is just the unit ideal.

Let $F_1,\ldots,F_m$ be nonconstant polynomials over a field $K$ in $n\ge1$ variables. Write $d_i=\deg F_i$, $S=K[z,x_1,\ldots,x_n]$, $f_i=z^{d_i}F_i(x/z)$, $I=(f_i)$ and $A=S/I$. Suppose $A$ has finite length. Put

$$
r=\max\{j:A_j\ne0\},\quad
M=\ker\left(\bigoplus_i S(-d_i)\xrightarrow{(f_i)}S\right),
\quad d_*=\max_i d_i .
$$

Give the IPS placeholders $Y_i$ weight $d_i$ and ordinary input variables weight one. Write $\delta$ for the least weighted degree of a certificate $C(x,Y)$ with $C(x,0)=0$ and $C(x,F)=1$. Allow arbitrary nonlinear certificates.

**Theorem.** We have

$$
\delta=\min\{a:z^a=0\text{ in }A\}\le r+1,\qquad
\operatorname{reg}M=\max\{r+2,d_*\}.
$$

In characteristic zero, the **maximum** weighted certificate degree required among the affine charts of the homogeneous equations is exactly $r+1$, attained on a nonempty open set of charts. Here each chart uses the minimum over certificates. Redundant equations can be removed to obtain a minimal homogeneous generating set, for which the syzygy regularity is exactly one more than this maximum. In a fixed chart the gap can grow linearly even for minimally unsatisfiable 2-CNFs.

If $b$ is the minimum ordinary total degree in the IPS variables before substitution, then $b\le\delta\le d_* b$. Thus on bounded-width CNFs with Boolean axioms these measurements agree up to a constant factor. The result does not estimate circuit size from degree.

## Proof of the degree identities

Expand a certificate into monomials, all containing a placeholder. Keep one placeholder in each monomial and substitute $F_j$ for all the others. This produces a linear certificate without raising weighted degree. Homogenizing the resulting identity $1=\sum_i a_i F_i$ to the common weight gives $z^\delta\in I$. Conversely a homogeneous expression for $z^b$ in $I$ dehomogenizes to a linear certificate of weight at most $b$. This proves the formula and the bound since $A_{r+1}=0$. The inequalities for ordinary degree follow directly from the weights.

In a chart $\ell=1$ for a nonzero linear form $\ell$, the same argument gives the nilpotency index of $\ell$ on $A$ using the original weights. In particular every chart admits a certificate of weight at most $r+1$, also when using actual dehomogenized degrees. Over an infinite field avoid the finitely many linear factors of the $f_i$ so that the degrees are preserved. In characteristic zero, powers $\ell^r$ span $S_r$. For example, expansion in the coefficients of $\ell$ gives each monomial with a nonzero multinomial coefficient, and interpolation extracts the coefficients. As $A_r\ne0$, the condition $\ell^r\ne0$ in $A$ defines a nonempty open set. Intersect the two open conditions to get equality. This argument also works over infinite fields of characteristic greater than $r$.

## Syzygy regularity

Use the standard graded free resolution convention $\operatorname{reg}B=\max(j-i)$ over shifts $S(-j)$ in homological degree $i$ of a minimal resolution of $B$, as in [Derksen and Sidman, §2](https://doi.org/10.1016/j.aim.2003.10.001). Equivalently the shifts are the degrees of $\operatorname{Tor}_i^S(B,K)$, by tensoring that resolution with the residue field.

For $A$ all the shifts satisfy $j-i\le r$ by the Koszul complex on the variables with coefficients in $A$, whose term in degree $i$ is a sum of copies of $A(-i)$. Equality occurs at the last term, since any nonzero element of $A_r$ is killed by all variables and gives a nonzero top cycle with no possible boundary. Thus $\operatorname{reg}A=r$, attained in homological degree $n+1\ge2$.

Choose a homogeneous minimal sublist generating $I$, by selecting a basis modulo the homogeneous maximal ideal times $I$ and using graded Nakayama. The syzygies for this sublist have resolution the tail starting in degree two of the minimal resolution of $A$, so their regularity is $r+2$. All minimal generator degrees are at most $r+1$. Each omitted generator adds a free summand $S(-d_i)$ to the syzygies by subtracting a homogeneous expression in the chosen generators from the corresponding source basis vector. This proves the claimed maximum formula.

## The ideal of zero certificates

In $T=S[Y_1,\ldots,Y_m]$ use weights $d_i$ on $Y_i$ and set

$$
J=(Y_i:i\in[m])\ \cap\ (Y_i-f_i:i\in[m]).
$$

This is exactly the weighted homogenization of the ideal of polynomials vanishing under both IPS substitutions. Indeed dehomogenizing gives the two conditions, and for a weighted homogeneous element both substituted forms are homogeneous in $z,x$, determined by their restrictions to $z=1$. Any surplus homogenizing power of $z$ is harmless.

There is a natural graded identification

$$
H^1_{(z,x)}(T/J)\cong A .
$$

In particular the certificate degree is the nilpotency index of $z$ on this local cohomology module, while $r$ is its last nonzero degree. To prove this, use the intersection sequence

$$
0\longrightarrow T/J\longrightarrow S\oplus S
\xrightarrow{(a,b)\mapsto a-b\bmod I} A\longrightarrow0
$$

of graded $S$-modules, where the first arrow records the two substitutions. Apply the Čech complex on $z,x_1,\ldots,x_n$. The module $A$ has only the zeroth cohomology, equal to itself, since all localizations at individual variables vanish. The polynomial ring has zero cohomology in degrees zero and one since there are at least two variables. Indeed this complex is the tensor product over $K$ of the two-term complexes $K[u]\to K[u,u^{-1}]$, each having cohomology only in degree one. The long exact sequence gives the identification.

For an entirely standard-graded version, replace $Y_i$ by $u_i^{d_i}$ with each $u_i$ of degree one. Write $T'=S[u_1,\ldots,u_m]$, $J'=JT'$ and $a=\sum_i(d_i-1)$. Then

$$
\operatorname{reg}_{T'} J'=r+a+2 .
$$

This is regularity after the stated finite free substitution. Indeed $T'$ is free over $T$ with basis the monomials of exponents below $d_i$ in each $u_i$. Thus the intersection sequence becomes

$$
0\longrightarrow T'/J'\longrightarrow
T'/(u_i^{d_i})\oplus T'/(u_i^{d_i}-f_i)
\longrightarrow T'/(I,u_i^{d_i})\longrightarrow0.
$$

Each middle quotient has regularity $a$ by its Koszul resolution, since the monic equations in successive new variables are a regular sequence. The final quotient has finite length and top degree $r+a$. The long exact sequence of Tor bounds the regularity of $T'/J'$ by $r+a+1$, and attains this bound because the top Tor of the final quotient injects into the preceding Tor of $T'/J'$. The middle summands have projective dimension $m$ and the top index is $m+n+1$. Passing from the quotient to its ideal adds one.

## Unsatisfiable CNFs

Use the clause violation products and $x_i^2-x_i$ for all variables. Assume no empty clause, no repeated literals and no tautological clauses. Homogenization includes $x_i^2-zx_i$. Modulo these Boolean equations, the degree $n$ space is spanned by $z^{n-|U|}\prod_{i\in U}x_i$. Each is a sum of full assignment indicators $\prod_i b_i$ with $b_i=x_i$ or $z-x_i$, by expanding the remaining copies of $z$. Every such indicator is divisible by a falsified homogeneous clause polynomial. Hence $A_n=0$, giving finite length and

$$
\delta\le r+1\le n .
$$

A refinement uses the largest size $\alpha$ of a variable set containing no entire clause support. Modulo $z$, the quotient has a basis of squarefree monomials with all clause supports forbidden, so its last nonzero degree is $\alpha$. Since $z^\delta=0$, the layers $z^iA/z^{i+1}A$ are quotients of $(A/zA)(-i)$ for $0\le i<\delta$. It follows that

$$
\max(\delta-1,\alpha)\le r\le\min(n-1,\alpha+\delta-1).
$$

For a minimally unsatisfiable example take the units forcing $x_1=1$, $x_n=0$ and the implications $x_i\Rightarrow x_{i+1}$ for $i<n$. Removing either unit allows a constant assignment, while removing an implication allows a single drop. Modulo $z$, an independent set of the internal path gives $\alpha=\lceil(n-2)/2\rceil$. Yet $\delta\le 2+\lceil\log_2(n-1)\rceil$ for $n\ge2$. Recursively bisect intervals using

$$
x_i(1-x_k)=x_i\,[x_j(1-x_k)]+(1-x_k)\,[x_i(1-x_j)]
\qquad(i<j<k).
$$

At the leaves use the implication polynomials of degree two. The final identity $1=(1-x_1)+x_1(1-x_n)+x_1 x_n$ gives the stated degree. Thus even in this minimal family the regularity measures a worst choice of chart in characteristic zero and can be much larger than the degree in the original chart.
