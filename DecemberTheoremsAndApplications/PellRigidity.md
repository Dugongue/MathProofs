# Rigidity and universal iteration on a product of Pell curves

**Main distinction.** On integral points of Pell curves, a system of polynomial equations can describe the graph of a total deterministic update, even when its algebraic projection has several sheets. If the Zariski closure of that integral graph is irreducible, the update must be a translation followed by a monomial map. With disconnected graphs a fixed smooth finite étale correspondence on just two Pell curves can simulate a universal register machine.

The polynomial-target algorithm uses the unit-equation procedure of [Integral curves as variable domains](CurveDomains.md), hence the claimed [OpenAI Vojta Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The universal example is elementary given [Conway’s register-machine construction](https://gwern.net/doc/cs/computable/1972-conway.pdf). These are informal deductions without a claim of priority.

## Setup and results

Let $T$ be the algebraic group $a^2-2b^2=1$ with multiplication of $a+b\sqrt2$. Inversion sends $(a,b)$ to $(a,-b)$. Put $\delta=3+2\sqrt2$ and $\Gamma=T(\mathbb Z)$. Then
$$
\Gamma=\{(-1)^s\delta^n:s\in\mathbb Z/2,\ n\in\mathbb Z\}.
$$
Indeed $\delta$ is the smallest positive element strictly greater than one. If $1<t<\delta$ then $2< t+t^{-1}=2a<6$ would force $a=2$ and $2b^2=3$. Dividing a positive element by the appropriate power of $\delta$ proves the assertion. In particular the exponent and sign are computable.

Fix $r\ge1$. A finite list of polynomial equations over $\mathbb Q$ in the coordinates of $x,y\in T^r$ gives a relation on $\Gamma^r\times\Gamma^r$. When every integral input has a unique integral output denote the map by $f$. Let $Z$ be the geometric Zariski closure of its integral graph. Closures are taken over characteristic zero. Additional components of the input equations carrying no integral points are immaterial.

1. **Effective classification.** One can decide totality and uniqueness and, if they hold, compute $Z$. Every irreducible component of $Z$ is a translate of a subtorus of dimension $r$ projecting by a finite étale map onto $T^r$. The integral update can be computed by affine formulas on finitely many residue classes of the exponent vector with the signs specified.
2. **Rigidity.** If $Z$ is irreducible then there are $A\in M_r(\mathbb Z)$ and $c\in\Gamma^r$ with
   $$f_i(x)=c_i\prod_{j=1}^r x_j^{A_{ij}}.$$
   Conversely this formula gives an irreducible graph. In particular a geometrically irreducible algebraic correspondence generically finite over its input and defining a total integral update necessarily has this form on integral points.
3. **Point reachability.** In the irreducible case, given integral $x,y$ one can decide whether $f^n(x)=y$ for some $n\ge0$, with no spectral restriction.
4. **Polynomial targets.** Write $c_i=(-1)^{s_i}\delta^{b_i}$. If
   $$M=\begin{pmatrix}A&b\\0&1\end{pmatrix}$$
   is diagonalizable over $\overline{\mathbb Q}$, the hitting times of any Boolean combination of polynomial equations over $\mathbb Q$ on $T^r$ form a computable ultimately periodic set. There is no bound fixed in advance on $r$ or on the number of distinct eigenvalues.
5. **A fixed universal correspondence.** For $r=2$ there is one fixed list of integral polynomial equations defining a total deterministic update on $\Gamma^2$ whose integral graph is dense in a smooth disjoint union of translates of two-dimensional tori. The input projection is finite étale over $\mathbb Q$. Reaching the fixed target $(1,1)$ is complete for computably enumerable sets under many-one reductions as the integral starting point varies. The second input can be fixed equal to $1$. Here $1=(1,0)$ denotes the Pell identity.

## Why the integral graph has so little freedom

Over $E=\mathbb Q(\sqrt2)$ identify $T$ with $\mathbb G_m$ by $t=a+b\sqrt2$. Its inverse is
$$
(a,b)=\left((t+t^{-1})/2,(t-t^{-1})/(2\sqrt2)\right).
$$
Therefore a polynomial equation in Pell coordinates becomes a Laurent polynomial equation in group coordinates. Fix all input and output signs. Write $v=(n,m)\in\mathbb Z^{2r}$ for the input and output exponents. A Laurent polynomial test becomes
$$\sum_j d_j\delta^{L_j(v)}=0$$
with nonzero $d_j\in E$ and integral linear forms $L_j$, after deleting zero terms.

There is an elementary shortcut for the classification. All terms here have the same base $\delta>1$. In a nonempty sum of at least two terms, order the exponents by a finite case split and write the largest two as $L_1\ge L_2$. The triangle inequality forces $\delta^{L_1-L_2}\le\sum_{j\ge2}|d_j|/|d_1|$. Enumerate each allowed gap $b$, retain the equality $L_1-L_2=b$, and combine the two terms using coefficient $d_1\delta^b+d_2$ at exponent $L_2$. Drop the term if that coefficient vanishes and recurse with fewer terms. The ordering used to find the bound can be discarded after recording the gap. Any solution of the shortened equation with that gap solves the original equation, and at least one ordering covers every genuine solution. Handle the empty sum as true and a single nonzero term as false. This proves the finite union of equality systems without the Vojta input, as in the [common-base argument](PellJets.md).

Alternatively the unit-equation algorithm gives a finite union of solutions of systems of **linear equalities** in $v$. To see the precise shape, partition the terms into minimal zero subsums and divide each by minus a reference term. Each resulting nondegenerate unit equation has a computable finite list of possible ratios of powers of $\delta$. Test whether each ratio is a power of $\delta$ using the displayed description of $\Gamma$, and if so take its unique exponent. Each surviving ratio gives one equation $L_i(v)-L_j(v)=q$. Empty sums impose no constraint. Distribute conjunctions over the finite unions. Totality and functionality are now Presburger sentences, including the finite signs.

For a fixed sign choice every nonempty system gives an affine integral lattice $v_0+\Lambda$, where $\Lambda$ is the kernel on integers of an integral matrix. It is saturated since a multiple in the kernel implies the vector itself is in the kernel. Its image in the torus is dense in the translate through the signed point at $v_0$ of the subtorus with cocharacter lattice $\Lambda$. Indeed in an integral basis extending a basis of $\Lambda$ the free coordinates range independently over the infinite cyclic group generated by $\delta$ and the remaining coordinates are constant. The independent grid is dense by univariate polynomial interpolation in each coordinate. These translates and their equations are computable by integer matrix operations.

Functionality forces the projection of $\Lambda$ to the first $r$ exponents to be injective. Otherwise one signed input would have distinct outputs. Thus the lattice has rank at most $r$. Fix an input sign pattern. The projections of the rank-$r$ pieces are affine cosets of finite-index subgroups of $\mathbb Z^r$. These must already cover all input exponents. If they missed a point, they would miss its entire coset modulo a common finite-index subgroup. Finitely many lower-rank affine lattices cannot cover such a coset, since a full-rank coset is Zariski dense in affine $r$-space while the lower-rank pieces lie in proper affine subspaces. Totality would fail.

Consequently we can discard every lower-rank piece. Functionality guarantees that no output is lost. Each remaining exponent lattice is the graph of an affine map with rational coefficients on its projected coset, obtained by inverting a full-rank integer matrix over $\mathbb Q$. Choose a common modulus whose multiples lie in all these finite-index subgroups. Refining by residues gives the claimed affine formulas and constant output signs on each piece. The corresponding torus translates all have dimension $r$. Distinct ones are precisely the irreducible components after duplicates are removed. The projection of each is an isogeny up to translation, since its matrix on the rank-$r$ lattices has full rank. In Smith form this is a product of nonzero power maps, finite étale in characteristic zero. This proves item 1.

## The irreducible case

If only one component remains, every output coordinate on it satisfies an identity
$$
y_i^{D}=d_i\prod_j x_j^{e_{ij}}
$$
with $D>0$, $e_{ij}\in\mathbb Z$ and $d_i\in E^\times$. This follows by clearing denominators in the rational linear map between the projection lattices and evaluating the constant on a point of the translate. Setting all inputs equal to the identity gives $d_i=c_i^D$ for $c=f(1)$. Set one input coordinate equal to $\delta$ and the others to the identity. The exponent homomorphism $\Gamma\to\mathbb Z$ now shows $D\mid e_{ij}$ for every $j$. The regular function
$$y_i\left(c_i\prod_j x_j^{e_{ij}/D}\right)^{-1}$$
takes values in the finite group of $D$th roots of unity on an irreducible variety. It is constant and equals one at the chosen identity input. This proves item 2 and computes the formula, including the signs. Conversely the monomial graph is isomorphic to $T^r$ and the integral inputs are dense. For a geometrically irreducible ambient correspondence generically finite and dominant over the input, the dimension is already $r$. The closed integral graph closure projects densely and hence must equal that correspondence.

On exponents the map acts by $n\mapsto An+b$. On signs it acts by $s\mapsto As+s_c$ modulo two. The latter trajectory has a computable finite prefix and period $p$. Test the prefix directly. For each residue tail with the required target signs, take its first time $j$. The remaining question is whether
$$
(M^p)^q M^j(n_{\rm start},1)^{\mathsf T}
=(n_{\rm target},1)^{\mathsf T}
$$
for some integer $q\ge0$, using homogenized columns. This is the [Kannan–Lipton orbit problem](https://doi.org/10.1145/800141.804673), proving item 3. Once the monomial formula is supplied this step is independent of Vojta.

For item 4 use the same periodic tail decomposition. On any fixed sign pattern, the proof of item 1 applied to a target equation reduces membership to a finite Boolean combination of integral affine equalities on exponents. For a tail $j+pq$ each such test becomes a scalar linear functional of $M^{j+pq}(n_{\rm start},1)^{\mathsf T}$. Diagonalization expresses it as a sum of algebraic multiples of powers of nonzero algebraic numbers in $q$, treating time zero separately for any zero eigenvalue. The arbitrary-base unit argument from *Integral curves as variable domains*, item 5, gives its zero indices in Presburger arithmetic. Boolean operations and the finite union of tails preserve that description, so ultimate periodicity and a period with a threshold are effective. Without the diagonalizability assumption the scalar test can include polynomial factors in time. This proof does not resolve that general zero problem.

## A deterministic update with universal iteration

The construction adapts [Conway, *Unpredictable Iterations*, theorem and register encoding](https://gwern.net/doc/cs/computable/1972-conway.pdf#page=1). We include the arithmetic because an odd modulus and a single fixed program matter here.

Take one fixed universal deterministic register machine with finitely many nonnegative counters and instructions of the following kinds. It can increment a counter and jump, test a counter for zero and otherwise decrement it with specified successors in the two cases, or halt. Such a fixed program can simulate a universal Turing machine, so its halting set on encoded inputs is computably enumerable complete. Use distinct **odd** primes $p_j$ for the control states and $q_i$ for the counters. A valid configuration with state $j$ and counters $a_i$ has positive code
$$N=p_j\prod_i q_i^{a_i}.$$
Let $m$ be the product of all these primes. The state and whether each counter is zero are determined by $N\bmod m$ on valid codes. Hence one step is multiplication by a fixed rational number $\rho_l$ on residue $l$, $0\le l<m$. For example a jump from $j$ to $j'$ with increment of counter $i$ multiplies by $p_{j'}q_i/p_j$, a decrement by $p_{j'}/(p_jq_i)$, and a zero branch by $p_{j'}/p_j$. For a halt use multiplier zero. On residues with no unique state prime use zero as well.

In every case the denominator divides both $m$ and the residue $l$, since a decrement is used only if the counter prime divides the code. Put
$$A_l=m\rho_l,\qquad B_l=l\rho_l.$$
These are nonnegative integers. The associated total integer update is
$$g(l+mq)=B_l+A_l q.$$
It fixes zero and takes a valid initial code to zero under iteration exactly when the program halts. Indeed nonhalting transitions preserve positive valid codes.

Use input $(x,z)\in T^2$ and output $(u,v)\in T^2$. For each $l$ define a closed correspondence by the two group equations
$$
x=\delta^l v^m,\qquad u=\delta^{B_l}v^{A_l}.
$$
Take their union over $l$. All these equations are integral polynomial equalities in the Pell coordinates by the multiplication law. A finite union is representable as a single system by taking all products formed by choosing one defining equation from each branch. Over $\mathbb Q$ the branch ideals are comaximal since $\delta^l$ are distinct, so this also gives the disjoint scheme union. Every branch is parameterized isomorphically by $(v,z)\in T^2$. Its input projection is a translated $m$th-power map times the identity. It is finite étale of degree $m$ over $\mathbb Q$, and integral points are dense on every branch.

For a given $x=(-1)^s\delta^N$ the first equation forces $l=N\bmod m$ and $v=(-1)^s\delta^{(N-l)/m}$. The sign is unique because $m$ is odd. The second equation then forces $u$ and its exponent is $g(N)$. Thus exactly one integral output exists for every integral input. There are many geometric outputs. The resulting integral update need not come from a regular map on the algebraic input torus.

Start at $(\delta^{N_0},1)$ for a valid initial code $N_0$. All signs stay positive. At a halt the next first coordinate becomes one. One further step gives the pair $(1,1)$ because the second output is the unique $m$th root of the previous first coordinate on residue zero. Conversely reaching the pair forces a zero exponent, hence a halt. The encoding is computable, with no polynomial-time claim about its size. Iteration is computable by the explicit sign and exponent rule, so the hitting set is computably enumerable. This proves completeness and item 5. $\square$

**Consequences for the orbit problem.** Any specification with a fixed finite number of steps is decidable by the static polynomial-relation algorithm on integral curve domains. There cannot be a computable general stopping bound for the example in item 5 on the inputs that eventually hit the target. Such a bound would decide the complete halting set by simulation. The distinction uses integral points throughout. Using a union of components as a nondeterministic choice over geometric points would change the dynamics.
