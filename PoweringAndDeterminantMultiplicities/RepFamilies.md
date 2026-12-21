# Multiplicity domination for families of low dimension and bounded degree

Over $\mathbb C$, for a closed invariant cone $X$ of forms of degree $m$ in $N$ variables write $M_X(\lambda)$ for its coordinate ring multiplicity at a partition of $md$. Write $\Sigma_s$ for the cone of forms of border Waring rank at most $s$.

**Theorem.** Fix a pair of integers $a,b\ge1$. There is a constant $C=C(a,b)$ with the following property for all $m\ge2$. Let $r=m^a$. Assume the forms of $X$ each use at most $r$ linear coordinates, which may vary with the form. Write $X_r$ for the closure of restrictions to the first $r$ variables, extending by unused variables if necessary. Suppose
$$
             H_{X_r}(j):=\dim\mathbb C[X_r]_j
                   \le \exp(m^b)(1+j)^{m^b}
                       \qquad (j\ge0).
$$
Then
$$
                     M_X(\lambda)\le M_{\Sigma_{m^C}}(\lambda)
$$
for all coefficient degrees $d$ and partitions $\lambda\vdash md$.

For instance it suffices that $\dim X_r\le m^b$ and the sum of degrees of the irreducible components be at most $\exp(m^b)$. The key issue is simultaneous domination in **every** coefficient degree.

## Hilbert function criterion

For the stated geometric sufficient condition, restriction to the irreducible components is injective on functions. On a projective irreducible component of dimension $u$ and degree $e$, the dimension of sections of $\mathcal O(j)$ is at most $e\binom{j+u}{u}$. One proof is induction using a general hyperplane, whose section is reduced by Bertini and has total degree $e$. Multiplication by its equation shows the difference between consecutive dimensions is at most the dimension on the section. Start with dimension one for $j=0$, and for $u=0$ the bound is immediate. Passing to homogeneous coordinate rings can only lower these dimensions. Use $\binom{j+u}u\le(1+j)^u$ and treat the zero cone directly. See also [Chardin on Hilbert function bounds](https://webusers.imj-prg.fr/~marc.chardin/publications/textes/01.Hilbert.pdf).

## Proof of domination

We give the changes to [the proof for a single orbit](RepUnpadded.md), retaining its section numbering. Fix
$$
                  q=\max(2a+1,b+1,5)
$$
as the number of low variables. Assume $m$ sufficiently large depending on $a,b$. The remaining finite range is immediate by spanning degree-$m$ forms in $r$ variables by powers. In proving the lower bounds on the secant we may work in $r$ variables, since highest-weight functions of length at most $N$ only use coefficients supported in the first $N$. Restriction of a sum of powers is again a sum of powers. All weights on $X$ have length at most $r$, by column alternation. The case $N\le q$ also follows directly by spanning.

In Section 1 take $S=\sum_{i>q}\lambda_i$. The Taylor argument applies unchanged, since all low forms require at most $\binom{m+q-1}{q-1}$ powers. In Section 2 use $\mathrm{SL}_q$ and the first $q-1$ exterior powers. The same generator bound $B=m^{O_{a,b}(1)}$ holds since $q$ is fixed. Set aside products containing later variables and, as needed, extra low factors until the residual component at $q$ is at least $\lambda_{q+1}$. Again at most $2S$ factors are set aside, so the number of possible low weights $\beta$ is at most $(2mBS+1)^q$. The degree of the residual product is fixed once $\beta$ is fixed and at most $2BS$. Its evaluations on $X$ are determined by $X_r$. Thus for some low weight $\beta$ we have
$$
             M_X(\lambda)\le D_\beta(2mBS+1)^q
                               \exp(m^b)(1+2BS)^{m^b},
$$
where $D_\beta$ is the dimension of the low highest-weight space. We only consider $\lambda$ with $M_X(\lambda)>0$.

For $S>m^A$, with $A$ a sufficiently large constant depending on $a,b$, choose the height $h\ge q+1$ of at least $S/r^2$ columns. In Sections 3–4 use all monomials in the first $q+1$ variables in the test family, and take the $M_j$ on those same variables. Their number suffices because $q>a$. The family remains of polynomial Waring rank since the supports have at most $q+2$ variables. The Fermat invariant condition $2h\le\binom{2m}{m}$ holds uniformly for $h\le m^a$ for large $m$. All contraction costs stay polynomial.

In Section 5 we have at least
$$
                     \binom{m+q}q-r^2-1-\binom{m+q-1}{q-1}
$$
algebraically independent rectangular functions over the low coefficient field. This exceeds $K=32m^b$ for large $m$. Use these $K$ functions. Section 6 applies with $|\gamma|\le2mr^2$ as before. Since all costs are polynomial in $m$, take $A$ large enough for the width inequality of Section 7 and $2mBS+1\le S^2$. For large $m$ we obtain
$$
 M_{\Sigma_{m^C}}(\lambda)>
          D_\beta S^{8m^b}/(S+1)
          > D_\beta S^{2q+3m^b}
          \ge M_X(\lambda)
$$
for a fixed sufficiently large $C$. This proves the theorem.

## Application to coefficient families with many discrete choices

Here is a direct way of meeting the hypotheses. Suppose the input forms in $r=m^a$ variables come from at most $\exp(m^c)$ polynomial maps of at most $m^c$ parameters each, of degree at most $\exp(m^c)$, where $c$ is fixed. Take the invariant cone obtained by closing under arbitrary linear substitutions into $N$ variables and taking the Zariski closure. Every member uses at most $r$ linear coordinates, since the span of all first derivatives has dimension at most $r$, a closed rank condition equivalent to that property in characteristic zero. Restricting back to the first $r$ variables requires at most $r^2$ free matrix entries. A degree-$j$ coefficient function on any such component thus pulls back to a polynomial of total degree at most $j(m+\exp(m^c))$ in at most $r^2+m^c$ variables. Counting individual exponents and summing over the maps gives the stated Hilbert bound for some fixed $b$.

In particular fix polynomial bounds on the number of variables, the size of a division-free binary arithmetic circuit with scalar constants and the number of Boolean summation bits. Consider the degree-$m$ homogeneous outputs obtained by summing the circuit over these bits. One can also take just the homogeneous degree-$m$ component of such an output. There are at most exponentially many circuit descriptions in a polynomial in $m$ when scalar values are left as parameters. Each has polynomially many scalar parameters. Coefficients have at most exponential degree in a polynomial in $m$ as functions of those parameters, since every product at most doubles the running maximum degree and summation introduces no additional degree. Thus the conclusion holds for the entire invariant closed family at **each fixed choice of polynomial resource bounds**, with a polynomial number of powers depending on the chosen bounds.

This includes families described by the Valiant exponential-sum model. It does not give circuits for evaluating them. In particular the power bound may depend on the circuit and witness length bounds but is uniform over the circuit architectures and scalars within them.
