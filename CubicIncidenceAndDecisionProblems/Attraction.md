# Undecidable stability under constant forcing alone

One fixed rational quadratic vector field in a fixed dimension suffices. Add a small rational constant vector. Even on inputs for which all trajectories converge to the supplied unique equilibrium, its Lyapunov stability is undecidable. Alternatively one can hold the constant vector fixed and vary only one column of the linear part. In both versions the Jacobians at the equilibria have the same diagonal form up to rational similarity.

We use [the quadratic realization and shadowing arguments](../CubicSectionsAndQuadraticFlows/Stability.md) and [the frozen polynomial system](../UniversalDynamics/README.md). In particular the undecidability results depend on the [fixed replicator reduction](../FixedReplicator/README.md) with its Yuan–Sun and Ganz inputs. The new issue is that promoting the changing coefficients to dynamically relaxing states must preserve convergence even from arbitrary initial conditions far from all consistency equations.

## 1. A quadratic realization insensitive to transient parameter errors

Let $x=(p,w)$ and $F(x)=(0,F_w(p,w))$ be polynomial of degree $d\ge2$. On each compact parameter set suppose that for all sufficiently large $|w|$,

$$
 \langle w,F_w(p,w)\rangle\le -c |w|^{d+1}
$$

for some uniform $c>0$. Put $u_0=1$, $u_1=x$, $u_k\in\operatorname{Sym}^k$ of the state space, $2\le k\le d$. Use symmetric products. Write $V=L(u_0,\ldots,u_d)$ by replacing the homogeneous terms of $F$ with linear functions of the corresponding tensor variables, with zero parameter components. Drive the system by a differentiable path $p(t)$ with

$$
 |p(t)-a|+|\dot p(t)|\le C e^{-\nu t}.
$$

Keep the higher equations oblivious to the drive, using

$$
 \dot w=V_w,\qquad
 \dot u_k=k u_{k-1}V-\lambda_k(u_k-xu_{k-1}).
$$

**Theorem 1.** For positive damping constants all forward trajectories are global and bounded, with $u_k-x^k$ decaying at every exponential rate below $\min(\nu,\lambda_2,\ldots,\lambda_d)$. On any fixed compact set of limits $a$, taking all the rates sufficiently large makes each forward trajectory exponentially asymptotic from some time onward to a trajectory on the power graph with constant parameter $a$. If all solutions at $a$ converge to $w=0$, all driven trajectories converge to $\iota(a,0)$, where $\iota(x)=(x,x^2,\ldots,x^d)$. If zero is stable at $a$, the driven state stays arbitrarily near that graph point whenever both its initial distance and $C$ are sufficiently small.

**Proof.** Write $e_k=u_k-x^k$, $e_1=0$, $b=(\dot p,0)$, and let $D$ act by $\lambda_k$ in degree $k$. Define $(N(v)e)_k=kv e_{k-1}$ and $(M(v)e)_k=v e_{k-1}$. Differentiation gives

$$
 \dot e=N(\dot x)e+[D(-I+M(x))-N(b)]e+h,\qquad h_k=-k x^{k-1}b .
$$

The operators $N(v)$ commute, so $z=\exp(-N(x))e$ has the displayed bracket conjugated by $\exp(-N(x))$ as coefficient matrix and inhomogeneous term $\exp(-N(x))h$. These exponentials are finite sums. The diagonal blocks remain $-\lambda_k I$. For $X(t)=1+\sup_{0\le s\le t}|x(s)|$, each block from $j<k$ into $k$ is bounded at time $t$ by a constant times $X(t)^{k-j}$. The forcing in degree $k$ is bounded by a constant times $C e^{-\nu t}X(t)^{k-1}$.

Take $0<\mu<\min(\nu,\lambda_2,\ldots,\lambda_d)$. Integrating the triangular system one degree at a time gives

$$
 |e_k(t)|\le B (|e(0)|+C)e^{-\mu t} X(t)^{k-1}.
$$

Indeed the estimate holds first for $z$, since the lower-degree contributions have powers at most $(j-1)+(k-j)$ and each exponential convolution costs at most $1/(\lambda_k-\mu)$. Transforming back preserves the estimate. Constants are uniform for bounded initial data, limits and $C$ at fixed rates.

At a first hit of a large radius $R$ by $w$, the parameters remain bounded and $X(t)=O(1+R)$. The error in the radial inner product is at most $O((1+R)^d)$, less than the inward term for sufficiently large $R$. Thus solutions are bounded and global. Once $p$ is within distance one of its limit and $|V-F(x)|\le1$, a ball depending only on the compact set of limits absorbs all trajectories in $w$, with uniform entry time on bounded initial and drive data. This follows by integrating the strictly negative radial bound outside that ball.

On a larger ball with margin two, the equation for $w$ differs from $\dot w=F_w(a,w)$ by a forcing bounded by $A e^{-\mu t}$, using the parameter Lipschitz bound there and the global error estimate. Choose rates so $\mu$ exceeds the uniform spatial Lipschitz constant $H$ on this larger ball. Precompose the frozen field with projection to the ball. Integrating this extended field backwards from any terminal point of the driven trajectory gives a discrepancy at earlier time $t$ of at most $A e^{-\mu t}/(\mu-H)$ by Gronwall. Starting sufficiently late, this bound is below the margin. A convergent subsequence of initial comparison points at that starting time as terminal times tend to infinity gives an exact frozen trajectory with the same estimate for all subsequent times. This proves asymptotic tracking.

For initial data near the graph equilibrium, the global bound is uniform and $A$ can be taken proportional to $|e(0)|+C$ up to any first exit from the larger ball. The same finite terminal-time comparison starts close enough to zero that frozen stability prevents this exit and ensures the requested smallness for every terminal time. The error and parameter estimates give the assertion in all coordinates. $\square$

## 2. A fixed field, a single changing column, and equal spectra

**Theorem 2.** There is a fixed rational quadratic field $P$ with $P(0)=0$ such that deciding Lyapunov stability of the unique equilibrium of

$$
 \dot y=P(y)+c
$$

is $\Sigma^0_1$-hard on rational inputs $c$ promised to have every forward trajectory converging to that equilibrium. Its rational coordinates can be supplied. Both $c$ and the equilibrium may tend to zero at any prescribed positive effective rate. The unforced field has globally asymptotically stable zero.

Alternatively a fixed rational quadratic field with constant term admits the same hardness when the only change is a linear perturbation $v\ell^t y$ for one fixed coordinate functional $\ell^t$. The unperturbed equilibrium in this version is globally asymptotically stable. In either family the Jacobians at the marked equilibria are rationally similar to a common diagonal integer matrix. All nonzero eigenvalues are negative. On negative instances the equilibrium admits a nonconstant homoclinic orbit.

**Proof.** Use the frozen degree-eleven field from the cited angular construction. Its moving part is homogeneous of degree nine in $w$ with quadratic parameter coefficients, plus $-|w|^{10}w/2$. The parameter is $p=(d_0,P_1,P_2)$, consisting of a scalar and two payoff tables. The construction gives a rational parameter for each machine. All solutions at that parameter converge to zero, halting gives stability and nonhalting gives a nonconstant orbit tending to zero at both ends. Positive rational scaling of the parameter preserves these facts by simultaneous spatial scaling and time change. Thus use parameters $a$ in the unit ball and arbitrarily close to zero. At zero parameter the moving equation is purely inward radial damping.

In Theorem 1 take distinct sufficiently large positive integers $\lambda_k$ and two further distinct large positive integers $\beta,\gamma$ different from all the damping rates. First prescribe

$$
 \dot p=-\beta p+\beta a .
$$

Only the constant forcing changes. Alternatively add a single state $s$ and prescribe

$$
 \dot s=\gamma(1-s),\qquad \dot p=-\beta p+\beta a s .
$$

Here only the column multiplying $s$ changes. Both drives satisfy the exponential hypothesis, with any $\nu$ below the smaller filter rate. In the second case this follows by solving for $s-1$ and integrating the forced linear equation for $p-a$. In both cases $C$ can be bounded by a fixed multiple of the initial filter displacement on the unit parameter ball. Theorem 1 now gives convergence, uniqueness and stability in the positive case. The graph with filters at equilibrium carries the original flow, giving the homoclinic witness in the negative case. Starting far enough back on that orbit violates stability.

At the graph point use linearized coordinates obtained from $(s,p,e_2,\ldots,e_d,w)$, omitting $s$ in the first version. The filter blocks come first. The displayed error equation is lower triangular after linearization because $b=0$ and the errors vanish there. Variations of $h$ depend only on filter variations. The moving equation has zero derivative in $w$ at zero in these coordinates. The diagonal blocks therefore have scalar entries $-\gamma$ if present, $-\beta$, the $-\lambda_k$, and zero, all distinct between blocks. Solving the block eigenvector equations successively proves rational diagonalizability. The required smallness follows from rational scaling and continuity of $\iota$. $\square$

## 3. An arbitrarily large dimension gap under a fixed linear observation

**Theorem 3.** For each fixed $m\ge1$ there is a fixed rational quadratic field with constant forcing as in Theorem 2 and a fixed rational linear observation into $\mathbb R^m$ for which the following promise problem is undecidable. Either the compact global attractor is a singleton or it contains an embedded $m$-torus and its observation is a nondegenerate cube $[0,h]^m$. The singleton projects to zero. In both cases every trajectory converges to the same equilibrium. Every invariant probability is the point mass there. For every continuous scalar observable its time averages converge uniformly on bounded initial sets to the equilibrium value.

**Proof.** Use $m$ independent copies of the first system of Theorem 2 with identical forcing. For one copy take as scalar observation the trace of the moving-variable block of $u_2$. On the power graph this equals $|w|^2$.

There is a common compact absorbing ball for each system on bounded initial sets by the estimates of Theorem 1, including the filter convergence. For a fixed system write $\phi_t$ for its flow and $B$ for such a ball. The nested compact connected sets

$$
 K_T=\overline{\bigcup_{t\ge T}\phi_t(B)}
$$

are compact by the bounded-orbit estimates and connected by continuity on $[T,\infty)\times B$. Their intersection is precisely the set of states on bounded complete orbits. Indeed limits from times tending to infinity have predecessors at every integer depth by compactness and a diagonal subsequence, with all intermediate times uniformly bounded. Conversely the bounded range of a complete orbit is absorbed into $B$, so every point of that orbit belongs to every $K_T$. Nested compactness gives uniform attraction of $B$ and hence of each bounded set. This is the compact global attractor.

Every bounded complete orbit has constant equilibrium filters by backward boundedness. Then all errors vanish by induction in degree, using the error equations. In a stable instance convergence to the equilibrium is uniform on compact sets by stability, continuous dependence and a finite subcover. A bounded complete orbit must therefore be constant by applying this uniform convergence on its compact closure to earlier points. In an unstable instance the homoclinic witness plus its limiting point embeds a circle. Indeed the trajectory is injective by uniqueness and nonperiodicity, and extends continuously and injectively to the one-point compactification of the line. The scalar image of the connected compact attractor is a closed interval starting at zero, and the witness makes its upper endpoint positive. Complete bounded orbits in the product are exactly independent tuples of such orbits. This gives the claimed torus and cube. The cube has no asserted uniform positive side length.

For any invariant probability, integrate bounded continuous observables and pass to the limit by pointwise convergence and dominated convergence. This gives the equilibrium point mass. On a bounded set of initial conditions, trajectories all lie in a common compact ball. Any weak subsequential limit of occupation probabilities along times tending to infinity, even with varying initial conditions, is invariant by shifting the integration interval by a fixed time. Compactness of probabilities on that ball and uniqueness of the limit give the uniform assertion, including for continuous observables unbounded outside the ball. $\square$

The torus is a subset. No claim about its survival in the homology of the full attractor is required.
