# Three numbers determine a whole law

An experiment has a random initial field and a random clock speed. Their dependence can be arbitrary. The instrument reports three numbers at one unknown instant. It loses the order labels, so even the orders of differentiation need not be known. For a prescribed countable collection of candidate laws the three numbers determine **both the time and the whole joint law**. The candidates themselves can have continuous distributions of both inputs and speeds, including speeds filling an interval.

We use [Remote pressure at every order](Pressure.md), abbreviated P. All measurements are exact. There is no numerical inversion claim.

## 1. Law recovery

Use the linear family $L$ of P and let $\mu$ be a Borel probability on $B\times(0,\infty)$ with no mass at zero input and with clock speeds carried by a compact positive interval. Write

$$
F_\mu(t)=\int V_L(x,at)\,d\mu(x,a).
$$

Here $V_L$ is the vertical velocity at the origin of the unforced three-dimensional Navier–Stokes solution from horizontal initial velocity $Lx$. The derivatives are taken in displayed time $t$. The speed and input are fixed in each trial.

**Theorem 1.** Given any countable collection of such laws, there is one $L$ for which any multiset

$$
\{ F_\mu^{(i)}(t), F_\mu^{(j)}(t), F_\mu^{(k)}(t)\}
\tag{1}
$$

with distinct nonnegative integers $i,j,k$ and $t>0$ determines $(\mu,t)$. Zero denotes the value itself. The speed bounds need not be shared by the collection. One can impose the same radial energy spectrum for all unit inputs and the full trace separation of [Three numbers, §1](../Instant/Three.md). In this class of families three is sharp in general even against arbitrary smooth processing into two numbers of any finite list of time derivatives and time itself. That lower bound is Theorem 2 there, on a countable menu of rational mixtures with constant speed one.

**Theorem 2.** On any family of the above laws parametrized by countably many compact Lipschitz patches of dimension at most $b$, the following numbers of distinct orders suffice.

* With a common speed marginal, $2b+3$ suffice even when all order labels are lost.
* With arbitrary speed marginals, $2b+4$ suffice when the orders are known but time is lost. This improves to $2b+3$ if the essential supremum of speed varies Lipschitzly on the patches.

Here each patch has its own compact positive speed bounds. Precisely, the Lipschitz assumption is that integration of any fixed finite list of speed-scaled time derivatives, on compact ranges of displayed times, is Lipschitz as a family of tests in the dual norm in P, §1. This includes, for example, mixtures with Lipschitz weights of a fixed finite list of diffuse laws. We give a more general input version in §4.

## 2. Comparing the clocks

Let $\lambda$ be the law of $(x,\tau)=(x,at)$ and $\lambda'$ the corresponding law from $\nu,u$. For any proposed matching compare orders $i_l$ at $t$ with $j_l$ at $u$. Both lists consist of distinct orders. Regard each difference as a functional on smooth tests of $(x,\tau)$ as in P, §1. Test against $H(x)\tau^z$ for nonnegative integers $z$ and continuous $H$ vanishing at zero. We obtain

$$
t^{-i_l}(z)_{i_l}\lambda_z(H)
-u^{-j_l}(z)_{j_l}\lambda'_z(H),\qquad
\lambda_z(H)=\int H(x)\tau^z\,d\lambda ,
\tag{2}
$$

where $(z)_i=z(z-1)\cdots(z-i+1)$ and $(z)_0=1$. In any relation we may use $H=1$ in (2), by bounded pointwise approximation off zero input by continuous functions vanishing at zero, for example the minimum of one and $n$ times the sum of the first $n$ squared coordinates. Thus nontrivial dependence implies

$$
P(z)\lambda_z(1)=Q(z)\lambda'_z(1)
\tag{3}
$$

for two nonzero polynomials, since the falling factorials have distinct degrees on each side.

The $z$th root of the positive moment tends to the essential supremum by restriction to any upper neighborhood. Thus (3) requires

$$
t\,\operatorname{ess\,sup}_{\mu} a
=u\,\operatorname{ess\,sup}_{\nu} a .
\tag{4}
$$

If the speed marginals agree, $t=u$ and then $P=Q$. In any such relation (2) gives $\lambda_z(H)=\lambda'_z(H)$ for all sufficiently large $z$ and every admissible $H$. These powers still span a dense subspace on a compact positive interval, by dividing by a fixed power before polynomial approximation. Product tests and the absence of zero inputs give $\lambda=\lambda'$, hence $\mu=\nu$. This proves independence for different targets in the common marginal case.

When the orders are known, $i_l=j_l$. If $t=u$ the same argument applies. Otherwise every relation with highest active order $h$ forces

$$
\lim_{z\to\infty}\frac{\lambda'_z(1)}{\lambda_z(1)}
=\lim_{z\to\infty}\frac{P(z)}{Q(z)}=(u/t)^h .
$$

There is at most one such $h$. Two independent relations would permit cancellation of their highest terms to obtain a lower one. Thus at most one row is lost. There are $2b+2$ comparison parameters counting times. By P, Theorem 1 the claimed counts suffice, since on (4) we save one parameter when the upper speed endpoints are Lipschitz. To use P on a locus with some independent rows, take a compact exhaustion of the open set where that subset of rows is independent. Openness follows by testing against a finite collection of functions. Use a common compact physical-time interval for each bounded positive patch of times and speeds, and one more derivative for Lipschitz dependence on time. This proves Theorem 2.

## 3. Losing every order label

For Theorem 1 fix two candidate laws and the two ordered triples, allowing all matchings. There are countably many choices. Off (4) all three rows are independent with just two free times. On (4) write $u=c t$ with $c>0$ fixed. Rescale physical time by $t$, and let $\rho$ be the original law of $(x,a)$ on the first side and $\rho'$ the law of $(x,ca)$ on the second. The three rows, up to individual nonzero factors and the common change of variable, have the form

$$
A_{i_l}-t^{i_l-j_l} B_{j_l},
\qquad
A_i(\psi)=\int s^i\partial_s^i\psi(x,s)\,d\rho ,
\quad B_j(\psi)=c^{-j}\int s^j\partial_s^j\psi(x,s)\,d\rho' .
\tag{5}
$$

Independence can be checked on smooth tests vanishing at zero input. Each of the lists $A_i$ and $B_j$ is separately independent by (2). Also $A_i$ and $B_j$ cannot be proportional for $i\ne j$, by testing the smaller power $s^{\min(i,j)}$ and approximating the constant input factor as before.

We claim that, for different targets, the rows have rank at least two except possibly at finitely many $t$, and always have rank at least one. Once proved, P applies on the line with two independent rows and at each exceptional point with one row. Taking the countable intersection proves the theorem.

Write $d_l=i_l-j_l$. If all are zero use the known-order result of §2. If two are strictly positive, the two corresponding rows are independent for small $t$ by their distinct $A_i$ terms. If two are strictly negative, use large $t$. A minor in the finite span in (5) is then a nonzero Laurent polynomial, giving only finitely many exceptions. Every nonzero shift supplies a nonzero row for all $t$.

This leaves a zero shift and at least one nonzero shift. If a zero-shift row is nonzero, a nonzero-shift row cannot remain proportional to it for all $t$ because its two terms are independent. Again use a minor. Finally if $A_i=B_i$, cancellation of $(z)_i$ at all large integers in (2) gives $\rho=c^{-i}\rho'$ by density of the high powers. Both are probabilities, so $\rho=\rho'$. With different targets this requires $c\ne1$ and $i=0$. Now $B_j=c^{-j} A_j$. In a dependence the active orders on both sides must coincide. For the original, unscaled row coefficients the matching induces cycles, and multiplying the coefficient equalities on each cycle gives $c^{\sum j}=1$. Only the order zero can occur. The rank is at least two, completing the proof.

## 4. Finite mixtures with arbitrary real weights

The dual norm assumption of Theorem 2 can be relaxed whenever all the functions used in the perturbation proof depend Lipschitzly on the parameters locally, and the independent rows can be detected by tests with continuous parameter dependence. In particular this holds for finite atoms with Lipschitz positions in the **norm** topology of input space, Lipschitz positive speeds and Lipschitz weights, on compact positive time patches. Indeed use product tests in input and physical time to detect independence, and use the locally convergent small-data series and analyticity in physical time for the variation functions in P, §§5–6. The bounded-measure estimates for truncation and completion are uniform. The critical-locus argument differentiates only in perturbation coordinates.

For a state alphabet covered by countably many compact Lipschitz images of subsets of $\mathbb R^d$ in the nonzero input ball, take laws of at most $s$ atoms. With speed one, $b=s(d+1)-1$ and $2s(d+1)+1$ unlabelled orders suffice. With arbitrary speeds use $b=s(d+2)-1$, taking only positive weights on each patch so the largest speed is locally Lipschitz. In fact all $2s(d+2)+1$ orders may again be unlabelled. To see this, group atoms by $(x,\tau)$ in (2). At each distinct base one can prescribe each time derivative independently. In a relation the active orders must coincide, and summing the coefficient equations over the bases after dividing by $\tau^j$ gives the same cycle condition as in §3. It follows that if $t\ne u$ only order zero may be lost and (4) saves a parameter. If $t=u$ any active order forces equality of the base measures and hence the targets. This proves the assertion without assuming generic positions of the atoms.

## 5. One matrix, and a field of graph ranks

Use only the signed columns from the fixed four-axis block template of [Algebraically independent ranks, §7](Ranks.md). Include every finite rational mixture on this countable alphabet in (1), with speed one. In particular one may choose a column uniformly from a finite subset of an orthonormal basis and then flip its sign fairly. These are the preparations used for the projection witnesses. Their second moment is $P/r$ for the selected projection $P$ of rank $r$. Theorem 1 recovers the whole distribution, even if different column choices give **the same** $P/r$. For example any two different decompositions of the normalized identity using full block bases have the same second moment.

Use a full basis in dimension $D$ for the center. Perfect distinguishability on edges in half trace norm of the second moments is exactly orthogonality of the selected spaces. The radius is $1-r/D$, since the center is $I_D/D$. By [the graph theorem](Ranks.md) the radius infima on its graphs are therefore

$$
1-\frac1{N_c-\theta_c}\quad(c\ge3).
$$

These numbers are algebraically independent by invertibility of the separate rational transformations. They are unattained. At every stage of approximation every individual law, including the choice of basis for the center, can be identified by the same three-number experiment. This conclusion is about information in exact readings. It does not give a numerical estimate on the error in recovered moments.

There is an additional distinction between the arithmetic of the optimal values and that of the measurements. Fix the countable field $K$ generated by all the numbers $N_c-\theta_c$ over the algebraic numbers. For a finite list of these rational laws let $r_0$ be their linear rank as measures. For every common time $t>0$ take the same list of $h$ distinct derivative orders for each law and call the full array of real readings $Y$. We can require simultaneously that

$$
h r_0-1\le\operatorname{trdeg}_K K(Y)\le h r_0.
$$

The upper bound uses rational linearity. For the lower bound select independent laws. Their derivative tests are independent on the full test space, by prescribing each time derivative separately and separating the finite set of atoms. The onto-differential argument of P, §6 and the algebraic avoidance argument of [Every time as a generator, §3](Germs.md) apply with one variable $t$. This proves the bound, including at times chosen after the family. On any prescribed countable set of times the loss of one can be removed by using zero parameters. All requirements are countable intersections in the same family space.
