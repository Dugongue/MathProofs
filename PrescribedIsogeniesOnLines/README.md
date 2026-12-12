# Prescribing isogenies on families of lines

Suppose the coordinates read from an algebraic family of lines are elliptic $j$-invariants. Require the curves at specified pairs of coordinates to be isogenous. One can test analytic density by matching the required edges to independent coordinates. When this succeeds, every nonempty analytic open contains solutions for **every sufficiently large tuple of cyclic degrees** on a representative forest. When it fails, effective modular Zilber–Pink gives a descent computing the exact closure of the solutions with unrestricted degrees.

One consequence needs no conjecture. In every fixed nonempty open disk in the complex plane, for all sufficiently large integers $N$, there are $\gg N/\log N$ distinct algebraic $t$ for which $t$ and $t+1/2$ are joined by a cyclic isogeny of degree $N$. The implied constant can depend on the disk.

These are informal proofs. Sufficiency and the degree assertion are unconditional. Necessity and the algorithm below use [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf) from the December 12 release. We assume the fixed presentations of §6.3 for the modular powers up to the specified number of coordinates. For broader results about likely intersections see [Eterović and Scanlon](https://arxiv.org/abs/2211.10592) and [Baldi, Binyamini, Daw and Urbanik](https://arxiv.org/abs/2612.07478). Here we use coordinate projections and give a direct argument controlling each cyclic degree separately.

## The test

Let $Y$ be an irreducible locally closed subset of $Y(1)^m=\mathbf A^m$ over $\overline{\mathbf Q}$, and take an undirected graph on the coordinates. At a solution each edge must join isogenous elliptic curves. Additional isogenies are allowed. Solutions below are algebraic points, with no bound on their field degrees.

Take the smallest special closure $S_Y$. By the [description of modular special subvarieties](https://arxiv.org/abs/2509.03160), it is a product after grouping coordinates of independent modular curves and fixed CM values. All entries in a modular block are mutually isogenous. The fixed CM entries are isogenous precisely when their imaginary quadratic fields agree.

Collapse each modular block to a vertex and all fixed entries with the same CM field to a vertex. Choose one representative coordinate at each vertex. A coordinate constant on $Y$ at a non-CM value still belongs to a modular block of $S_Y$. If two distinct fixed CM vertices become connected the problem is impossible. Otherwise remove loops and take a spanning forest $G$ in the resulting graph. These changes preserve the unrestricted isogeny requirements by transitivity.

For an edge subset $J\subseteq G$ let $V(J)$ denote the incident vertices, and let $d(J)$ be the dimension of the image closure of $Y$ under projection onto their representative coordinates. Consider

$$
d(J)\ge |J|\qquad\text{for all }J\subseteq G. \tag{H}
$$

**Theorem.** If (H) holds, then for each nonempty relatively analytic open $U\subseteq Y(\mathbf C)$ there is $N_0$ such that for every tuple of integers $N_e\ge N_0$ there is an algebraic point in $U$ with a cyclic isogeny of degree $N_e$ on each representative edge $e$. Degree control here concerns just the chosen representative forest. Under the listing hypothesis, failure of (H) puts even the unrestricted solutions in a computable proper relatively closed subset. Thus (H) decides both analytic and Zariski density after the initial CM compatibility check.

For instance the family $(t,t+1/2,t+1,t+3/2)$ with required pairs $(1,2),(3,4)$ passes both single-edge tests but fails the joint test. Its special closure is the entire modular power. A pair of distinct translates cannot lie on a modular correspondence, since level one requires equality and each irreducible higher-level correspondence has projection degree greater than one. Thus under the hypothesis only finitely many algebraic parameters satisfy both edges, although each edge separately has solutions in every disk.

## Matrices of every large determinant

We need a local count. In any nonempty open subset of $\mathrm{SL}_2(\mathbf R)$, for each sufficiently large integer $N$ there are $\gg N/\log N$ matrices $N^{-1/2}M$ with $M$ an integral primitive matrix of determinant $N$. One can restrict to a smaller open with a fixed sign for the lower left entry. Primitive means the entries have greatest common divisor one.

Indeed work where the lower left entry is nonzero. In coordinates given by the top left, lower left and bottom right entries, take a fixed open box with closure inside the given open. After scaling by $\sqrt N$, choose the lower left entry $c$ with $p=|c|$ prime and $p\nmid N$. There are $\gg\sqrt N/\log N$ choices by the prime number theorem, since $p\asymp\sqrt N$ and at most $O(\log N)$ primes divide $N$. Shrink the other two intervals if needed so their integer sets $I,J$ have lengths comparable to $p$ and less than $p$. We need

$$
a\in I,\qquad d\in J,\qquad ad\equiv N\pmod p.
$$

The number of pairs is

$$
\frac{(p-1)|I||J|}{p^2}+O(\sqrt p\log^2 p).
$$

To see this, expand the two interval indicators by finite Fourier inversion and sum over $(x,N/x)$ with $x\ne0$ modulo $p$. The zero frequency gives the main term. All other complete sums have absolute value at most $2\sqrt p$ by [Weil's Kloosterman bound, Theorem 1 in Harcos's notes](https://users.renyi.hu/~gharcos/weil.pdf), or by the elementary sum $-1$ if exactly one frequency vanishes. Each interval's unnormalized Fourier coefficients have absolute sum $O(p\log p)$ by the geometric series estimate, giving the error after division by $p^2$.

Hence there are $\gg p$ choices for each $c$. Put $b=(ad-N)/c$. The scaled matrix belongs to the specified box by the determinant equation. Any common prime divisor would divide $c$ and $N$, which is impossible. Summing proves the count. By Smith normal form a primitive integral matrix of positive determinant $N$ acting on periods gives a cyclic isogeny of degree $N$. Indeed the two generators of the transformed lattice, after common rescaling, span a sublattice with invariant factors $1,N$.

## Why the matching suffices

Apply [Rado's independent transversal theorem](https://www.math.ens.psl.eu/~benoist/refs/Oxley.pdf#page=425) to the algebraic matroid of the representative coordinate functions on $Y$. Its rank on a set of vertices is the transcendence degree of those functions, hence the projection dimension. The sets to be represented are the two-element endpoint sets of the edges. Condition (H) gives a distinct endpoint $i(e)$ for each edge so that the chosen functions are algebraically independent. Write $j(e)$ for the opposite endpoint.

On a dense smooth open, use the chosen functions as part of a local holomorphic coordinate system. This is possible by independence in characteristic zero. Exclude the values $0,1728$ for every nonconstant coordinate and take local lifts $\tau_v$ to the upper half-plane via the modular function, with constant lifts for constant coordinates. The chosen lifts are again part of a coordinate system. Fix a base point in this open inside $U$, and hold the complementary coordinates fixed.

For each edge choose a real determinant-one transformation $g_e$ carrying the base value of $\tau_{j(e)}$ to that of $\tau_{i(e)}$. Consider the system

$$
\tau_{i(e)}-g_e\big(\tau_{j(e)}\big)=0.
$$

In the chosen variables its Jacobian at the base point is $I-\operatorname{diag}(\lambda_e)A$, where $A$ differentiates the opposite lifts and $\lambda_e$ is the complex derivative of $g_e$ at the opposite base value. By precomposition with rotations fixing that value, the phase of each $\lambda_e$ can be chosen independently. The determinant polynomial has constant term one, so its average over these phases is one. Some choice makes it nonzero.

By the implicit function theorem, all tuples of matrices in a sufficiently small product neighborhood give solutions in $U$. Apply the matrix count separately in each neighborhood. This works for all large degree tuples without any condition on their relative growth. The solutions lie on the modular equations of the chosen degrees. Their intersection with $Y$ is defined over $\overline{\mathbf Q}$ and its algebraic points are analytically dense. Indeed on each component pass to a dense smooth open admitting an étale coordinate projection. The local inverse lifts nearby algebraic points to algebraic points by zero-dimensionality of the fibers. These smooth opens are analytically dense in the components. Thus $U$ contains an algebraic solution. The same density observation handles an empty forest.

## The obstruction and exact descent

Suppose $d(J)<|J|$. Omit fixed CM vertices from the projection and let $v$ count its remaining vertices. The projected closure $W$ still has dimension $d(J)$. Its special closure is all of $Y(1)^v$. Indeed any fixed CM entry or modular relation between different free representatives would already constrain $S_Y$ by minimality, since irreducible components of intersections of modular special varieties are special.

Each tree component of $J$ without a fixed CM vertex can contribute at most one non-CM isogeny class. Each component with such a vertex contributes none. The forest identity, with at most one fixed vertex per component, gives at most $v-|J|$ non-CM classes. This is strictly less than the defect $\delta(W)=v-d(J)$.

For an irreducible subvariety $Z$ write $\delta(Z)=\dim S_Z-\dim Z$. A point's defect is the number of non-CM isogeny classes, by the modular block description. An optimum in $W$ has strictly smaller defect than every strictly larger irreducible closed subset of $W$. Starting at a qualifying projected point, enlarge to a larger such subset of no greater defect whenever possible. Dimension increases until an optimum is reached. Thus all projections lie in the union of the listed optima of defect at most $v-|J|$. This finite union is proper by irreducibility and the strict inequality above.

Pull the union back to $Y$ and recurse on each irreducible component of its preimage, using the original graph and recomputing the special closure. The preimage is proper by dominance onto $W$. The listing theorem supplies the special closure of each irreducible input since the input itself is an optimum. The fixed fields can be recovered from CM coordinates by enumerating class polynomials. Projection and component operations use elimination. On a passing piece return the whole piece, and on an impossible piece return the empty set. This dimension descent computes the exact relative analytic and Zariski closure of the **unrestricted** solutions. It decides existence and finiteness.

## The count in a disk and the line interpretation

Apply the one-edge argument to $(t,t+1/2)$. At any solution of the isogeny condition both entries are non-CM. Otherwise they would both be CM, impossible because their difference is not an algebraic integer. In the chosen lift neighborhood a parameter can therefore arise from at most one of the counted matrices of a given determinant and fixed lower left sign. Two matrices giving that parameter would differ projectively by a rational transformation fixing the source period. Any nonscalar such transformation makes it imaginary quadratic, contradicting the non-CM property. Equal determinant and sign then force identical matrices. Every resulting parameter is algebraic because the corresponding modular polynomial restricted to this graph is nonzero and has rational coefficients. This proves the disk count. Under the **Periods** assertion in [OpenAI, *The Mumford–Tate conjecture for abelian varieties*, §6.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/paper.pdf), each such pair has joint full $H^1$ period field of transcendence degree four, since its product is isogenous to the square of a non-CM elliptic curve with Mumford–Tate group $\mathrm{GL}_2$.

Finally [Ganz, Theorem 2.1](https://hexagonmath.org/2612.00619v1) realizes the projective closure of $Y$ as the full line scheme of a smooth hypersurface over a number field. Restrict to the original locally closed family. In its Segre–Veronese coordinates the cross-block Plücker minors give products of degree-$a$ monomials in the parameters $z$. Taking the ratio of the products $z_i z_0^{2a-1}$ and $z_0^{2a}$ recovers the invariant $z_i/z_0$. Thus the graph test and every-large-degree assertion apply directly to these lines.
