# The adaptive cost of a hidden determinant under tensor markings

An oracle for marked tensor transport can be exponentially expensive even for **one bit** of a transporter. We establish a tight bound up to a constant factor for fixed finite fields. The model permits arbitrary adaptive two-sided auxiliary tensor systems and even exact counting. The lower bound concerns access through markings alone. It does not apply when the algorithm can inspect the hidden tensor's entries.

## The model and result

Fix $F=\mathbb F_q$, $q>2$. A known concise three-tensor $T$ has format $(n,m,m)$. The target is $(g,I,I)T$ for an unknown $g\in\mathrm{GL}_n(F)$. A query specifies two systems of additional named tensors, one on each side, sharing any of the original vertices and using arbitrary additional vertices. Their legs may be primal or dual. The query returns the exact number of simultaneous transporters of the original pair and all additional data. The query tensors may depend on earlier answers. They have no other dependence on the hidden target.

Fix maximum additional arity $r\ge3$ and assume every vertex dimension is strictly below $\binom n{\lceil n/r\rceil}$. For fixed $r$ this allows the original vertices and all polynomial widths for large $n$. No bound is imposed on the number of relations or auxiliary vertices.

**Theorem.** For sufficiently large $n$ divisible by $q-1$, there is an explicit $T$ with $m=2n+2$ such that special-linear equivalence to the target holds precisely when $\det g=1$. For every fixed $\delta\in F^\times$ different from one, even distinguishing $\det g=1$ from $\det g=\delta$ with worst-case error at most $1/3$ requires at least $q^{n-1}/3$ queries in the worst case. Conversely fewer than $q^{n+1}/(q-1)$ deterministic yes/no queries recover the entire determinant, with auxiliary arity at most two.

For $F=\mathbb F_3$ this gives $\Theta(3^n)$ queries for the sign alone. All automorphism and transporter counts here are ordinary finite group counts.

## A linear-size rigid configuration

Subdivide the six edges of a complete graph on four vertices into paths of respective lengths $1,2,3,4,5,n-13$, for $n>18$. The resulting connected simple graph has $n$ vertices and $n+2$ edges. It has no triangle and has minimum degree two. It has no nonidentity automorphism because its four branch vertices are recognizable by degree, each path between them is distinguished by length among the six subdivided edges, and fixing all these paths setwise fixes their endpoints and interiors pointwise.

Use as vectors $v_i$ the $n$ coordinate vectors and the $n+2$ vectors $e_a+e_b$ for graph edges $ab$. Their projective set has trivial projective stabilizer. Indeed the only dependent triples are $e_a,e_b,e_a+e_b$. To see this, every coordinate used in a minimal dependence occurs at least twice. With one edge vector this forces its two endpoints, with two distinct edge vectors and one singleton the two edges leave at least two coordinates occurring only once before the singleton is added, and with three edge vectors a triangle would be necessary. The coordinate points are therefore precisely those in at least two dependent triples. A symmetry induces a graph automorphism, so fixes the coordinate lines. A diagonal map preserving the edge lines is scalar by connectivity.

Put
$$
T=\sum_{i=1}^m v_i\otimes f_i\otimes f_i
$$
using the coordinate bases in the last two modes. This is concise since the $v_i$ span and none vanishes. Its stabilizer is exactly
$$
\Gamma=\{(\lambda I,D,\lambda^{-1}D^{-1}):\lambda\in F^\times,\ D\text{ invertible diagonal}\}.
$$
Indeed contraction in the first mode gives a diagonal matrix pencil with determinant $\prod_i x(v_i)$. A stabilizer preserves this formal polynomial up to scalar, so its first factor preserves the configuration by unique factorization. With that factor scalar, write the stabilizer relation as $B\operatorname{diag}(x(v_i))=\lambda^{-1}\operatorname{diag}(x(v_i))C^{-t}$. Off-diagonal entries vanish by pairwise nonproportionality, proving the formula. Every transporter has first determinant $\det g$ since $q-1$ divides $n$. The tuple $(g,I,I)$ itself proves the sufficiency of determinant one.

## Each informative query is sparse

Let $G=\mathrm{GL}_n(F)\times\mathrm{GL}_m(F)^2$ and write $\iota(a)=(a,I,I)$. Ignoring the original tensor, the projected transporters of the additional data are empty or a coset $zS$ of the projected source stabilizer $S\le G$. In the latter case every projected transporter has the same number of lifts, the size of the kernel of the projection of the auxiliary system's automorphism group. The answer is therefore a fixed multiple of
$$
|zS\cap\iota(g)\Gamma|.
$$
Write $Z$ for the first projection of $\Gamma$ and $A$ for its projection onto the last two factors. The latter is abelian. Define
$$
P=\operatorname{pr}_1\big(S\cap(\mathrm{GL}_n(F)\times A)\big),\qquad
L=\iota^{-1}(S).
$$
If the answer is nonzero for $g_0$ and $g$, compare witnesses $\iota(g_0)\gamma_0$ and $\iota(g)\gamma$ in $zS$. Their quotient belongs to $S$ and has last factors in $A$. Hence $g_0^{-1}g\in PZ$.

If $PZ$ contains $H=\mathrm{SL}_n(F)$, perfectness and centrality give $H\subseteq[P,P]$. Since $A$ is abelian, lifting commutators gives $[P,P]\subseteq L$. Apply the finite-field width theorem of *Sharp finite-field width for enforcing determinant one by fixed tensors* to the source system with the last two vertices fixed pointwise. It gives $L=\mathrm{GL}_n(F)$. Consequently $\iota(a)\in S$ for every $a$, and right multiplication by $\iota(g^{-1}g')$ sends the intersection at $g$ bijectively to the intersection at $g'$, since $\iota(\mathrm{GL}_n(F))$ commutes with $\Gamma$. The answer is constant.

Otherwise $J=H\cap PZ$ is proper in $H$. Its index is at least $q^{n-1}$. Indeed the complex permutation representation on $H/J$ is nontrivial even after removing the constant line. Its restriction to the additive first-row unipotent group cannot be trivial, since the conjugates of this group generate $H$. The lower $\mathrm{SL}_{n-1}(F)$ block acts transitively on its $q^{n-1}-1$ nontrivial characters via the trace pairing. All must occur, yielding the index bound. In either prescribed determinant fiber, a coset of $PZ$ occupies at most the fraction $[H:J]^{-1}$. Thus every nonconstant query has a nonzero answer on at most $q^{1-n}$ of either fiber.

## Adaptivity and the matching upper bound

Choose the two determinant values with equal probability, then choose $g$ uniformly in the selected fiber. Fix the random coins of a query strategy and follow the hypothetical path giving the true constant answer for constant queries and zero otherwise. Among at most $Q$ queries, the probability of leaving this path conditional on either determinant value is at most $Qq^{1-n}$, by a union bound on the fixed path. The path's output guesses just one of the two labels, so success is at most $1/2+Qq^{1-n}/2$. Averaging over the coins proves the lower bound. Strategies may be truncated at their worst-case query budget on arbitrary transcripts.

For the upper bound, the possible first maps are exactly $gZ$. Fix a representative by finding the image $y_1$ of $e_1$ through unary pins, keeping the first successful pin thereafter. This leaves a unique first map $a$. After step $i-1$ we know $W=\langle ae_1,\ldots,ae_{i-1}\rangle$. Test candidates for $ae_i$ modulo $W$ by introducing a quotient vertex and the named surjections from the first vertex to the source and target quotients by $\langle e_1,\ldots,e_{i-1}\rangle$ and $W$, respectively. The quotient map is forced by surjectivity. Pin the class of $e_i$ to each proposed nonzero target class in turn. Choose any representative $y_i$ of the successful class and enlarge $W$ by it. The resulting columns differ from those of $a$ by upper unitriangular column operations, so their determinant is $\det g$. The total number of trials is at most $\sum_{j=1}^n(q^j-1)<q^{n+1}/(q-1)$.

The raw target in this example reveals its first-mode columns directly. This makes the access restriction consequential and separates the limitation of marking queries from the complexity of explicit tensor isomorphism.
