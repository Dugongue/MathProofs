# One cubic, two consecutive pairings and one fluid observation

Take one smooth rational affine cubic over $\mathbb Q$. A suitable space of its rational mixed Hodge subobjects is parametrized by a projective space. On the bottom line of each subobject apply the same integral covector before and after **one elementary transvection**. This gives two nonnegative integers $a(P),b(P)$, the nonnegative generators of the respective image ideals.

Start with a prime $p$ and ask for an infinite sequence of rational subobjects satisfying

$$
a(P_0)=p,\qquad b(P_i)=a(P_{i+1})\quad(i\ge0).
\tag{1}
$$

This question uses equality of image ideals. The transvection acts on the lattice being tested. It need not preserve the Hodge structure, and the subobjects themselves are not required to be nested.

**Theorem.** The cubic and test can be fixed so that on an effectively indexed sequence of distinct starting primes $p_e$ the following hold simultaneously.

* For every $e$ there are chains of every finite length. The set of $e$ admitting an infinite chain is lightface $\Sigma^1_1$-complete under many-one reductions. The assertion is unchanged using rational Betti subspaces tested for Galois stability at one coefficient prime, even over any finite extension of the number field.
* Over every strictly larger localization of $\mathbb Z$ in $\mathbb Q$, every sequence of nonnegative integers can occur as the successive ideals. More strongly, multiplying **any** proposed infinite sequence of integers by the square of **any** one prime makes the resulting sequence of absolute values realizable integrally. Thus one global chain of rational subobjects can match any proposed sequence of ideals locally at any prescribed finite set of primes, simultaneously at all positions.
* The well-founded trees of finite chains have ranks cofinal in the computable ordinals. Among the positive instances there is one for which **every** infinite solution determines the entire sequence of finite Turing jumps. There are analogous instances for each computable well-order.
* For the same primes, the spaces of infinite solutions are homeomorphic to spaces of directions in one fixed linear family of small, horizontal, band-limited initial velocities of the unforced three-dimensional Navier–Stokes equations. Use the single linear constraint $a=p_e b$ on two coefficients of the initial field and the single observation
$$
u_3(t,0)=o(t^{-3/2}).
\tag{2}
$$
  Each solution direction carries all the bottom lines of its chain in fixed finite blocks of the coefficients. Even an arbitrary real witness suffices to recover the discrete chain. The corresponding big-oh test always has a solution and its normalized solution set modulo sign is compact.

Here $\Sigma^1_1$ is the effective analytic class, equivalently existential quantification over an infinite sequence followed by an arithmetical condition. The topology on the chains is the product topology with the rational subobjects discrete, so a neighborhood can prescribe a finite initial list. We use the norm topology on unit directions modulo sign. The statements are about unrestricted infinite sequences. No assertion of an arithmetic test for all these quantifiers at once is needed.

## 1. A relation with an unrestricted local image

Let $G$ be any computably enumerable directed graph on the positive primes. We first construct a cubic for which **all** pairs of values whose first member is prime are exactly the edges of $G$. No additional gate on the subobjects will be used. For the remaining values we arrange the presence of every pair

$$
(q^2 m,q^2 n),\qquad q\text{ prime},\quad m,n\in\mathbb N=\{0,1,\ldots\}.
\tag{3}
$$

Take the union of $G$ with the pairs (3). By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.mathnet.ru/eng/im1910) there is an integral polynomial $P(A,B,y)$ whose integral zeros project precisely onto this set. Use sums of four integer squares to enforce nonnegativity when passing from nonnegative to integral unknowns. The projected coordinates themselves are required nonnegative by the same device.

Use variables $z=(z_0,A,B,y,w)$ with $w$ new. With $d\ge1$ at least the degree of $P$, let $P^h$ be its homogenization to degree $d$ and put

$$
F=z_0^2\big(z_0^{2d}+(P^h)^2+w^{2d}\big)^2,\qquad D=4d+3 .
$$

On the lattice of degree-$D$ monomial coordinates, the two rows
$\alpha=FA$, $\beta=FB$ form part of an integral basis of the dual lattice. Indeed the monomials $z_0^2 w^{4d} A$ and $z_0^2 w^{4d} B$ give an identity minor. Use the basis starting with $\alpha,\beta-\alpha$. Let $U$ send the first row to its sum with the second and fix all other basis rows. Thus $U$ is integrally conjugate to an elementary transvection, $\alpha U=\beta$.

For a primitive integral $z$ the vector $v_D(z)$ of its degree-$D$ monomials is primitive, since it includes all pure powers. If $|FA|$ is prime then $F=1$, since it is a square. Changing the representative's sign if necessary, $z_0=1$, $P=0$ and $w=0$. The pair $(|FA|,|FB|)$ must come from $G$. Conversely every edge and every pair (3) occurs with $z_0=1$, $w=0$ by the polynomial representation. This is the reason that starting with a prime suffices at **all** later positions. No condition on the later values has to be imposed.

Take the full degree-$D$ Veronese image of the projective space of $z$. By [the cubic construction, §§3–8](../EverywhereLocal/Cubics.md) with this embedded scheme, the normalized first positive Betti homology of one smooth geometrically factorial rational affine cubic has bottom piece $B_0(1)$ and upper piece of weight zero. Normalization means a common Tate twist. As explained in [Pairing spectra, §5](../OneCubicAndOneSensor/Spectra.md), subobjects of graded dimensions $1,h$ for the fixed augmentation dimension $h$ have bottom lines exactly $\mathbb Q v_D(z)$ in a coordinate summand of $B_0$, one subobject per point. The bottom integral lattice there is the actual torus loop lattice, with no index change. Extend $\alpha$ by zero and $U$ by the identity on the complement. Taking the image of the intersection lattice of each line by $\alpha$ and $\alpha U$ gives precisely the pairs above. The same rational Betti subspaces are detected by the single-prime Galois test in the cited construction with these graded dimensions. This uses the explicit arrows and logarithmic paths, independently of the general density assertion about simultaneous realizations.

The rational subobjects are now indexed without repetitions by the primitive integral $z$ whose first nonzero entry is positive. Both values are integral polynomial evaluations followed by absolute value. For any sequence $(m_i)$ of nonnegative integers, choose witnesses of (3) for $(q^2 m_i,q^2 m_{i+1})$ successively. This proves all the localization claims by inverting $q$, or choosing $q$ outside the finite list of tested primes. Every strict localization inverts at least one prime. The argument applies also to zero ideals.

## 2. One graph for all trees

Use the uniform trees $T_e$ on finite sequences of natural numbers from [the observation theorem, §4](Signal.md). They consist of strings for which no forbidden prefix has yet been listed at the stage equal to their length. The trees have decidable finite membership uniformly, their infinite branches are exactly the sequences avoiding all the forbidden cylinders, and existence of a branch is lightface $\Sigma^1_1$-complete. This follows directly by fixing an input in a universal enumeration of effectively closed subsets of Baire space and projecting, as proved there.

Give distinct odd primes to all the following vertices by a fixed effective numbering.

* There is a root $p_e$ for each index.
* For every $e$ there is a vertex for each finite string. Connect $p_e$ to the empty string in $T_e$, and each string in $T_e$ to all its one-letter extensions in $T_e$.
* From each $p_e$ also issue separate simple paths of every finite positive length, terminating with no outgoing edges. Give different vertices to all positions of these paths, except for their common root.

This is a decidable graph. For clarity, number tagged tuples first and then use the corresponding odd prime in increasing order. No prime at one position is identified with any other except for the indicated incidences. Only the tree part can support an infinite path. The finite paths give the unconditional finite-solvability assertion.

Apply Section 1 once to this graph. An infinite chain from $p_e$ gives a branch in $T_e$ by reading off its values. Conversely a branch gives an infinite chain. One can choose for each edge the first realizing primitive $z$ in a fixed enumeration. This choice is effective on edges because existence is proved and the two values on any tuple are decidable. The two passages therefore preserve the existence problem, even though the realization of each edge need not be unique. This proves completeness, including the upper bound.

For a well-founded tree use $\operatorname{rk}(v)=\sup_{v\to w}(\operatorname{rk}(w)+1)$, with zero at a leaf. The tree of finite chains from the indicated prime has exactly the rank of the path tree from its vertex. Indeed by well-founded induction each successor edge occurs at least once and repetitions of its rank do not change a supremum. For every computable well-order the tree of finite strictly descending sequences is decidable, well founded and has rank its order type at the empty string by induction on the last element. A program enumerating its complement as forbidden cylinders gives one of the $T_e$ containing this whole tree and with no infinite branches. This proves cofinality. In the other direction these well-founded trees of finite chains are recursive trees, so their ranks are computable ordinals. For example the Kleene–Brouwer order, with proper extensions preceding their prefixes and otherwise lexicographic order on natural indices, is a computable well-order there. An infinite descent would eventually stabilize in each successive coordinate, producing a branch. Induction bounds node ranks by the order types of their predecessor sets.

## 3. Information required of every witness

For one concrete type of effectively closed branch problem require a sequence encoding the bits of sets $A_n$, starting with $A_0=\varnothing$ and requiring $A_{n+1}$ to be the halting set relative to $A_n$. Use additional natural coordinates for halting times. For a positive answer require the first halting time specified by its coordinate. For a negative answer require the time coordinate to be zero and forbid halting at each finite time. All violations are witnessed by finite information, since each finite simulation queries only finitely many bits. One can list the forbidden cylinders by testing finite answer prefixes whenever they suffice. Bit values outside $\{0,1\}$ are forbidden as well.

There is exactly one full solution by induction and it computes the join of the finite jumps. Thus on the corresponding positive instance every infinite chain computes that join. No arithmetical sequence can be such a witness, by strictness of the jump. Conversely the join computes the necessary positive halting times by waiting on the known positive entries and hence computes a branch and a chain. The same argument works along any fixed computable well-order. At each position require the jump of the join of all previous columns, using zeros in the unused positions of the join. The order relation is decidable, so violations are still witnessed by finite information. Transfinite recursion gives existence and uniqueness. These are assertions about the information content of solutions to (1), with the same two finite-dimensional integral rows throughout.

## 4. One velocity field per chain direction

Use the fixed compact code construction of [the observation theorem, §§1–5](Signal.md). Here we describe a particular effectively closed set to use there. It produces a single family for the cubic just constructed.

Code a starting integer $m$ by a unary row of $m$ ones followed by zeros, permitting the all-one limit in the compactification. For each position $i$ of the proposed chain use another such row giving the index $l_i\ge0$ of the corresponding primitive vector $z(l_i)$ in the enumeration of Section 1. Require that the first value equal $m$ and that consecutive values match whenever the relevant indices are finite. Every violation can be recognized on finitely many bits, so the restriction is effectively closed. Put the bit in column $j$ of row $n$ times $2^{-n}$ into the tested coordinate $d_{n,j}$, numbering rows from one and enumerating all entries. The resulting sequence tends to zero exactly when every row is finite. For the pencil use $u=m/(1+m)$ and $v=0$, with $u=1$ at infinity. Thus $a=p_e b$ enforces exactly $m=p_e$.

To carry the lines themselves, include a separate block for each $i$, with logical values at a finite index $l$ equal to

$$
2^{-l}\frac{v_D(z(l))}{\|v_D(z(l))\|_\infty}
$$

and zero at the infinite row. This is continuous on the compactified index space with effective modulus at infinity. Use positive and negative parts for the cube coordinates and impose their signed differences on the block, using the square equations of §3 of the observation theorem to exclude extraneous solutions at zero homogenizing coordinate. Use weight $2^{-i-1}$ on each entry of block $i$, so the squared tail has an effective geometric bound. The whole block is multiplied by one additional scalar upon normalization. Consequently projection to that block recovers the precise bottom line. All unused independent coordinates of the cube are fixed to zero. Add a disjoint auxiliary component for big-oh solvability as in §4 there, with all tested coordinates one. It never passes (2).

The compact graph of these constraints gives the complete big-oh locus. Test (2) selects exactly the true chains, with one direction for each chain, since the remaining coordinates are forced by evaluation and normalization up to sign. The forward map is continuous by the compact graph construction. The inverse is continuous since each finite row can be read locally from its first zero and the preceding ones. This proves the homeomorphism. It is also effective on witnesses. For example from arbitrarily accurate Hilbert coordinates up to sign fix the positive constant coordinate, undo the weights and round each prescribed bit by separation from $1/2$. Each required row ends on a true witness. Conversely the chain yields evaluations of all the formal expressions with a known uniform squared tail bound, hence the normalized vector. The same recovery works from the physical initial velocity in $L^2$ by taking inner products with the computable orthogonal fields of known common norm.

This identification uses linear blocks of initial coefficients and the one vertical reading. It does not identify a Galois action with the evolution equation. All of the dynamics used to verify the code take place in global small-data solutions.

## 5. Exact spectra of lines admitting a decaying lift

There is a second use of **the same cubic**, now keeping just one rational subobject instead of a chain. A lift means a coefficient direction of a fixed family whose projection to a designated finite block is nonzero and gives the bottom line of that subobject. Require (2). This is an additional existence condition on the line. Without it the spectra on this Veronese are computably enumerable, as in [Pairing spectra](../OneCubicAndOneSensor/Spectra.md).

For a fixed finite bound $J$ include sufficiently many unused variables among the auxiliary $y$ of Section 1 before building the cubic. There is a **single** small-data family with a designated block of monomial coordinates and an integer pencil selector $a=e b$ for the following classification. Fix $1\le j\le J$. With a fixed primitive row $\varphi$ and a fixed single Jordan block of size $j+1$ acting by $U_j$, the possible spectra as $e$ varies are exactly the profiles

$$
S_t=
\left\{
\left|\sum_{i=0}^j a_i\binom ti\right|
\ \middle|\ (a_0,\ldots,a_j)\in T
\right\},\qquad t\in\mathbb N ,
\tag{4}
$$

where $T\subseteq\mathbb Z^{j+1}$ ranges over **all lightface analytic sets**, including the empty one. Here $e$ chooses which directions are permitted and $t$ indexes the covector orbit on rational lines with such a lift. One can keep every rational line available at every $e$ for the big-oh condition.

Indeed, use a universal lightface analytic family of sets of integer tuples of length $J+1$, padding shorter tuples by zeros. Membership can be expressed by existence of a branch of a uniformly specified tree with inputs $e$ and the tuple, by the same forbidden-cylinder construction as before. In the compact code of Section 4 use unary rows for $e$, the signed tuple under a fixed effective indexing and the successive entries of a branch. Forbid invalid completed prefixes. Include the finite block for the rational point $v_D(z)$ where $z_0=1$, the next designated $J+1$ variable entries are the signed tuple, and the others are zero. As before multiply its normalized vector by $2^{-l}$ for tuple index $l$, extending by zero at infinity. Supply a separate big-oh component carrying arbitrary rational points by the compactified enumeration in Section 4, with tested coordinates all one. The same observation therefore accepts just the prescribed tuples for the little-oh condition.

Take the coordinate rows of $z_0^{D-1}z_{i+1}$ on those designated variables, ordering them first in the dual basis. Starting with the first row, a single unitriangular block gives (4) by the binomial theorem, since $v_D(z)$ is primitive. Conversely the allowed rational lines in this effective test form a lightface analytic subset of the enumerated rational points. One quantifies over a real unit vector satisfying arithmetical coordinate conditions and the limit test. For the constructed family the latter is given explicitly by the quadratic equations and convergence of the designated coordinates. Thus the coefficient tuple of any fixed integral orbit with $(U-I)^{j+1}=0$ again ranges over a lightface analytic set, by applying the rows $\varphi(U-I)^i$ to the primitive generator. No effectiveness is required of an individual lift.

Consequently the threshold $k+1$ for arbitrary profiles on positive $k$-free integers survives the increase in complexity, for $2\le k\le J$. Indeed for any lightface analytic relation $E$ between times and $k$-free integers, take the Newton coefficients of

$$
m(1+3(T-x))^k,\qquad (x,m)\in E ,
$$

together with zero and the constant polynomials of every positive non-$k$-free value. This is a lightface analytic tuple set by existential quantification and elementary arithmetic. The only $k$-free values occur at the desired times. The lower bound is unchanged by [the positive-density lemma in §2 of Pairing spectra](../OneCubicAndOneSensor/Spectra.md), which applies to arbitrary collections of lines. Already for $j=1$, using $1+3(T-x)$ for indices $x$ in any lightface analytic subset of the integers gives that set exactly as the times at which the primitive value one occurs. Adjoin zero and the constant composites to have permanent witnesses 4 and 9 and every localized ideal. These assertions concern one physical limit test on a lift. The intrinsic two-pairing chain problem of Sections 1–3 uses no such physical requirement.
