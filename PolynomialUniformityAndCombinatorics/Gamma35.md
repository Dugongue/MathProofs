# A dimension-free Lorentzian theorem for the Lassalle quotient

## The result

Take a finite or countable list with $\lambda_1=1$, $0\le\lambda_j\le q<1$ for $j>1$, and $\Lambda=\sum_j\lambda_j\le D<\infty$. Put
$$
 F(z)=\prod_j(1-\lambda_j z^2),\qquad
 H_{n,d}(x)=[z^n]\frac{\prod_{i=1}^d F(zx_i)}{F(z\sum_i x_i)} .
$$

**Theorem.** For all even $n\ge n_0(q,D)$ and **every** $d\ge2$ the polynomial $H_{n,d}$ is Lorentzian. Its support is all degree-$n$ exponents except the pure powers. For $|\alpha|=n-2$ the Hessian of $\partial^\alpha H_{n,d}$ has one positive and $d-1$ negative eigenvalues when $\alpha$ meets at least two coordinates. At a pure power $\alpha$ it has one positive, one negative and $d-2$ zero eigenvalues.

The threshold is independent of both the number of variables and the number of factors. The proof uses the principal pole and Bernstein coefficients from [Cinna Davis's proof](https://itsdavis.com/solved-conjectures/results/defant-engen-miller-lassalle/proof/) of [Defant, Engen and Miller's conjecture](https://arxiv.org/abs/1809.01340), together with a matrix lifting and a Schur complement. The key boundary identity retains a degree-$n-2$ coefficient exactly. An absolute asymptotic error alone would be too large to determine the small eigenvalues there.

## Matching interpretation

Arrange $n$ labeled points in cyclic order, split into $d$ consecutive intervals with sizes $a_i$. Count perfect matchings with an acyclic orientation of the crossing graph in which **every source joins different intervals**. Denote this number by $L(a)$. For all sufficiently large even $n$, simultaneously in all arities,
$$
                 \sum_{|a|=n} L(a)\frac{x^a}{a!}
$$
is Lorentzian with the signatures above. In particular for $i\ne j$,
$$
 L(\alpha+e_i+e_j)^2
 \ \ge\ L(\alpha+2e_i)L(\alpha+2e_j),
$$
with equality precisely when $\alpha$ is a pure power on a third coordinate (meaning its support is a singleton disjoint from $i,j$). Indeed a positive diagonal pivot in a nonsingular matrix of positive index one leaves a negative definite Schur complement. The pure case follows from the explicit block below.

To see the generating function, let
$$
 K(z)=\sum_{m\ge0}\frac{(-1)^mz^{2m}}{m!(m+1)!}.
$$
The unrestricted exponential generating function is $1/K(\sum_i x_i)$. Multiplication by $K(\sum_i x_i)$ selects an arbitrary signed subset of sources: these chords are noncrossing and hence counted by Catalan numbers, and all edges from selected to unselected chords are directed outwards. Cancellation leaves only the empty object. Multiplication of the unrestricted series by $\prod_i K(x_i)$ instead selects just those sources internal to individual intervals. Chords internal to different intervals cannot cross, so the selection works independently. This proves the stated quotient for $K$. By the [Bessel product](https://dlmf.nist.gov/10.21.E15), $K(j_{1,1}z/2)$ is $F(z)$ for $\lambda_j=(j_{1,1}/j_{1,j})^2$, where $j_{1,j}$ are the successively ordered positive zeros of $J_1$. The positive list is summable by the product expansion. Scaling changes only a common positive factor.

For $d=2$ the count is Davis's first-value refinement. The bivariate log-concavity problem already has all-order proofs, including [Davis](https://itsdavis.com/solved-conjectures/results/defant-engen-miller-lassalle/) and [Liu](https://hexagonmath.org/2612.08349v1). Here the assertion is eventual in degree and uniform in arity, controlling the whole Hessian.

## 1. A uniform coefficient estimate

Write $M=\prod_{j>1}(1-\lambda_j)^{-1}$ and $\theta_l=[z^{2l}]F(z)^{-1}/M$. Then $0\le\theta_l\le1$ and $1-\theta_l=O(\rho^{-l})$ for any fixed $\rho>1$ with $\rho q<1$. Indeed $\theta_l$ is a normalized partial sum of the coefficients of $\prod_{j>1}(1-\lambda_j w)^{-1}$, whose value at $\rho$ is at most $\exp(\rho D/(1-\rho q))$. In particular $M$ is uniformly bounded. All constants below may depend on $q,D$.

For a multi-index $r$ of order at most two put $N=n-|r|$, and take nonnegative integral $a$ with $|a|\le N$. With falling factorials, define
$$
 T_r(a)=\sum_{|m|\le N}
 \theta_{(N-|m|)/2}
 \frac{\prod_i(a_i)_{m_i}}{(N)_{|m|}}
 \prod_i [z^{m_i}]F^{(r_i)}(z).
$$
Only terms with even $N-|m|$ occur, by parity. Let $G(t)=\prod_i F(t_i)$, $t=a/n$. Then
$$
 T_r(a)=\partial^r G(t)+O(1/n).
$$
For the first derivatives the **sum** of absolute errors is $O(1/n)$, and likewise for the off-diagonal second derivatives when $a$ is fixed. Diagonal errors are bounded individually.

Here are details of dimension uniformity. The absolute coefficient series of $F$ and its first two derivatives are majorized by the corresponding derivatives of $\exp(Dz^2)$. Denote the absolute product coefficient in the summand by $c_r(m)$. For every fixed $B>1$ the sums
$$
 \sum_m c_r(m) B^{|m|} t^m
$$
are uniformly bounded, also after summation over first derivatives or over mixed derivatives. Indeed the exponential product is at most $\exp(DB^2)$, and those two sums introduce factors bounded by $2DB\sum_i t_i$ or its square.

Write $s=|m|$. For $s\le N$ replacing $n^s/(N)_s$ by one costs at most $O((s+2)^2(2e)^s/n)$, by $1-\prod(1-u_i)\le\sum u_i$ and $(N)_s\ge (N/e)^s$ (take the top $s$ factors of $N!$ and compare the mean logarithm with its integral). After division by $n^s$, replacing the numerator by $t^m$ costs at most
$$
 \frac1n\sum_{i:m_i\ge2}\binom{m_i}{2}t^{m-e_i}
$$
by counting repeated choices. This latter error is summable with all the asserted uniformities even with a fixed exponential weight in $s$: absorb polynomial factors by increasing $B$, and the remaining monomial contains at least one $t_i$. In detail, in the exponential majorant restricted to $m_i\ge2$, dividing the $i$ factor by $t_i$ leaves a bound $O(t_i)$ for each of the three possible derivative orders. Any other first derivative coordinate still contributes $O(t_j)$. Sum using $\sum t_i\le1$, separating whether $i$ is a differentiated coordinate. Finally $s>N/2$ gives an exponentially small tail by increasing $B$, and at smaller $s$ the $\theta$ error is exponentially small. This proves the estimates.

## 2. Support and the lifted Hessian

Set $Q_n(a)=a![x^a]H_{n,d}/(n!M)$ for $|a|=n$. Expansion gives $Q_n(a)=T_0(a)$. Increasing a coordinate of the argument of $T_0$ by one gives a first difference $T_{e_i}/n$, and taking another difference gives $T_{e_i+e_j}/(n(n-1))$, by the falling factorial difference rule.

For each fixed small $\delta>0$, if $\max t_i\le1-\delta$, then $G(t)$ is bounded below by a positive constant depending only on $\delta,q,D$: use $\log(1-u)\ge-u/(1-u)$ in the product. Near a vertex $e_p$, $\partial_p G$ is bounded above by a strictly negative constant because $F'(1)=-2/M$ and the entire majorant bounds second derivatives. Other first partials are $O(t_i)$. Thus for $\delta$ sufficiently small, $a_p=n-s$ and $0\le s\le\delta n$,
$$
                       Q_n(a)\asymp s/n .
$$
Indeed $Q_n(ne_p)=0$ by cancellation, and moving each unit from $p$ to any other coordinate increases the coefficient by an amount between two fixed positive multiples of $1/n$, by the first difference formula on the common predecessor and §1. Together these facts give the support claim, also at degree $n-2$ for sufficiently large $n$.

Fix $|\alpha|=n-2$ and now take $t=\alpha/n$. Set $C=T_0(\alpha)$, $b_i=T_{e_i}(\alpha)$, $A_{ij}=nT_{e_i+e_j}(\alpha)/(n-1)$. Then
$$
 Q_n(\alpha+e_i+e_j)= C+(b_i+b_j)/n+A_{ij}/n^2.
$$
The matrix on the left is a positive scalar multiple of the Hessian in the theorem. Its form on a vector $v$ is the restriction of
$$
               \mathcal B=\begin{pmatrix} C&b^t\\ b&A\end{pmatrix}
$$
via $v\mapsto(\sum v_i,v/n)$.

When $\max t_i\le1-\delta$, this larger matrix has one positive and all other eigenvalues negative. Indeed the Schur complement of $C>0$ differs in operator norm by $O_\delta(1/n)$ from
$$
      G(t)\nabla^2\log G(t)\preceq-2G(t)I .
$$
The bound follows by differentiating each $\log(1-\lambda_j t_i^2)$ twice and retaining the first factor. The error bound follows from §1, using the diagonal maximum and the sum of off-diagonal errors, and $\|\nabla G(t)\|_2=O(1)$. The restricted form has a positive vector by support, hence the asserted nonsingular signature since the orthogonal complement of a positive vector in this form is negative definite.

## 3. The boundary Schur complement

Suppose $t_p>1-\delta$. Put $s=n-2-\alpha_p$ and $u=s/n$. Let $J$ index all coordinates except $p$. Two estimates retain the necessary small scale:
$$
 A_{JJ}=-2\Lambda\frac n{n-1}Q_{n-2}(\alpha) I_J + E,
 \qquad \|E\|_{\rm op}=O(u^2),\qquad
 \|A_{pJ}\|_2=O(u).
$$
For the diagonal split $F''(z)=-2\Lambda F(z)+O(z^2)$ in the coefficient formula. The first term is exactly the displayed degree-$n-2$ contribution, with its own correct $\theta$ factors. The other has absolute bound $O(t_i^2)$ since its constant and linear coefficients vanish. Similarly a mixed entry is $O(t_it_j)$ because both first derivatives start in degree one. These estimates use the same absolute majorant with $n^s/(N)_s\le(2e)^s$ for summation degree $s$ as in §1. Also $\|b_J\|_2=O(u)$ by the one-derivative bound with its vanishing constant.

We have $|A_{pp}|=O(1)$, $C=O(u+1/n)$, and $b_p$ is bounded away from zero by §1 and the vertex estimate. The principal block on the scalar and $p$ coordinates therefore has negative determinant bounded away from zero and bounded inverse when $\delta$ is small and $n$ large. Taking its Schur complement changes $A_{JJ}$ in norm by $O(u^2)$. If $s>0$, §2 at degree $n-2$ gives $Q_{n-2}(\alpha)\gg u$. Choosing $\delta$ sufficiently small, then $n$ sufficiently large, the complement is negative definite. All the boundary constants can be fixed first on one small vertex neighborhood and used on smaller ones. This proves the required inertia as before.

For $s=0$ the entire $J$ block and both cross rows to $J$ vanish in the lifted form. In the restricted matrix the $pp$ entry is zero, the $pJ$ entries are identical and positive, and the $JJ$ entries are all identical and positive. This gives rank two with one eigenvalue of each sign and proves the equality description.

Finally the support is the integral simplex cut by the coordinate bounds $a_i\le n-1$. It satisfies symmetric exchange by moving one unit between any surplus and deficit coordinates. Thus the Hessian criterion in [Brändén and Huh, Theorem 2.25](https://arxiv.org/abs/1902.03719) gives Lorentzianity, as claimed. The proof leaves the small-degree multivariate cases outside its scope.

The cited collection credits [Cinna Davis](https://itsdavis.com/) and [OpenAI Codex](https://itsdavis.com/solved-conjectures/).
