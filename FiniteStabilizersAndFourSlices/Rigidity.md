# The leading cause of failure of tensor rigidity

Fix $n,d$ with $d=3,n\ge5$, or $d=4,n\ge4$, or $d\ge5,n\ge3$. Put $N=n^{d-1}$. In a uniform order $d$ tensor of side $n$ over $\mathbf F_q$, the probability of zero or of a nontrivial geometric group scheme stabilizer of its line in $\mathrm{PGL}_n^d$ is

$$
d q^{-(N-n+1)}+O_{n,d}(q^{-(N-n+2)}).
$$

More precisely the closure of the exceptional concise locus has codimension at least $N-n+2$ over every algebraically closed field. Thus the leading terms come from the $d$ flattening rank defects. On the good locus the ordinary stabilizer is exactly the scalar tuples of product one. Each rational ordinary orbit there splits into $(q-1)\gcd(n,q-1)^{d-1}$ special-linear orbits.

## Jordan columns and incidence

Consider either a nonidentity projective group tuple fixing a line or a nonzero tuple in the Lie algebra stabilizing it. Lift to invertible matrices in the first case, arbitrary matrices modulo scalar addition in the second. The operator on tensors is the tensor product in the first case and the sum of the single-mode operators in the second. A stabilizer with neither type of witness is trivial since it has trivial geometric points and zero tangent space.

For a matrix list all column lengths of its Jordan partitions across eigenvalues in decreasing order, calling the resulting profile $c$. Its largest entry $g$ is the largest eigenspace dimension. Write $x=n-g$. The stratum in either projective quotient has dimension at most
$$
F(c)=n^2-\sum_i c_i^2+\#c-1\le 2nx-x^2=:F_x .
$$
Indeed the commuting algebra has dimension $\sum c_i^2$ by summing the minimum of block sizes over ordered pairs for each eigenvalue. Its units are open. Vary the distinct eigenvalues and discard one parameter by common scaling or translation. The number of eigenvalues is at most the number of columns.

For two factors the largest eigenspace dimension is at most the dot product of their sorted profiles, padded by zeros. For products, the eigenvector equation on rectangular matrices is an intertwining equation pairing eigenvalues $\lambda$ and $\rho/\lambda$ for desired eigenvalue $\rho$, using inverse transpose on one side. For sums the pairing is $\lambda$ and $\rho-\lambda$. The corresponding Jordan block sizes are unchanged. Summing the minima within each paired pair of partitions gives a dot product of columns, bounded by sorted pairing. This works in small characteristic. In particular adjoining a factor multiplies the preceding bound by at most its dimension. When only a cap $u$ on the largest column and total size $s$ are known, the list with as many $u$ entries as possible followed by the remainder maximizes the dot product against any decreasing nonnegative list by partial sums.

Sort the defects as $x\ge y\ge z\ge\cdots$. With a single positive defect the line equation forces the corresponding support into a proper eigenspace. For at least two, let $C$ be a lower bound on the codimension of each eigenspace of the resulting operator. The bad incidence image has codimension at least
$$
Q_0=C-\sum F(c).
$$
Indeed each fiber is a finite union of eigenspaces, and there are only finitely many Jordan patterns. Always $C\ge xN$. When $x,y\le n/2$ the first two columns estimate gives
$$
C\ge [n(x+y)-2xy]n^{d-2}.
$$
We prove $Q_0\ge N-n+2$.

## Bounds away from the two smallest cubes

For $d\ge4$ in the stated range use
$$
x=1:\quad 2(n-1)n^{d-2}-d(2n-1),\qquad
x\ge2:\quad 2N-d(4n-4)
$$
as lower bounds, since $xN-dF_x$ increases for $x\ge2$. Subtracting the target gives nonnegative quantities at $d=4,n\ge4$ and $d=5,n\ge3$, increasing thereafter since the exponential increments exceed the linear costs.

For cubes with $n\ge7$ the following lower bounds follow respectively from the pair estimate, the largest defect alone, the pair estimate and the largest defect alone.

| Case | Lower bound |
|---|---|
| $x=1$ | $2n^2-8n+3$ |
| $x=2,y=1$ | $2n^2-8n+6$ |
| $x=y=2$ | $4n(n-2)-12(n-1)$ |
| $x\ge3$ | $3n^2-18n+27$ |

All exceed or equal the target.

## Side six

The target is 32. For $x\ge4$ the bound $36x-3F_x$ is at least 48. For $x=3,z\le2$ use $108-54-20=34$. If all defects are three, either one profile differs from $(3,3)$ and pairing it with another gives at most 15, or all three have cost at most 19. The respective bounds are $126-81$ and $108-57$.

For $(x,y)=(2,2)$ or $(2,1)$ the pair estimate gives $96-60$ or $84-42$. For $(1,1,0)$ use $60-22$. For $(1,1,1)$ the first pair has largest column at most 26, hence the triple at most $5\cdot26+10=140$. This gives $216-140-33=43$.

## Side five

The target is 22. The costs for defects $1,2,3,4$ are bounded by $9,16,21,24$. Improve the costs of $(3,2)$ and $(2,2,1)$ to 13 and 18 respectively by the exact profile bound.

* $x=4$ gives $100-72$. If $x=3,y\le2$ use $75-21-32$. For $x=y=3,z\le2$ the first pair gives at most nine, so use $80-42-16$. For three defects of three, any profile $(2,1,1,1)$ gives a pair bound of seven and hence $90-63$. Otherwise use $80-54$.
* For $x=y=2$ with one of these two profiles $(3,1,1)$, the pair bound is eleven, giving $70-48$. If all three defects are two the pair may be chosen freely. If both selected profiles are $(3,2)$ and $z\le1$ use $60-26-9$. For three profiles $(3,2)$ the pair cap 13 gives triple cap $3\cdot13+2\cdot12=63$, hence $62-39$.
* For $x=2,y=1$ the pair cap 14 gives $55-16-9$ when $z=0$. When $z=1$ the triple cap is $4\cdot14+11=67$, giving $58-16-18$.
* For $x=y=1$ the pair cap 17 gives $40-18$ when $z=0$. When $z=1$ the triple cap is $4\cdot17+8=76$, giving $49-27$.

These estimates treat geometric and infinitesimal symmetries at once.

## Passage to finite fields

For fixed $n,d$ the incidence images have closures of uniformly bounded degree. Indeed take the group and Lie equations in matrix coordinates, distinguish a nonscalar entry or diagonal difference, and enforce inequalities such as invertibility by inverse variables on finitely many charts. For the concise locus likewise select nonzero flattening minors. The line condition uses an eigenvalue variable. These systems have bounded numbers of variables and degrees independently of characteristic. The affine Bézout inequality bounds the sum of component degrees, and linear projection to the tensor coordinates cannot increase this bound (slice the image generically and cut generic fibers down to points). A variety of dimension $s$ and degree $\delta$ has at most $\delta q^s$ rational points, componentwise by slicing at all field values of a nonconstant coordinate and inducting. This controls even symmetries defined only over extensions.

A given flattening drops rank with probability $1-\prod_{i=0}^{n-1}(1-q^{i-N})=q^{-(N-n+1)}(1+O_n(q^{-1}))$. Each nonzero deficient tensor is fixed by a nontrivial transvection fixing that support pointwise. For two modes the joint failure probability is at most
$$
\left(\frac{q^n-1}{q-1}\right)^2 q^{-(2n-1)n^{d-2}},
$$
by choosing annihilating covector lines. The two hyperplane constraints leave dimension $(n-1)^2n^{d-2}$. Inclusion-exclusion gives the claimed leading term. Finally the scalar stabilizer maps by determinants to the tuples of $n$-th powers of product one, of size $((q-1)/\gcd(n,q-1))^{d-1}$. Taking the index proves the splitting assertion.

The estimate is asymptotic in $q$ for fixed dimensions. It gives no explicit small-field constant. The orbit-splitting question is discussed in *Special-linear orbit splitting of almost all tensors*. For the degree bounds see J. Heintz, *Definability and fast quantifier elimination in algebraically closed fields*.
