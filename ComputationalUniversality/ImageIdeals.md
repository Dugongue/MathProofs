# Messages, tensor powers and the image ideals of polynomial substitutions

## A classification including singular maps

Fix a finite alphabet of polynomial maps of rational affine $d$-space, with identity available. Write $R=\mathbb Q[x_1,\ldots,x_d]$. A word denotes a composition $w$. Define
$$
 I_w=\{p\in R:p\circ w=0\},\qquad \mathcal I=\{I_w:w\text{ a word}\}.
$$
Include the empty word. One party sees $w$ and sends a deterministic message. The other sees a polynomial $p$ and must decide whether $p\circ w=0$ identically. A polynomial grammar has finitely many sorts of fixed tuple lengths over $R$. A production takes independently derived child tuples, applies a fixed letter substitution to each child (the same letter throughout that child), then a polynomial tuple update over $R$. Constants are allowed. Zeroness means all finite derivations of the scalar output yield zero.

**Theorem.** Suppose the degrees of all word maps are uniformly bounded. The bound need not be supplied.

1. The exact minimum number of messages is $|\mathcal I|$. The rational rank of the Boolean answer matrix, defined by finite submatrices, is the same when finite and unbounded otherwise.
2. Finiteness is decidable from the alphabet under this promise. In the finite case grammar zeroness is decidable.
3. In the infinite case zeroness is co-computably-enumerable complete even for unary productions with constants. The substitution sequence, omitting identity steps, can be confined to repetitions of one fixed block followed by one fixed suffix. Register updates of degree two suffice.
4. The hard case contains arbitrarily large families of distinct equal-dimensional subspaces encoding observations. Their pairwise intersection dimensions give a tensor test with perfect agreement on a correct shift and arbitrarily small total normalized rank on incorrect shifts.

In particular this classifies **all rational affine alphabets**, including arbitrary intermediate ranks. For example, on the plane the maps $(x,y)\mapsto(x,0)$ and $(x,y)\mapsto(x,y+x)$ generate infinitely many image lines $y=jx$ despite fixing the origin. Replacing the shear by $(x,y)\mapsto(x,-y)$ leaves only the plane and one line. Another covered family consists of maps whose $i$th coordinate has weighted degree at most the prescribed positive integer weight of $x_i$, since composition preserves these inequalities.

## 1. Exact messages and the finite case

Distinct ideals are distinguished by some polynomial. Sending the ideal suffices. For any finite selection of distinct ideals, for each selected ideal $I$ choose a polynomial in $I$ lying outside every selected $J$ with $I\not\subseteq J$. This uses the fact that a rational vector space is never a finite union of proper subspaces. The resulting answer matrix is the inclusion matrix, triangular with unit diagonal in an inclusion ordering. Identical columns for identical ideals give the upper bound. This argument uses no degree promise.

The ideals are prime as kernels into a domain. For a letter $a$, substitution gives the transition
$$
 I_{a\circ w}=\{p:p\circ a\in I_w\}.
$$
It is computable by elimination, or simply store a representative word and eliminate the source variables from its graph equations. Breadth-first enumeration terminates for finite $\mathcal I$.

Here is a decision proof for that case. Use a copy of each sort for each $I$, with values reduced modulo $I$ in $K_I=\operatorname{Frac}(R/I)$. A parent at $I$ using letter $a$ requests the child at the transition ideal $J$. Substitution embeds $K_J$ into $K_I$ by definition of $J$. Independent derivations at different children are essential. Only the output copy at $(0)$ is queried.

For each copy use the vanishing ideal of its generated tuples over its own field. Transport through an embedding extends the ideal by applying the embedding to coefficients and taking the generated ideal in the larger field. Indeed expand the coefficients of any vanishing relation in a basis of their span over the embedded field. Independence makes each component a vanishing relation. Independent child products have ideal the sum in separate variables. Modulo that sum one has a tensor product of polynomial function spaces, which acts faithfully on the Cartesian product by writing any tensor as a sum with linearly independent first factors and fixing the second argument. Iterate for more factors.

By the Hilbert basis theorem all these ideals have finite lists of generators. The pullback of each parent generator under each production belongs to the sum of transported child ideals, with vanishing at constants. For a zero grammar the output variable belongs to the queried ideal. Enumerate lists and polynomial combinations certifying all these memberships over the effective fields. Any successful lists suffice by induction on derivations. In parallel enumerate nonzero witnesses. This proves decidability even without the degree promise whenever the ideal enumeration terminates.

## 2. Pumping a projective orbit

We give details using the linear Zariski topology as in [Bell and Smertnig, Computing the linear hull](https://arxiv.org/abs/2209.02260).

**Lemma.** If finitely many rational matrices acting on a vector produce infinitely many nonzero projective lines, then some reachable vector and one product already give infinitely many lines by iteration. Such a pair can be found effectively.

For a single matrix in dimension $n$, discard the first $n$ iterates to reach its stable image where it is invertible. The zero vector gives no lines. For a remaining nonzero vector, finite orbit of its line means some power acts by a scalar on its cyclic span, by commutation. The conjugation action on endomorphisms of that span then has finite order, and conversely, since only scalars commute with all endomorphisms. This is decidable. For an invertible rational matrix and its inverse choose an odd prime avoiding all denominators. The reduction kernel has no nonidentity torsion element. Otherwise take a power of prime order $\ell$ and write it as $1+p^k B$ with $k\ge1$ and some entry of $B$ a unit. Its $\ell$th power minus identity has minimum entry valuation $k$ for $\ell\ne p$ and $k+1$ for $\ell=p$ by binomial expansion. Thus finite order must divide the size of the finite reduction group. This also proves finiteness of any torsion subgroup with a common such prime.

Take the smallest finite union of rational linear subspaces covering the orbit. It exists by Noetherianity and closure under intersections. Use irredundant components. The orbit in each component is dense for this topology, and each generator maps each component into a component by continuity and irreducibility. Choose such target components as directed edges.

Suppose no pair as in the lemma exists. Let $s$ be the maximum component dimension, necessarily at least two. Consider edges mapping one dimension-$s$ component isomorphically onto another. Every loop of these edges has finite projective order. Indeed every reachable vector there is periodic projectively. For a fixed loop there is a uniform exponent on such vectors. Over an algebraic closure periodic vectors are sums of eigenvectors with eigenvalue ratios roots of unity, by Jordan form and invertibility. Take the least common multiple of the orders of all such ratios. The periodic vectors thus lie in a finite union of eigenspaces of this power. Intersecting with rational vectors gives rational subspaces, so density forces the power to be scalar.

At each vertex these projective loops form a torsion group since inverses are powers. Conjugation represents it faithfully, and one prime works for all loops by choosing bases and avoiding denominators for the finitely many isomorphism edges and inverses. Thus each loop group is finite. Within a strongly connected component append a fixed return path to see that paths between two vertices have only finitely many projective actions. The acyclic graph of components gives the same conclusion for all isomorphism paths.

Track any orbit path ending in a maximal-dimensional component. After its last edge outside these isomorphisms it lies in a subspace of dimension less than $s$, with finitely many possible such edge images. If there was no such edge, start with the initial line. The remaining paths give only finitely many projective actions. This covers all tracked endpoints there by finitely many proper subspaces. Points tracked to other components meet the given component only in proper intersections. This contradicts density. Enumeration using the single-matrix test now finds a pair. $\square$

## 3. From nonlinear images to a fixed repeated block

First we show there exists a finite degree $e$ such that $I_w$ is generated in degrees at most $e$, uniformly in $w$. Parameterize all maps of degree at most the promised bound by their coefficients. On an irreducible closed parameter locus over $\mathbb Q$, take a Gröbner basis of the graph equations over the function field, with a source-eliminating order. On a nonempty open subset this basis specializes to a Gröbner basis of the specialized graph ideal. Indeed keep monic leading terms and exclude the denominators of the basis, the two directions of ideal generation and the reductions of all critical pairs to zero. These finitely many identities persist, with the same leading terms and no increase in degrees. Elimination gives generators of the kernel in bounded degree there. Noetherian induction on the complementary closed locus, splitting into finitely many irreducible components, proves the assertion.

For any trial degree $e$ close the span of the monomials through degree $e$ under every letter pullback by repeatedly adding images of basis elements. This terminates since compositions have bounded degree. Let $\Phi(x)$ be the column of a basis of the resulting space, of length $n$. Write $\Phi(a(x))=M_a\Phi(x)$ and similarly for words. The rational vectors $\Phi(x)$ span the entire space by polynomial independence. Thus
$$
 L_w=\operatorname{im} M_w=\operatorname{span}\{\Phi(w(x)):x\in\mathbb Q^d\}.
$$
Its annihilator gives exactly the relations of $I_w$ in the chosen basis. Infinitely many such subspaces imply infinitely many ideals, and the converse holds for some trial degree by the preceding uniform generation argument. In the affine case take $e=1$ directly because image ideals are generated by affine equations.

Suppose there are infinitely many subspaces. Choose the largest $r$ for which infinitely many dimension-$r$ subspaces occur. Ranks cannot increase along the action $L\mapsto M_a L$. There are finitely many possible first entries at rank $r$ since higher ranks have only finitely many images. From one such entry infinitely many rank-$r$ images are reachable. On the $r$th exterior power this is an infinite orbit of lines, since a nonzero wedge of basis vectors determines its subspace via wedging with one further vector. Rank drops give zero. By the lemma there are words $b,f$ such that
$$
                  L_j=L_{f^j\circ b}\quad(j\ge0)
$$
are pairwise distinct of rank $r$. Search all trial degrees and reachable initial subspaces and products by dovetailing the exterior-power test. Together with finite ideal enumeration this decides the dichotomy. No uniform degree bound needs to be computed.

## 4. Exact polynomial tests from the messages

Choose a rational basis matrix $B_0$ of $L_0$, with $r$ columns, and put $B_j=M_f^j B_0$. Define
$$
 H(B,x)=\sum_{\Delta}\Delta([B\mid\Phi(x)])^2,
$$
summing over all maximal minors of size $r+1$. For all $i,j$,
$$
 H(B_j,f^i(b(x)))=0\ \text{identically}\quad\Longleftrightarrow\quad i=j.
$$
Indeed over rational points the squares detect containment in $L_j$. The tested columns span $L_i$, and the dimensions agree. These are exact polynomial tests even if all images share a point.

For clarity we give the full reduction using the counter conservation argument of the companion chapter. Use a machine with two nonnegative counters, increments and zero branches with decrement on the positive alternative. Halting from zero is computably enumerable complete by two-counter universality, see [Dudenhefner, Theorem 6 and its simulation](https://doi.org/10.4230/LIPIcs.FSCD.2022.16). Initial values can be loaded by increments. Append loops draining both counters on a genuine halting computation.

Starting with integer registers $h,c_1,c_2=0$, rational matrix $B=B_0$ and polynomial $P=1$, perform any number $N$ of preparation steps
$$
 P\gets P\cdot H(B,x),\qquad B\gets M_fB,\qquad h\gets h+1
$$
using old values. Guess a finite path to halt in the machine control graph.

* At an increment of counter $k$, multiply $P$ by $h$, decrease $h$ by one and increment $c_k$.
* At a positive branch substitute $f$ simultaneously, multiply the resulting $P$ by $c_k$ and decrement $c_k$.
* At a zero branch reset $c_k$ to zero.

Finally substitute $b$ and return $P$. All other steps use identity. Each word is implemented in the order giving the specified pullback by private control states. Intermediate registers with rational constant values are unaffected. Fixed polynomial expressions can be evaluated with quadratic updates through private states and temporary registers, retaining old values until simultaneous assignment.

Unless a scalar multiplier has already killed $P$, increments number $I\le N$, and counters remain nonnegative. Writing $D$ for the number of decrements and $Z$ for total erased mass, conservation gives
$$
 D+Z+c_1+c_2=I\le N .
$$
Apart from a nonzero scalar the output then equals
$$
                     \prod_{j=0}^{N-1} H(B_j,f^D(b(x))).
$$
By the exact tests and the domain property, survival requires and suffices for $D=N$ on these paths. This forces zero erased mass, hence truthful guesses. Conversely a genuine halting computation with $N=I$ gives nonzero output because of draining. Enumerating finite witnesses proves the claimed completeness. The construction also yields hardness of equivalence to zero for deterministic machines reading the production choices as letters and rejecting malformed sequences by a zero output.

## 5. What tensor powers preserve

For any $m$ of the subspaces above use their rational orthogonal projectors $Q_i$ in the standard inner product. Exchange the subspace descriptions and compare their $t$th tensor powers. The dimension of the common space, divided by either transmitted dimension $r^t$, equals
$$
 C_{ij}(t)=\frac{\dim(L_i^{\otimes t}\cap L_j^{\otimes t})}{r^t}
          =\left(\frac{\dim(L_i\cap L_j)}r\right)^t .
$$
A basis of the intersection extended separately on both sides gives, after completing their union to a basis, a tensor basis proving the equality. Equivalently this is the normalized rank of the orthogonal projector onto the common space. Each correct match retains fraction one. For every row the sum over all incorrect matches is at most $(m-1)(1-1/r)^t$. Thus $t\ge r\log(m/\varepsilon)$ suffices for total error below $\varepsilon$ when $0<\varepsilon<1$. Even a correct overlap fraction at least $1-\delta$ retains at least $1-t\delta$ at this same depth. If each received rank-$r$ space is perturbed to intersect its intended space in codimension at most $k$, its intersection with any other original space grows by at most $k$ dimensions, by taking the quotient by the intended space. For families with minimum pairwise intersection codimension $s>k$, the corresponding bounds are $1-tk/r$ and $(m-1)(1-(s-k)/r)^t$.

There is a second, purely local tensor factorization. Send $Q_i^{\otimes t}$ and pair against $Q_j^{\otimes t}$ by normalized trace. This gives
$$
 A_{ij}(t)=\big(\operatorname{tr}(Q_i Q_j)/r\big)^t.
$$
The diagonal is one, and every off-diagonal base is strictly less than one since $2r-2\operatorname{tr}(Q_iQ_j)=\|Q_i-Q_j\|_F^2>0$. The bases are nonnegative by $\operatorname{tr}(Q_iQ_j)=\|Q_iQ_j\|_F^2$. For each finite family sufficiently large $t$ gives strict diagonal dominance and hence rank $m$. Any bilinear realization of these scores needs at least $m$ coordinates on each side by matrix factorization. Unlike intersection dimension, this trace gap can be arbitrarily small for distinct rational lines. The exact minors used by the grammar require neither an angular separation promise nor an approximation step.

### Exact removal of all incorrect channels

The normalized ranks admit a simultaneous zero-error interpretation. For each $i,j$, use the map $C_{ij}:L_j\to L_i$ given by orthogonal projection onto $L_i\cap L_j$. Suppose a receiver observes
$$
                         y_i=\sum_j C_{ij}^{\otimes t}u_j
$$
for independently chosen inputs $u_j\in L_j^{\otimes t}$. Put $W_i=\sum_{j\ne i}(L_i\cap L_j)^{\otimes t}$. Sender $i$ can restrict to any complement of $W_i$. Receiver $i$ then recovers its input exactly by reducing modulo $W_i$. The simultaneous dimension per sender is at least
$$
                      r^t-(m-1)(r-1)^t.
$$
For recovery against unrestricted interfering inputs this quotient dimension $r^t-\dim W_i$ is optimal among linear input codes even with arbitrary decoding. A difference in $W_i$ can be canceled by suitable interfering inputs since each projected map is onto the designated common tensor space. For the simultaneous restricted codes this argument gives achievability only.

In fact the same proof works for arbitrary finite arrays of rational linear channels $A_{ij}$ with common input and output dimension $q$. At receiver $i$ quotient by the sum of all wrong image spaces after tensoring. Through this quotient the intended map has rank at least
$$
                  \operatorname{rank}(A_{ii})^t-
                  \sum_{j\ne i}\operatorname{rank}(A_{ij})^t .
$$
Choose at each sender a complement of the kernel of its own resulting map. Restrictions at other senders only reduce interference. Thus if all diagonal ranks are at least $(1-\delta)q$ and wrong ranks at most $(1-\gamma)q$, one simultaneously recovers a fraction at least
$$
                    1-t\delta-(m-1)\exp(-t\gamma)
$$
of the full tensor dimension with zero error. In a sequence of families this tends to one whenever $t\delta\to0$ and $t\gamma-\log m\to+\infty$. The image-ideal construction realizes this with $\delta=0$ and $\gamma=1/r$ on every finite selection from a single repeated block.

## 6. Coefficients beyond ordered fields

All four classification assertions extend to any fixed number field $K$ with an effective presentation. In the tensor assertions one may use a complex embedding and Hermitian orthogonal projections, or use any $K$-linear retractions for the intersection channels. The Boolean matrix still has rational rank as stated.

Here are the changes. The ideal arguments, elimination and degree bounds work over $K$. In the projective argument a rational matrix representation of any group of invertible $K$-linear operators is obtained by expansion in a rational basis of $K$. Apply this to **conjugation on the space of $K$-linear endomorphisms**, whose kernel consists precisely of the $K$-scalar matrices. This order of operations matters because a $K$-scalar need not be a rational scalar. Reduction at a good rational prime now proves the same torsion claims. Jordan form, the common exponent and the finite-union argument use only characteristic zero and infinitude.

For the minors test, sums of squares could cancel. Instead choose an auxiliary integer register $a$ by an arbitrarily long increment loop before preparation and keep it fixed. Enumerate the minors in a fixed order starting at zero and use
$$
                  H_a(B,x)=\sum_{\ell}a^\ell\Delta_\ell([B\mid\Phi(x)]) .
$$
A matching observation still vanishes for every guess. On a true halting path with budget $N$ and final decrement count $N$, each of the finitely many earlier observations differs from the final one, so at least one minor per factor is a nonzero polynomial after substitution. The product is nonzero as a polynomial over $K(x)$ in the auxiliary parameter. Some nonnegative integer therefore preserves nonvanishing simultaneously. The guess cannot rescue an incorrect path. This proves the reduction without any order or positivity assumption on $K$.
