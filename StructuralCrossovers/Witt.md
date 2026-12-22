# Polynomial combinations of Witt Frobenius operators and infinite paths

These informal proofs use the integer countdown in [Frobenius alone, Proposition 4.1](../FrobeniusAloneOverWittVectors/Proof.md) and the uniform tree coding idea in [Entire functions, Theorem A](../HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete/Paper.md). The interpolation argument addresses the composite-index question in Section 7 of the first manuscript and allows cancellation between shifts.

Write $H10$ for solvability of finite systems of equations with integer constants. In big Witt ghost coordinates $F_s X(n)=X(sn)$ for $n\ge1$. By the Dwork description over the integers the ring operations are coordinatewise and the ghost sequences satisfy exactly

$$
X(n)\equiv X(n/\ell)\pmod{\ell^{v_\ell(n)}}\qquad(\ell\mid n,\ \ell\text{ prime}).
$$

See [Hazewinkel, Witt vectors, Part 1](https://arxiv.org/abs/0804.3888) for the Witt formalism.

## 1. A dichotomy for a single polynomial operator

Let $S$ be a finite set of positive integers and $P$ an integer polynomial in variables indexed by $S$. Adjoin to the big Witt ring of the integers just the unary operation

$$
D(X)=P((F_s X)_{s\in S}).
$$

If $P$ depends on any variable indexed by $m>1$, then $H10$ is lightface $\Sigma^1_1$-complete. Otherwise it is computably enumerable complete. Dependence is tested after collecting terms. This includes every composite Frobenius, signed sums such as $F_6-F_2-F_3+F_1$, and pointwise squares such as $X\mapsto(F_2 X-F_3 X)^2$.

**Easy direction.** Remove unused variables. Without a genuine shift the extra operation is a ring term. Evaluating at ghost coordinate one and embedding the integers as constants give exactly integer solvability, so the Davis–Putnam–Robinson–Matiyasevich theorem applies. In general a solution is a finite tuple of integer sequences subject to computably checkable conditions at all coordinates, giving the analytic upper bound.

**A scale with distinct translates.** Fix an essential $m>1$. Let $B$ be the primes dividing members of $S$. Introduce a variable $N$ equal to the product of variables $N_\ell$ for $\ell\in B$. Require for each factor

$$
N_\ell U_\ell=(2V_\ell-1)(3V_\ell-1).
$$

This ensures that $N(n)$ never vanishes, since ghost values are integers. A particular permitted choice is

$$
N_\ell(n)=\ell^{v_\ell(n)+1},\qquad N(sn)=sN(n)\quad(s\in S).
$$

Indeed each factor depends only on $k=v_\ell(n)$ and satisfies the required congruences. For odd $\ell$ put $V=(1+N_\ell)/2$ and $U=(1+3N_\ell)/2$. For $\ell=2$ choose integers $b_k$ congruent to one modulo $2^{k+1}$ and to $(-1)^k$ modulo three. Put $V=(1+2^{k+1}b_k)/3$ and $U=b_k(2V-1)$. These are integers with $3V\equiv1$ and $3U\equiv-1$ modulo $2^{k+1}$, giving the congruences and the identity. This applies Lemma 2.4 of the first source separately to the primes.

**Recovering a successor.** Write $h=|S|$ and $d=\deg P$. For each unknown sequence $X_j$ introduce proposed translates $Y_{sj}$ for $s\in S$. Use formal scalar parameters $t_0,\ldots,t_{2h-1},u_1,\ldots,u_r$ where $r$ counts the unknowns. Put $f(z)=\sum_{i=0}^{2h-1}t_i z^i$. For $0\le k<h$ require

$$
D\left(f(N)+\sum_j u_j N^k X_j\right)
=P\left(\left(f(sN)+\sum_j u_j(sN)^kY_{sj}\right)_{s\in S}\right).
$$

Impose this for the finite grid with each scalar in $\{0,\ldots,d\}$. At each coordinate this is a polynomial identity over the rationals by interpolation in each scalar.

Fix $n$ and first set all $u_j=0$. The right side depends essentially on the value of $f$ at each of the $h$ distinct numbers $sN(n)$. Each must occur among the actual $N(sn)$. Otherwise interpolate $f$ arbitrarily on the union of the two lists, of size at most $2h$, and vary the missing value alone. This contradicts the identity. Thus there is a permutation $\pi$ of $S$ with $N(\pi(s)n)=sN(n)$. The identity at zero $u$ also says the corresponding permutation preserves $P$.

Reorder the left side accordingly. With $z_s=f(sN(n))$ arbitrary, comparison of coefficients linear in $u_j$ gives

$$
\sum_s (sN(n))^k(\partial_sP)(z)\big[X_j(\pi(s)n)-Y_{sj}(n)\big]=0.
$$

The same permutation works for every $k$ because it is uniquely determined by $N$. The Vandermonde system has distinct nodes $sN(n)$. Thus each derivative times its bracket vanishes identically. Each derivative is a nonzero polynomial in characteristic zero, so $Y_{mj}(n)=X_j(\pi(m)n)$ simultaneously for every $j$. The permutation may change from site to site.

**Transfer.** Use the countdown systems of Proposition 4.1 of the first source. For a recursive tree an infinite path supplies an integer sequence solution, and every rational sequence solution computes a path. At each boundary the system loads codes of a parent and child and nonnegative integer witnesses for their Diophantine successor test. Nonnegative registers decrement by one until zero, with a new boundary permitted only after emptying. Progress forces a boundary in finite time, and reaching zero forces integral loads. The child becomes the next parent. Conversely the path supplies the loads, with four-square witnesses for nonnegativity.

Flatten the system into addition, multiplication, constants and left shift. Represent $x_i$ by $X_i$. Translate the four types respectively as

$$
X_i=X_j+X_l,\qquad NX_i=X_j X_l,\qquad X_i=cN,\qquad mX_i=Y_{mj},
$$

where the last equation represents $x_i=\sigma x_j$. Starting at $n=1$, repeatedly take the successor $\pi(m)n$. Along this walk the scale multiplies by $m$, so dividing each $X_i$ by $N$ gives an exact rational solution. This implies an infinite path.

Conversely choose the particular scale above. Fix a prime $\ell\mid m$ and put $a(n)=\lfloor v_\ell(n)/v_\ell(m)\rfloor$. Then $a(mn)=a(n)+1$. From an integer solution set $X_i(n)=N(n)x_i(a(n))$. These are Witt ghosts. For primes in $B$ both terms of each required difference are divisible by the required power, and for the other primes the values agree. Use $Y_{sj}=F_s X_j$ as witnesses. All identities hold. This completes the reduction.

## 2. A fixed equation preserving the computational content of witnesses

For every operator in the hard case, there is a single fixed equation with one integer parameter and no nested applications of $D$ such that the oracles computing solutions in ghost coordinates are exactly those computing paths through the corresponding tree of a universal primitive recursive family. In particular a solvable instance need have no hyperarithmetical solution.

**Proof.** Use a uniformly recursive family of rooted trees with complete ill-foundedness index set, including a tree with paths but no hyperarithmetical path (Kleene). As in the entire-function construction, apply the Diophantine representation theorem once to the ternary relation on the tree index and the two successive node codes. Thus the countdown, flattening and interpolation all have fixed size, with the index as one integer parameter. Sum squares of all equation differences. Coordinatewise integrality makes this equivalent to the system, and all operator arguments are ordinary ring terms.

Given a path, find the Diophantine witnesses and four-square representations by exhaustive search for each valid transition. Compute the loads and the ghost coordinates by Section 1. Conversely the permutation at any site is computable by finite integer comparisons. Follow the resulting walk and read the rational countdown exactly. Successive boundaries yield an increasing chain of nodes. Even if the first node is above the root, their union computes a path since the tree is prefix closed. Both procedures are uniform on valid inputs. Applying this to the exceptional tree proves the last assertion.

## 3. A retraction theorem over the p-adic integers

For $p$-typical Witt vectors over $\mathbb Z_p$ with Frobenius, $H10$ is decidable. More generally, for big Witt vectors over $\mathbb Z_p$ with any finite list of Frobenius operators, $H10$ agrees exactly with solvability on the unrestricted product of copies of $\mathbb Z_p$ indexed by positive integers prime to $p$, where each index multiplier has its $p$-part removed. In particular all lists of powers of $p$ give decidable problems.

**Proof.** In the big case the ghost image consists of sequences satisfying just the congruences at $p$. To see this, the ghost expression is $\sum_{d\mid n}d x_d^{n/d}$. Subtract the expression at $n/p$ when $p\mid n$. Terms with $v_p(d)=v_p(n)$ are already divisible by the required power. For the others use $u^{p^j}\equiv u^{p^{j-1}}\pmod{p^j}$ for $u\in\mathbb Z_p$, by Fermat followed by successive powering. Conversely solve recursively for $x_n$ by subtracting the proper-divisor terms and dividing by $n$. The same calculation and the prescribed congruence give divisibility by the $p$-part of $n$, and its remaining factor is a unit. This also proves the typical version by retaining only powers of $p$.

On each ray $b p^k$ with $p\nmid b$, the successive differences are divisible by $p^k$, so take the limit in $\mathbb Z_p$. This ring homomorphism intertwines $F_s$ with multiplication of indices by $s/p^{v_p(s)}$, since finite shifts do not affect limits. Its section fills each ray with its constant limiting value. Both maps preserve integer constants. In the typical case there is only one ray. With all shifts trivial, evaluation at one site and the constant embedding give ordinary $\mathbb Z_p$ solvability. This is decidable by the Ax–Kochen and Ershov decidability theorem for the valued field $\mathbb Q_p$, restricting variables to its valuation ring.

## 4. Two directions compressed into one symmetric operator

For distinct primes $q,r$ different from $p$, adjoining only $L=F_q+F_r$ to the big Witt ring over $\mathbb Z_p$ makes $H10$ $\Pi^0_1$-complete. The sum gives no named order on the two neighbours.

**Proof.** The retraction in Section 3 commutes with the sum as well. On the unrestricted product, compactness gives the upper bound. Enumerate finite coordinate tests modulo increasing powers of $p$. Each is decidable by finite search on the finitely many coordinates involved. If all pass, the closed conditions have the finite intersection property in the compact product and give a solution.

Reduce the classical co-r.e.-complete plane domino problem (Berger and Robinson, via nonhalting). A quadrant tiling suffices since it contains arbitrarily large squares which can be recentered and passed to a limit by compactness. Label each site by a tile and a phase in $\mathbb Z/3$. Use pairwise orthogonal idempotent indicator variables summing to one for this finite alphabet. Pointwise these select exactly one label since $\mathbb Z_p$ is a domain. Applying $L$ to the indicators counts the unordered pair of neighbouring labels, including multiplicity, as $0,1,2$ are distinct even in $\mathbb Z_2$.

Require at each label of phase $c$ that one neighbour have phase $c+1$ with a compatible horizontal tile, and the other phase $c-1$ with a compatible vertical tile. This is a finite table of allowed current labels and count vectors. Encode it by fresh orthogonal idempotents summing to one, one per allowed row, setting the current indicators and their $L$ values equal to the corresponding row entries weighted by these selectors.

At $n$ let $\delta(n)=\pm1$ denote the phase increment along $q$. The increment along $r$ is its negative. Comparing the two paths to $qrn$ gives

$$
2\delta(n)\equiv\delta(qn)+\delta(rn)\pmod3.
$$

For signs this forces both successors to have the original sign. Thus the whole quadrant starting at one has consistent orientation, and swapping its axes if necessary gives a tiling. Conversely use a quadrant tiling at coordinates $(v_q(n),v_r(n))$ with phase their difference modulo three. This fills every component and satisfies the table. The reduction proves the claim.

The last two results distinguish shifts along the convergent rays from independent transverse shifts. They do not classify a single transverse Frobenius.
