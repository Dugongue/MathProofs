# Real quantifiers with arbitrary definable gates

## The theorem

Fix any o-minimal expansion of the real field. Allow real computation trees to use arbitrary scalar functions and predicates of arity at most $b\ge1$ definable in this common structure, in addition to arithmetic, guarded division and comparisons. Each such evaluation counts as one operation, irrespective of the complexity of its definition. Constants, gates and even the common structure may vary nonuniformly with the input size. No continuity is required of the gates. This includes, for example, exponentials in the real exponential field. All definability below allows parameters.

Let $f$ have degree at most $d\ge1$ in $n$ variables. Suppose its graph on an open cylinder $U\times I$ with $f(U)\subset I$ and $U$ nonempty is described by $r$ successive quantifier blocks, each over an unrestricted real vector space. The terminal predicate is decided by a depth $t$ tree of the above kind. Write $k$ for the sum of move dimensions. No closedness is assumed. Then the real border circuit size of $f$ satisfies

$$
\underline L_{\mathbb R}(f)
\ \le\ (2+n+d+k+r+t+b)^{C(r+b+1)}
$$

with an absolute $C$. This also holds for either weak or strict threshold.

Consequently, for $X$ an $m\times m$ matrix and $y$ a scalar, the language $y=\operatorname{per}(X)$ is in ordinary $\mathrm{PAR}_{\mathbb R}$ and requires

$$
r+b=\Omega\!\left(\frac{\log m}{(\log\log m)^2}\right)
$$

for polynomially bounded total resources in this enlarged model, using the permanent border lower bound cited below. The same holds for weak and strict thresholds and for the directed Hamiltonian cycle polynomial. In particular, polynomial resources and bounded gate arity rule out every fixed number of real quantifier blocks.

Sphere and box quantifiers, including the compact setting of [Basu and Zell, Definition 1.8](https://www.math.purdue.edu/~sbasu/toda16.pdf), are covered by adding guards. [Sayed Barez, Theorems A and B](https://hexagonmath.org/pdf/2612.01477v1) states a more precise width bound and allows unrestricted real quantifiers for ordinary arithmetic trees. Here the additional issue is that the terminal functions need not be semialgebraic. We adapt Barez’s margin representation and complement operation using a definable scalar function in place of a power. We use the moment regularization of [Samuel Everett and collaborators, §6.3](https://github.com/samueleverett01/NP_R-neq-PAR_R/blob/0dbcbbdf59adf6654c0d6611792e5c18ed4878a0/main.pdf) repeatedly. Independent perturbations will be used to analyze its derivatives and then discarded before the next optimization.

## Jets and limits

Say that a function has order $D$ jets of cost $S$ generically if, on a definable dense open subset, it is $C^D$ locally and its Taylor polynomials through order $D$ in the increments are coefficientwise limits of degree at most $D$ polynomials computed by real division-free circuits of size at most $S$. Constants can vary. For fixed dimension, degree and size the closure in this definition is closed and semialgebraic, by the finite number of circuit shapes and real quantifier elimination. The same property holds at every point where the function is locally $C^D$, by continuity. We use standard o-minimal cell decomposition of any prescribed finite differentiability, definable choice, monotonicity and dimension theory, as in van den Dries, *Tame Topology and O-minimal Structures*.

**Limit rule.** A definable family $g_\delta$ on an open box converging pointwise to a continuous function as $\delta\downarrow0$ transfers a uniform generic order $D$ cost bound to the limit. In fact on some subbox of any given open box the functions converge together with their derivatives through order $D$.

To see this, first shrink the box and the positive parameter interval to a product where the joint function is $C^D$. The exceptional set has dimension at most the base dimension. Away from a lower dimensional set its vertical fibers are finite, and the first positive exceptional height, capped by the interval length, is locally bounded below on a smaller box by definability. For any first partial derivative, the limit in the extended line exists by monotonicity. Shrink again so that this limit is continuous in the extended line and either finite throughout or identically one infinity. Eventual monotonicity in the parameter has a common direction and a common positive starting radius after further shrinking, by definable choice and generic continuity. Compactify the range by $u/\sqrt{1+u^2}$. Dini's theorem on a smaller closed box gives uniform convergence in this compactification. An infinite limit would force differences along a fixed coordinate segment to diverge by integration, contradicting pointwise convergence of the functions. Thus convergence of the derivative is locally uniform in the ordinary sense, and integration identifies the limit as the derivative. Repeat for finitely many derivatives in increasing order. Taking coefficient limits proves the rule, since the locus satisfying the jet condition is definable and dense. This is the o-minimal version of Everett's Corollary 3.2.

**Critical point rule.** Let $H(x,w)$ be locally $C^{D+1}$, $D\ge1$, with a stationary point in $w$ and invertible $w$ Hessian. The implicit stationary branch and its value have order $D$ jets of cost at most

$$
(S+1)(2+D+\dim x+\dim w)^{O(1)}
$$

if the joint order $D+1$ jet has cost $S$. Indeed insert the order $D+1$ Taylor polynomial in centered variables. Compute its $w$ gradient by differentiating gate by gate, with a copy per coordinate. In the truncated ring modulo $\tau^{D+1}$ substitute $\tau X$ for the input increment. Starting at zero increment in $w$, subtract the gradient multiplied by the constant inverse Hessian, $D$ times. Each step corrects one further degree since the linearization of the update in $w$ vanishes at the center. This computes the implicit jet by Taylor's formula. Substitution gives the value jet. Truncated multiplication costs $O((D+1)^2)$ gates. Sum coefficients in $\tau$ at the end. Their degrees in $X$ are bounded by their orders in $\tau$, even for approximating circuits with inexact constants. The operations on coefficients are continuous with the inverse Hessian held fixed, so the same size bound works in the closure. Importantly the dependence on $S$ is linear.

## A differentiable approximation for one block

Let $F_j(u,z)$ be any finite list of globally $C^1$ definable functions with generic order $D+1$ jets of cost $S$, with $u\in\mathbb R^p,z\in\mathbb R^q$. Consider $\max_{j,z}F_j(x,z)$ on a compact input box, with $z$ ranging in a compact box. We can approximate this uniformly to any positive error by a globally $C^1$ definable function having generic order $D$ jets of cost

$$
(S+1)(2+p+q+D)^{O(1)} .
$$

All choices can be made definably in the error and any definable family parameters. Negation gives minima.

Take a larger compact box for $u$ containing the input box in its interior, and enlarge the $z$ box slightly. The latter change costs arbitrarily little by uniform continuity. Choose all endpoints generically so that the good open loci for every $F_j$ restrict to dense open subsets on every face of the product box. Indeed for each set of fixed coordinates, the dimension theorem applied to the bad locus gives the assertion for generic fixed values. This also covers vertices. These conditions are definable.

Take $p+3$ atoms $(u_i,z_i,j_i)$ in these boxes and weights $\lambda$ in their simplex. Put $b=\sum_i\lambda_i u_i$. For a large positive $a$, maximize

$$
H(x)=\sum_i\lambda_i F_{j_i}(u_i,z_i)
-a\sum_i\lambda_i\|u_i-b\|^2-2a\|x-b\|^2
$$

over all atoms and weights. Write $E(x)$ for the maximum. Choosing all $u_i=x$ gives the desired lower estimate. The penalty is at least $a\sum_i\lambda_i\|u_i-x\|^2$, so the maximum is bounded above by $\max_{u,z,j}(F_j(u,z)-a\|u-x\|^2)$. Uniform continuity gives the approximation.

The possible averages of $(F_j(u,z),\|u\|^2,u)$ form a compact convex set by Carathéodory's theorem. In these coordinates the objective is linear plus $-a\|b\|^2+4a\langle x,b\rangle-2a\|x\|^2$. All maximizers therefore share one $b$, continuous in $x$ by compactness. Comparing the two optimal objectives at nearby inputs gives $\nabla E=4a(b-x)$, hence $E$ is globally $C^1$.

For the jet estimate only, add a small generic linear form in **all** continuous optimization coordinates, with independent coefficients for different atoms and weights. Fix a label assignment and a relatively open face of the feasible polytope, and write $w$ for affine coordinates there. Before the tilt the objective on this face is $C^1$ and locally $C^{D+1}$ on a dense open set with order $D+1$ jets of cost at most $(S+1)(2+p+q+D)^{O(1)}$. This follows from the generic endpoints, independence of the atom variables and elementary truncated circuit arithmetic. The simplex coordinates are affine. There are only $O((p+1)(p+q+1))$ continuous variables.

The map $(x,w)\mapsto(x,-\partial_w H)$ sends the bad locus into a lower dimensional set by definability. On the good locus its critical values also have smaller dimension by Sard's theorem in equal dimensions. Off these two images every stationary point after tilting is good and has invertible face Hessian. Restriction of a full linear tilt onto the face directions is surjective. Thus simultaneously for every face and assignment, generic full tilts have this property for generic $x$, by the fiber dimension theorem. A vertex needs no stationarity equation.

For each such tilt select maximizers definably. On a dense open set of inputs the assignment and relative face are locally constant and the selection is continuous. There it follows the implicit stationary branch. The critical point rule bounds the value jets by the stated cost. Choose generic tilts definably tending to zero. Their maxima converge uniformly on the input box to $E$, and locally uniformly everywhere, because the optimization domain is compact. The limit rule proves the cost bound for $E$ itself. The tilt may destroy the common barycenter property, which is why only the untilted function passes to the next block.

## Margins without a degree bound

Compactify each quantified coordinate by $u\mapsto u/(1-u^2)$ on $(-1,1)$. Keep free inputs unchanged. We represent a predicate of the remaining coordinates $v$ by a continuous definable score $F(v,s)\le0$ for $0\le s\le1$. Its truth condition is that $F(v,s)=0$ for some $s>0$, in which case every smaller positive margin also succeeds. Correctness is required only where the remaining compactified inputs are interior. The score is defined on the entire ambient space of $v$.

Alongside the score maintain a definable family of global $C^1$ approximants with a uniform generic jet bound, converging uniformly on the working compact box. Take the latter to be a compact free input box in the cylinder with a graph point in its interior, times the closed cubes of remaining coordinates and $[0,1]$ for the margin. All approximation errors can be chosen definably, without a rate requirement.

### Initialization

For each accepting path lift its computation on the input by a real variable per computed register. For every compactified input coordinate lift its original value $a$ and impose $a(1-u^2)=u$. Impose gate equations, including $b c=a$ and $b\ne0$ for $c=a/b$, and all path comparisons. For a special gate take its graph, or the required truth set of a predicate. By $C^1$ cell decomposition this relation is a finite union of images of globally defined definable $C^1$ maps with at most $b+1$ parameters each. Indeed a cell over an already parametrized cell is a graph or a band. For a graph append the endpoint function. For a band use one new parameter mapped smoothly onto the open interval, using affine rescaling of $(1+s/\sqrt{1+s^2})/2$ for bounded intervals and a translation or reflection of $s+\sqrt{1+s^2}$ for rays. Use the identity for the full line. Endpoint functions are $C^1$ along the base cell. Points require no parameters. Split into these finitely many choices and impose equality of the gate tuple with the selected map, lifting the parameters as extra real coordinates. This works for discontinuous gates and for partial gates on their defined paths.

Split nonzero tests into signs so that only equalities and weak and strict positive inequalities remain. For a margin $s>0$, replace every strict test $p>0$ by $p\ge s$, and bound every lifted coordinate by $1/s$ in absolute value. These constraints weaken as $s$ decreases. Represent the lifted variables as $w/s$ with $w\in[-1,1]^\ell$, padding the paths to a common length $\ell$ if necessary. This box enforces the bounds, so no bound residual is included. For each remaining constraint use as its residual $R$ the equation left side after subtraction, or the positive part of the inequality violation. Define the path score by

$$
-s\sum_R\frac{R^2}{1+R^2}.
$$

Take the maximum over all accepting paths, cell choices and $w$, assigning zero at $s=0$. The score is continuous, including at zero by boundedness of the summands. A maximum of zero for positive $s$ means precisely that all lifted constraints hold for one choice. Every successful original path has finite lift coordinates and finitely many positive strict slacks, so some margin works. For an empty list use $-s$.

To produce approximants, replace the denominator $s$ in $w/s$ by $\sqrt{s^2+\epsilon^2}$, keeping the leading multiplier and inequality margins unchanged. The individual objectives become globally $C^1$, since positive parts occur squared. They converge uniformly on compact boxes, by splitting at a small fixed $s$ and using the leading multiplier near zero. Each summand involves only $O(b+1)$ coordinates, so its generic order $D$ jet exists by differentiable cell decomposition and has at most $(D+1)^{O(b+1)}$ coefficients, available as real constants. Its monomials can be formed within the same type of bound. There are $O(1+k+(b+1)t)$ lifted coordinates and residuals per path. Summing and applying the one-block approximation to the maxima gives the required family, with generic order $D$ cost at most

$$
(2+n+k+t+b+D)^{O(b+1)}.
$$

The number of label choices does not enter.

### Complement

Let $A$ be the definable set of all $v$ with $F(v,s)<0$ for every $0<s\le1$. Exhaust $A$ by a definable family of compact sets $K_s\subset A$ increasing as $s$ decreases to zero. Indeed parametrize its finitely many cells as above and take the union of images of the parameter boxes of radius $1/s$. For $s>0$ put

$$
h_0(s)=\min\big(\{s^2\}\cup\{-F(v,s):v\in K_s\}\big)>0 .
$$

On some interval $(0,\eta]$ this definable function is $C^1$. With value zero at zero its extension there is $C^1$, since $0<h_0(s)\le s^2$ and the derivative has an extended limit by monotonicity, necessarily zero by the mean value theorem. Extend from $[0,\eta]$ to a globally $C^1$ definable $h$ positive on $(0,1]$, for instance by zero on the left and a matching quadratic with sufficiently large positive quadratic coefficient on the right. For every $v\in A$ there is $c_v>0$ such that

$$
-F(v,s)\ge c_v h(s)\qquad(0\le s\le1).
$$

Indeed for all sufficiently small positive $s$, $v\in K_s$ gives the bound with constant one. On the remaining compact interval the ratio has a positive minimum. At zero use continuity.

Now set

$$
G(v,t)=\min_{0\le s\le1}(-F(v,s)-t h(s)),
\qquad F_{\rm comp}(v,t)=-\max(0,-G(v,t))^2 .
$$

If $v\in A$, every sufficiently small positive $t$ succeeds. Otherwise a positive zero of $F$ forces $G<0$ for every $t>0$. The margins are nested. This argument needs no polynomial growth assumption on the structure.

Use the current approximants for $F$ in the minimum. The function $h$ has generic order $D$ jets of cost $O(D+1)$ since it is unary. Apply the one-block approximation and then the indicated $C^1$ clipping. Clipping preserves the jet estimate up to a polynomial factor by truncated multiplication on the open sign loci and the interior of the zero set, whose union is dense. Convergence is uniform by stability of extrema and uniform continuity of clipping on bounded intervals.

### Blocks and cost

An existential block uses the score

$$
\max_{u\in[-1,1]^w}\left(F(v,u,s)-\sum_{i=1}^w\max(0,s-1+u_i^2)^2\right).
$$

At a successful positive margin every coordinate is interior. Conversely any true witness works at a sufficiently small margin. The added terms are $C^1$ and piecewise polynomial, and one more application of the approximation gives the required family. For a universal block complement before and after the existential block. This also enforces the interior restriction for universal quantification.

Each operation consumes one order of differentiability and multiplies the previous jet cost plus one by at most a fixed power of the order plus the total number of variables plus two. Each uses fresh approximation error $\epsilon$ on top of input errors tending uniformly to zero. For each fixed instance there are finitely many operations, so the final error tends uniformly to zero. Starting with order $d+3r+5$ suffices for $r$ blocks, initialization, one optional complement for a strict threshold and final recovery. Consequently the order $d+1$ jets of the final approximants cost at most $(2+n+d+k+r+t+b)^{O(r+b+1)}$.

## Recovering the polynomial

For a strict threshold take the complement to obtain a weak one. Restrict first to an open box in the free cylinder whose closure is inside the working box and where all boundary values $f(x)$ are interior to the chosen $y$ interval. The closed relative sets of $x$ for which $F(x,f(x),1/j)=0$, $j\ge1$, cover this open base by nesting. By Baire’s theorem there is a smaller closed box $B$ of nonempty interior and a fixed $s_0=1/j$ that works throughout. Choose a closed interval $J$ in the cylinder with $f(B)$ in its interior. Put $V(x,y)=F(x,y,s_0)$. Its zero fiber on $J$ contains $f(x)$ and lies in the graph or the specified weak region. To ensure the approximation estimates on this particular slice, choose generic positive $s_\epsilon\to s_0$ instead of slicing the approximants at $s_0$. Generic slices have the required dense open jet bound by the dimension theorem, and the choices can be made definably. The restricted approximants $V_\epsilon$ converge uniformly to $V$ by continuity on the compact product. If $s_0=1$, approach from below.

On each $y$ fiber maximize $V_\epsilon(x,y)+c_\epsilon y$ over $J$. In the graph case choose generic $0<c_\epsilon<\epsilon$. For a lower region $y\le f(x)$, put $\rho_\epsilon=\epsilon+\|V_\epsilon-V\|_\infty$ on the product box and choose generic $\sqrt{\rho_\epsilon}<c_\epsilon<2\sqrt{\rho_\epsilon}$. Reverse the sign for an upper region. The slopes are chosen definably. The same gradient-map argument on the interval interior ensures that for generic $x$ every interior stationary point lies in the good locus and has nonzero second derivative.

All maximizers converge uniformly to $f$. Indeed by compactness any limit along $x_i\to x$ must be a zero at $x$ by comparison with $f(x_i)$. In the lower region case a maximizer $y_i$ also satisfies $y_i\ge f(x_i)-2\rho_{\epsilon_i}/c_{\epsilon_i}$ by the same comparison. For the upper region $y_i\le f(x_i)+2\rho_{\epsilon_i}/|c_{\epsilon_i}|$. This forces equality at the limit. Hence all maximizers are interior for small $\epsilon$. A definable selection is continuous on a dense open set and the critical point rule gives its order $d$ jet bound. The limit rule transfers this bound to $f$. A single order $d$ Taylor polynomial recovers $f$ exactly after translation.

For clarity, the resulting coefficientwise closure implies the usual real Laurent-series border bound even if the definable structure used above is larger. Fix one circuit shape along a convergent subsequence. Its coefficient map in its scalar slots is polynomial. Semialgebraic choice of slots with coefficient error below $\delta$ followed by a common Puiseux reparametrization yields Laurent series with the desired constant output and no negative output terms, as in Everett's Lemma 3.3.

## Permanent and Hamiltonian cycle

Parallel membership follows by evaluating Ryser's subset sum with a balanced addition tree and comparing the result with $y$. For the Hamiltonian cycle polynomial one can also index all length $m$ strings of vertices, keeping the permutations starting at vertex one and forming the products around the corresponding tours. The gate indices and their predecessors are computable in polynomial time.

[OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1](https://github.com/openai/math/blob/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/paper.pdf) gives a degree-component border lower bound of $\exp(\Omega((\log m)^2/(\log\log m)^2))$ over the reals for both families. Coefficientwise convergence implies membership in that Zariski closure by continuity of every polynomial relation. Taking logarithms gives the stated tradeoff. This arithmetic lower bound is an external input to the application. The transfer theorem itself uses no circuit lower bound. The proof here is mathematical and has not been formalized.
