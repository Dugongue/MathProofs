# Exponential lower bounds for every separator written as a sum of products with powers

A separating equation can have exponential degree yet a short presentation using powers. Here we allow arbitrary exponents over $\mathbb C$ and count the number of terms and the total degree of the **distinct** bases. We obtain simultaneous lower bounds on a single explicit point.

**Theorem.** For all sufficiently large $d$ one can construct in deterministic polynomial time a sparse integral point outside the size-$d$ determinant orbit closure $X_d$ with the following property. Suppose a polynomial in the coefficient variables vanishes on $X_d$ and is nonzero at this point. Write it as
$$
                  G=\sum_{i=1}^s a_i\prod_{j=1}^r F_j^{e_{ij}},
  \qquad a_i\in\mathbb C,\qquad e_{ij}\in\mathbb Z_{\ge0}.
$$
Put $L=\sum_j\deg F_j$. Then
$$
                    s+L\ge\exp(\Omega(d^2)).
$$
The same conclusion holds for the corresponding polynomial of degree at most four in $2d+1$ variables and the border determinantal complexity locus at size $d$.

In particular even if arbitrary powers of affine linear forms are free and shared, a sum of products of these powers requires exponentially many summands or distinct forms. Taking the $F_j$ to be the coefficient variables shows an exponential lower bound on the number of monomials, since even the full ambient coefficient count is $\exp(O(d\log d))$. These conclusions concern **every** separating equation for the chosen point, without a degree cutoff or ideal-generation assumption. Unrestricted arithmetic circuits with nested sums and products are a different model.

## 1. A bound for many hyperplanes

For distinct $\beta\in\mathbb C$ let
$$
                  H_\beta=\{(T,X,Y):T=\beta X+\beta^2Y\}.
$$

**Lemma.** If a nonzero polynomial of the displayed type in three variables vanishes identically on $N$ such planes, then
$$
                N\le L+L^2+2s^3 L .
$$

Discard zero terms and absorb constant bases into the coefficients. Factor the bases once into distinct irreducibles $P_j$ over $\mathbb C$, rewriting the exponents. The new degrees $d_j$ sum to at most $L$.

Except for at most $L+L^2$ parameters the restrictions $P_j|_{H_\beta}$ retain their degrees and are pairwise coprime. Indeed a degree drops only if the highest homogeneous part is divisible by the plane equation. This excludes at most $L$ values. Two different irreducibles meet in at most $d_i d_j$ curve components by Bézout, using projective closures. A common restricted factor requires a whole such curve to lie in the plane. No curve lies in three of these planes since their three normals are independent by Vandermonde. Summation excludes at most another $L^2$ values.

### A derivative estimate for one minimal dependence

Fix a remaining parameter. Denote the restricted bases by $p_j(X,Y)$. Take any minimally linearly dependent subset of the restricted products over $\mathbb C$, with $q$ members. None is zero. Divide out their common powers of the $p_j$, leaving products $f_1,\ldots,f_q$ with exponents $b_{ij}$ whose minimum over $i$ is zero for each $j$.

We give a polynomial Wronskian argument of the type used in generalized Mason inequalities. Use the derivation
$$
                         \delta=\partial_X+Y\partial_Y
$$
on $\mathbb C(X,Y)$. It does not raise degree on polynomials, and its constant field is $\mathbb C$. Indeed if a nonzero reduced fraction is constant for $\delta$, numerator and denominator divide their derivatives and are eigenvectors for the same eigenvalue.
 A polynomial eigenvector for eigenvalue $c$ has coefficient of $Y^j$ satisfying $a_j'=(c-j)a_j$, so only $j=c$ occurs with a constant coefficient.

The Wronskians with rows $\delta^\ell$ for $0\le\ell\le q-2$ on any $q-1$ of the products are nonzero and proportional. Proportionality follows by the minimal dependence. Nonvanishing follows by the Wronskian criterion in a differential field, which here is elementary. Divide an independent list by its first member, changing the Wronskian by a nonzero scalar in the field by the Leibniz triangular identity. The first column is then that of $1$, so one reduces to the Wronskian of the derivatives of the remaining ratios. These derivatives are independent over the constant field since a dependence would integrate to a constant combination of the ratios. Induction proves the claim.

Write $Q=(q-1)(q-2)/2$. For a given $j$ use the Wronskian omitting a column with $b_{ij}=0$. Each derivative of order $\ell$ decreases a power of $p_j$ by at most $\ell$. Thus every determinant term is divisible by $p_j$ to power at least $\max(0,\sum_i b_{ij}-Q)$. Since these bases are pairwise coprime, any one of the proportional Wronskians has degree at least
$$
                    \sum_i\deg f_i-Q L.
$$
Omitting a column of maximal degree gives the upper bound $\sum_i\deg f_i-\max_i\deg f_i$. Consequently $\max_i\deg f_i\le Q L$. In particular, for any two original exponents in this dependence,
$$
                  \sum_j d_j |e_{ij}-e_{i'j}|\le 2Q L .
$$
Here the exponents are those after irreducible factorization before restricting to the plane. Preservation of the degrees of the bases is used in this estimate.

### Returning to all parameters

Join indices whose displayed distance is at most $s^2 L$. This graph is independent of the parameter. At every good parameter each minimal linear dependence lies within a single component. Since all linear dependences are spanned by the minimal ones, by elimination of one coefficient at a time, the sum of terms in **each** component vanishes on every good plane on which the original polynomial vanishes.

Choose a component whose sum before restriction is nonzero. Divide out the common powers of its $P_j$. Every remaining term has degree at most $s^3 L$. Indeed the contribution of exponent $j$ after removing the minimum is at most its range times $d_j$. The sum of these weighted ranges is at most the sum of the distances on a spanning tree, by following paths from minimum to maximum separately in each coordinate. The tree has at most $s-1$ edges. The removed factors do not vanish identically on any good plane. Thus a nonzero polynomial of degree at most $s^3 L$ is divisible by every good plane equation in the list. Adding the exceptional count proves the lemma.

## 2. An affine three-parameter construction

Use the 64-condition instance of [the explicit Schubert construction](DetExplicit.md). Keep the first $k-1$ jet conditions at $s_0$ on the extra line $R$ there, and omit its last moving test. The symbol $s_0$ denotes the evaluation point, unrelated to the number of terms above. For each of the $N\ge\exp(\Omega(k^2))$ solutions there is a unique such $R$. Define linear forms on its ambient label space by
$$
                       D(p)=p^{(k-1)}(s_0),\qquad H(p)
$$
with $H$ allowed to vary. For each solution $D$ is nonzero on its line when $s_0$ avoids the 64 flags. By [the Schubert lemma](SchubertLines.md) the ratios $\beta=H(p)/D(p)$ are all distinct for general $s_0,H$.

Introduce one more line with coordinates $[a:b:c]$ as a first-color subspace, using a dual label and second-color spaces given by $\{a=0\}$ and its annihilator. Impose
$$
         D(p)b-H(p)a=0,\qquad D(p)c-H(p)b=0,\qquad
                         Ta-Xb-Yc=0 .
$$
The first two are bilinear tests, each using a different singleton of the first color. The third is a linear test using two more such singletons. The line is forced to be $[1:\beta:\beta^2]$. It complements its fixed second-color partner. The last test is exactly the equation of $H_\beta$. The construction of [the degree theorem](DetDegrees.md) now depends polynomially on $s_0,H$ and affinely on $T,X,Y$ for fixed $s_0,H$. It still uses $O(k)$ size, so take $k=\Theta(d)$ as before.

Consider the point
$$
           s_0=0,\qquad H=0,\qquad (T,X,Y)=(1,0,0).
$$
It is outside the closure by the necessary subspace conditions since $a$ cannot vanish. The bit bounds and common integral rescaling in the explicit construction apply unchanged. For general $s_0,H$, all $N$ planes belong to the pullback of the orbit closure by the sufficient conditions, with the same conclusion in the affine version.

If $G$ separates the explicit point, its restriction is a nonzero polynomial in $T,X,Y$ for general $s_0,H$ by polynomial dependence. Affine substitution in $T,X,Y$ cannot increase the degree of any base, and every plane from the preceding paragraph is a zero plane for the restriction. The lemma therefore gives
$$
                  \exp(\Omega(d^2))\le L+L^2+2s^3 L,
$$
proving the theorem.

## 3. Matrix multiplication and algebra laws

For the size-$n$ matrix multiplication orbit closure and the size-$n$ matrix algebra law closure, the [three-parameter section in Section 4 of the generator count](MatrixGenerators.md) gives $N=\exp(\Omega(n^2))$ distinct planes of exactly the kind in the lemma, with the point $(T,X,Y)=(1,0,0)$ outside both varieties. Hence the same lower bound $s+L\ge\exp(\Omega(n^2))$ holds for every polynomial separating this point from either variety. This case uses generic rational input data.
