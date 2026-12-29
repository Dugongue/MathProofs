# Robust local tests for binary affine flat sums

Let $V=\mathbb F_2^n$, $1\le k<n$, and let $A$ be an abelian group. A prescription $b$ assigns an element of $A$ to each affine $k$-flat $P$. Its distance to the set of realizable prescriptions is the least fraction of flats on which
$$
 b(P)\ne\sum_{x\in P}f(x)
$$
over all point labels $f:V\to A$. A flat $H$ passes if there are point labels on $H$ realizing every prescription contained in it. Different tests may use independent labels.

**Theorem.** Put $h=k+1$ if $A$ has no element of order four and $h=\min(n,k+2)$ otherwise. If a uniform affine $h$-flat fails with probability $\epsilon$, the distance is at most $C_k\epsilon$ for a constant depending only on $k$. One can take $C_k=2^{O(k^4)}$.

If $2A=0$, a smaller test suffices. Take a uniform direction of dimension $k-1$ and three uniformly chosen distinct cosets $B,C,D$ of it. Check just
$$
 b(B\cup C)+b(B\cup D)+b(C\cup D)=0. \tag{1}
$$
If the failure probability is $\delta$, the distance is at most $B_k\delta$ with $B_k=2^{O(k^3)}$.

Thus the test dimensions from [Local tests for sums on binary affine flats](../BinaryFlatSums/BinaryFlatSums.md) still give a linear estimate with constants independent of $n$ and of the coefficient group. Here the input consists of purported sums. Ordinary Reed–Muller testing instead starts with proposed point values. For that setting see Bhattacharyya, Kopparty, Schoenebeck, Sudan and Zuckerman, [Optimal Testing of Reed-Muller Codes](https://schoeneb.people.si.umich.edu/papers/ReedMuller.html).

## 1. Two correction estimates

We recall a finite form of dimension shifting, motivated by Austin and Moore, [Continuity properties of measurable group cohomology](https://arxiv.org/abs/1004.4937), Section 3.3, and by the anonymous [coinduced module argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ArtinConjecture/AllFieldsProofs/HomologicalAlgebra/AcyclicModules/DimensionShifting.lean). On a finite group with arbitrary discrete abelian module, a degree $d$ cochain, $d=1,2$, whose cocycle identity fails with probability $\eta$ differs from a cocycle on at most $(d+2)!\eta$ of its entries. Arguments here and below are uniform and independent unless specified.

For a short proof use equivariant homogeneous cochains with alternating omission differential $\partial$. Their mean and maximum norms agree with those in inhomogeneous coordinates by taking successive increments. Allow translation-invariant metrics preserved by the action with finitely many distances. A degree-one cocycle has maximum norm at most twice its mean, by inserting and averaging a random middle vertex. In degrees $p=2,3$ a cocycle $z$ is $\partial u+w$ with maximum norm of $w$ at most $(p+1)!$ times the mean norm of $z$, and mean norm of $u$ at most $L_p$ times that mean, where $L_1=0,L_2=3,L_3=16$.

Indeed insert a variable $t$ first in $z$, obtaining a cochain $a$ of degree $p-1$ valued in functions of $t$ with mean metric and action $(gF)(t)=gF(g^{-1}t)$. Then $\partial a=z$ as constant functions. Modulo constants with the quotient metric, $\bar a$ is a cocycle of mean norm at most that of $z$. Apply induction to write $\bar a=\partial\bar v+\bar r$ and lift $v,r$ preserving pointwise norms. Minima exist, and equivariant lifts are obtained on representatives of the free diagonal action on tuples. All metrics retain finitely many distances. Now $u=a-\partial v-r$ is constant in $t$, as is $w=\partial r$. The bounds follow by the triangle inequality with $L_p=1+pL_{p-1}+p!$. For a discrete metric apply this to the coboundary of the proposed cochain. If $(d+2)!\eta<1$ the remainder vanishes and subtraction of the primitive works. Otherwise the zero cochain suffices.

Until Section 4 assume $2A=0$. Write $M$ for all functions $V\to A$, with translation action $T_a f(x)=f(x+a)$. Put $D_a=1+T_a$. Let $\mathcal P_j$ consist of functions all of whose $(j+1)$-fold differences vanish identically. Every nonzero member is nonzero on a fraction at least $2^{-j}$ of $V$. Indeed for a nonconstant function a nonzero first difference has weight at most twice the original weight, and constants start the induction. Here weight is the fraction of nonzero values.

For $r\ge1$, the distance of $f$ to $\mathcal P_{r-1}$ is at most $D(r)$ times the mean weight of its $r$-fold difference in independent uniform directions, with
$$
 D(1)=1,\qquad D(r)=(1+18\cdot2^{r-2})D(r-1)\quad(r\ge2).
$$
For $r=1$ take the most frequent value. For the induction write $\eta$ for the mean weight and approximate each $D_a f$ by $v_a\in\mathcal P_{r-2}$ with average distance at most $D(r-1)\eta$. The defect $v_a+T_a v_b+v_{a+b}$ has mean weight at most three times that distance, by the exact identity on first differences. By the minimum weight its probability of being nonzero as a function is at most $3\cdot2^{r-2}D(r-1)\eta$. Correct $v$ by the degree-one estimate with coefficients in $\mathcal P_{r-2}$. The corrected cocycle $v'$ has the form $D_a w$, taking $w(x)=v'_x(0)$ by the cocycle equation. Thus $w\in\mathcal P_{r-1}$. Applying the constant estimate to $f+w$ gives the claimed bound.

## 2. Simultaneous correction of directional differences

Represent the prescription by
$$
 F(x;a_1,\ldots,a_k)=b(x+\langle a_1,\ldots,a_k\rangle)
$$
for independent directions, and set it to zero otherwise. We prove the claim for (1) by induction. For $k=1$ pick a random point $t$, label it zero and label $x\ne t$ by $b(\{x,t\})$. Each disagreement comes from a failed triangle. Averaging gives $B_1=1$.

For $k\ge2$, fix the first direction $a\ne0$. Flats with this direction included correspond to $(k-1)$-flats of $V/\langle a\rangle$. The mean triangle failure in the quotient over all such $a$ is $\delta$, since choosing a random $(k-1)$-direction containing $a$ and then forgetting $a$ gives the uniform distribution. Pull back the correcting point labels given by induction to a function $g_a$ on $V$, and take $g_0=0$. Then for $\mathbf h=(h_2,\ldots,h_k)$ and $D_{\mathbf h}=D_{h_2}\cdots D_{h_k}$,
$$
 \Pr\big[F(x;a,\mathbf h)\ne D_{\mathbf h}g_a(x)\big]\le B_{k-1}\delta .
$$
When the directions in the quotient are dependent the difference is zero because each point in the sum is repeated an even number of times.

Set $z(a,b)=g_a+T_a g_b+g_{a+b}$, an $M$-valued coboundary. The mean weight of $D_{\mathbf h}z(a,b)$ is at most $(1+3B_{k-1})\delta$. Indeed in the corresponding sum of three $F$ values, the cosets have representatives $x,x+a,x+a+b$ modulo the span of $\mathbf h$. For independent $\mathbf h$ and distinct cosets this is a uniform triangle. Repeated cosets give zero, as do dependent directions in $\mathbf h$.

Approximate $z$ by a two-cochain $q$ in $\mathcal P_{k-2}$ with mean Hamming distance at most
$$
 \tau=D(k-1)(1+3B_{k-1})\delta
$$
by Section 1. Here $\partial q(a,b,c)=T_a q(b,c)+q(a+b,c)+q(a,b+c)+q(a,b)$. The mean weight of $\partial q$ is at most $4\tau$ since $\partial z=0$. The minimum weight and the degree-two correction estimate give an exact cocycle $q'$ in $\mathcal P_{k-2}$ with mean distance to $z$ at most $(1+96\cdot 2^{k-2})\tau$.

For the $M$-valued cocycle $R=z+q'$ and any fixed $t\in V$ put
$$
 u_a(x)=R(x+t,a)(t).
$$
The cocycle identity at $(x+t,a,b)$ evaluated at $t$ gives $\partial u=R$. Averaging in $t$ shows that some choice makes the mean weight of $u$ at most the mean weight of $R$. Set $g'_a=g_a+u_a$. Thus $\partial g'=q'$.

The function
$$
 H(x;a,\mathbf h)=D_{\mathbf h}g'_a(x)
$$
disagrees with $F$ with probability at most
$$
 e=B_{k-1}\delta+
 2^{k-1}(1+96\cdot 2^{k-2})\tau.
$$
It satisfies the cocycle equation in every direction slot, all other directions fixed. In the first slot this follows because $D_{\mathbf h}$ kills $q'$. In the remaining slots it is the first-difference identity.

## 3. Exact symmetry from average agreement

View $H$ as a function of direction slots with values in $M$. In any slot the law reads
$$
 H(\ldots,a+b,\ldots)=H(\ldots,a,\ldots)+T_a H(\ldots,b,\ldots).
$$
Hence it vanishes at zero in that slot and is invariant under base translation by its direction. Commuting $a$ and $t$ in this identity shows that applying $D_t$ is equivalent to replacing the slot $a$ by $t$ and applying $D_a$.

Assume $e<2^{-k-1}$. For two slots, suppressing all the others, we have
$$
 D_t H(a,b)=D_a H(t,b)=D_b H(t,a)=D_t H(b,a).
$$
Thus the symmetry discrepancy $H(a,b)+H(b,a)$ is constant in the base point. The slot laws make it multilinear in all directions. A nonzero multilinear map on $j$ slots is nonzero with probability at least $2^{-j}$ by conditioning on a first argument outside the kernel of the map to the remaining multilinear forms, and inducting. Since $F$ is symmetric, the discrepancy has weight at most $2e$, hence vanishes. This works for every pair.

Next $H(a,a)$ is constant in the base point because $D_tH(a,a)=D_aH(t,a)=0$. It is additive as a function of the repeated direction, by expanding $H(a+b,a+b)$ in both slots, using symmetry to cancel the two cross terms and $T_a^2=1$. It is therefore multilinear on $k-1$ slots. Moreover
$$
 H(a,a)=H(a,b)+H(a,a+b),
$$
by translation invariance in the first direction. The right side has weight at most $2e$ since $F$ is unchanged by this shear, also on dependent tuples. Again the multilinear map must vanish.

It follows that $H$ is invariant under permutations and elementary additions of directions. These generate the invertible binary changes of basis. Dependent tuples can be changed to tuples with a zero direction and give zero. Together with translation invariance along the directions, this makes $H$ an honest prescription on flats. Every triangle now satisfies (1) by the slot equation, so [the exact flat theorem](../BinaryFlatSums/BinaryFlatSums.md) supplies point labels for $H$. Uniform directions are independent with probability at least $1/2$, by summing $2^{i-n}$ over $0\le i<k$. Hence the distance on flats is at most $2e$.

If $e\ge 2^{-k-1}$, distance at most one suffices. In both cases the bound $2^{k+1}e$ works. Since $D(k)=2^{O(k^2)}$, this establishes the induction with $B_k=2^{O(k^3)}$.

## 4. Arbitrary abelian coefficients

Write $b_{BC}=b(B\cup C)$ for distinct parallel $(k-1)$-flats. In this section take the abelian group $A$ as in the theorem, with no exponent condition. A random ordered quadruple $B,C,D,E$ of distinct parallel half-flats uses a uniform direction and uniformly selected distinct cosets. Let $\theta$ be the probability that
$$
 b_{BC}+b_{DE}\ne b_{BD}+b_{CE}. \tag{2}
$$
We first check $\theta\le14\epsilon$. When $h=\min(n,k+2)$ the union fits inside an $h$-flat, so even $\theta\le\epsilon$, by extending uniformly and using affine invariance. The same reasoning works for coplanar quadruples in the quotient when $h=k+1$.

For clarity in the remaining case take four affinely independent coset indices $a,b,c,d$ in the quotient by the common direction. Put
$$
 \Delta=b_{ab}+b_{cd}-b_{ac}-b_{bd}.
$$
The planes through $a,b,d$ and through $a,c,d$ lift to two $(k+1)$-flats. If both pass then $\Delta$ belongs to $2A$, by subtracting the two expressions $b_{ab}+b_{ad}-b_{bd}$ and $b_{ac}+b_{ad}-b_{cd}$, each twice a local sum.

Translate the four coset indices by $v=b+c$, by $w=a+d$, or by $v+w$. Each vector is nonzero and different from the four edge differences in $\Delta$. Translation by such a vector negates $\Delta$ provided the four lifted parallelograms pass. For example
$$
 b_{ab}+b_{a+v,b+v}=b_{a,a+v}+b_{b,b+v}
$$
and the four right sides cancel with alternating signs. Compare the steps $v$ then $w$ with the direct step $v+w$. The twelve parallelogram tests force $2\Delta=0$. When there is no element of order four, $2A\cap A[2]=0$, so $\Delta=0$. Each of the fourteen constructed flats is marginally uniform conditional on affine independence, by equivariance under affine bijections. The claimed bound follows.

### Coherent lower-dimensional sums

For a $(k-1)$-flat $B$, draw two other distinct parallel flats $C,D$ and form
$$
 z_B(C,D)=b_{BC}+b_{BD}-b_{CD}.
$$
The probability this is outside $2A$, averaged also over $B$, is at most $\epsilon$ by local realization on the lifted plane. Replace any such value by zero. Define $c_B\in2A$ as a most frequent resulting value for fixed $B$.

For two independent samples of the unordered auxiliary pair at a common $B$, the probability that their original expressions disagree is at most $2\theta$. To see this, replace one member at a time in at most two steps, matching common members first and using a uniform ordering of the others. Each genuine change compares two expressions by precisely one exchange (2), up to reordering. Conditional on a change, the four relevant cosets form a uniform ordered quadruple by symmetry under all permutations of the cosets. The replacement of values outside $2A$ by zero cannot increase pair disagreement. Since the maximum atom dominates the collision probability, we obtain
$$
 \Pr[c_B\ne z_B(C,D)]\le 2\theta+\epsilon\le29\epsilon. \tag{3}
$$

In a uniform $(k+1)$-flat $H$ choose for every $(k-1)$-flat $B\subset H$ two further distinct parallel flats in $H$ uniformly. For a uniform $B$ inside $H$, this triple has the usual uniform law by affine symmetry. The number of such $B$ is at most $2^{2k+4}$, by representing each with two affine binary equations. By (3) and a union bound, except with probability at most
$$
 \epsilon'=(1+29\cdot 2^{2k+4})\epsilon,
$$
the flat $H$ passes for $b$ and every selected expression gives $c_B$. Twice the local point labels on $H$ then realize $c$ there with values in $2A$.

Induct on $k$ for the assertion with arbitrary coefficients. For $k=1$ the prescription $c$ already gives point labels. Otherwise the dimension required by induction for $k-1$ is at most $k+1$, so by uniform restriction the lower-dimensional failure probability is at most $\epsilon'$. Thus there are labels $y_x\in2A$ realizing $c$ except on a fraction at most $C_{k-1}\epsilon'$ of $(k-1)$-flats. Use $C_0=0$, and if $2A$ is trivial simply take zero labels.

Choose $x_p\in A$ with $2x_p=y_p$ for each point $p$. Subtract the sums of $x_p$ from $b$ to get a residual prescription $r$. For a random triangle we have
$$
 r_{BC}+r_{BD}-r_{CD}=0
$$
except with probability at most $\lambda=29\epsilon+C_{k-1}\epsilon'$, by (3). Adding the corresponding equation at $C$ shows that $2r_{BC}=0$ except with probability at most $2\lambda$. Since $B\cup C$ is uniform, changing every residual value outside $A[2]$ to zero costs at most $2\lambda$. The changed prescription now has triangle failure at most $7\lambda$, by the union bound on three entries. Sections 2–3 give correcting labels in $A[2]$ at further distance at most $7B_k\lambda$. Adding these labels to $x_p$ proves the required estimate. The recurrence
$$
 C_k=(2+7B_k)\left(29+C_{k-1}(1+29\cdot 2^{2k+4})\right)
$$
gives $C_k=2^{O(k^4)}$ as asserted. $\square$

The conclusions bound the fraction of altered equations. There is no claim about pointwise recovery of a given hidden labeling, since many global labelings can have the same flat sums.
