# Higher Power Marks for Sphere Extensions

## Result and status

Fix an integer \(q\ge 3\), an even integer \(d\ge 2\), and call a nonzero
integer \(q\)-full when every prime exponent in its factorization is at least
\(q\). Both signs are allowed. Let

\[
 W=S^d_0\vee S^d_1\vee\cdots\vee S^d_n,
 \qquad x_0=1,
\]

and attach \(r\) cells of dimension \(2d\), with the \(j\)-th attaching map

\[
 L\sum_{0\le i\le k\le n}c_{jik}[\iota_i,\iota_k],
 \qquad L=|\pi_{2d}(S^d)|.
\]

Thus a degree vector \(x=(x_1,\ldots,x_n)\) is a retraction degree vector
exactly when

\[
 Q_j(x)=\sum_{i\le k}c_{jik}x_ix_k=0
 \quad(1\le j\le r).
\]

Let \(A\in M_{m,n}(\mathbb Z)\), \(c,h\in\mathbb Z^m\), with every
\(h_a\ne0\), and put

\[
 \ell_a(x)=(Ax+c)_a.
\]

Call a degree vector marked when both \(\ell_a(x)\) and
\(\ell_a(x)-h_a\) are \(q\)-full for every row \(a\).

Assume the effective \(abc\) theorem in [1]. If \(A\) has rank \(n\), then
the marked degree vectors are effectively finite and exactly enumerable. The
number of marked retractions up to homotopy fixing \(S^d_0\) is

\[
 L^r\#\{x\in\mathbb Z^n:Q_j(x)=0\text{ for all }j,\ x\text{ marked}\}.
\]

For every fixed \(q\ge3\), the corresponding decision problem is NP-complete
and exact counting of marked degree vectors is #P-complete, assuming [1].
The hardness already holds with one top cell, a full-rank identity marking
matrix, one common fixed shift \(h_q=2^q-1\), and only linear attaching
equations. The topological reduction and hardness are unconditional; the
finite upper bound and the NP and #P upper bounds are conditional on the
effective \(abc\) input. This is an informal mathematical proof and is not a
formal verification.

## Effective bound from two \(q\)-full marks

Set

\[
 \varepsilon_q=\frac1{4q},\qquad N_q=1+\lceil1/\varepsilon_q\rceil=4q+1,
\]

and let

\[
 T_q=\operatorname{tow}_6(10^{15}N_q),
 \quad \operatorname{tow}_0(t)=t,
 \quad \operatorname{tow}_{s+1}(t)=2^{\operatorname{tow}_s(t)}.
\]

Define

\[
 E_q=\frac{1+\varepsilon_q}{1-2(1+\varepsilon_q)/q},
 \qquad K_q=\lceil E_q\rceil,
 \qquad B_q(h)=\max\{T_q|h|,|h|^{K_q}\}.
\]

The denominator in \(E_q\) is positive because \(q\ge3\). If \(u\) and
\(u-h\) are \(q\)-full, put \(g=\gcd(|u|,|h|)\) and

\[
 H=\max\{|u|,|u-h|,|h|\}.
\]

None of the three numbers is zero. After division by \(g\), their absolute
values form a primitive positive triple: one of them is the sum of the other
two, according to the signs of \(u\) and \(u-h\). Since \(q\)-fullness gives
\(\operatorname{rad}(|v|)\le |v|^{1/q}\), the radical of this primitive
triple is at most

\[
 H^{2/q}\frac{|h|}{g}.
\]

Apply [1, Theorem A] with \(\varepsilon=\varepsilon_q\). If \(H/g\le T_q\),
then \(H\le T_q|h|\). Otherwise the \(abc\) inequality gives, with
\(a=1+\varepsilon_q\),

\[
 \frac Hg\le
 \left(H^{2/q}\frac{|h|}{g}\right)^a,
 \qquad
 H^{1-2a/q}\le |h|^a g^{-(a-1)}\le |h|^a.
\]

Thus \(H\le |h|^{E_q}\le |h|^{K_q}\), and in every case

\[
 |u|\le B_q(h).
\]

This is the only arithmetic estimate needed below. Notice that the gcd is
removed before applying \(abc\); omitting that step gives an invalid radical
estimate.

## Finite classification of marked retractions

Choose \(n\) rows \(I\) of \(A\) whose square submatrix \(A_I\) is invertible.
For \(a\in I\), the preceding estimate gives
\(|\ell_a(x)|\le B_q(h_a)\). If \(C_{ak}\) is the corresponding cofactor,
Cramer's rule gives

\[
 |x_k|
 \le D_k:={\sum_{a\in I}|C_{ak}|
          (B_q(h_a)+|c_a|)\over |\det A_I|}.
\]

Therefore every marked degree vector lies in the explicitly computable box

\[
 \prod_{k=1}^n[-\lceil D_k\rceil,\lceil D_k\rceil]\cap\mathbb Z^n.
\]

Enumerating this box, testing the quadratic equations, and testing the finite
factorizations proves effective classification. The bound depends on the
marking pencil and \(q\), not on the coefficients of the attaching maps.

For completeness, maps \(W\to S^d_0\) fixing \(S^d_0\) are classified up to
homotopy relative to \(S^d_0\) by their integer degrees. Naturality and
bilinearity send the \(j\)-th attaching map to

\[
 LQ_j(x)[\iota,\iota]\in\pi_{2d-1}(S^d).
\]

For even \(d\), the Whitehead square has infinite order: folding the two
factors of \(S^d\times S^d\) to \(S^d\) gives Hopf invariant \(2\), up to sign.
Consequently extension over all cells is equivalent to \(Q_j(x)=0\) for every
\(j\). This is the standard sphere-extension calculation in [2].

For a fixed solution, filling one cell is a choice of nullhomotopy, and two
choices differ by \(\pi_{2d}(S^d)\). The multiplier \(L\) acts as multiplication
by \(L\) on this finite group and hence kills the ambiguity. The choices for
the \(r\) cells are independent, so each degree vector contributes exactly
\(L^r\) relative homotopy classes.

## Complexity upper bounds

For fixed \(q\), the displayed box has polynomial-length binary coordinates
in the input size: \(T_q,K_q\) are constants and the remaining quantities are
determinants, cofactors, shifts and coefficients written in binary. A
certificate for a candidate degree vector contains its signs and the complete
prime factorizations of the finitely many marked values. The products can be
checked by binary arithmetic, primality by deterministic polynomial-time
primality testing, and every exponent is checked to be at least \(q\). Sorting
the factors and fixing the sign makes this certificate unique for each degree
vector. The quadratic equations are then checked directly. Hence decision is
in NP and degree-vector counting is in #P, under [1].

## One-cell #P hardness for every fixed \(q\ge3\)

Fix \(h_q=2^q-1\) and let

\[
 D_q=\{u\in\mathbb Z:u\text{ and }u-h_q\text{ are }q\text{-full}\}.
\]

The bound above makes \(D_q\) a finite computable set. It contains
\(2^q\), because the pair is \((2^q,1)\), and it contains \(-1\), because
the pair is \((-1,-2^q)\). Let \(a_q<b_q\) be its two least elements. They
are fixed effectively computable constants. No estimate for their numerical
size is needed.

Reduce a positive weighted subset-sum instance with weights
\(p_1,\ldots,p_N\) and target \(U\). Introduce two degree variables
\(x_i,y_i\) for each position, mark each with the same shift \(h_q\), and
impose

\[
 x_i+y_i=a_q+b_q,
 \qquad
 \sum_{i=1}^Np_i(x_i-a_q)=(b_q-a_q)U.
\]

Because \(a_q,b_q\) are the two least elements of \(D_q\), the first equation
forces \((x_i,y_i)=(a_q,b_q)\) or \((b_q,a_q)\). Thus the second equation
is satisfied exactly by subsets whose weights sum to \(U\), and the
correspondence is bijective.

It remains to use one top cell. Write all the displayed linear residuals as
\(E_j=c_j+\sum_\ell d_{j\ell}v_\ell\), and let

\[
 R=\max_{v\in D_q}|v|,
 \qquad
 B=2+\max_j\left(|c_j|+R\sum_\ell|d_{j\ell}|\right).
\]

On \(D_q\), every \(|E_j|<B\). Therefore

\[
 \sum_{j=0}^{s-1}B^jE_j=0
\]

is equivalent to all \(E_j=0\): reduce modulo \(B\), use
\(|E_0|<B\), divide by \(B\), and repeat. This is a single linear equation
with binary coefficients. In the sphere construction it is the attaching
equation of one top cell, using only terms \([\iota_0,\iota_i]\), with the
constant term represented by \([\iota_0,\iota_0]\). The marking matrix is the
identity on the \(2N\) variables, hence has full rank.

The reduction from #3SAT to positive weighted subset sum is parsimonious:
give each variable two items, each with a 1 in its variable digit and with
clause digits recording which occurrences it satisfies. Set every variable
target digit to 1. Give each clause two slack items with digits 1 and 2 and
set its target to 4. With base ten there are no carries. A clause with
respectively one, two or three true occurrences has the unique slack
completion 3, 2 or 1, while a false clause has none. Hence satisfying
assignments and subset solutions are in bijection. This proves parsimonious
#P-hardness of marked degree-vector counting and NP-hardness of the decision
problem in the stated one-cell linear subclass.

## Citations

1. OpenAI, *The abc conjecture*, December 2026, Theorem A, effective
   \(abc\), [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).
2. M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner,
   *Extendability of continuous maps is undecidable*, Discrete & Computational
   Geometry 51 (2014), 24–66, especially the degree-two sphere-extension
   construction, [arXiv:1302.2370](https://arxiv.org/abs/1302.2370).
3. L. G. Valiant, *The complexity of enumeration and reliability problems*,
   SIAM Journal on Computing 8 (1979), 410–421, [doi:10.1137/0208032](https://doi.org/10.1137/0208032).
