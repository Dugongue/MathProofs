# Undecidable global identifiability for bounded Hamiltonian observations

**Theorem.** Fix a finite list of rational sampling times containing a nonzero time. There is a fixed open semialgebraic parameter domain, a fixed rational pure preparation, a fixed rational positive operator-valued measurement, and a fixed-dimensional family of time-independent Hamiltonians \(H_n(\theta)=iA_n(\theta)\), where \(A_n\) is real skew-symmetric and rational affine in the unknown parameters. Its coefficients depend affinely on a single known integer seed \(n\). The resulting vector of sampled outcome probabilities is globally injective exactly when machine \(n\) does not halt on input \(n\). Noninjectivity is computably enumerable complete in this family. For every seed the sampled map has full column Jacobian rank, and its smallest singular value is bounded below uniformly in the seed and parameters. The same experiment identifies every parameter from any two nonzero times with irrational ratio.

The construction gives a bounded reversible subclass for the global uniqueness part of the prescribed-time ODE question. Its integer arithmetic resides in exact phase aliasing and all state trajectories have unit norm. [Marsh, Dufresne, Byrne and Harrington, Definition 5 and Open Problem 6](https://doi.org/10.1007/s11538-022-01088-2) · [Earlier linear and polynomial ODE construction](https://github.com/Dugongue/MathProofs/blob/4a0a0d03e/MemoryInvariantTransfers/SampledODE.md)

## Two frequencies for one multiplication gate

Use a fixed Diophantine representation of diagonal halting. Introduce integer wire variables \(X_1,\ldots,X_m\), obtaining a fixed circuit of integer linear equations and multiplication equations \(X_iX_j=X_\ell\). Pin one input wire to \(n\). The Davis–Putnam–Robinson–Matiyasevich theorem supplies the representation. A nonnegativity requirement on an auxiliary integer can be converted to an equation by the four-square theorem. [Matiyasevich](https://doi.org/10.1007/BF01094400)

The unknowns are \(b=(\eta,x)\) with \(\eta\in(3,4)\), \(x\in\mathbb R^m\), and one further scalar \(h\in\mathbb R\). Consider
\[
J(a)=\begin{pmatrix}0&-a\\a&0\end{pmatrix},\qquad
S(u,v)=\begin{pmatrix}0&-u&-v\\u&0&0\\v&0&0\end{pmatrix},\qquad
B=\begin{pmatrix}1&1\\1&-1\end{pmatrix}.
\]
With \(r=\sqrt{u^2+v^2}\), the first diagonal entries of \(\exp(tS)\) and \(\exp(tS\otimes B)\) are \(\cos(tr)\) and \(\cos(t\sqrt2\,r)\). Indeed \(S^2e_1=-r^2e_1\) and \(B^2=2I\). The first column of \(\exp(tJ(a))\) gives \(\cos(ta)\) and \(\sin(ta)\). Holding the second tensor index equal to its first basis index in \(\exp(tJ(a)\otimes B)\) gives \(\cos(t\sqrt2\,a)\) and \(\sin(t\sqrt2\,a)/\sqrt2\) in the corresponding positions. Odd powers of \(B\) are powers of \(2\) times \(B\), whose first diagonal entry is \(1\). These generators are real skew-symmetric and have rational affine entries whenever their input forms do.

Suppose \(R,S\ge0\) are square roots of nonnegative integers and \(k\ne0\) is an integer. If
\[
\cos(k\pi R)=\cos(k\pi S),\qquad
\cos(k\pi\sqrt2 R)=\cos(k\pi\sqrt2 S),
\]
then \(R=S\). The first equality gives \(R-S\in\mathbb Q\) or \(R+S\in\mathbb Q\). If the corresponding quantity is zero the claim follows. Otherwise the other is rational because their product is the integer \(R^2-S^2\). The second equality makes \(\sqrt2\) times one of these rational quantities rational, forcing that quantity to be zero. This allows the two phase comparisons to use different signs.

For a multiplication equation, set
\[
r_+=\|(x_i+x_j,\ x_\ell-\eta)\|_2,\qquad
r_-=\|(x_i-x_j,\ x_\ell+\eta)\|_2.
\]
Their squared difference is \(4(x_ix_j-\eta x_\ell)\). At \(\eta=\pi\) with \(x=\pi X\), the two norms divided by \(\pi\) are square roots of nonnegative integers. The two cosine comparisons certify the multiplication gate exactly at every nonzero integer time. [Arithmetic lemmas](HamiltonianArithmetic.lean)

## A shared nonnegative detector

Use dimensionless time \(t\). Define \(D_b(t)\) as the sum of the following terms.

- For each coordinate \(u\) of \(b\), add \(1-\cos(2tu)\).
- For each integer linear circuit equation replace wire variables by \(x\) and the constant term by its coefficient times \(\eta\). For the resulting linear form \(L\), add \(1-\cos(tL)\) and \(1-\cos(t\sqrt2 L)\). The pinned input uses \(L=x_\star-n\eta\).
- For each multiplication equation add \((\cos(tr_+)-\cos(tr_-))^2+(\cos(t\sqrt2r_+)-\cos(t\sqrt2r_-))^2\).

For any integer time list \(k_1,\ldots,k_s\) with greatest common divisor \(1\), the common zeros are exactly the base points \(b=(\pi,\pi X)\) with \(X\in\mathbb Z^m\) solving the circuit at \(n\). Indeed, at a common zero the lattice terms give \(k_j u/\pi\in\mathbb Z\) for every \(j\). Bézout gives \(u/\pi\in\mathbb Z\). The interval forces \(\eta=\pi\). At any one nonzero sample the two linear terms force \(L=0\) by irrationality. The norm comparison gives each multiplication equation. Conversely any circuit witness makes every summand vanish at every integer time.

For every base coordinate \(u\), observe
\[
\cos(tu),\quad\sin(tu),\quad\cos(t\sqrt2u),\quad\sin(t\sqrt2u)/\sqrt2.
\]
For \(h\), observe
\[
\cos(th),\quad\sin(th),\quad
D_b(t)\cos(t\sqrt2h),\quad D_b(t)\sin(t\sqrt2h)/\sqrt2.
\]
The four base observations at any nonzero time recover \(u\) uniquely. Equality for \(u,u'\) would put both \(t(u-u')\) and \(t\sqrt2(u-u')\) in \(2\pi\mathbb Z\). When at least one sampled detector is positive, the same argument recovers \(h\). When all detectors vanish, equality of the remaining hidden phase at all samples gives exactly the alternative values \(h+2\pi\mathbb Z\), by Bézout. Thus the only nonsingleton fibers are these full translates at circuit witnesses.

A rational schedule is \((\delta k_1,\ldots,\delta k_s)\) with \(\delta>0\) rational and the integer \(k_j\) having greatest common divisor \(1\). Divide each generator by \(\delta\) to implement the dimensionless model. For two nonzero times with irrational ratio, the always-observed hidden phase alone at the two times determines \(h\), since a nonzero difference between candidates would make the time ratio rational. The base coordinates are already determined from either time. This proves full-trajectory identifiability as well as the two-time result.

## A fixed positive measurement on a unitary orbit

Products of matrix coefficients are matrix coefficients of tensor products of evolutions, whose generators are Kronecker sums. Each displayed scalar is a rational linear combination of these coefficients, including a coefficient from a zero generator when a constant is needed. Kronecker sums remain rational affine and skew-symmetric. At most three factors occur in a product, so the total direct-sum dimension is linear in the fixed circuit size. Only the tests for the input pin and their copies depend on \(n\).

Write the scalar outputs as \(f_i=\sum_j c_{ij}\langle v_j,\exp(tA_j)w_j\rangle\) for \(1\le i\le p\). Use a dedicated block for each term, with \(v_j,w_j\) basis vectors. Add a zero reference block with basis vector \(e_0\). For \(L\ge2\) term blocks, padding if needed, take
\[
q=\frac{2}{L+1},\qquad r=\frac{L-1}{L+1},\qquad
\psi_0=re_0+q\sum_{j=1}^L w_j.
\]
Orthogonality of blocks gives \(r^2+Lq^2=1\). Let \(C_i\) be the symmetric sum of terms \(c_{ij}(|e_0\rangle\langle v_j|+|v_j\rangle\langle e_0|)\). Choose a common rational \(\epsilon>0\) with \(\epsilon\max_i\sum_j|c_{ij}|<1/2\). Each cross term without its coefficient has norm \(1\). Then
\[
E_{i,\pm}=\frac{I\pm\epsilon C_i}{2p}
\]
are rational positive definite effects summing to the identity. The difference of their two probabilities is \(2\epsilon rq f_i/p\). Each individual probability is at least \(1/(4p)\). The real state evolves by \(\exp(tA)\) for \(A=0\oplus_j A_j\), which also equals \(\exp(-itH)\) for \(H=iA\). Preparation, measurement, and block layout are fixed for the circuit and independent of the seed.

At any nonzero dimensionless time \(t\), use the unscaled sine and cosine of every base coordinate and of \(h\). Their derivative columns are supported on disjoint pairs and each has norm \(|t|\). Taking differences of the observed probability pairs has operator norm at most \(\sqrt2\). Thus the probability Jacobian has smallest singular value at least \(\sqrt2\,\epsilon rq\,|t|/p\). Additional observations preserve this lower bound. The exact fiber description gives the reduction from halting and a semidecision for noninjectivity by enumerating integer witnesses.

## Universal projected collision sets

The same construction realizes the entire effective enumeration hierarchy at a prescribed rational schedule. Fix a universal computably enumerable relation \(U(e,a)\), with \(a\) a nonnegative integer, and compile one Diophantine circuit for it. The seed now fixes the index \(e\), and a distinguished free wire has value \(x_\star=\pi a\) at a lattice witness. Define the projected collision set of the experiment to contain \(a\) if two distinct parameters with identical complete sampled probability vectors have this distinguished coordinate equal to \(\pi a\). The distinguished coordinate is recoverable from any nonzero sample, so it is the same for both members of every collision.

For each seed \(e\), this set is exactly \(\{a\in\mathbb N:U(e,a)\}\). A circuit witness creates the phase aliases in the hidden coordinate. Conversely, a collision forces a common detector zero and hence an integer circuit witness with the specified coordinate. The experiment dimensions, measurement and preparation remain fixed. In both this compiler and the diagonal-halting compiler, the full-time model is globally identifiable and every sampled map is locally identifiable.

It follows that equality of two projected collision sets and inclusion of one in another are complete for the second universal level \(\Pi^0_2\) of the arithmetic hierarchy. Membership follows from the formula \(\forall a\,\forall s\,\exists t\) saying that each element enumerated by stage \(s\) on one side is enumerated by stage \(t\) on the other, with both directions for equality. For hardness, given a decidable predicate \(R(n,a,b)\), enumerate the set of \(a\) for which some \(b\) satisfies \(R(n,a,b)\), uniformly in \(n\). The original \(\Pi^0_2\) predicate \(\forall a\,\exists b\,R(n,a,b)\) is equivalent to equality with the collision set \(\mathbb N\). For inclusion, put \(\mathbb N\) on the left. The construction transfers the earlier boundary extension enumeration phenomenon to observable aliasing in a bounded state space. [Universal boundary extensions](https://github.com/Dugongue/MathProofs/blob/4a0a0d03e/PortfolioTop30/ManinExtensions.md#2-every-computably-enumerable-set-as-boundary-extension-degrees)

## Bounded unknowns and related results

For this family, restriction to a bounded rational parameter box gives a decision algorithm. Enumerate the finitely many possible base points \((\pi,\pi X)\), test their circuit constraints, and check whether the hidden interval contains two points separated by \(2\pi\). Thus bounded state trajectories coexist with undecidability because the unknown parameters range over an unbounded domain. The exceptional base points lie in \(\eta=\pi\), and the theorem addresses global uniqueness.

Earlier quantum identifiability work studies time traces or uses a small-time hypothesis when choosing a Hamiltonian from a recovered evolution. Quantum-control undecidability addresses reachability or optimization over controls. The present reduction concerns injectivity from prescribed terminal measurements with no control search. [Burgarth and Yuasa](https://arxiv.org/abs/1401.5240) · [Wang et al.](https://arxiv.org/abs/1610.08841) · [Bondar and Pechen](https://doi.org/10.1038/s41598-019-56804-1)

The reduction is a written proof. The Lean companion verifies the arithmetic identity and two-scale rational separation. The exact checker exercises the block identities, the multiplication gates, and measurement normalization.
