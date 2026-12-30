# Removing the grading restriction for generalized jet dimensions

In [Mustaţă, *The dimension of jet schemes of singular varieties*, §5, p. 18, footnote 4](https://arxiv.org/pdf/1404.7731#page=18), the invariant $\gamma(X)$ is defined by taking the supremum of $\dim J_A(X)/\dim_k A$ over graded finite local algebras of embedding dimension at most two. The [published ICM version, pp. 688–689](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM2014.2/ICM2014.2.pdf#page=705) makes the same observation in footnote 4 at the definition of this invariant. Here we show that removing the grading restriction does not change the invariant. This addresses that mathematical question without asserting priority. In fact, at fixed length and fixed Hilbert function a monomial algebra attains the largest dimension among all local algebras in question.

## Filtration comparison

Work over an algebraically closed field $k$. For any finite-type $k$-scheme $X$, write $\pi_A:J_A(X)\to X$ for the centre map on the scheme representing maps from $\operatorname{Spec} A$ to $X$. Let $A$ have maximal ideal $\mathfrak m$ and residue field $k$. For every locally closed $Z\subseteq X$,
$$
 \dim\pi_A^{-1}(Z)\ \le\ \dim\pi_{\operatorname{gr}_{\mathfrak m} A}^{-1}(Z).
$$

Take a basis $e_i$ adapted to the maximal ideal filtration, with $e_0=1$ and weights $w_i$ equal to the respective filtration orders. If $e_i e_j=\sum c_{ijh}e_h$ then $c_{ijh}\ne0$ implies $w_h\ge w_i+w_j$. Over $k[t]$ use the multiplication with coefficients
$$
 c_{ijh}t^{w_h-w_i-w_j}
$$
on the nonzero terms. Over $t\ne0$ the map from $A$ to this family multiplying $e_i$ by $t^{w_i}$ is an isomorphism, so the multiplication is associative everywhere by polynomial identity. The special algebra is the associated graded one.

Locally on $X$ form the corresponding family of generalized jets by substituting universal elements in affine equations and equating coefficients. Over $t\ne0$ it is the product of $J_A(X)$ with the punctured line under this **positive** scaling. Restrict to centres in $Z$. Every closed point over $t=1$ extends along the scaling to $t=0$, since its coefficients are multiplied by nonnegative powers and its centre is unchanged. Thus the closure of the product of any irreducible component with the punctured line meets the special fibre, even though the jet family need not be proper. Cutting that closure by $t=0$ gives dimension at least the original component dimension by the principal ideal theorem. Taking maxima on affine charts proves the assertion.

## Monomial comparison

Now write the standard graded algebra $\operatorname{gr}_{\mathfrak m}A$ as a quotient of a polynomial ring on $r=\dim\mathfrak m/\mathfrak m^2$ variables by a homogeneous ideal. Choose the standard monomials for graded lexicographic order. In the basis of these monomials, products that require reduction are linear combinations of strictly smaller monomials of the same degree. Choose positive integer weights on the variables so that, among the finitely many degrees occurring, **smaller** monomials of the same degree have strictly **larger** weight. For example realize lexicographic comparison by a sufficiently large radix, negate those variable weights and then add a common sufficiently large constant.

The preceding scaling applies again. At zero only standard products survive, yielding the quotient by the initial monomial ideal. Thus this second comparison preserves length, embedding dimension and the entire maximal ideal Hilbert function. Only finitely many monomial ideals have prescribed finite colength in a fixed polynomial ring, since their standard monomials have degree smaller than that colength. This proves the maximum assertion and proves the equality of graded, unrestricted and monomial suprema for $\gamma(X)$, or for the analogous invariant with any fixed bound on embedding dimension.

For a locally complete intersection variety in characteristic zero we may also remove the grading condition in [Mustaţă, Proposition 5.4(ii)](https://arxiv.org/pdf/1404.7731#page=18). Indeed apply the comparison to $X$ and to its singular locus as the set of centres. The pure-dimension and irreducibility criteria are respectively that the total dimension equals the expected value and that the dimension above the singular locus is strictly smaller than that value, by Proposition 4.14 there. The expected dimension depends only on the length. Both tests therefore pass from the graded case to every finite local algebra of the specified embedding dimension bound.

## Many tangent iterations

There is a separate universal limiting statement if one drops the embedding dimension bound altogether but insists on iterating only ordinary first jets. Put $A_j=k[t_1,\ldots,t_j]/(t_1^2,\ldots,t_j^2)$. For a closed point $x\in X$ with tangent dimension $e$,
$$
 \lim_{j\to\infty}2^{-j}\dim\pi_{A_j}^{-1}(x)=e.
$$
For the upper bound use a presentation of the completed local ring on $e$ variables, with all images in the maximal ideal of $A_j$. For the lower bound write the defining ideal in that presentation with $c$ generators, all of order at least two. Require the variable images to lie in $\mathfrak m_{A_j}^{a}$ for $a=\lceil j/3\rceil$. The equations then have values in $\mathfrak m_{A_j}^{2a}$. Their common zero locus contains zero and has dimension at least
$$
 e\dim_k\mathfrak m_{A_j}^a-c\dim_k\mathfrak m_{A_j}^{2a}.
$$
After division by $2^j$ the two vector space dimensions have limits one and zero respectively by the binomial concentration of the degrees of squarefree monomials. This proves the limit. The fibre dimension bound and taking a point of maximal tangent dimension give the same global limit with $e$ replaced by $\max_x\dim T_xX$.

In particular for an integral variety over $k$, smoothness is equivalent to irreducibility of every iterated tangent scheme. For a singular point, already the fibre eventually exceeds the dimension $2^j\dim X$ of the open over the smooth locus. This refines the unrestricted iteration obstruction of [Mustaţă, Remark 5.6](https://arxiv.org/pdf/1404.7731#page=19) by allowing only first jets and computing the limiting dimensions.
