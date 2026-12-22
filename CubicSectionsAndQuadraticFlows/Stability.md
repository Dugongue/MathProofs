# Quadratic flows with undecidable stability despite global pointwise convergence

Even in degree two and fixed dimension, pointwise convergence of every solution to a unique equilibrium does not make Lyapunov stability decidable. The quadratic part can stay fixed while the linear part varies within one rational similarity class. There is also a single forward complete quadratic equation in which the input is a marked equilibrium. The key issue in lowering degree is to control every initial condition outside the monomial embedding.

All stability statements concern forward time. A bounded complete trajectory is defined and bounded on the entire real line. Norms on symmetric powers can be any fixed Euclidean coefficient norms. Use symmetric multiplication, so the derivative of $x^k$ is $kx^{k-1}\dot x$.

## 1. A global quadratic realization

Consider a real polynomial field on $x=(p,w)$ with parameters $p$ constant, possibly absent. Write $\dot x=F(x)$, of degree $d\ge 2$, and assume for some $c>0$, locally uniformly in $p$,

$$
\langle w,F_w(p,w)\rangle\le -c|w|^{d+1}
\quad\text{for sufficiently large }|w|.
$$

The constants may depend on the compact parameter set. Write $F(x)=L(1,x,\ldots,x^d)$ by homogeneous parts, with the parameter components of $L$ identically zero.

**Theorem 1.** For any $\lambda>0$ the following quadratic system is forward complete. With $u_0=1$, $u_1=x$, $u_k\in\operatorname{Sym}^k(\mathbb R^{\dim x})$, put

$$
 V=L(u_0,\ldots,u_d),\qquad
 \dot x=V,\qquad
 \dot u_k=k u_{k-1}V-\lambda(u_k-xu_{k-1})\quad(2\le k\le d).
$$

The graph $\iota(x)=(x,x^2,\ldots,x^d)$ carries the original flow. Every bounded complete trajectory lies on it. Bounded sets have bounded forward orbits, and the errors $e_k=u_k-x^k$ decay uniformly there at every exponential rate less than $\lambda$. Every compact set of parameters admits a common compact absorbing set for all bounded sets in those slices.

**Proof.** Invariance follows by differentiation. With $e_1=0$ the errors satisfy

$$
\dot e_k=-\lambda e_k+k\dot x\,e_{k-1}+\lambda x e_{k-1}.
$$

A bounded complete solution has $e_2=0$ by backward boundedness, then $e_3=0$, and so on. To bound forward solutions one cannot simply assume a bound for $\dot x$.

On vectors indexed by degrees $2,\ldots,d$, let $(N(v)e)_k=kv e_{k-1}$ and $(M(v)e)_k=v e_{k-1}$. All $N(v)$ commute by symmetry. Write

$$
 e(t)=e^{-\lambda t}\exp(N(x(t)))\,z(t).
$$

Then $\dot z=\lambda\exp(-N(x)) M(x)\exp(N(x))z$. The block from degree $j$ to $k$ vanishes unless $j<k$ and is homogeneous of degree $k-j$ in $x$. Both exponentials are finite triangular sums. Thus, for $X(t)=1+\sup_{0\le s\le t}|x(s)|$,

$$
 |e_k(t)|\le C e^{-\lambda t}(1+t)^{k-2} X(t)^{k-2}.
$$

Indeed for $z_k$ the same estimate without the exponential decay follows by integrating successively from degree two. Each contribution from $j<k$ adds one time power and at most $k-j$ powers of $X(t)$. Transforming back preserves this bound. The constant is uniform for bounded initial data and can be taken proportional to the initial error on such sets.

At the first hit of a large radius $|w|=B$ from below, $X(t)\le 1+|p|+B$. The extra term in $\langle w,\dot w\rangle$ from $L(0,0,e_2,\ldots,e_d)$ is at most $C'(1+B)^{d-1}$ uniformly in time. The inward term dominates, precluding the hit. This bounds every coordinate and proves forward completeness and error decay. Once errors are small the inward estimate holds with half its constant outside a fixed sufficiently large ball depending only on the compact parameter set. Integration gives uniform eventual entry for each bounded set. Bounds on the powers and errors give a common absorbing set. $\square$

## 2. Shadowing and the transfer of stability

**Theorem 2.** Fix a compact parameter set. For sufficiently large $\lambda$ each lifted forward trajectory is exponentially asymptotic to a trajectory on the graph with the same parameters, starting the comparison at some finite time. Consequently pointwise convergence of every orbit in a slice to one equilibrium transfers exactly to the lifted slice. Stability at an equilibrium also transfers in both directions, uniformly for compact families of equilibria possessing a common stability modulus. For a bounded family of equilibria it suffices here to have a uniform neighborhood estimate even if nearby parameters do not have global convergence.

**Proof.** Choose a closed ball of radius $B$ in $w$ containing all eventual orbits with margin two, using the inward estimate in Theorem 1, and containing the equilibria under consideration with the same margin. On this ball let $H$ bound the spatial Lipschitz constants of $F_w$ over the compact parameter set. Extend each slice field to all space by precomposing with nearest-point projection onto the ball. This gives a globally Lipschitz complete flow. Importantly $B$ and $H$ can be chosen before $\lambda$, since the eventual radius only requires the additive perturbation to be at most one.

Choose $\lambda>\mu>H$. If a path $w(t)$ in the ball solves the extended equation with additive forcing of norm at most $A e^{-\mu t}$, there is an exact extended orbit $v$ with

$$
 |v(t)-w(t)|\le A e^{-\mu t}/(\mu-H).
$$

To prove this, start an unforced trajectory at $w(T)$ at time $T$ and run it backward. Its distance from $w(t)$ is bounded by the integral of $e^{H(s-t)} A e^{-\mu s}$ from $t$ to $T$ by Gronwall. Comparing two terminal times $T'>T$ gives at time zero an upper bound $A e^{-(\mu-H)T}/(\mu-H)$ on the difference. Take the limit of the initial points. Applied sufficiently far along a lifted trajectory, Theorem 1 makes the constant $A$ in restarted time arbitrarily small. Thus the shadow stays in the original ball and solves the actual equation. The errors in all higher powers decay as well.

For stability use a common bounded neighborhood of the lifted equilibria. Theorem 1 bounds the orbits from it, so the forcing constant from time zero is bounded by a fixed multiple of the initial error. Up to any first exit from the ball use the finite terminal-time estimate with that exit as terminal time. The unforced comparison starts arbitrarily close to the equilibrium as the lifted initial data approach the graph equilibrium. By stability it stays arbitrarily close, precluding the exit. Using the estimate for any finite terminal time now proves stability, since the lifted errors stay small and powers are uniformly continuous on the ball. All estimates are uniform when the original stability estimate is uniform. The converse follows by restriction to the graph. $\square$

## 3. Hardness at the first nonlinear degree

We use the angular construction and uniform stability estimates in [Stability inside global pointwise convergence](../UniversalDynamics/README.md), including its [fixed-size replicator input](../FixedReplicator/README.md). The latter uses [Yuan and Sun](https://hexagonmath.org/pdf/2612.05984v1) and [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92). The hardness results inherit these dependencies.

The input we need is the frozen homogeneous field of degree eleven from that construction, before the optional constant time scaling. Denote its coordinates by $p=(d_0,P,S)$ and $w$, with $p$ constant. The moving part is a degree-nine form in $w$ with quadratic parameter coefficients minus $\|w\|^{10}w/2$. The inward bound of Theorem 1 holds locally uniformly. For each machine the construction supplies rational $p=(1,A,B)$ such that every trajectory in that slice tends to zero in $w$. Halting gives stability of $w=0$ uniformly for all nearby parameters. Nonhalting gives a nonconstant bounded complete trajectory tending to zero at both ends. These properties persist under simultaneous positive scaling of the marked parameters, by homogeneity with a constant time rescaling.

**Theorem 3.** There is a single forward complete integer quadratic field with a polynomial graph of equilibria over a linear parameter space. Deciding ambient Lyapunov stability at a rational point of this graph is $\Sigma^0_1$-hard. The reduction points can approach the origin at any prescribed positive effective rate. Within each marked invariant affine slice every forward trajectory converges to the marked equilibrium. On negative instances that slice contains a nonconstant homoclinic orbit to the equilibrium.

**Proof.** Apply Theorems 1 and 2 to the frozen field in all variables with the compact parameter ball $\|p\|\le 2$, taking an integer $\lambda$ sufficiently large. All original coefficients are rational, and a single positive integer time scaling clears the denominators. The field is fixed and complete forward even outside the ball by Theorem 1. The marked points are $\iota(p,0)$. Scale the original marked parameter by a positive rational to have norm below one and to give any desired positive rational bound on the norm of this graph point. For instance the bound can be chosen separately from each machine index before computing the point. The global convergence assertion in the slice follows from Theorem 2, and the homoclinic witness lifts exactly. Such a witness violates stability by starting far enough in its past. In the halting case Theorem 2 transfers the common neighborhood estimate. Nearby points need not have the marked parameters, but the parameters stay constant and the equilibrium graph depends continuously on them. This proves ambient stability. $\square$

**Theorem 4.** In fixed dimension there is a fixed homogeneous quadratic map $Q$ with rational coefficients and a computable family of rational matrices $D$ lying in a single rational similarity class such that the systems

$$
\dot y=Dy+Q(y)
$$

have a unique equilibrium at zero and all trajectories converge to it. Lyapunov stability of zero is $\Sigma^0_1$-hard in this family. The eigenvalues of $D$ belong to $\{0,-\lambda\}$ and zero is semisimple. One may instead fix the entire linear part and vary only the homogeneous quadratic part by rational changes of basis.

On the same family, existence of a nonconstant homoclinic orbit and existence of a nonsingleton bounded complete orbit are both $\Pi^0_1$-hard. The degree is optimal for the stability assertion.

**Proof.** Restrict the rational system used in Theorem 3, before clearing denominators, to each marked affine slice and center at its graph equilibrium by translation. These slices are parallel and translation preserves the highest quadratic part. Theorem 3 gives the assertions about convergence and stability, since failure already occurs in the exact slice.

To verify similarity, use the coordinates $(w,e_2,\ldots,e_{11})$ from Theorem 1 on the slice. Their derivative at the equilibrium is an invertible rational change of basis. The linearization in these coordinates is

$$
 \begin{pmatrix}
 0 & C\\
 0 & -\lambda I+\lambda M((p,0))
 \end{pmatrix}.
$$

Indeed the original moving part has no linear term in $w$, and the factor $\dot x$ multiplying errors vanishes at equilibrium. The lower diagonal block is invertible by nilpotence, so a rational shear removes $C$. For every nonzero rational $p$, an invertible rational linear change sending $(p,0)$ to a fixed basis vector induces changes on all symmetric powers intertwining the corresponding multiplication operators. These powers contain the full parameter directions even on the slice, since only the first-degree parameters were frozen. This proves similarity and gives effective conjugations.

In a stable slice convergence is uniform on each compact set by continuous dependence, a finite subcover and stability after entry into a small ball. A bounded complete orbit must then be zero, by applying uniform convergence on its compact closure to points arbitrarily far in its past. The other case has the lifted homoclinic witness. Finally a linear field for which every solution converges to zero is stable by applying convergence to a finite basis. $\square$

The fixed quadratic part and the fixed linear part are alternative presentations. The fixed-equation version varies the equilibrium instead. No claim is made that the quadratic system has low ambient dimension.

## 4. A fixed diagonal linear part arbitrarily close to a stable example

**Theorem 5.** There is a fixed diagonal integer matrix $D_*$ with entries zero and negative integers, and a rational homogeneous quadratic map $Q_*$ for which zero is globally asymptotically stable, with the following property. In every coefficient neighborhood of $Q_*$ the stability of zero for $\dot y=D_*y+Q(y)$ is $\Sigma^0_1$-hard even for rational homogeneous quadratic maps $Q$ promised to have global pointwise convergence to zero. The input maps of a reduction can approach $Q_*$ at any prescribed positive effective rate.

**Proof.** Use distinct positive integer damping constants $\lambda_k$ in the equations of Theorem 1, all sufficiently large. We justify the change since it removes all Jordan blocks. Write $D_0$ for the operator acting by $\lambda_k$ on degree $k$. With $z=\exp(-N(x))e$ the transformed equation becomes

$$
 \dot z=\exp(-N(x))D_0(-I+M(x))\exp(N(x))z.
$$

The diagonal blocks are $-\lambda_k I$, and every lower block from $j$ to $k$ is homogeneous of degree $k-j$ in $x$. Variation of constants bounds $z_k$ by the error bound of Theorem 1 with $\lambda=\min_k\lambda_k$, since the exponential kernel is bounded by $\exp(-\lambda(t-s))$. Transforming back gives that same bound on $e_k$. The absorbing ball and shadowing proofs apply without further changes, since the eventual ball for $w$ is independent of the damping constants.

Use the frozen field as in Theorem 3 and center each slice. At $p=0$ the original moving equation is purely inward radial damping, hence globally asymptotically stable. By the modified lift so is the centered system on that slice. In error coordinates the lower block of the linearization is now $D_0(-I+M((p,0)))$. Its diagonal consists of distinct scalar blocks. For the eigenspace associated to block $j$, put the earlier entries zero, specify the $j$th entry freely and solve the later rows successively by dividing by the nonzero differences of the damping constants. Solve the top row using the nonzero eigenvalue. For eigenvalue zero take the original moving coordinate directions. This gives a rational basis depending polynomially on $p$ with invertible value at zero. Composing with the linear change to error coordinates therefore diagonalizes the actual linear part continuously and effectively near zero.

In these bases the quadratic terms vary continuously with rational formulas. Take their value at zero as $Q_*$. For each marked machine take successively smaller positive rational multiples of its parameter until the desired coefficient tolerance holds. Continuity guarantees termination, and every nonzero multiple retains the required answer by the original homogeneity and the lift. A prescribed positive computable tolerance admits a positive rational lower bound by approximation. This proves the claim. $\square$
