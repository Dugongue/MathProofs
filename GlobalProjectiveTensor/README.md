# Global tensor rigidity for nearly maximal projective relations

Fix $d\ge2$ and a prime power $q$. Let $V_i$ be finite-dimensional spaces over $\mathbb F_q$ and $X_i=\mathbb P(V_i)$ their projective point sets. All measures are uniform. Suppose $W\subseteq\prod_i X_i$ has every one-coordinate fiber contained in a projective hyperplane. Put
$$
 \rho=1/q,\qquad \delta=\rho-\Pr(W).
$$
We give a global structural description with error linear in the density deficit. Throughout, constants depend only on $q,d$.

A **twisted multilinear form** $T: \prod_i V_i\to\mathbb F_q$ is additive in each argument and satisfies
$$
 T(\ldots,\lambda v_i,\ldots)=\sigma_i(\lambda)T(\ldots,v_i,\ldots)
$$
for field automorphisms $\sigma_i$. Normalize by requiring $\sigma_1$ to be the identity. Let $Z(T)$ be the relation $T=0$ on projective points, well defined because changing representatives multiplies the value by a nonzero scalar. Write $b(T)$ for the probability over independent uniform vectors in parts $2,\ldots,d$, including zeros, that the contraction in the first variable is identically zero.

**Theorem 1.** For all sufficiently small $\delta$ there is a nonzero normalized twisted multilinear form $T$ with
$$
 \Pr\bigl(W\mathbin{\triangle} Z(T)\bigr)\le C\delta,
 \qquad b(T)\le C\delta .
$$
There is a constant $\eta>0$ such that any normalized twisted multilinear form $T'$ with $\Pr(W\mathbin{\triangle}Z(T'))\le\eta$ is a nonzero scalar multiple of $T$. In particular the twists are unique.

**Theorem 2.** Conversely, start with any such nonzero form and delete from $Z(T)$ all tuples at which some contraction to a single variable vanishes identically. The resulting relation has nonspanning fibers and deficit between $c b(T)$ and $C b(T)$ for fixed positive constants $c,C$. For $W$ in Theorem 1 the relation obtained this way from its tensor differs from $W$ on a set of measure $O(\delta)$.

**Theorem 3.** For arbitrary complex functions of absolute value at most one,
$$
 \left|\mathbb E (1_W(x)-\rho)\prod_{i=1}^d g_i(x_{-i})\right|
 \le C\delta^{1/2^d}.
$$

The [projective fiber discrepancy argument](../ProjectiveFiberDiscrepancy/README.md) found exact lifts on random restrictions. The new step here is to synchronize their scalar and field choices through a common tuple and a second point in each part. Approximate addition then holds in the original vector spaces and can be corrected globally. We give all details of this passage.

## 1. The local geometric input

Write $k_i=\dim V_i$ and $h_i=(q^{k_i-1}-1)/(q^{k_i}-1)$. Every fiber has density at most $h_i$ on its part. Hence
$$
 q^{-k_i}=O_q(\delta)
$$
for each $i$. We can assume throughout the structural proof that the dimensions exceed any required constant, by making $\delta$ sufficiently small.

Write $m=d-1$, let $U_j=V_{j+1}$ for $1\le j\le m$ and let $E=V_1^*$. For each tuple $y$ of opposite projective points choose a hyperplane $H_y$ containing the first fiber of $W$, and let $F(y)\in\mathbb P(E)$ be its normal. The mean discrepancy between these hyperplanes and the actual fibers is $h_1-\Pr(W)\le\delta$.

We use [the random restriction and lifting lemmas](../ProjectiveFiberDiscrepancy/README.md), in the following precise form. Fix an integer $h\ge4$ with $|\mathbb P(\mathbb F_q^h)|>2(q+1)^2$. On a product of independent uniform $h$-subspaces of the $U_j$, with probability $1-O_{d,q,h}(\delta)$ the map $F$ is induced by a separately semilinear map to $E$ nonzero on every tuple of nonzero vectors, with each individual projective slice injective.

Recall why the error is linear for fixed $h$. For a random pair of distinct points varying one opposite argument, the corresponding two hyperplanes coincide with probability $O_q(\delta)$. The expected intersection proportion is at most $\rho^2+2\delta$ by the fiber bound in that opposite argument. Distinct hyperplanes meet in proportion $\rho^2+O_q(\delta)$, giving the claim. For a uniform third point on the line the third hyperplane contains the intersection except with probability $O_q(\delta)$. Indeed the expected measure of the uncovered part is at most $3\delta$, using the containing hyperplanes in the two orientations, whereas a genuine failure costs a fixed positive proportion. A union bound on the fixed product gives separately injective line maps. Lemma 3 of the cited argument lifts them by comparing semilinear maps on parallel slices and commuting scalar transports around every coordinate rectangle.

The consequence we need is that independent uniform lists of at most four vectors in each $U_j$ are linearly independent within each part and lie in a product admitting this lift, except with probability $O(\delta)$. Dependence within the lists costs $O_q(q^{-k_{j+1}})$ per part by sequential sampling. Conditional on independence, extend the lists by random independent vectors to $h$-spaces. The resulting subspaces are uniform by invariance and independent across parts. A good extension suffices.

## 2. A common normalization

Choose independent uniform vectors $a_j,b_j\in U_j$ in each part. We will fix the choices shortly. For a tuple $u$ of nonzero vectors use $F(u)$ for $F$ on their projective points. Choose one nonzero vector $e\in E$ on the line $F(a)$ when defined.

Here is the elementary transport rule. Suppose $v,w$ are independent in one argument, with other arguments fixed, and we know the vector $A$ representing the output at $v$. If the output lines at $v,w$ are distinct, seek a vector $B$ on the output line at $w$ for which $A+B$ lies on the output line at $v+w$. When the three lines are distinct and collinear this determines $B$ uniquely. In any separately semilinear lift taking the value $A$ at $v$, the value at $w$ is exactly $B$, by additivity. This rule uses the supplied vectors, not just their projective points.

Whenever the anchors $a_j,b_j$ are independent in each part and the anchor product lies in a good restriction, determine the twists as follows. With other arguments fixed at $a$, transport $e$ in coordinate $j$ from $a_j$ to $b_j$, obtaining $B_j$. For each scalar $\lambda$ the output at $a_j+\lambda b_j$ is
$$
 [\,e+\sigma_j'(\lambda) B_j\,].
$$
This determines a field automorphism $\sigma'_j$ by the local lift. Every good restriction containing the anchor product must yield these same twists, because one may normalize its value at $a$ to be $e$.

For a vector tuple $u$ define $f(u)\in E$ by starting at $e$ and transporting from $a_j$ to $u_j$ in the order $1,\ldots,m$, keeping earlier changes at their new values. Give value zero if some $u_j$ is zero, some needed pair is dependent, or the transport rule fails. On any good restriction containing the anchors and $u$ with all pairs independent, this equals the value of its lift normalized at $a$.


For a random input $u$, the probability over all anchors and inputs that the three-vector lists $(a_j,b_j,u_j)$ fail the conclusion of Section 1 is $O(\delta)$. For the additive test in argument $j$ take an additional independent uniform $v_j$ in that argument. Use the four-vector list $(a_j,b_j,u_j,v_j)$ there and three-vector lists elsewhere. All three evaluated tuples, using $u_j,v_j,u_j+v_j$ respectively, then give their true values in a common normalized lift except with probability $O(\delta)$. The same reasoning for scalar multiples needs just the three-vector lists, with scalar zero built into the definition.

The anchors themselves are good with probability $1-O(\delta)$. Averaging the sum of these finitely many failure probabilities conditional on good anchors gives fixed good choices such that

- $f(u)$ is nonzero and represents $F(u)$ except on $O(\delta)$ of all vector tuples, counting zero inputs as exceptions,
- the additive identity in each argument fails with probability $O(\delta)$ on independent uniform inputs,
- for each $\lambda\in\mathbb F_q$ and each $j$, the identity with twist $\sigma'_j$ fails with probability $O(\delta)$.

In the additive identity the untouched arguments are the same across its three terms. These estimates need no independence between the different tests.

## 3. Correcting separate additivity

**Lemma 4.** Let $f$ be a map from a product of $m$ finite abelian groups to a finite abelian group. Let $\epsilon_j$ denote its failure probability for additivity in argument $j$, with independent uniform choices of all untouched arguments and the two inputs in that argument. There is a separately additive map within disagreement probability $C_m\sum_j\epsilon_j$ of $f$.

*Proof.* First take one input group and error $\epsilon$. If $\epsilon\ge1/8$ use the zero map. Otherwise, for a fixed $x$ put $D_x(y)=f(x+y)-f(y)$. On independent uniform $y,z$,
$$
 D_x(y)=D_x(y+z)
$$
except with probability at most $2\epsilon$, by the two additions with increment $z$. The two inputs $y,y+z$ are independent uniform. The collision probability is bounded above by the largest atom, so there is a unique most common value $g(x)$ with probability at least $1-2\epsilon$. The identity
$$
 D_{x+x'}(y)=D_x(y+x')+D_{x'}(y)
$$
shows that $g$ is additive, since all three most common values occur simultaneously for some $y$ by $6\epsilon<1$. On average $D_x(y)=f(x)$ except with probability $\epsilon$, giving disagreement between $f$ and $g$ at most $3\epsilon$.

For several arguments correct the last argument on every slice by this one-variable statement. The new map $g$ differs from $f$ on at most $8\epsilon_m$ of inputs. In each earlier argument its additive error is at most $\epsilon_j+24\epsilon_m$ by a union bound on the three evaluations. Regard $g$ as a map on the first $m-1$ groups with values in the group of homomorphisms on the last one. Any nonzero homomorphism is nonzero on at least half its input group, so the additive errors as a map into this group are at most twice the last displayed bounds. Induction and evaluation finish the proof. $\square$

We also use the fact that a nonzero separately additive map on $m$ arguments is nonzero on at least $2^{-m}$ of all tuples. Regard it as a homomorphism in one argument into the group of separately additive maps on the others, and induct from the one-variable observation.

Apply Lemma 4 to obtain $A: \prod_{j=1}^m U_j\to E$ separately additive within $O(\delta)$ of $f$. For fixed $\lambda,j$ the defect
$$
 A(\ldots,\lambda u_j,\ldots)-\sigma'_j(\lambda) A(u)
$$
is separately additive. For nonzero $\lambda$ it vanishes except with probability $O(\delta)$ by the estimates for $f$ and invariance of uniform inputs under scaling. For zero $\lambda$ it vanishes identically. By the preceding fact all defects vanish identically for sufficiently small $\delta$.

Define
$$
 T(x,u_1,\ldots,u_m)=A(u_1,\ldots,u_m)(x).
$$
It has the required twists and $b(T)=\Pr(A=0)=O(\delta)$. Conditioning $u$ to have no zero components changes probabilities by $O(\delta)$. The normal points $[A(u)]$ therefore agree with $F(u)$ except on $O(\delta)$ of projective tuples, counting zeros of $A$ as failures. Since the chosen hyperplanes differ from the fibers of $W$ by mean measure at most $\delta$, this proves the approximation in Theorem 1.

## 4. Uniqueness on a fixed neighborhood

Let $T'$ be another normalized twisted form and $A'$ its contraction to $E$. Suppose $\Pr(W\mathbin{\triangle}Z(T'))\le\eta$. Then with uniform vector tuples $u$, except with probability $O(\eta+\delta)$ we have
$$
 A'(u)=s(u) A(u),\qquad s(u)\in\mathbb F_q^\times,\quad A(u)\ne0.
$$
Indeed the discrepancy between the two zero relations is at most $\eta+O(\delta)$, and two distinct hyperplanes, or a hyperplane and the full space, have symmetric difference bounded below in measure by a fixed positive constant. Tuples with zero coordinates and the zeros of $A$ have probability $O(\delta)$. Define $s$ arbitrarily, with nonzero values, on the exceptional tuples.

Replace one coordinate $u_j$ by an independent $v_j$, leaving the others unchanged. The two values of $A$ are independent as vectors except with probability $O_q(\delta)$. For each nonzero coefficient pair, a linear combination of the two values is the value of $A$ at the corresponding combination in that argument with inverse-twisted coefficients. That argument is uniform and independent of the other inputs. The claimed bound follows by a union bound using $b(T)$.

Apply the proportionality statement at $u_j$, at $v_j$ and at $u_j+v_j$ with the other coordinates unchanged. All three inputs have the correct marginals. By additivity of both maps and independence of the two values of $A$, the three scalars agree except with probability $O(\eta+\delta)$. Replacing coordinates successively proves that two independent tuples have the same $s$ except with probability $O(\eta+\delta)$. Therefore a single value $s_0$ occurs with probability at least $1-O(\eta+\delta)$. The separately additive map $A'-s_0 A$ vanishes with that same estimate. Choose $\eta$ and $\delta$ small enough to make the exceptional probability below $2^{-m}$. This gives $A'=s_0 A$ everywhere. The twists must coincide since the form has a nonzero value. This completes Theorem 1. $\square$


## 5. Deletion at zero contractions

For any nontrivial additive character $\chi$ of $\mathbb F_q$, on uniform vector inputs we have
$$
 \mathbb E\chi(T)=b(T),\qquad
 \Pr(T=0)=\rho+(1-\rho)b(T).
$$
Indeed conditioning on all but one variable, the form is identically zero or has a uniform value, by surjectivity of a nonzero semilinear functional. In particular the probability of zero contraction is the same at every variable. Since $d\ge2$, a zero in any one variable forces zero contraction in a different variable. Hence $q^{-k_i}\le b(T)$ for every $i$.

Write $W_T$ for the relation obtained by the deletions in Theorem 2. Any surviving fiber is contained in a hyperplane by definition. Conditioning all vectors to be nonzero costs at most $d b(T)$ in total variation. The probability of some zero contraction before conditioning is at most $d b(T)$ by the union bound, so the density of $W_T$ differs from $\rho$ by at most $O_d(b(T))$.

For the reverse inequality set $\delta_T=\rho-\Pr(W_T)$. The fiber bound gives $q^{-k_i}=O_q(\delta_T)$ for all $i$. Let $\beta$ be the probability of a zero first contraction conditioned on the other vectors being nonzero. Those fibers were removed entirely and each remaining fiber has proportion at most $\rho$. Hence $\delta_T\ge\rho\beta$. It follows that
$$
 b(T)\le \beta+\sum_{i=2}^d q^{-k_i}=O_{q,d}(\delta_T).
$$
When the form is the one from Theorem 1, the deletion itself changes the relation on only $O(\delta)$ of projective inputs. This proves Theorem 2. $\square$

## 6. Face discrepancy

For small $\delta$ replace $W$ by $Z(T)$ at an error $O(\delta)$ and work on uniform vector tuples instead of projective points, lifting the tests by representatives and defining them arbitrarily with magnitude at most one at zero inputs. This change costs another $O(\delta)$ by the dimension bound. The centered zero indicator is
$$
 1_{\{T=0\}}-\rho=q^{-1}\sum_{\chi\ne 1}\chi(T)
$$
over the nontrivial additive characters. For each summand repeated Cauchy–Schwarz gives
$$
 \left|\mathbb E\chi(T(x))\prod_i g_i(x_{-i})\right|^{2^d}
 \le \mathbb E\chi\bigl(T(x_1^0-x_1^1,\ldots,x_d^0-x_d^1)\bigr)
 =b(T).
$$
At each step discard the bounded test missing one variable and duplicate that variable in the conditional average. The resulting signed sum inside the character is the form on pairwise differences by additivity. The differences are independent uniform vectors, proving the last equality. Summing and using Theorem 1 proves Theorem 3 for small $\delta$, and increasing the constant covers all remaining values. $\square$
