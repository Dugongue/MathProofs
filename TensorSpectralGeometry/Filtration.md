# A boundary face of the asymptotic spectrum

Let $E_{ij}(d)$ be a size-$d$ identity matrix on the indicated parties, with a scalar at the remaining party. We study all spectral points $F$ with $F(E_{12}(2))=2$. The [guide](README.md) states the spectral and rectangular inputs. No algebraic closedness assumption is made.

For a nonzero three-tensor $T$, take the space $\mathcal M$ of matrices obtained by contracting its third leg. Regard them as maps $B\to A$, after dualizing the second leg. Use local supports, so the common kernel is zero and the images span $A$. For $U\subseteq B$ write $\mathcal M U$ for the span of its images. A matrix space of dimensions $(a,b)=(\dim A,\dim B)$ is called semistable here when $\dim\mathcal M U\ge(a/b)\dim U$ for all $U$.

## 7. A multiplicative filtration and a continuous family of spectral points

**Theorem.** In the domain take the largest nonzero subspace minimizing $\dim\mathcal M U/\dim U$, pair it with its image span, pass to the quotient and repeat. Let $(a_i,b_i)$ be the successive image and domain dimensions. For every $0\le\lambda\le1$ the function

$$
Z_\lambda(T)=\sum_i a_i^\lambda b_i^{1-\lambda},\qquad Z_\lambda(0)=0
$$

is a tensor spectral point. Its endpoints are the second and first flattening ranks respectively.

**Proof.** The image dimension is submodular by inclusion of the image of an intersection in the intersection of images. Subtracting the minimum slope times dimension shows that sums of minimizers are minimizers. Hence the largest exists and is unique. Every successive slope is strictly greater than its predecessor, since a smaller or equal quotient slope would contradict minimality or maximality on the preimage. They are positive and finite, and each diagonal quotient is semistable. In adapted bases all matrices have blocks only at row and column pairs $i\le j$.

For $s>0$ define

$$
g_T(s)=\min_{U\subseteq B}(\dim\mathcal M U+s\,\operatorname{codim}_B U).
$$

For any upper triangular filtration with semistable diagonal blocks and nondecreasing slopes, one has $g_T(s)=\sum_i\min(a_i,sb_i)$. Indeed intersect $U$ with the domain flag and take successive dimensions $u_i$. The corresponding image flag gains at least $(a_i/b_i)u_i$ at step $i$ by projecting the images of the intersection to that row quotient. Minimizing the resulting linear bound gives the formula. A prefix of all blocks of slope at most $s$ realizes it. This also proves semistability for triangular extensions of a common slope, even with shared matrix parameters.

The function $g$ cannot increase under restriction. Taking a subspace of matrices or applying a map on outputs only reduces image dimensions. Precomposing by a map on inputs uses the inverse image of $U$, whose codimension cannot exceed the old one. Redundant ambient coordinates make no difference by restriction both ways.

Semistability tensorizes. A space tensored with an identity keeps its expansion bound by the common-slope flag argument on copies. Apply first the expansion for $\mathcal M\otimes I$ and then for $I\otimes\mathcal N$. The resulting span is exactly the span under $\mathcal M\otimes\mathcal N$, so expansion ratios multiply. In grouped tensor products the contraction space is the span of these products, since decomposable covectors span. Order the block pairs by product slope. A nonzero block requires weak increase in both indices, so this is a triangular filtration with semistable diagonal pieces. Direct sums similarly merge the two lists of slopes.

For $0<\lambda<1$ direct integration gives

$$
Z_\lambda(T)=\lambda(1-\lambda)\int_0^\infty g_T(s)s^{\lambda-2}\,ds .
$$

Thus any such ordered filtration gives the same value and restriction is monotone. The merged and product lists respectively give additivity and multiplicativity. The scalar unit has value one. The endpoints follow directly from the dimensions. $\square$

## 8. Exact assisted identity extraction, with a polynomial finite-power loss

**Theorem.** Write $Q_{12}(T)$ for the largest $q$ with $E_{12}(q)$ a restriction of $T$. For $L=\min_{\lambda\in[0,1]}Z_\lambda(T)$ there is a constant $C_T$ with

$$
L^k/(k+1)^{C_T}\le Q_{12}(T^{\boxtimes k})\le L^k
\qquad(k\ge1).
$$

In particular a single filtration determines the exact exponential rate.

**Proof.** Extraction is the maximum matrix rank in the contraction space, since the third output is one-dimensional and either remaining leg may change bases. Each $Z_\lambda$ gives the upper bound since on an identity its value is the size.

Over an infinite field choose a matrix of maximum rank $r$ and adapt bases to put an identity in its upper corner and zeros elsewhere. Every matrix vanishes in the complementary bottom-right block. Otherwise a minor of size $r+1$ in a linear perturbation has nonzero linear coefficient. Thus the kernel of the chosen matrix has collective image dimension at most $r$, proving $g_T(1)\le2r$. The same proof works over a field larger than the smaller matrix dimension, by the degree bound for the minor.

For a finite field pass to a finite extension larger than the smaller dimension at power $k$. Its degree is $O_T(k+1)$. The filtration can be used unchanged. Indeed over an algebraic closure the unique largest minimizing domain subspace is Frobenius invariant, hence descends by uniqueness of its reduced echelon matrix. Dimension of images commutes with extension for descended spaces. This proves agreement of the minima and the largest minimizers, and repeats on quotients. The same holds in intermediate fields. A contraction over the extension expands in a field basis into at most the extension degree many base-field contractions. Rank subadditivity loses at most that factor on returning to the base field.

By Theorem 7 the value $g_{T^{\boxtimes k}}(1)$ is the sum over length-$k$ words of the minimum of the two dimension products. Grouping words by empirical distribution $p$ gives the exponential objective

$$
H(p)+\min\left(\sum_i p_i\log a_i,\ \sum_i p_i\log b_i\right).
$$

Its maximum is $\log L$. To see this directly, for each $\lambda$ replace the minimum by the weighted average. Entropy maximization gives the log of $Z_\lambda$, with maximizing probabilities proportional to $a_i^\lambda b_i^{1-\lambda}$. At a minimizing interior $\lambda$ the derivative of $\log Z_\lambda$ is zero, so the two averages coincide. At zero its right derivative is nonnegative, making the $b$ average smaller or equal. At one the left derivative is nonpositive, making the $a$ average smaller or equal. Thus the upper bound is attained in every case.

Round these fixed positive maximizing probabilities to counts totaling $k$ with bounded errors. For large $k$ the objective changes by $O_T(1/k)$ since all coordinates stay away from zero. The multinomial coefficient is at least $\exp(kH(p))/(k+1)^{\#\text{blocks}}$ for each type, by the usual type bound. This supplies a polynomial-loss lower bound from one type alone. Combine with the rank comparison and absorb finitely many small powers into $C_T$. $\square$

## 9. Complete classification on the face maximizing one identity

**Theorem.** The spectral points giving $E_{12}(2)$ its full value two are exactly $Z_\lambda$, with unique parameter $\lambda\in[0,1]$.

**Proof.** On each edge the values are $d^{\alpha_{ij}}$ for some $\alpha_{ij}\in[0,1]$, by monotonicity and multiplicativity, comparing powers to consecutive powers of two. Write $\alpha_{12}=1$, $\alpha_{13}=\lambda$ and $\alpha_{23}=\mu$. Two incident identities of size $d$ restrict to a diagonal of size $d$ by keeping equal labels at the middle vertex. Hence $\lambda+\mu\ge1$. A network with edge logarithms proportional to $(1-t/2,t/2,t/2)$ has local log dimensions proportional to $(1,1,t)$. For rational $0<t\le1$ realize these as integer binary capacities after common scaling. The rectangular bound gives

$$
1+\tfrac t2(\lambda+\mu-1)\le 2/\sqrt{4-t^2}.
$$

The right side has derivative zero at zero, so $\lambda+\mu=1$.

For a tensor of ambient dimensions $a,b,c$, multiply by $E_{13}(b)$ and $E_{23}(a)$ to balance its first two dimensions at $ab$. Multiply further by $E_{12}(D)$. The first dimensions are $abD,abD$ and the third is $abc$. As $D$ grows, the rectangular estimate bounds its log value by $\log(abD)+o(1)$, since the third log is fixed and the preceding smooth bound is quadratic at zero. Subtracting the known factors proves

$$
F(T)\le a^\lambda b^{1-\lambda}.
$$

On a semistable matrix space equality holds. The balanced product before adjoining $D$ is square semistable by Theorem 7, since the two auxiliary identities give full rectangular contraction spaces in the corresponding directions. Theorem 8 extracts $12$ identities at rate $ab$ there. Monotonicity and multiplicativity force value at least $ab$ for the balanced product. Dividing by the auxiliary values gives equality.

Finally split the row and column alphabets of $T^{\boxtimes k}$ by their filtration types $p,q$. There are polynomially many pairs. A nonzero pair has a coupling on $i\le j$ from some contributing word. Its log value divided by $k$ is at most

$$
\lambda\left(H(p)+\sum_i p_i\log a_i\right)
+(1-\lambda)\left(H(q)+\sum_i q_i\log b_i\right)
$$

by the ambient estimate and the multinomial upper bound. With $w_i=a_i^\lambda b_i^{1-\lambda}$, this equals the weighted average of $H(p)+\sum p_i\log w_i$ and $H(q)+\sum q_i\log w_i$, plus

$$
\lambda(1-\lambda)\sum_i(p_i-q_i)\log(a_i/b_i).
$$

The correction is nonpositive by increasing slopes and the coupling. Each entropy expression is at most $\log\sum w_i$. Subadditivity over type pairs followed by roots proves $F(T)\le Z_\lambda(T)$.

For matching types $p=q$, triangularity forces matching letters at every position since their index sums agree. The remaining block is diagonal in words, with semistable product blocks of equal slope. Even though the third leg is shared, the flag argument in Theorem 7 proves semistability of this restriction. Its value is exactly the type multiplicity times the product of the corresponding $w_i$. Summing these numbers over types gives $(\sum_i w_i)^k$, so one restriction reaches this up to a polynomial factor. Take roots. Finally $Z_\lambda(E_{13}(2))=2^\lambda$ proves uniqueness. $\square$
