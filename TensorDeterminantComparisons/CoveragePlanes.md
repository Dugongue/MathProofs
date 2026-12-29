# Subspace coverage in determinant profiles

Fix a finite field $F$ and a prime $p\mid |F^\times|$. Choose an identification of the cyclic quotient of $F^\times$ of order $p$ with the additive group $k=\mathbf F_p$. All value conditions here use this quotient. In particular over $\mathbf F_3$ they use the usual determinant signs. The tensor comparisons throughout are over $F$.

Inputs are pairs of explicit bounded-order tensor systems with named spaces. Record $r$ fixed linear combinations of the determinant values of one simultaneous comparison. Their profile $D\subseteq V=k^r$ is empty or $x+L$, with $L$ the corresponding image of the source automorphism group. Using individual determinants as coordinates is equivalent. To represent a combination, use a named direct sum of copies of the relevant spaces with multiplicities chosen between zero and $p-1$, marking the inclusions. A fixed line makes the sum nonempty if necessary. Every coset in $V$ occurs, by using freely scaling lines and lines with prescribed changes via marked vectors.

Write $P_b$ for testing zero in a $b$-dimensional relative profile. Thus $P_0$ tests nonemptiness. When $b\le3$ one can equivalently use a single pair of ordinary covariant three-tensors and the first $b$ determinant coordinates. We use *One three-tensor carrying three arbitrary determinant characters* to keep these coordinates simultaneously, including when the systems on the two sides are identical. Known offsets on relative profiles can be added by basis changes.

Fix the coordinate $c$-plane $C$ in $V$ spanned by the first $c$ basis vectors, $0\le c\le r$. Consider two problems.

* $W_{r,c}$ asks whether the relative profile contains **every** vector of $C$.
* $A_{r,c}$ on a single system asks whether its automorphism profile contains **every** vector of $C$.

Any specified $c$-plane gives the same problem by a coordinate change. For $W$ one may equally demand any nonempty finite list whose affine span has dimension $c$, by translation and a coordinate change. The witnesses for different demanded values may be different.

## 1. Exact cost in retained coordinates

Define
$$
 t(r,c)=c(r-c)+c(c+1)/2.
$$

**Theorem 1.** There are deterministic polynomial-time many-one reductions
$$
 A_{r,c}\le P_{t(r,c)},\qquad
 W_{r,c}\le P_{t(r,c)+r-c}.
 \tag{1}
$$
These coordinate counts are minimal for a single affine probe, even allowing arbitrary offsets and free finite disjunctions within the probe. The minimality is an information-model result.

To enforce $C\subseteq L$, take $c$ independent source automorphisms and require that the value of the $i$th belong to
$$
 e_i+\langle e_1,\ldots,e_{i-1}\rangle .
$$
This costs $r-i+1$ coordinates. It suffices since an upper triangular matrix with ones on its diagonal has full rank, and is necessary by using the actual $e_i$. For $W$ add an independent relative comparison whose value is in $C$, costing $r-c$ coordinates. Given $C\subseteq L$, the entire translate of that value by $C$ is then available, exactly as required. This proves (1), using separate named copies and the indicated offsets. For $c=0$, the automorphism condition is vacuous and the relative condition is $P_r$.

### The matrix estimate

An affine subspace of $c$ by $c$ matrices all of whose members are invertible has dimension at most $c(c-1)/2$. We include the short argument. Multiply by the inverse of one member to write the space as $I+\mathcal R$, for a linear space $\mathcal R$. No member of $\mathcal R$ has a nonzero eigenvalue in $k$, by scaling.

For $c>0$ there is a nonzero vector $v$ such that no nonzero map in $\mathcal R$ has image contained in $kv$. Otherwise for every nonzero $v$ choose a nonzero $vf_v\in\mathcal R$, with $f_v$ a linear form. Necessarily $f_v(v)=0$. Draw an arrow from $v$ to $w$ if $f_v(w)\ne0$. There can be no opposite arrows, since
$$
 \frac{vf_v}{f_v(w)}+\frac{wf_w}{f_w(v)}
$$
would fix $v+w\ne0$. Yet on $p^c-1$ vertices every outdegree is $(p-1)p^{c-1}$, greater than half the number of other vertices. This is impossible.

For such $v$ the space $\mathcal R v$ has dimension at most $c-1$, as it excludes $v$. Those members killing $v$ act faithfully on the quotient by $kv$, by the choice of $v$. The resulting quotient matrices also have no nonzero eigenvalues in $k$, by the block triangular characteristic polynomial. Induction from dimension zero gives the estimate.

### Probe lower bound

A branch of an affine probe with output $k^b$ tests zero in
$$
 b_0+f x+\mathcal P L+U,\qquad
 \mathcal P L=\sum_{A\in\mathcal P} A(L)
 \tag{2}
$$
for fixed $b_0$, a fixed subspace $U$, a linear space $\mathcal P$ of maps $V\to k^b$ and $f\in\mathcal P$. This permits arbitrary independent linear images of relative and direction copies, with free auxiliary values and translations. In the self-comparison problem take $x=0$. We require a disjunction of such branches to equal the requested predicate on all nonempty profiles.

Take a branch passing at $x=0,L=C$. Factor out $U$, writing $B$ for the quotient. For $W$ the preimage under $f$ of $\mathcal P C$ must equal $C$, since every different translate fails. Thus $\dim f(V)\ge r-c$. For $A$ take $f=0$. In both cases pass to $\bar B=B/f(V)$ and project all data there.

We have $-\bar b_0\in\bar{\mathcal P} C$. If $-\bar b_0\in\bar{\mathcal P} L$ for any other $L$, some choice of $x$ passes the original branch, hence $L$ contains $C$. Express $-\bar b_0=\sum_{i=1}^c A_i e_i$ with $A_i\in\bar{\mathcal P}$ by grouping the terms of a witness by basis vectors. Consider the linear map
$$
 V^c\to\bar B,\qquad (v_i)\mapsto\sum_i A_i v_i.
$$
The fiber at $-\bar b_0$ contains the displayed basis tuple. Every tuple there spans a space containing $C$, and with only $c$ entries it must be a basis of $C$. Thus this entire affine fiber is a space of invertible matrices in coordinates on $C$. By the estimate its dimension is at most $c(c-1)/2$. Consequently $\dim\bar B\ge rc-c(c-1)/2=t(r,c)$. Adding back $\dim f(V)$ proves both lower bounds.

## 2. Comparisons in three coordinates

All the following arrows are unconditional many-one reductions, with $\wedge$ denoting conjunction on independent inputs.
$$
\begin{aligned}
 P_0&\le A_{1,1}\le A_{2,1}\le A_{3,1}\le P_3,\\
 P_1&\le W_{2,1}\le P_1\wedge A_{2,1}\le P_3,\\
 A_{2,2}&\le W_{2,1},\qquad A_{2,2}\le A_{3,1},\qquad A_{2,1}\le P_2 .
\end{aligned}
$$
For $P_0\le A_{1,1}$ use the cyclic translation construction in *Demanding determinant values and determinant motion together*. Its line multiplier has full $p$-primary order when the ordinary pair is isomorphic, and otherwise is always one.

Increasing $r$ for a line test just appends zero coordinates. The triangular test for $A_{2,2}$ asks that an automorphism have value $e_1$ and an independent automorphism have second coordinate one. Their three recorded coordinates form an automorphism profile that must contain the specified nonzero vector $(1,0,1)$. This gives $A_{2,2}\le A_{3,1}$ after a basis change.

To test $A_{2,2}$ via $W_{2,1}$ use the shifted relative profile $e_2+L$ of a self-comparison. Containment of the first axis forces $L$ to contain both basis vectors and conversely. For $P_1\le W_{2,1}$ put an unrestricted line determinant in the first position and the tested value in the second. The other reductions follow from (1), retaining the two tests separately where needed. Also $A_{2,1}\le W_{2,1}$ by a self-comparison.

## 3. Distinguishing the tests in the affine model

For an affine reduction allow arbitrary fixed sums of independent copies of the given profiles and their directions, translations and fixed subspace additions in each target profile. Automorphism outputs receive only linear combinations of direction copies and fixed subspaces, as they are direction profiles. Relative outputs have the form (2) before the zero test. Permit finite disjunctions of such reductions, with the same target predicate. Work on nonempty profiles. These rules compose by substitution.

**Theorem 2.** In this model $W_{2,1}$ is incomparable with $P_2$, and also with $A_{3,1}$. The tests $A_{2,1}$ and $A_{2,2}$ are incomparable for odd $p$. For $p=2$ the former reduces to the latter, even unconditionally.

Theorem 1 excludes $W_{2,1}\le P_2$ and $A_{2,2}\le A_{2,1}$ using the two-coordinate upper test for $A_{2,1}$. Conversely $P_2$ cannot reduce to $W_{2,1}$. On singleton inputs the branch accepting zero has a fixed target direction containing the first axis, so imposes at most one linear equation on the offset. It accepts some nonzero singleton. A direction test alone cannot receive $W_{2,1}$ because the latter varies with the offset at a fixed direction.

Suppose $A_{3,1}$ reduces to $W_{2,1}$. Choose a branch passing on the first axis $C\le k^3$. On input subspace $L$ it requires
$$
 R\subseteq U+\mathcal P L\subseteq k^2
$$
for a fixed subspace $R$ spanned by the required axis and the negative offset. For every plane $H$ not containing $C$ this fails. Choose a nonzero linear form $\lambda$ killing $U+\mathcal P H$ and nonzero on $R$. As the branch passes on $C$, the space $\lambda\mathcal P$ is nonzero. It vanishes on $H$, so it determines $H$ uniquely. There are only $p+1$ projective choices for $\lambda$ but $p^2$ such planes, a contradiction.

Finally a reduction from $A_{2,1}$ to $A_{2,2}$ would have a branch requiring $U+\mathcal P L=k^2$ and passing on the first axis. Use as columns a basis of $U$ and the vectors $A(x,y)^t$ for a basis of maps $A\in\mathcal P$. Some two-column minor is nonzero at $(1,0)$ while it must vanish on all $p$ other projective points. This homogeneous polynomial of degree at most two is impossible for $p>2$, as seen by setting $y=1$. At $p=2$ use independent copies with maps
$$
 (x,y)\longmapsto(x,0),\qquad (x,y)\longmapsto(0,x+y).
$$
Their images on $L$ span the plane precisely when $L$ contains the first axis, by testing the three lines, zero and the full plane. This construction uses only independent self-comparisons, so gives the asserted unconditional reduction. The converse prohibitions throughout the note concern the specified profile rules. A reduction inspecting the underlying tensors can use other information.
