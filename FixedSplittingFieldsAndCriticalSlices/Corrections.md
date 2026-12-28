# The correction after the first three-mode tensor symmetries

Assume $n\ge6$, $d\ge3$, and take a uniform concise tensor of side $n$ over $\mathbf F_q$. Let $p_q$ be the probability that its line has a nontrivial geometric stabilizer scheme in $\mathrm{PGL}_n^d$. We use the incidence proof and notation of *Beyond the first symmetry stratum of concise tensors*. Set
$$
a=n-1,\quad b=n-2,\quad m=n^{d-3},\quad L=nm,\quad
E=(3n^2-6n+4)m,\quad D=E-6a,
$$
$$
P_j=1+q+\cdots+q^j,\qquad A=q^a P_a,\qquad S=(q^a-1)P_a .
$$
Keep the whole pair term
$$
B_q=\binom d2 P_a^2(P_{2n-2}-2P_{n-2})q^{-2aL}(1-q^{-L}).
$$

**Theorem.** For fixed $n,d$ in the indicated range,
$$
p_q=B_q+\binom d3 q^{-E}A^3
\begin{cases}
1+1/(q^3-q),& d=3,\\
1,&d\ge4,\ \operatorname{char}\ne2,\\
2+1/(q-1),&d\ge4,\ \operatorname{char}=2
\end{cases}
+O_{n,d}(q^{-D-b}).
$$
In particular the cube correction to this precision is the same in every characteristic. In higher orders at two an additive nilpotent family contributes at relative order $q^{-1}$. Its effect is not captured by counting geometric group elements alone.

## 1. Precision of the exclusions

We record the changes needed in the preceding incidence proof. A parameter loss of at least $b$ beyond $D$ is negligible throughout. We count affine tensors, with dimensions relative to the full tensor space. All exceptional estimates are geometric.

In the rank-one pair incidence the jointly projectivized data $XM_i=M_iY$ have equal trace and $X,Y$ nonzero of rank one. The rational parameter count is $P_a^2(P_{2n-2}-2P_{n-2})$. In either the matched splitting or the nilpotent normal form there is a free square of side $a$ per slice and a common scalar list of length $L$, which cannot be zero. The previous uniqueness and conciseness bounds cost at least
$$
(n-2)(L-1)-(n-1),\quad
(n-2)(n-1)m-(2n-3),\quad
(n-1)^3 n^{d-4}-2(n-1)
$$
respectively for an additional distinguished line in the pair, a contraction in an outside and a selected mode, or two outside modes. The last requires $d\ge4$. These bounds follow by evaluating a fixed covector on the free square, imposing rank at most one and allowing the covector to vary. Each is at least $D-2a(L-2)+b$. Thus the rational pair contribution is $B_q$ to the stated precision, including its zero-trace divisor.

Recall the Jordan column estimate for the remaining cases. With sorted defects $x\ge y\ge z\ge\cdots$ (side minus largest Jordan column), a profile of column lengths $c_i$ costs $n^2-\sum c_i^2\le f_x=x(2n-x-1)$ parameters. Semisimple eigenvalues only select a subset of blocks, and unipotent or nilpotent Jordan classes have fixed eigenvalues. The combined eigenspace cap of a pair is the sorted column dot product by the Jordan intertwiner formula. A bound on the largest column of an intermediate product can be iterated by filling columns to the cap and then taking the remainder. Each nontrivial stabilizer gives a semisimple, unipotent or additive nilpotent witness by taking Jordan parts.

The following checks raise the exclusion threshold to $D+b$.

* With $s$ active defects one the cap on those modes is $(n^s+(n-2)^s)/2$. After three modes each increase in $s$ gains $(n-2)^{s-1}n^{d-s}-2a\ge b$ in codimension after costs. A crossed two-mode matching likewise exceeds the threshold by the pair estimate.
* For $d\ge4$ and $x\ge3$ or $x=2$ respectively, the earlier excesses over $D$ are at least $(6n-4)m-df_3+6a$ and $(2n-4)m-df_2+6a$. Both are at least $b$ already for $d=4$ and increase thereafter.
* For cubes $x\ge4$ or $x=3,n\ge7$, the bounds above $2a(L-2)$ are $2n^2-18n+56$ and $n^2+8+y(n^2-10n+2)+2y^2$ for $1\le y\le3$. Each is at least $(n-2)^2-2a+b$. At $n=6,x=3,y\le2$ the baseline $108-24-36=48$ improves by six if the leader has profile $(3,3)$ and otherwise the pair cap is at most 17. At $x=y=3,n=6$ a defect-three profile other than $(3,3)$ paired with another defect three gives cap at most 15. Otherwise two such profiles and $z\le2$ cost at most 54 in total, as do three $(3,3)$.
* For cubes $x=y=2$, start at $4n(n-2)-3f_2$. Any defect-two profile $(n-2,1,1)$ paired with another defect two improves this by at least $n$. Two $(n-2,2)$ save four parameter dimensions, sufficient for $n\ge7$. At six the case $z\le1$ gives $96-32-10$ or better, and three $(4,2)$ give triple cap at most $4\cdot20+2\cdot16=112$. For $x=2,y=1$ the baseline is $D$. A leading $(n-2,1,1)$ saves $n$ by the pair bound. For $(n-2,2)$ save two parameters and either $f_1$ for $z=0$ or $n^2-6n+8$ by iterating the pair cap for $z=1$.
* For three active defects one, a semisimple eigenspace of maximum size consists of the all-hyperplane block and the three doubletons, where a doubleton uses two lines. Any smaller choice loses at least $a$ dimensions on the active modes. Indeed without the large block the total remaining dimension is $3a^2+3a+1$, and with it no singleton can appear and no triple line can coexist with a doubleton. The maximum uses sign ratios in odd characteristic and equal additive differences at two.

## 2. Triple fibers

For each of the three modes choose a hyperplane $H_i$ and vector $e_i$ projecting to a basis of its quotient. There are $A$ hyperplane and complementary line choices per mode. A nonzero square-zero rank-one map $X_i$ with kernel $H_i$ is specified by $X_i e_i=u_i\ne0$ in $H_i$, giving $S$ choices per mode. We consider one outside slice at a time, with $m$ independent slices. The all-hyperplane block is always free.

For a nilpotent additive witness use $\sum_i X_i$ acting in the separate modes. For a unipotent witness use $\bigotimes_i(I+X_i)-I$. In both cases the triple-line coefficient vanishes by the doubleton equations. The singleton equations on the doubleton vectors $v_i\in H_i$ are
$$
u_j\otimes v_k+v_j\otimes u_k=0\qquad(j\ne k).
$$
They force $v_i=t u_i$ with common $t$, zero in odd characteristic. If $B_i$ is the singleton coefficient in the two other hyperplanes, the remaining equation, with tensors placed in their named modes, is
$$
\sum_i u_i\otimes B_i=\epsilon\,t\,u_1\otimes u_2\otimes u_3,
$$
where $\epsilon=1$ for multiplicative witnesses at two and zero otherwise. This is the contribution of the three doubletons in the product expansion. The map on the left has rank $a^3-(a-1)^3$, by projecting each space modulo its line. Its kernel has dimension $3a-1$ and is precisely
$$
B_1=u_2h_3-h_2u_3,\qquad
B_2=h_1u_3-u_1h_3,\qquad
B_3=u_1h_2-h_1u_2 ,
$$
where juxtaposition denotes tensor product. This map from the three $h_i$ has kernel $h_i=c u_i$ and its image satisfies the equation, proving equality by dimension. At two the full slice dimension including $t$ is $a^3+3a$, the same as for even parity. For $t=0$ it is one less.

### Recovery estimates

For an active annihilating covector the contraction on the two other active modes has rank at most two in every outside slice. For $t\ne0$ this rank is two, since the two doubletons supply the line row and column and projecting the singleton equation modulo the other two $u$ lines makes the remaining corner zero. At $t=0$ it is two when each $h_i,u_i$ is independent, by the displayed presentation. Dependence costs $a-1=b$. For parity it suffices that each doubleton vector be nonzero in a chosen slice, whose failure costs $a$.

Any covector nonzero on an active hyperplane gives an arbitrary projected square of side $a$ in a fixed slice by the free block. The rank-at-most-two test costs $(n-3)^2-(n-1)\ge b$ even allowing the covector to vary. A competing triple involving an outside mode is excluded at this same cost by contracting that mode and projecting the other two proposed modes to their old hyperplanes where applicable. For discarded modes choose contractions nonzero on the old hyperplanes. The resulting free matrix has both sides at least $a$. A competing pair with an outside mode likewise requires rank at most one after keeping one further mode. Within the triple the distinguished contractions have rank two, excluding a pair. These arguments also exclude loss of conciseness at the required precision. When the outside list of $t$ is nonzero use any coordinate slice with $t\ne0$. A fixed finite collection of such charts suffices.

Thus the hyperplanes are intrinsic away from the bounded exceptions. For parity a change $e_i\mapsto e_i+h_i$ must preserve zero singletons. With doubletons $v_i$ this says $h_j v_k+v_j h_k=0$ on each slice. In odd characteristic this forces zero, and at two it forces common scalar multiples on each slice. For $m>1$ two fixed slices suffice generically since proportionality in a mode costs $a-1$. For $m=1$ at two the complement choices form an affine line defined over the base field at rational points: the equations are linear after choosing rational complements to the intrinsic hyperplanes.

## 3. Higher orders

For $m>1$ the condition that every $t$ vanish loses $m\ge n$ fiber dimensions. Thus in odd characteristic only parity survives, with contribution $q^{-E}A^3$ per triple.

At two, for nonzero list $t$ the doubletons recover the tuple $u_i$ up to common scaling. The left side of the singleton equation evaluated using the observed $v_i$ on a slice with $t\ne0$ is zero for additive witnesses and nonzero for multiplicative ones. This distinction is independent of complements since shifting them adds each correction twice. For a multiplicative witness rescaling all $u_i$ by $c$ rescales $t$ inversely, so the two sides scale by $c$ and $c^2$. The actual scale is unique. For an additive witness the full common scaling remains free. The rational counts of parameters are therefore $S^3$ and $S^3/(q-1)$ respectively. Indeed the intrinsic projective tuple of additive maps descends by Frobenius and a rational line has $q-1$ nonzero rational vectors.

An additive witness can also have a parity presentation only when the entire list of singleton triples is proportional to the list $t$, because the same complement change acts in all slices and the doubletons are $t u_i$. This costs $(m-1)(3a-1)$ dimensions in the independent kernel parameters. Parity and multiplicative witnesses are disjoint on the nonzero chart by the same complement-invariant test. Adding the three contributions gives $q^{-E}(A^3+S^3+S^3/(q-1))$. Replacing $S$ by $A$ incurs only relative order $q^{-a}$ since $S/A=1-q^{-a}$.

## 4. Cubes

For $t=0$ the singleton presentation gives a further symmetry in every characteristic. On the open where all $h_i,u_i$ are independent, every tuple $x_i\in H_i$ satisfying $\sum x_i\otimes B_i=0$ lies in the three planes spanned by $u_i,h_i$: project one mode modulo its plane and use $B_i\ne0$. Comparing the coefficients of the basis tensors in those planes then gives
$$
x_i=c u_i+e h_i
$$
with the same two scalars in every mode. Conversely both displayed directions solve the equation. Every nonzero solution has three nonzero components. Thus the stabilizer contains a two-dimensional additive group, since terms with two increments vanish on the singleton and all-hyperplane blocks. The recovered hyperplanes descend at rational points, and after any rational choice of complements this solution plane is defined by rational linear equations. It has exactly $q^2-1$ nonzero rational vectors. The contribution is therefore
$$
q^{-E}\frac{S^3 q^{-1}}{q^2-1}.
$$
The extra $q^{-1}$ is the lost fiber dimension. A parity presentation would have zero doubletons and hence zero singletons after any shift, impossible on this open.

At two, with $t\ne0$ an additive witness gives precisely a parity presentation. Use shifts $h_i/t$ from the singleton presentation to kill all singleton blocks. Conversely with all doubletons nonzero a parity presentation gives an additive witness by taking the doubletons as the $u_i$. By the affine line of complements its rational contribution is $q^{-E}A^3/q$. The multiplicative contribution is $q^{-E}S^3(1-1/q)$ since the scale is recovered. In odd characteristic the parity contribution is simply $q^{-E}A^3$. Again replacing $S$ by $A$ to the stated precision gives the common cube formula.

All counts above use unique geometric data or the explicitly descended affine or linear fibers. Omitted loci in the parameter spaces and their images have bounded degrees for fixed format by the same affine chart, Bézout and projection argument as in *Beyond the first symmetry stratum of concise tensors*. In particular losses of $b$ dimensions cost $O_{n,d}(q^{-D-b})$ even for nonrational parameters with rational image. The flattening rank bound makes conditioning on conciseness a relative correction $O(q^{-(n^{d-1}-n+1)})$ to the unconditioned concise count, within the error here. This proves the formula.

The analysis keeps nilpotent directions instead of replacing the symmetry space by its semisimple part. It uses no subrank or border subrank comparison.
