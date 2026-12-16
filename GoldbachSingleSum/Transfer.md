# Transferring actual Goldbach witnesses from the digit children

Write $2t$ for the parent target. Fix an integer base $b\ge2$ and let the children be $2bt+2d$ for $0\le d<b$. Suppose a prime representation of **every** child is handed to us. How often does a small linear rule applied to these representations give a prime representation of the parent?

Choose $t$ uniformly among the integers in $[X,2X]$. For each digit independently choose a uniform ordered pair of primes
$$
(p_d,q_d),\qquad p_d+q_d=2bt+2d.
$$
If some child has no representation declare transfer unsuccessful. A menu is a fixed Boolean combination of linear integer comparisons and congruences of fixed moduli in $t$, the child coordinates and the proposed parent summand $p$. Write $\mathcal M$ for its accepted integers $2\le p\le 2t-2$. Success means that some $p\in\mathcal M$ and $2t-p$ are both prime.

**Theorem.** Uniformly for $0\le H\le 4X$,
$$
\Pr(\text{success and }|\mathcal M|\le H)
\ \ll_{b,\mathcal M}\ \frac H X+\frac1{\log X}. \tag{1}
$$
For a single rational affine proposal $p=F(t,p_0,\ldots,p_{b-1})$, the success probability is $O(1/\log^2 X)$ if the two parent forms are nonconstant and the entire list of child and parent forms has no two proportional as affine functions. Both logarithmic rates are sharp. The proposal $p=p_0$ has success probability $\asymp1/\log X$, and $p=p_0+2p_1$ has success probability $\asymp1/\log^2 X$.

Thus even on parents where **all** the prime representations in question exist, a uniformly sublinear menu fails for a fraction tending to one of the sampled inputs. For all but $o(X)$ parents it fails on a fraction $1-o(1)$ of their tuples, by Markov's inequality. This rules out a universal transfer by such a menu from arbitrary witnesses. The distinction between arbitrary and specially selected witnesses matters. The theorem places no restriction on a method that first searches through the child representations, or on a proof using other arithmetic data.

## Counting prime tuples in a box

Here is the upper sieve estimate needed for both the statement and sharpness. For fixed nonconstant integer affine forms $L_1,\ldots,L_k$ in $D$ variables, no two proportional as affine functions, count integer points in a box of side $O(X)$ where the forms are prime. We may intersect the box with a fixed number of half-spaces of fixed normals and varying intercepts. If the resulting volume is $V$, the count is
$$
\ll V/(\log X)^k+X^{D-1/2}. \tag{2}
$$
This also applies to rational forms after splitting the input into finitely many residue classes modulo a common denominator, keeping only classes where all values are integral and substituting the residue parametrization.

To prove (2), omit a fixed finite set of primes so that for each remaining prime $\ell$ the zero hyperplanes of the forms are genuine and distinct over $\mathbb F_\ell$. This is possible by the nonzero minors of the augmented coefficient vectors. Two such hyperplanes are disjoint or meet in codimension two. The fraction of forbidden residue vectors is therefore $g(\ell)=k/\ell+O(1/\ell^2)$, and we can assume $0<g(\ell)<1$. Extend multiplicatively on squarefree products. The count on the forbidden sets at all primes dividing $d\le X$ is
$$
Vg(d)+O(dX^{D-1}).
$$
Indeed tile the box by cubes of side $d$ using half-open boundaries. Each complete cube has the exact residue proportions by the Chinese remainder theorem and cubes cut by a boundary have total volume $O(dX^{D-1})$.

Take $Z=X^{1/20}$ and sieve by the retained primes at most $Z^\delta$ for a small fixed $\delta>0$. Points with a prime value at most $Z^\delta$ cost $O(Z^\delta X^{D-1})$ by fixing all coordinates except one with nonzero coefficient. Put $h(\ell)=g(\ell)/(1-g(\ell))$, extend multiplicatively, and use $G=\sum_{d\le Z}h(d)$ over squarefree products of the sieving primes. For the coefficients $\lambda_d$ supported on these $d$ solve
$$
\sum_{r\mid d}\lambda_d g(d)=\mu(r)h(r)/G .
$$
Inversion gives $\lambda_1=1$ and $|\lambda_d|\le h(d)/g(d)\ll d$ by omitting sufficiently many small primes. Square the sum of $\lambda_d$ over products of violated prime tests. This majorizes survival. The main term is $V/G$ since
$$
\sum_{d,e}\lambda_d\lambda_e g([d,e])
=\sum_r h(r)^{-1}\left(\sum_{r\mid d}\lambda_d g(d)\right)^2
=1/G,
$$
using $1/g((d,e))=\sum_{r\mid(d,e)}1/h(r)$. The total error is $O(Z^6X^{D-1})$.

In the full product $\prod_\ell(1+h(\ell))$ over the sieving primes, the mean of $\log d$ under its normalized terms is $\sum_\ell g(\ell)\log\ell\le k\delta\log Z+O(1)$ by [Mertens' estimates](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/). Choosing $\delta<1/(4k)$ leaves at least half the product in $G$ eventually. The product is $\asymp(\log X)^k$ by the same estimates. This proves (2).

## From tuples to probability

Put $L=\log X$ and $D=b+1$. Our independent variables are $t,p_0,\ldots,p_{b-1}$. The $2b$ child forms $p_d,2bt+2d-p_d$ have pairwise nonproportional linear parts. Let $U_t$ count the ordered tuples at parent $t$. For every fixed $A>0$ we have
$$
U_t\gg_b X^b/L^{2b}
$$
apart from $O_{A,b}(X/L^A)$ parents. Indeed the classical almost-all Goldbach estimate gives $\gg_b X/L^2$ ordered pairs at each child outside that many exceptions. See the weighted lower estimate in the [proof of Theorem 4.3, Bhowmik and Grimmelt](https://arxiv.org/pdf/2607.27282#page=17). Proper prime powers have negligible total weight $O_b(\sqrt X L^3)$, and each remaining representation costs $O_b(L^2)$ in the weighted count. Each child index is injective in $t$, so one can take the union of these exceptional sets. The same reasoning handles the parent.

Consequently for a tuple event with $T$ instances over the entire range the probability is
$$
\ll_{A,b} L^{-A}+T L^{2b}/X^D. \tag{3}
$$
For an affine proposal the two new forms are $F,2t-F$. Under the stronger hypothesis of the theorem, (2) applies with $k=2b+2$, proving the second rate.

In general at least one new form is nonconstant. If one nonconstant form is not proportional to a child form, (2) with $k=2b+1$ suffices. Otherwise each nonconstant form is a rational multiple of a child prime. If the multiplier differs from one, primality forces the child prime to be a fixed number or is impossible, costing at most $O(X^{D-1})$ tuples. Indeed a reduced nonintegral denominator must divide that prime, and a positive integer multiple greater than one is composite. In the remaining case a constant plus a child form cannot equal $2t$ identically. Nor can two child forms sum identically to $2t$, since cancellation of the free summand variable requires the two forms of the same digit, giving $2bt+2d$. This proves the general single-proposal estimate.

## Menus with comparisons and congruences

Substitute $q_d=2bt+2d-p_d$. Include cuts $2,2t-1$ and for each comparison involving $p$ include $\lfloor F\rfloor,\lfloor F\rfloor+1$, where $F$ is its rational affine boundary for $p$. On the integer points of each consecutive half-open cell all comparisons are constant. Membership therefore depends only on the residue of $p$ modulo a fixed common period $M$. On a successful input with $|\mathcal M|\le H$ the cell containing a successful $p$ has length at most $M(H+1)$, since a residue occurring in it is accepted throughout the cell.

Consider every possible pair of bounding cuts. If their linear parts differ, proximity of the cuts restricts the inputs to a slab of width $O(H+1)$ and volume $O((H+1)X^{D-1})$ in the ambient box. Apply (2) just to the child forms and then (3). The total probability for these finitely many pairs is $O((H+1)/X+L^{2b}/\sqrt X+L^{-2})$.

If their linear parts agree, the cell length is bounded by a constant independent of the inputs. Every candidate in such a cell is one of finitely many rational affine proposals. Indeed the fractional part of each rational affine cut on integer inputs has finitely many possibilities. The single-proposal bound now proves (1).

## Why the logarithmic rates cannot be improved

For $p=p_0$ add just the form $2t-p_0$ to the child forms, and put $k=2b+1$. For $p=p_0+2p_1$ add that form and its parent complement, and put $k=2b+2$. Each list has pairwise nonproportional linear parts, so is of finite complexity. Each list is locally admissible. Modulo two take every $p_d$ odd. Modulo any odd prime take $t=0$, $p_0=2$, $p_1=1$ and the other $p_d$ avoiding $0,2d$. All the required values are then units.

Restrict to $X\le t\le 2X$ and $X/10\le p_d\le X/5$ for all $d$. All required forms are positive of order $X$. By the finite-complexity prime tuples theorem of [Green and Tao, Main Theorem and Lemma 1.6](https://arxiv.org/pdf/math/0606088#page=8), with the completion described in [Green, Tao and Ziegler, Theorem 1.3 and the paragraph following it](https://arxiv.org/pdf/1009.3998#page=4), the count of successful tuples in this box is $\gg X^{b+1}/L^k$. The box has volume comparable to $X^{b+1}$ and the singular product is positive by admissibility and nonparallelism. As before prime powers can be discarded, now by fixing all but a coordinate with nonzero coefficient.

Write $S_t$ for the total successes at $t$. To account for uniform sampling of the parent first, use (2) again on the successful tuple together with a second arbitrary child tuple at the same $t$. The second tuple has its own $b$ free variables, so all $k+2b$ forms remain pairwise nonproportional. Thus
$$
\sum_t S_t U_t\ll X^{2b+1}/L^{k+2b},\qquad
\sum_{t:U_t>0}\frac{S_t}{U_t}
\ge \frac{(\sum_t S_t)^2}{\sum_t S_t U_t}
\gg \frac X{L^{k-2b}}.
$$
Dividing by the number of parents proves both lower bounds. In particular the $1/L$ term in (1) persists even with a single proposed summand.

## Engine check and scope

Run [s12.py](Programs.md) with the engine's graph, propagation and tensor modules on the Python import path. The finite test for base two uses the seven proposals
$$
x,\ y,\ \lfloor x/2\rfloor,\ \lfloor y/2\rfloor,\ x+2y,\ 2x+y,\ |x-y|+1,
$$
where $x,y$ are the two first child summands. At $t=24$ there are $84$ ordered witness tuples and exactly $12$ misses. One is $(13,61)$, coming from $96=13+83$ and $98=61+37$. The parent has $48=5+43$. This example is a missed transfer on a represented parent.

The graph solver counts the tuples failing all seven tests. In the corresponding binary table of hits each column is a tuple. The failure tensor of shape $178\times87\times683$ attains its flattening bound and the checker recovers the displayed missed tuple from a decomposition with reversed term order.

Even a successful universal transfer from two good children would only imply at least one bad child at every bad parent. The growth checker confirms that one such child allows a path at rate $8/5$, while two would force expansion beyond that rate. The arithmetic theorem rules out a family of ways to implement the first implication. It does not disprove the implication itself, prove the existence of bad parents, or rule out a propagation argument of a different kind.
