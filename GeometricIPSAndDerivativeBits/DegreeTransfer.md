# From derivative rank to exact geometric IPS degree

Start with [Huang's cube example](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/grochow-1404.3820-geometric-ips/COUNTEREXAMPLE.md) and allow the Boolean residuals to interact via a matrix. Over any field of characteristic two let $M$ be a nonzero $N$ by $N$ binary matrix of rank $r$ over $\mathbb F_2$. Use
$$
 y_i=x_i^2-x_i,\qquad z=1+x^{\mathsf T}M y .
$$
A geometric proof is a polynomial of the outputs that is zero at the origin and identically one on the image. A normalized annihilator is one minus such a proof. All identities are formal.

**Exact law.** The minimum $z$-degree is $2^r$ and the minimum total degree is $3\cdot2^{r-1}$. Both minima are attained simultaneously by a circuit of size polynomial in $N$, without a degree cap. An ordinary IPS certificate has degree at most two by subtracting $x^{\mathsf T}M y$ from $z$.

**Complexity consequence.** Given a binary matrix by a circuit on row and column addresses, the predicate that the minimum total degree is $1$ modulo five is PSPACE-complete under logspace many-one reductions. Hardness holds for symmetric, totally unimodular integer matrices, arising from middle derivative matrices. In fact the degree residues on the hard instances are exactly $1$ and $4$. The input is succinct. For an explicit matrix the degree residue follows by ordinary matrix rank.

## 1. Orbit size

In the rational function field in the independent $x_i$ the $y_i$ are algebraically independent: the extension over their field is algebraic of degree at most $2^N$. The $2^N$ independent translations $x\mapsto x+e$, $e\in\mathbb F_2^N$, fix all $y_i$. They move $z$ by $e^{\mathsf T}M y$, a space $W$ of exactly $2^r$ distinct linear forms. Thus any nonzero annihilator in the output ring must have $z$-degree at least $2^r$, by applying the translations to its identity and counting roots.

Choose an $\mathbb F_2$-basis $b_1,\ldots,b_r$ of $W$. Starting at $L_0(T)=T$, put
$$
 L_j(T)=L_{j-1}(T)^2+L_{j-1}(b_j)L_{j-1}(T).
$$
Induction by splitting into two cosets shows $L_r(T)=\prod_{w\in W}(T+w)$. It is additive. Write $L_r(T)=\sum_{k=0}^r a_k T^{2^k}$ and $c_i=(My)_i$. The monic polynomial
$$
 Q(y,z)=L_r(z-1)-\sum_{i=1}^N\sum_{k=0}^r
          a_k c_i^{2^k}\sum_{j<k}y_i^{2^j}
$$
vanishes on the image, since $x_i^{2^k}=x_i+\sum_{j<k}y_i^{2^j}$ and every $L_r(c_i)$ is zero. It has value one at the origin. The coefficient recursion and stored powers give polynomial size. By monic division and the lower bound on $z$-degree, **every** annihilator in the polynomial ring is a multiple of $Q$.

## 2. Total degree without cancellation

The coefficient $a_k$ is homogeneous of degree $2^r-2^k$ when nonzero. The unique possible highest part in the displayed sum comes from $k=r,j=r-1$ and is
$$
 \sum_i c_i^{2^r}y_i^{2^{r-1}}
 =\left(\sum_i c_i^2 y_i\right)^{2^{r-1}} .
$$
It is nonzero because the monomials $y_i y_j^2$ for ordered pairs $(i,j)$ are distinct and $M\ne0$. Its degree exceeds the degree $2^r$ of $L_r(z-1)$. Degrees of nonzero polynomials add under multiplication, proving both minima. If $M=0$ separately, the minimum is one since $z=1$.

## 3. Single-residue hardness

For the matrix $M$ take the middle derivative matrix of $F$ in [the fixed-bit construction](RankBits.md), extending by zero rows and columns to index all subsets by their bit strings. It is symmetric. On input two subset masks a polynomial-size Boolean circuit checks their sizes, disjointness and membership of their union in the monomial list. The circuit can be generated in logspace by indexing the list and standard counting gates. Its rank $r$ is positive and satisfies
$$
 r\equiv 2\chi \pmod4
$$
over every field, where $\chi$ is the original acceptance bit. As two has order four modulo five, $3\cdot2^{r-1}$ is $4$ modulo five on rejection and $1$ on acceptance. This is a single instance, with no postprocessing of a large rank output. Conversely the polynomial-space implicit rank algorithm in [RankBits, §5](RankBits.md) applies directly to a matrix supplied by a Boolean circuit, and its rank has polynomial bit length. This gives membership even without the derivative promise.

## 4. An algebra interpretation

For any of the multilinear forms $f$ in the reduction, take the polynomial ring in commuting formal differential operators modulo the annihilator of $f$. Its degree-$j$ dimension is $h_j(f)$ by the first isomorphism theorem. This is a graded Artin Gorenstein algebra in every characteristic here. Operator squares kill $f$ and the top degree is one-dimensional. For any nonzero homogeneous class some monomial survives in its action on $f$. Differentiating by exactly that monomial gives a nonzero scalar, proving perfect pairing with the complementary degree. Thus the same construction reads the geometric proof degree from the middle Hilbert value of this algebra, and the fixed-bit results apply also to its length when the defining form is the input.
