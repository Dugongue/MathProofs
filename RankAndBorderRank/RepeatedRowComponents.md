# Exponential quadratic-deviation sums on near-Boolean homogeneous schemes

Let $K$ be algebraically closed, let $n\ge6$, and retain the $nk$ row factors of the external permanent power $P_n^{\otimes k}$. In each copy distinguish the anchor coordinate $e_1^*$ and choose $d_0=n-3$ distinct non-anchor coordinate covectors in distinct rows. Put $D=k(n-1)$ and $d=kd_0$. Write $v_i$ for a chosen covector's value in a unit row chart and $u_i$ for the value of any linear covector in the same chart and row. For an evaluator $\phi$ and an element $g$ in its coordinate algebra, write $q_\phi(g)$ for the rank of $(a,b)\mapsto\phi(gab)$.

**Theorem.** There are standard-graded punctual inclusion-minimal Gorenstein apolar schemes of length

$$
r=2^D+(n^2-4)^k-2
$$

such that every choice of the specified coordinate contractions, row charts and row-linear corrections satisfies

$$
\frac{1}{r}\sum_{H\subseteq[d]}q_\phi\left(\prod_{i\in H}(v_i^2-u_i)\right)
\ \ge\frac{(n/4)^k}{1+((n^2-4)/2^{n-1})^k}.
$$

The bound holds for every evaluating functional. For $n\ge7$ the length ratio $r/2^D$ tends to one at fixed $n$.

## Construction

For each copy use the graded algebra

$$
G_b=K[t]/(t^{n-2})\otimes\left(K\cdot1\oplus\bigoplus_{r=1}^nK\epsilon_r\oplus Kz\right),
\quad \epsilon_r\epsilon_s=[r=s]z,\quad \epsilon_rz=z^2=0.
$$

Here $t$ and the $\epsilon_r$ have degree one and $z$ has degree two. The tensor product of the two top-coefficient pairings is nondegenerate. The socle is spanned by $t^{n-3}z$ in degree $n-1$, and the dimension is $(n-2)(n+2)=n^2-4$. Let $G=\bigotimes_b G_b$ and let $B$ be the Boolean algebra on the $D$ non-anchor labels, each counted separately in its copy. Form the fiber product over the common residue field and identify the two socle generators in degree $D$. Call the resulting algebra $A$ and the common socle generator $y$. Its graded multiplication pairing with the coefficient of $y$ is nondegenerate. The intervening degree pairings are direct sums of the pairings on $B$ and $G$, and the unit pairs with $y$. Its dimension is $r$ as stated. The positive-degree ideals of both algebras embed in $A$ and multiply to zero with each other.

In row $r$ of a copy, assign non-anchor label $h$ the coordinate

$$
x_{r,h}=z_h+\lambda_{r,h}t+\mu_{r,h}\epsilon_r,
$$

where $z_h$ is the Boolean variable and all $\lambda_{r,h}$ and $\mu_{r,h}$ are nonzero. Use anchor coordinate one. The coefficients can be chosen to generate $A$ in degree one. In rows one and two set $\lambda_{r,h}=1$. In row one set $\mu_{1,h}=1$, and in row two choose two unequal values of $\mu_{2,h}$ among the labels. In row three set $\mu_{3,h}=1$ and choose two unequal values of $\lambda_{3,h}$. In any linear functional on the degree-one generators annihilating all the assigned coordinates, subtraction of the row-one and row-two equations forces its values on $\epsilon_1$ and $\epsilon_2$ to be zero and its values on all $z_h$ to be the negative of its value on $t$. The row-three equations force its values on $t$ and $\epsilon_3$ to be zero. The other row equations then force its value on every $\epsilon_r$ to be zero. This proves generation in each copy. The coefficients exist in every algebraically closed field.

The $G$ part of every genuine row word has zero top coefficient. Indeed, in order to obtain $z$ in the second tensor factor of $G_b$, it would have to use $\epsilon_r$ twice for some physical row $r$. A row word uses at most one coordinate per row. The Boolean part gives precisely the desired permanent. Thus the scheme is apolar. A genuine permutation monomial maps to $y$ because it has degree $D$ and evaluates to one. Every evaluating functional sends $y$ to one. Every nonzero ideal of a finite local algebra intersects its socle, so no proper subscheme remains apolar. An evaluating functional on this algebra has nondegenerate multiplication pairing, since its radical is an ideal that cannot contain $y$. In particular $q_\phi(g)=\dim_K(gA)$, independently of the evaluating functional. In unit charts the original permutation covectors are evaluated by dividing all of them by their respective anchor values. Their product is still a nonzero scalar multiple of $y$, and its prescribed tensor coefficient is still one. Hence the same ideal-rank conclusion applies in every unit chart.

## Defect ranks

Work in one copy and fix a subset of $h$ of its selected rows. In the ghost variables of a selected row $r$, the anchor is of the form $a=\alpha+\beta t+\gamma\epsilon_r$ with $\alpha\ne0$. The numerator $w$ of the correction is an arbitrary linear combination of $1,t,\epsilon_r$. The numerator $v$ of the contracted coordinate is $\lambda t+\mu\epsilon_r$ with $\lambda\ne0$. The normalized deviation is $(v^2-aw)/a^2$. In the projection $G_b\to K[t]/t^{n-2}$ killing the $\epsilon_r$ and $z$, the projected numerator has order at most two. If its constant and linear coefficients vanish, the constant coefficient of $w$ and then its linear coefficient in $t$ must vanish, leaving the nonzero quadratic coefficient $\lambda^2$. The denominator is a unit.

On $K[t]/t^{n-2}\cdot\epsilon_s$ for $s$ outside the $h$ rows, the product of the $h$ deviations acts by its projection to $K[t]/t^{n-2}$. All other terms in the multiplier kill $\epsilon_s$ by the relations. The projected product has order at most $2h$ whenever $2h<n-2$. These $n-h$ submodules have independent images, giving a rank contribution of at least

$$
(n-h)\max(n-2-2h,0).
$$

For all copies together, tensor these test subspaces inside the positive-degree ideal of $G$. Multiplication by the product of the deviations there is the tensor product of the ghost multiplication maps. This computation can be done before identifying the socles because the difference of the two socle generators annihilates the positive-degree ideals. It gives the product over copies of these rank lower bounds as a lower bound on $\dim(gA)$.

Summing over all subsets of contractions factors over the copies. The lower bound from each copy is

$$
\sum_{h=0}^{d_0}\binom{d_0}{h}(n-h)\max(n-2-2h,0)\ \ge\ n\,2^{d_0}.
$$

Indeed, omitting the truncation gives $2^{d_0}$ times the expectation of $(n-X)(n-2-2X)$ for $X$ binomial with parameters $d_0=n-3$ and $1/2$. Its first moment is $d_0/2$ and second moment is $d_0(d_0+1)/4$, giving expectation $n$. The truncation only increases the summands. Dividing the resulting bound $(n2^{d_0})^k$ by $r$ gives the theorem.

If the label rule permits a selected coordinate to be the original distinguished coordinate $e_1^*$ in a different unit chart, at most one such coordinate can occur per copy. Sum over subsets using only $n-4$ of the other selected coordinates in each copy. The same binomial computation with $d_0=n-4$ gives expectation $(3n+4)/2$. It yields the lower bound $((3n+4)/16)^k$ divided by $1+((n^2-4)/2^{n-1})^k$, still exponential for $n\ge6$.

The construction uses coordinate contractions. Linear combinations of non-anchor labels in one row can have zero image in its two-dimensional space of ghost linear terms, so the theorem by itself gives no claim for unrestricted covector contractions.
