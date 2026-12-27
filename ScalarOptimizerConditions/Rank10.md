# How fixed vector dimension forces a gap in the scalar profile

Write $K$ for the real Grothendieck constant, $I=1/K$ and $K(d)$ for the constant with vector dimension at most $d$. For a mixture of odd Gaussian scalar correlations $H(t)=\sum_{j\ {\rm odd}}c_jt^j$ write
$$
 R(H)=\sum_{j>1}|c_j|,\qquad L(H)=c_1-R(H).
$$
The tests on the two sides are real, odd and bounded by one. Include limits in coefficient norm. By [Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477), $\sup_H L(H)=I$ and $I\le1000/1773$. The coefficient norm is at most one by Hermite orthogonality.

**Theorem.** For $d\ge1$ put $\delta_d=1/(1000\cdot8^d)$. Every such correlation satisfies
$$
 \boxed{\displaystyle
 \frac1{K(d)}-I\ \ge\ \frac1{3}
 \left[\delta_d R(H)-(I-L(H))\right].} \tag{1}
$$
In particular if $K(d)=K$, there is a minimizing profile with $|q_j|\le1-\delta_d$ at every odd $j>1$. All near-optimal correlations would then satisfy
$$
 \|H-It\|_1\le (1+2/\delta_d)(I-L(H)).
$$
Conversely, failure of a uniform linear estimate of this kind implies $K(d)<K$ for every finite $d$. The theorem does not decide whether the estimate holds for the unrestricted problem.

## 1. Nearby degrees cannot stay close to the same endpoint

A real profile with $|q_j|\le1$ acts by coefficient pairing, with $v(q)=\sup_H q(H)$. Suppose $q_1\ge1-10^{-4}$ and $v(q)\le I+10^{-4}$. For any odd series $p$ of coefficient norm at most one we have
$$
 0.89306 q(p)+0.012 q(p^3)\le(\pi/2)(I+10^{-4}). \tag{2}
$$
Indeed for $P(t)=0.89306t+0.012t^3$, the sine of $P$ has coefficient norm below one. One direct rational check is
$$
 \sum_{j=1}^{39}\left|\sum_{n=1,3,\ldots,13}
 \frac{(-1)^{(n-1)/2}}{n!}[t^j]P(t)^n\right|+2/15!<0.999988.
$$
The last term covers the remaining Taylor series since $\|P\|_1<1$. Thus $\sin(P(p))$ has norm at most one. It can be used as the correlation of two standard normals by summing independent Gaussian inputs of grade $j$ with weights equal to the square roots of the absolute coefficients, changing signs on one side and padding with independent normals. This is the graded formulation in the cited paper. Taking common hyperplane signs gives $2P(p)/\pi$, since $|P(p)|<\pi/2$ on the real interval. This proves (2).

For $p=t$, (2) gives $q_3<-1/2$. For any odd $j$ and sign $s$, if $s q_j\ge0.999$, then
$$
 s q_{j+2}<1/2. \tag{3}
$$
Otherwise take $p=(2t+st^j)/3$. Then $q(p)\ge0.999$, and the term with one copy of $st^j$ in the cubic has weight $4/9$, giving $q(p^3)\ge-1+(4/9)(3/2)=-1/3$. These bounds contradict (2), using $\pi<355/113$. Thus every minimizing profile with $q_{j+2}-q_j\to0$ has a uniform gap on the tail. A fixed vector dimension will control the initial indices as well.

## 2. A tensor estimate

For each integer $j\ge1$, the kernel on the real unit sphere in dimension $d$ given by
$$
 (x\cdot y)^{j+2}-\alpha_j(x\cdot y)^j,\qquad \alpha_j=(j+1)/(j+d),
$$
is positive semidefinite. Here is an elementary proof. Let $A_j$ on symmetric tensors of order $j$ append the metric tensor $\sum_i e_i\otimes e_i$ and then symmetrize by orthogonal projection. Its adjoint is trace on two slots. Write $b_j=\|A_j\|^2$. Then $b_0=d$ and for $j\ge1$
$$
 \binom{j+2}2 b_j \le d+2j+\binom j2 b_{j-2},
$$
omitting the last term for $j=1$. Indeed in the inner product of the original tensor with its symmetrization, the new metric occupies one of the unordered pairs of slots. For input tensor $T$ of norm one the original pair contributes $d$, each of the $2j$ pairs sharing one slot contributes one, and a disjoint pair contributes $\|\operatorname{Tr}T\|^2$. These identities follow by summing the two equal indices of each metric. Induction yields $b_j\le1+(d-1)/(j+1)$, since for $j\ge2$ the excess numerator over $\binom{j+2}2$ is at most $(1+j/2)(d-1)$.

Now $A_j^*x^{\otimes(j+2)}=x^{\otimes j}$. Subtracting the Gram matrix of the images under the contraction $\sqrt{\alpha_j}A_j^*$ from the original Gram matrix proves the claim. The residual diagonal equals $1-\alpha_j$.

## 3. Applying the estimate to arbitrary finite matrices

Normalize the unrestricted vector optimum of a nonzero real matrix to one. Write $S$ for its sign optimum and $V_d$ for its dimension-$d$ vector optimum. Take unit vectors attaining $V_d$ and define
$$
 q_j=\sum_{i,k}a_{ik}(x_i\cdot y_k)^j,\qquad j\ {\rm odd}.
$$
We have $|q_j|\le1$ by tensor powers, $q_1=V_d$ and $v(q)\le S$ by applying a common standard Gaussian matrix to the vector arguments and using bounded scalar tests. The kernel in Section 2 gives
$$
 |q_{j+2}-\alpha_j q_j|\le1-\alpha_j. \tag{4}
$$
Indeed its values on all the row and column vectors are Gram entries of vectors with squared norms $1-\alpha_j$.

Suppose $V_d\ge1-10^{-4}$ and $S\le I+10^{-4}$. For odd $j\ge4d$, (4) gives $|q_{j+2}-q_j|\le2(1-\alpha_j)\le0.4$. Thus (3) gives $|q_j|<0.999$. For $3\le j<4d$, (4) propagates each of $1\pm q_j$ forward with factor at least $\alpha_j$. Start $1+q_j$ at degree one and $1-q_j$ at degree three, both with initial value greater than one. Either product of factors is bounded below by
$$
 \prod_{i=1}^{2d}\frac{i}{i+d}
 =\binom{3d}{d}^{-1}\ge 8^{-d}.
$$
Indeed there are at most $2d$ factors and the $i$th numerator in the actual product is at least $i$, with denominator exceeding it by $d-1$. We conclude $|q_j|\le1-\delta_d$ at every higher index.

Take matrices for which $S/V_d$ tends to $1/K(d)$. If the latter is less than $I+10^{-4}$, eventually $S\le S/V_d<I+10^{-4}$ and $1-V_d\le (S/V_d-I)/I$ since $S\ge I$. To ensure the preceding hypotheses, first restrict to $1/K(d)-I< 1/20000$, using $I>1/2$. In that case
$$
 L(H)+\delta_d R(H)\le S+(1-V_d)c_1
 \le I+3(S/V_d-I)
$$
since $|c_1|\le1$. Pass to the limit. If instead $1/K(d)-I\ge1/20000$, (1) is immediate from $\delta_d R(H)\le 1/8000$ and $L(H)\le I$.

In the equality case take a coordinatewise subsequential limit of the profiles. All coefficient pairings pass to the limit by absolute summability, giving the asserted minimizing profile. Its gap gives $\delta_d R(H)\le I-L(H)$ directly. Finish by $|c_1-I|\le R(H)+I-L(H)$.
