# Linear syzygies of a single indecomposable tensor

Let $k=\mathbb F_q$ be fixed, of any characteristic. For a bilinear map $T:X\times Y\to Z$ put
$$
 K=\{A:X\to Y\text{ linear}:T(x,Ax)=0\ \forall x\},\qquad
 C=\{(u,v):vA=Au\ \forall A\in K\}
$$
where $u,v$ act on $X,Y$. These are the linear syzygies of the columns of $T(x,-)$ and their endomorphism algebra. Compute both by linear equations, using basis vectors and pair sums for quadratic identities even over $\mathbb F_2$.

**Test.** If $T(X,Y)$ spans $Z$, $C=k(1,1)$ and $t=\dim K$, all comparisons $T'(fx,gy)=hT(x,y)$ can be enumerated deterministically in $q^{t^2+O(1)}\operatorname{poly}(N)$ for input length $N$. Indeed enumerate all isomorphisms $r:K\to K'$ and solve $gA=r(A)f$ linearly for each. If an invertible pair exists, removing it identifies the solution space with $C$. Thus discard spaces of dimension other than one and try all nonzero scalar multiples of a basis solution, checking invertibility. Each determines at most one $h$ by spanning. Solve and check the original equations. Every genuine comparison induces exactly one $r$, by $A\mapsto gAf^{-1}$. This gives counts and witnesses at all simultaneous determinants.

**Random model.** Put $X=k^n,Y=X^{\oplus8},Z=k^{12n}$. Choose eight independent uniform matrices $M_i$ with irreducible characteristic polynomial of degree $n$. Let $A_1,\dots,A_8$ be the coordinate inclusions and $A_0x=(M_ix)_i$. Choose the coordinates of $T$ independently uniformly from the space $\mathcal L$ of scalar bilinear forms $L$ satisfying $L(x,A_jx)=0$ for $0\le j\le8$. All bases may be hidden.

**Theorem.** With probability $1-q^{-\Omega_q(n)}$ the test succeeds with $K=\langle A_0,\dots,A_8\rangle$ of dimension nine. The tensor is concise and every nonzero rational $x$ has $\operatorname{rank}T(x,-)\ge8n-9$. Its analytic rank is $n-O_q(q^{-7n+9})$. Geometrically the infinitesimal stabilizers and all pair adjoint actions are scalar. Thus each original matrix tuple is indecomposable over the algebraic closure.

This is a structured random projection result for [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The syzygies are planted and no uniform-entry result or unrestricted polynomial reduction is claimed. Compare [the cubic-minor model](Equivariants.md) and [the primitive-idempotent method](LargeModules.md).

## 1. Projection calculation

It suffices to prove exponentially small failure before conditioning on irreducibility, allowing a polynomial loss. At least $q^n/2$ elements of $\mathbb F_{q^n}$ have degree $n$ for large $n$ by counting proper subfields. Each irreducible degree-$n$ polynomial accounts for $n$ elements and one matrix conjugacy class of size $|\mathrm{GL}_n(k)|/(q^n-1)$ by the field centralizer. Thus the conditioning costs at most $(8n)^8$ by the general linear order formula.

Let $\Gamma^2 X$ be the symmetric tensors inside $X\otimes X$, spanned by $x\otimes x$. Define
$$
 \beta:\Gamma^2 X\to(\textstyle\bigwedge^2 X)^8,\qquad
 x\otimes x\mapsto(x\wedge M_i x)_i.
$$
The inclusion constraints say the eight components of $L$ are alternating. The last constraint says exactly that $\mathcal L$ is the annihilator of $\operatorname{im}\beta$.

With exponentially small failure, for every $D\subset X$ of dimension $j\le2$ and quotient $P:X\to X/D$,
$$
 \ker((\textstyle\bigwedge^2 P)^{\oplus8}\beta)=\Gamma^2 D. \tag{1}
$$
Indeed for a symmetric coefficient matrix $S$ put $t=\operatorname{rank}(PS)$. Vanishing requires $PSM_i^t P^t$ symmetric for every $i$, since the exterior quotient kills exactly symmetric tensors. For uniform unconditioned matrices these products are independent uniform matrices with columns in a fixed $t$-space. In adapted bases symmetry has probability $q^{t(t+1)/2-(n-j)t}$. There are at most $q^{(2n-j)t}$ possibilities for $PS$ of rank $t$ by factorization. The union bound exponent at fixed $D,t>0$ is at most $t(-6n+7j+4t+4)$. For $t=1$ this is at most $-6n+22$, and for $2\le t\le n-j$ at most $-4n+20$ for large $n$. Sum over at most $3q^{2n}$ subspaces and all ranks. Rank zero is exactly $S\in\Gamma^2D$ by symmetry.

## 2. Surviving the projection to $12n$ outputs

Fix $B:X\to Y$ with components $B_i$. The map $L\mapsto L(x,Bx)$ into formal quadratics has rank equal to that of the map $\beta_B$ defined like $\beta$ with $B_i$ in place of $M_i$, taken modulo $\operatorname{im}\beta$, by duality. Suppose this rank is below $3n/4$. For every nonzero $x$, the space of $w$ such that $\beta_B(x\otimes w+w\otimes x)\in\operatorname{im}\beta$ has dimension greater than $n/4$. Choose such $w$ with $w,M_1w$ independent modulo $\langle x,M_1x,B_1x\rangle$. At most $(q+1)q^3$ vectors are excluded because each nonzero linear combination of $I,M_1$ is invertible. Two choices independent modulo $x$ are available for large $n$.

By (1) a preimage under $\beta$ belongs to $\Gamma^2\langle x,w\rangle$. Write its coefficients on the two squares and the mixed symmetric tensor as $a,b,c$, respectively. Reduce the wedge equations modulo $x$. This gives
$$
           B_i x-cM_i x-bM_iw\in\langle x,w\rangle .
$$
For $i=1$ the independence forces $b=0$ and $B_1x-cM_1x\in kx$. Thus $c=c(x)$ is independent of $w$. Using both choices gives $B_ix-c(x)M_i x\in kx$ for every $i$. If $x,M_1x,z,M_1z$ are independent, linearity at $x,z,x+z$ gives $c(x)=c(z)$. Any two nonzero vectors have a common intermediate $z$ by the same excluded-vector bound. Thus $c$ is constant and each $B_i-cM_i$ preserves every line, hence is scalar. This proves $B$ lies in the planted span.

Every other $B$ survives all outputs with probability at most $q^{-9n^2}$, giving a union bound $q^{8n^2-9n^2}$ over all maps. The nine planted maps are independent by nonscalarity of $M_1$.

For $x\ne0$ a pair $(x,y)$ vanishes on all of $\mathcal L$ exactly when $(x\wedge y_i)_i\in\operatorname{im}\beta$. By (1) with $D=kx$ this means $y\in\langle A_j x:0\le j\le8\rangle$. Every other pair survives with probability $q^{-12n}$, giving total failure at most $q^{-3n}$. This proves the rank bound. No nonzero $y$ lies in all these kernels since a nonzero component $y_i$ can be avoided by $\langle x,M_ix\rangle$ by the excluded-vector argument. Also $\dim\mathcal L\ge8\binom n2-\binom{n+1}2$, so the sampled outputs are independent except with probability $q^{-\Omega(n^2)}$ by successive exposure. This proves concision. The normalized bias after pairing the output with a uniform dual variable is $\Pr[T(x,y)=0]$, between $q^{-n}$ and $q^{-n}+q^{-8n+9}$, giving the stated analytic rank.

## 3. Infinitesimal stabilizers

With exponentially small failure the common commutant of the $M_i$ is scalar. Indeed it lies in the field $k[M_1]$. Each nonscalar member generates a field of degree at least two, so its matrix centralizer has dimension at most $n^2/2$. A union bound over $q^n$ members against an unconditioned $M_2$ suffices. The inclusions force $v$ in the definition of $C$ to be eight copies of $u$, and $A_0$ forces $u$ into this commutant. Thus $C$ is scalar.

For each $i$ let $\pi_i$ be trace-orthogonal projection of matrices onto $k[M_i]$. Matrix trace pairing restricts to the nondegenerate field trace pairing. The projection respects left and right multiplication by this field and kills commutators with $M_i$. With exponentially small failure the following list is linearly independent over $k$ for each $i$,
$$
       I,M_i,M_i^2,\quad \pi_i(M_j),M_i\pi_i(M_j)\quad(j\ne i).
$$
Fix irreducible $M_i$ and initially leave the other matrices unconditioned. Their projections are independent uniform field elements. Any relation using another matrix has probability $q^{-n}$ since the corresponding coefficient in the field is a nonzero combination of $I,M_i$. There are only $q^{17}$ choices. The first three alone are independent for $n>2$. Condition as before.

Let $T(ux,y)+T(x,vy)=wT(x,y)$. Substituting $y=Ax$ and polarizing the syzygy implies $vA-Au\in K$ for each $A\in K$. Applying this first to the eight inclusions gives $v_{ij}=\delta_{ij}u+\alpha_{ij}I+b_jM_i$ for scalars $\alpha_{ij},b_j$. Applying it to $A_0$ gives
$$
 [u,M_i]+\sum_j\alpha_{ij}M_j+\sum_j b_j M_iM_j
               =c_i I+dM_i .
$$
Projecting by $\pi_i$ and using independence forces every $b_j,c_i$ to vanish and $\alpha_{ij}=d\delta_{ij}$. Thus $u$ commutes with all $M_i$, so $u,v$ are scalar, and $w$ is scalar by spanning. All these linear conclusions persist after scalar extension. Pair adjoints give such infinitesimal triples with one component zero after the appropriate signs. A nontrivial tuple decomposition would give a nonscalar idempotent adjoint. This proves the theorem.
