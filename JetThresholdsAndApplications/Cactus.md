# Asymptotic cactus rank and all cactus dimensions for high powers of a polarization

Work over an algebraically closed field of characteristic zero. Let $X$ be a smooth integral projective variety of fixed dimension $r\ge2$. Let $L$ be very ample, $V_D=H^0(X,L^D)$ and $N=\dim V_D$. Use the complete embedding into $\mathbb P(V_D^*)$. The cactus rank of a point is the least length of a finite subscheme whose linear span contains it. Let $C_h$ be the closure of the points of cactus rank at most $h$, and define border cactus rank by membership in these closures.

**Theorem.** Put $b=2^{r-1}$ and $a=\max(r+1,b)$. Uniformly for integers $D\ge2$ and $h\ge1$,
$$
 0\le \min(N,ah)-(\dim C_h+1)
                 \le O_{X,L}(D^{r-1}\log(2D)).
$$
Both generic cactus rank and generic border cactus rank are
$$
                        N/a+O_{X,L}(D^{r-1}\log(2D)).
$$
For $r\ge3$ the same asymptotic holds for the **maximum** cactus rank. More precisely, there is a set of allowed support points independent of the target and every point has a scheme there of length at most $N/b+O_{X,L}(D^{r-1}\log(2D))$.

For $X=\mathbb P^r$, $L=\mathcal O(1)$ the logarithm can be omitted. In particular for $r\ge4$ the generic and maximum ranks are both asymptotic to $\binom{D+r}{r}/2^{r-1}$. The upper construction uses local duality as in [Bernardi and Ranestad](https://arxiv.org/abs/1110.2197). The lower bound uses [the punctual dimension theorem](Geometry36.md). We give details of how to pass from a local calculation to a global decomposition.

## 1. Upper bound on dimension

Any functional in a scheme span is induced by a functional on its finite algebra, trivializing the line bundle there. Quotienting that algebra by the radical of the multiplication pairing of the functional preserves the representation and gives a Gorenstein quotient. Thus only Gorenstein schemes of length at most $h$ are needed. For fixed length $l$ partitioned into $u$ local lengths, these have parameter dimension at most
$$
                  ru+(b-1)(l-u).
$$
Indeed each support point costs $r$ parameters, and smooth formal coordinates identify the punctual problem with that in affine space, since powers of the maximal ideal of exponent $l$ suffice. Equivalently use the fibre dimension bound over ordered distinct support points, then take disjoint unions. Adding at most $l$ parameters for a functional gives $bl+(r-b+1)u\le al$. The span images are constructible by the tautological bundles over the length strata, so closure preserves the bound. Constructibility also shows that the first $h$ giving a dense image is the generic rank as well as generic border rank.

## 2. A bound for missing Taylor coefficients

Let $W\subset V_D$ be any subspace. There is a constant $C$ independent of $W,D,m$ such that if
$$
                       \dim W>Cm D^{r-1},
$$
then $W$ surjects onto the Taylor coefficients of orders $0,\ldots,m-1$ at a general point.

First, no nonzero section of $L^D$ vanishes to order greater than $D L^r$ at a smooth point. Cut by $r-1$ general hyperplanes of $L$ through the point. The intersection is a curve smooth there, with no component contained in the divisor by proper intersection, and total intersection degree $D L^r$. The order cannot decrease on restriction.

Trivialize on a nonempty open with étale coordinates and their commuting derivations. Failure of generic surjectivity gives a nonzero relation
$$
               \sum_{|\alpha|<m} c_\alpha \partial^\alpha f=0
                       \qquad(f\in W)
$$
over the function field, since the Taylor entries differ from these derivatives only by factorials. Choose its largest index $\beta$ in graded lexicographic order. Take a point where the coefficients are regular and $c_\beta$ is a unit. Differentiating by any multi-index $\gamma$ solves for the derivative at $\beta+\gamma$ in terms of strictly smaller indices there, by the product rule and compatibility of the order with addition. Thus through order $D L^r$ only indices outside $\beta+\mathbb N^r$ are needed. Their number is at most $|\beta|(D L^r+1)^{r-1}$ by counting coordinate strips. These derivatives determine each section by the order bound, proving the claim.

## 3. Efficient local spans

Put $H_j=\binom{j+r-1}{r}$. A Taylor space of order $2t$ at a smooth point has dimension $S_t=H_{2t+1}$. Every element in the image of its dual is represented on a punctual scheme of length at most
$$
                   l_t=H_t+H_{t+1}
                    \le S_t/b+O_r((t+1)^{r-1}).
$$
Indeed take the radical quotient of the functional on the truncated local ring. In the multiplication pairing all monomials above degree $t$ pair only with degrees below $t$. Thus their rows span dimension at most $H_t$, and all other rows number $H_{t+1}$. This includes $t=0$. The estimate follows by expanding the binomials. The representing scheme may depend on the functional, even though its support is predetermined.

Collect independent Taylor spaces in the dual as follows. At each step $W$ is the annihilator of all the spaces collected so far, initially $V_D$. Let $w=\dim W$. While $w> 8 C D^{r-1}$, with $C\ge1$ as in §2, choose the largest positive odd $2t+1\le w/(2 C D^{r-1})$. At a fresh general point this adds $S_t$ independent dimensions by §2. Finish with independent individual point evaluations, possible because the embedding spans.

The sum of all lengths $l_t$ is at most $N/b+O_{X,L}(D^{r-1}\log(2D))$. The final individual evaluations cost $O(D^{r-1})$. In any dyadic range $w\in(M/2,M]$ the total dimension added at those steps is at most $M$, and the cost above dimension divided by $b$ is at most a constant times dimension divided by $t+1$, hence in total $O(D^{r-1})$ there. There are $O(\log(2D))$ ranges since $N=O(D^r)$.

The dual is therefore a direct sum of spaces on which every vector has the stated local cost, giving the maximum-rank upper bound by disjoint union. For intermediate $h$ take a maximal initial segment of the collection with total cost at most $h$. If any space remains, take at its point the largest smaller even Taylor order affordable with the residual budget, or nothing at zero budget. Independence persists. The unused budget is $O(D^{r-1})$ since $l_{t+1}-l_t=O_r((t+1)^{r-1})$ and $t=O_{X,L}(D)$. The total error bound still holds with this one partial step. Consequently the affine cone over $C_h$ contains a linear subspace of dimension at least $\min(N,bh)-O_{X,L}(D^{r-1}\log(2D))$.

For projective space one may start instead with the dual Taylor space of order $D$ at one point, which fills the dual. Use the bound for order $2\lceil D/2\rceil$ by extending a functional by zero on the extra monomials in affine coordinates. For intermediate budgets use smaller even orders at that point as above. There is just one rounding error of order $O_r(D^{r-1})$.

## 4. The ordinary secant contribution

The same argument of §2 applied with $m=2$ gives independent first-order Taylor spaces at successive general points until the remaining dimension is $O(D^{r-1})$. Each contributes $r+1$ dimensions. The image of the addition map on $h$ affine cone points has dimension at least the rank of its differential at any tuple of nonzero smooth points in characteristic zero. Its differential spans the sum of those first-order dual spaces, by varying each coefficient and point. Thus the affine secant cone contributes at least $\min(N,(r+1)h)-O(D^{r-1})$ dimensions. Using the remaining independent point evaluations also makes this differential surjective with at most $N/(r+1)+O(D^{r-1})$ points. This gives the generic upper bound when $r+1>b$. Together with §§1–3 this proves all assertions.

