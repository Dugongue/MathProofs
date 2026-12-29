# Waiting time to a split in a quadratic inverse tree

Use the hypotheses of [Simple prime divisors and the quadratic arboreal index](../ArborealIndex/ArborealIndex.md). Thus $\phi$ is a quadratic rational map over a number field $K$, the target $t\in\mathbf P^1(K)$ has $2^m$ distinct geometric inverse points at each depth $m$, and none of the four obstructions of [ProofAtlas 261](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) holds. In particular $t$ is not periodic, some critical point wanders, the two critical points never meet at equal positive times, and no nontrivial $K$-automorphism of $\phi$ fixes $t$.

The arithmetic hypothesis here is the classical interpretation of the GLn assertion [framesTower](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/Main.lean) specified in Section 1. We use it conditionally. In particular we need uniformity as the number field varies.

For a path $t=\beta_0,\beta_1,\ldots$ with $\phi(\beta_j)=\beta_{j-1}$ call step $j$ a **split** if $K(\beta_j)=K(\beta_{j-1})$. At any other step the degree doubles. Write $d_m=[K(\beta_m):K]$.

**Theorem.** There is a constant $C$ depending only on $\phi,K,t$ such that if the first split strictly after $m$ is at $m+g$, then
$$
g\le C\log(2+\log d_m).
\tag{1}
$$
This holds for every starting vertex and every path.

In consequence, either the arboreal image has finite index or there is a path with $s_n$ splits through depth $n$ satisfying
$$
s_n\ge \frac{n}{C\log(2+\log d_n)}-1,\qquad
d_n=2^{n-s_n}.
\tag{2}
$$
In particular the second case forces an infinite branch with degrees $\le 2^{n-cn/\log n}$ for some $c>0$ and all sufficiently large $n$. This leaves open the exclusion of such rapidly recurring splits.

## 1. A simultaneous radical estimate from one frame

First fix a number field $L$ and finite marked sets $S_i\subset\mathbf P^1(L)$ of sizes $r_i\ge3$ for $1\le i\le d$. Write $h$ for absolute logarithmic height and $N$ for the sum of $\log N\mathfrak p/[L : \mathbf Q]$ over primes where **at least one** $P_i$ reduces to a member of $S_i$. For every $\epsilon>0$, outside a proper closed subset of $(\mathbf P^1)^d$,
$$
N\ \ge\ \sum_i(r_i-2-\epsilon)h(P_i)-O(1).
\tag{R}
$$
All data except the points $P_i$ are fixed.

Here is the precise specialization. Change coordinates separately so each $S_i$ contains $0,\infty$. The change affects heights by bounded amounts and preserves counts away from finitely many primes. Use independent coordinates $x_i$ and all the additional coordinates $z_{ia}=x_i-a$ for finite nonzero marks $a\in S_i$. Put $z_{i0}=x_i$. Work off the marks. For each auxiliary coordinate impose
$$
f_a(x_i-z_{ia})=0,
$$
where $f_a\in\mathbf Z[X]$ is a minimal polynomial with denominators cleared. The Jacobian in the extra variables is diagonal with nonzero entries $-f_a'(a)$. In direction $s$ take the derivative of every coordinate in block $i$ to equal $\mathbf 1_{s=i}$. This gives exactly the required tangent vectors.

For reference the definitions are [FramesWith and FramesTower](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/FrameStatements.lean), [Tangent and tangentJac](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Statement.lean), [frameSum](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/WeakDiscriminant/Statement.lean), [Exceptional](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Bound.lean) and [threshold](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AllDegrees/Statement.lean).

Choose a fixed integer $g$ sufficiently large to admit all dimensions and polynomial bounds. Outside the zeros of a nonzero integer polynomial of bounded degree and coefficient size in the $x_i$, the asserted inequality allows a separate selection of one coordinate per block at each place $v$. The exceptional alternative gives only finitely many possible polynomials for fixed $g$, hence a proper closed exceptional set. The logarithmic Jacobian for our selection is $\prod_i z_{i,a_i(v)}^{-1}$. With place weights absorbed into the logarithms and all sums divided by $[L : \mathbf Q]$, the assertion reads
$$
\sum_{v,i}-\log|z_{i,a_i(v)}|_v-N_{\rm sel}
\ \le\ \frac1{g+1}\sum_{i,a} h(z_{ia})+O_{g,L}(1).
$$
The subtraction counts a finite prime once if any selected coordinate there is a nonunit. Thus $N_{\rm sel}\le N+O(1)$.

Select the smallest absolute value in each block. Summing the positive parts of $-\log|x_i-a|_v$ over finite marks and all places gives $(r_i-1)h(x_i)+O(1)$ by the product formula. Replacing the sum of positive parts at each place by their maximum costs $O(1)$ in total, since two different marks have bounded simultaneous proximity and have distinct reductions almost everywhere. The negative part of the selected logarithm sums to at most $h(x_i)$ since zero is a mark. Finally $\sum_a h(z_{ia})=(r_i-1)h(x_i)+O(1)$. Taking $(r_i-1)/(g+1)\le\epsilon$ gives (R).

In particular $d=1,2$ and $\epsilon=1$ give both height inputs of [the single-tree theorem](../ArborealIndex/ArborealIndex.md), including all critical orbit patterns treated there. Only a constant depending on the fixed field is used.

## 2. Moving the target

Fix a depth $k\ge2$ of auxiliary pullback and set $r=2^k$. Let $\beta=\beta_m$ range over all depth-$m$ inverse points. Put $L=K'(\beta,\phi^{-k}(\beta))$ with $K'/K$ a fixed finite extension containing the critical points and all the coordinate changes needed below. We may enlarge this fixed field at will. We have uniformly
$$
[L : \mathbf Q]\ll_k d_m,\quad
\log\operatorname{rd}(L)\ll_k 1+\log d_m,\quad
h(\beta)+\sum_{\alpha\in\phi^{-k}(\beta)}h(\alpha)\ll_k 1,
\tag{3}
$$
where $\operatorname{rd}$ denotes root discriminant.

Indeed $h(\phi(P))=2h(P)+O(1)$ bounds heights of all inverse points. Every successive field in a single path is obtained by adjoining a point of relative degree at most two and bounded height. A degree-two step from $F$ to $F(z)$ increases log root discriminant by $O(1+h(z))$. To see this, for each finite prime of $F$ scale the quadratic minimal polynomial locally to primitive integral coefficients $a,b,c$. Then $az$ satisfies a monic integral equation of discriminant $b^2-4ac$, bounding the local field discriminant exponent from above. The normalized sum of these discriminant bounds is at most twice the absolute projective height of the coefficients plus $O(1)$ by the product formula, and that height is at most $2h(z)+O(1)$ by expanding in the two conjugates. There are at most $\log_2 d_m$ degree-two steps over $K'$ up to $\beta$. Adjoining all the remaining points costs only boundedly many more steps for fixed $k$.

Let $P_n=\phi^n(c_1)$ be wandering. We will use either one block $x=P_{g-k}$ or two blocks $x=P_{g-k},y=Q_{g-k}$, where $Q_n=\phi^n(c_2)$ and the two critical orbits are disjoint and wandering with no nontrivial geometric automorphism of $\phi$. Write $x_i$ for these one or two coordinates. In both cases assume $m,g$ large.

Apply the frame assertion with independent variables $x_i$ and $\beta$. Add as auxiliary coordinates

* a primitive generator of $K'$ with its separable integer equation,
* one coordinate for each $\alpha\in\phi^{-k}(\beta)$ with equation $A(\alpha)-\beta B(\alpha)=0$ for $\phi^k=A/B$,
* all $z_{i\alpha}=x_i-\alpha$ with their defining linear equations.

Express coefficients in the fixed generator, clearing denominators. All equations are now fixed integral polynomials. The Jacobian in the additional variables is triangular with nonzero diagonal by separability and regularity of the inverse tree. All marked values and $\beta$ can be taken finite and nonzero for large $m$ since different inverse levels are disjoint. The wandering coordinates are eventually finite and avoid all these marks by regularity. Use the tangent directions obtained by implicit differentiation. In the independent directions other than $\beta$ the derivatives of every $\alpha$ vanish. Selecting one $z_{i\alpha}$ in each block and $\beta$ itself gives logarithmic Jacobian
$$
\beta^{-1}\prod_i z_{i\alpha_i}^{-1}.
$$
There is no contribution from derivatives of the $\alpha$ with respect to $\beta$, by expansion in the column for $\beta$.

Crucially the exceptional polynomials are in the independent variables only. Fix the size parameter of the frame inequality once and for all for the chosen $k$ and desired error. The degrees $[K'(\beta):K']$ tend uniformly to infinity with $m$ by Northcott's theorem, (3) and disjointness of levels. A bounded-degree polynomial relation in $(x_i,\beta)$ would therefore force all its coefficients as a polynomial in $\beta$ to vanish at $(x_i)$, which lie in $K'$. For one coordinate this is eventually impossible since the orbit wanders. For two this follows from [the orbit lemma in Section 2](../ArborealIndex/ArborealIndex.md). There are only finitely many exceptional polynomials, independent of $L$.

Select the smallest distance in each block at every place. For each block the sum of the positive parts before selection is $r h(x_i)+O_k(1)$. The loss on taking their maximum is bounded uniformly even though the marks move. Indeed the simultaneous positive proximity to $\alpha,\alpha'$ is bounded by $\log^+|\alpha-\alpha'|_v^{-1}$ plus the archimedean triangle-inequality constant, whose normalized sum is bounded by (3). Sum over pairs. The negative part after selection costs at most $h(x_i)+O_k(1)$ by comparison with any one mark. The logarithm from $\beta$ sums to zero.

The subtracted prime count is at most the union count of actual hits $\phi^k(x_i)\equiv\beta$, plus $\sum_i h(x_i)+O_k(1)$. Indeed primes of nonunit $\beta$ or poles of any mark have total normalized weight $O_k(1)$, while poles of $x_i$ cost at most $h(x_i)$. Outside these and bad reduction primes, nonunit differences imply the asserted hits. All counts here are over $L$. For upper bounds we may use determinant valuations of local primitive homogeneous columns, whose normalized sum for two distinct points is at most the sum of their heights plus $O(1)$ by the product formula.

Finally the sum of the heights of all frame coordinates is at most $(r+1)\sum_i h(x_i)+O_k(1)$. Take the size parameter large enough to make its contribution at most $\sum_i h(x_i)+O_k(1)$. For a fixed size parameter, the normalized field-dependent error in the assertion has the form
$$
B\big((1+\log [L : \mathbf Q])^B+\log\operatorname{rd}(L)\big)
$$
for a fixed $B$. Thus (3) gives the union estimate
$$
N_L\{\phi^k(x_i)\equiv\beta\text{ for some }i\}
\ \ge\ (r-3)\sum_i h(x_i)-O_k((1+\log d_m)^{B_k})
\tag{4}
$$
with a fixed exponent $B_k$. The dependence on $k$ is harmless because a single auxiliary depth will suffice.

## 3. A simple hit at one critical point only

Order the critical points so $H_1=\widehat h_\phi(c_1)>0$. If the two wandering orbits meet, arrange $P_n=Q_{n+s}$ eventually with a fixed $s>0$. Write $H_2=\widehat h_\phi(c_2)$, possibly zero. Then $h(P_n)=2^n H_1+O(1)$ and similarly for $Q_n$.

For $m,g$ sufficiently large we claim that
$$
2^g>C_k(1+\log d_m)^{B_k}
\tag{5}
$$
implies there is a prime of $L$ of good reduction outside any prescribed fixed set at which $P_g$ hits $\beta$ simply and $Q_g$ does not hit $\beta$. Here $k$ and then $C_k$ are chosen sufficiently large, depending only on the original data and the fixed exclusions.

In the two-block case let $a_{\mathfrak p},b_{\mathfrak p}$ be hit multiplicities for $P_g,Q_g$. The weighted sum of
$$
a_{\mathfrak p}+b_{\mathfrak p}-\mathbf 1_{a_{\mathfrak p}+b_{\mathfrak p}>0}
$$
is at most
$$
3\cdot 2^{g-k}(H_1+H_2)+O_k((1+\log d_m)^{B_k})
$$
by (4) and the individual height bounds. The union count minus the total weight with multiplicities for $Q_g$ already gives at least $2^g H_1$ minus the same error bound for hits at $P_g$ alone. Removing nonsimple hits costs at most one further such error. Choose $k$ so $6(H_1+H_2)/2^k<H_1/2$ and then take $C_k$ large. Deleting primes over a fixed finite set costs $O(1)$ in normalized distinct-prime weight.

In the one-block case the same argument omitting $Q_g$ gives a positive proportion of $2^g$ in simple hits at $P_g$. It suffices to discard simultaneous hits of bounded weight.

* If the other orbit is finite, its hits have bounded weight by (3) and regularity.
* If the wandering orbits meet, simultaneous hits imply $\phi^s(\beta)\equiv\beta$ away from bad reduction. These points are distinct by nonperiodicity of $t$, with bounded heights by (3).
* In the disjoint wandering case with a nontrivial geometric automorphism $M$, it is unique, descends to $K$ and exchanges the critical points by the orbit lemma cited above. A simultaneous hit forces $M(\beta)\equiv\beta$ outside a fixed finite set. These points again have bounded heights and are distinct since $M(t)\ne t$.

This proves the claim.

## 4. The product over parents

Suppose the first split after $m$ is at $m+g$. Up to relative depth $g-1$ the orbit over $K(\beta)$ of the chosen parent has size $2^{g-1}$ by the successive doublings. Thus all parents $\alpha\in\phi^{-(g-1)}(\beta)$ are conjugate over that field, and **both** children of every parent are defined over $K(\beta,\alpha)$.

Use a fixed coordinate change over $K'$ putting $c_1,c_2$ at $0,\infty$. In these coordinates $\phi(z)=U(z^2)$ with $U$ Möbius. Exclude the fixed bad primes of all changes and maps involved. Every $U^{-1}(\alpha)$ is nonzero and finite by regularity, and a square in $L(\alpha)$. The product
$$
\prod_{\alpha\in\phi^{-(g-1)}(\beta)} U^{-1}(\alpha)
\tag{6}
$$
is therefore a square in $L$ by taking norms orbit by orbit over $L$. This uses no irreducibility over the enlarged field.

Consider the degree $2^{g-1}$ binary form cutting out $\phi^{g-1}U(Z)=\beta$, obtained by taking the determinant of a homogeneous lift of the map against a column for $\beta$. Neither endpoint is a root. The ratio of its value at $0$ to its value at $\infty$ is (6) up to sign by the product of the roots. Locally choose good integral lifts for the maps and a primitive column for $\beta$. Iterating good lifts preserves primitivity on primitive columns. Since $\phi^{g-1}U(0)=P_g$ and $\phi^{g-1}U(\infty)=Q_g$, the valuation of the ratio is the difference of the two hit multiplicities. The prime from Section 3 gives valuation one, impossible for (6). No exclusion of earlier hits is needed.

It follows that (5) fails whenever $m,g$ are sufficiently large and a first split occurs. This gives (1) after taking logarithms. Small $g$ can be absorbed in the constant, as can bounded $m$. Indeed only finitely many vertices are involved for bounded $m$, and whenever a first split occurs after a given vertex its depth is the same on every path from that vertex by transitivity up to the preceding level.

## 5. The dichotomy

By (R) of Section 1 and [the single-tree theorem](../ArborealIndex/ArborealIndex.md), infinite index implies failure of eventual stability. In the tree of Galois orbits, every node has one or two children, and a two-child node corresponds precisely to a split step. Unbounded level sizes imply infinitely many such nodes. Starting at the root, at each step choose a child with infinitely many splitting descendants. This path splits infinitely often, since an endless tail of only single children would have no splitting descendants. Lift it to a path of points by equivariance of the parent map.

Apply (1) starting at the root and then immediately after each split through level $n$, including the bound to the first split beyond $n$. Since $d_m$ is nondecreasing, summing the bounds gives $n\le(s_n+1)C\log(2+\log d_n)$, which is (2) of the theorem.
