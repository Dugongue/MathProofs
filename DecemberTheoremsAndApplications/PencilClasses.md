# How many rational determinant-one pencil orbits can agree everywhere locally?

Let $d\ge5$ and write $d=\prod_\ell\ell^{a_\ell}$. Among rational $d\times d\times2$ pencils with irreducible determinant, **Galois root field of degree $d$** and trivial geometric projective stabilizer of the determinant roots, the largest possible number of rational special-linear orbits in one everywhere-local special-linear class is
$$
\boxed{M(d)=\prod_{\ell\mid d}\ell^{a_\ell(a_\ell-1)/2}.}
$$
For $d=2^r$ this gives $2^{r(r-1)/2}$ genuinely different rational orbits, despite agreement over $\mathbb R$ and every $\mathbb Q_p$. They all admit representatives with the very same determinant. In the examples attaining the maximum, every orbit can be represented by conjugating one fixed matrix by $\operatorname{diag}(p,1,\ldots,1)$ for a **single rational prime** $p$. Each orbit receives exactly the same prime density.

**Status and context.** The maximum and density statements are unconditional. Using [OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf), one can take every entry in a representative of each orbit to have numerator and denominator of $O((\log d)^2)$ bits. This continues the project's [number-field norm reduction for binary pencils](https://github.com/Dugongue/MathProofs/blob/main/TensorIsomorphismAdvances/PENCILS.md). That reduction allows arbitrary number fields. Here a Galois field and a choice of primitive element permit an exact count in the original dimension. No priority or independent certification claim is made.

## The entire local class is a norm quotient

Write $A(x,y)=xA_0-yA_1$. The equivalence convention over a field $F$ is
$$
P A(R(x,y)^{\mathsf T})=B(x,y)Q,\qquad
P,Q\in\mathrm{SL}_d(F),\quad R\in\mathrm{SL}_2(F).
$$
The determinant is irreducible as a rational binary form. Hence $A_0$ is invertible and the characteristic polynomial of $T=A_0^{-1}A_1$ is irreducible. Write $K=\mathbb Q[T]$ and assume it is Galois. In particular its degree and splitting field degree both equal $d$.

Suppose $B$ is equivalent to $A$ at every place. Its determinant root set is related to that of $A$ by a unique projectivity over $\overline{\mathbb Q}$, by triviality of the stabilizer. Existence follows from a local equivalence since a map between ordered triples of algebraic roots has algebraic coefficients. Uniqueness gives a rational projectivity by Galois descent. Choose a rational matrix representing it in the direction carrying the roots of $B$ to those of $A$. Its determinant is a square in every completion because it lifts there to determinant one. It is therefore a rational square, by signs and prime valuations. A rational determinant-one lift differs from each local lift by at most a sign. Choosing one sign to match a single local lift gives the exact determinant identity over $\mathbb Q$. After changing the slice variables of $B$ by the inverse rational lift, we have $\det B=\det A$.

All pencils with this determinant can be normalized to first slice $A_0$ by determinant-one left multiplication. Their remaining matrices after factoring out $A_0$ have the same irreducible characteristic polynomial and hence are conjugate to $T$ by rational invertible matrices. Writing $L_c=\operatorname{diag}(c,1,\ldots,1)$, representatives under determinant-one operations can be taken to be
$$
A_c(x,y)=A_0(xI-yL_c T L_c^{-1}),\qquad c\in\mathbb Q^\times,
$$
since any conjugating matrix of determinant $c$ differs on the left from $L_c$ by a determinant-one matrix, with the left action conjugated by $A_0$.

Between two such pencils the slice change is projectively trivial, hence $\pm I$. Comparing the first slices forces the sign to be positive if $d$ is odd. For either allowed sign, cancellation leaves exactly determinant-one conjugacy of the two remaining matrices. The centralizer of $T$ in $\mathrm{GL}_d(F)$ is $(K\otimes F)^\times$ acting by multiplication on its regular module, with determinants the field-algebra norms. Thus
$$
A_c\sim_F A_b\quad\Longleftrightarrow\quad
b/c\in N_{K\otimes F/F}((K\otimes F)^\times).
$$
It follows that the rational orbit count in the full local class is the order of the knot group
$$
C_K=\frac{\{c\in\mathbb Q^\times:c\text{ is a norm at every place}\}}
{N_{K/\mathbb Q}(K^\times)}.
$$

## The sharp upper bound

Let $G=\operatorname{Gal}(K/\mathbb Q)$ and $D_v$ be its decomposition subgroups. By [Tate's theorem in Frei, Loughran and Newton, Theorem 6.1](https://arxiv.org/pdf/1508.02518#page=34) the dual of $C_K$ is the kernel of restriction
$$
H^3(G,\mathbb Z)\ \longrightarrow\ \prod_v H^3(D_v,\mathbb Z).
$$
We use the cohomology statements, independently of the density theorems discussed in the authors' [corrigendum](https://arxiv.org/pdf/2308.11640). The group on the left is $H^2(G,\mathbb Q/\mathbb Z)$ by averaging rational cohomology. Its $\ell$-part injects into the corresponding cohomology of an $\ell$-Sylow subgroup by restriction and corestriction, whose composite is multiplication by the prime-to-$\ell$ index.

For completeness the classical [Green bound on the Schur multiplier](https://doi.org/10.1098/RSPA.1956.0198) follows here by induction. For a group $S$ of order $\ell^a$ choose a central element $z$ of order $\ell$. In a central extension by $\mathbb Q/\mathbb Z$, commutators with a lift of $z$ give a character on $S/\langle z\rangle$ valued in the $\ell$-torsion. This is well defined because the commutators are central, the lifts differ by central elements and the $\ell$th power of the lifted $z$ is central. The character depends additively on the extension class, as is seen by adding representing cocycles. There are at most $\ell^{a-1}$ such characters. In the kernel the lift is central and can be adjusted to order $\ell$ by divisibility of $\mathbb Q/\mathbb Z$. Quotienting by this lift yields an extension of $S/\langle z\rangle$ whose pullback is the original extension. Thus the kernel has size at most the previous induction bound. Multiplication gives $\ell^{a(a-1)/2}$. This proves $|C_K|\le M(d)$.

Equality holds if $G=\prod_\ell(C_\ell)^{a_\ell}$ and every decomposition group is cyclic. Indeed $H^3$ of a finite cyclic group with integral coefficients vanishes. For abelian $G$, $H^3(G,\mathbb Z)$ is dual to $\bigwedge^2 G$, of order $M(d)$ for this choice, by [Frei, Loughran and Newton, Lemmas 6.4–6.5](https://arxiv.org/pdf/1508.02518#page=35). General existence of solvable extensions with cyclic decomposition groups is recalled in their Proposition 5.5. We need more control at the ramified primes.

## A field for which all ideal norms are local norms

Write the prime factors of $d$ with repetitions as $\ell_1\ge\cdots\ge\ell_s$. Inductively choose distinct rational primes $p_i$ completely split and unramified in
$$
T_i=\mathbb Q\big(\zeta_{2\ell_i},K_1,\ldots,K_{i-1},
p_1^{1/\ell_i},\ldots,p_{i-1}^{1/\ell_i}\big).
$$
Here $K_i$ is defined after choosing $p_i$ as the unique degree-$\ell_i$ subfield of $\mathbb Q(\zeta_{p_i})$. Each $T_i$ is Galois and Chebotarev gives the desired primes. We have $p_i\equiv1\bmod 2\ell_i$, so $K_i$ is real. Each earlier $p_j$ splits in $K_i$ because it is an $\ell_i$th power modulo $p_i$. Conversely $p_i$ splits in every earlier field by construction.

Distinct prime conductors give independent cyclotomic factors by the Chinese remainder theorem. Thus $K=K_1\cdots K_s$ has the required group. At $p_i$ only $K_i$ contributes a nontrivial completion, totally ramified of degree $\ell_i$. Every other decomposition group is also cyclic, by unramifiedness and total reality.

For every fractional ideal $\mathfrak a$ of $K$, its positive absolute norm is a local norm everywhere. It suffices to prove this for a prime ideal above $p$ of residue degree $f$. At unramified places norms on units are surjective and the valuation condition for $p^f$ holds by definition of $f$. At a ramified $p_i\ne p$ the image of $p$ in the cyclic quotient defining $K_i$ has order dividing $f$, by the residue degree in $K_i$. Thus $p^f$ is an $\ell_i$th power modulo $p_i$, hence an $\ell_i$th power in $\mathbb Q_{p_i}$ by Hensel lifting. Such powers are norms from the local degree-$\ell_i$ field. If $p=p_i$, then $p_i$ itself is a local norm by the cyclotomic norm of $1-\zeta_{p_i}$ and transitivity of norms. Products of completions have the same norm image as one factor here because the factors are isomorphic.

## Each orbit has an equal density of prime representatives

The ideal norm therefore induces a homomorphism
$$
\theta:\mathrm{Cl}^+(K)\longrightarrow C_K,\qquad
[\mathfrak a]\longmapsto [N\mathfrak a]
$$
on the narrow class group. A totally positive principal generator has positive field norm, which proves well-definedness. The homomorphism is onto. In fact a locally normed rational number can first be made positive modulo global norms since $K$ is totally real and weak approximation produces an element of negative norm. At each rational prime its valuation is a multiple of the local residue degree. Choosing one prime ideal above each prime in its support therefore realizes that positive number as the norm of a fractional ideal.

By class field theory the quotient defines an extension $E/K$ unramified at all finite places. The norm map is invariant under $G$, so $E/\mathbb Q$ is Galois and $\operatorname{Gal}(E/K)\simeq C_K$ is central by equivariance of reciprocity. In particular
$$
[E: \mathbb Q]=d M(d),\qquad |\operatorname{disc}E|=|\operatorname{disc}K|^{M(d)} .
$$
At a rational prime $p$ split completely in $K$ the Frobenius in $E/\mathbb Q$ is the central element corresponding to $[p]\in C_K$, using arithmetic Frobenius for reciprocity. Conversely an unramified prime whose Frobenius lies in this central subgroup splits completely in $K$. An unramified nonsplit prime cannot itself be a local norm at $p$ because the residue degree exceeds one.

Each rational orbit is consequently represented by $A_p$ on a set of rational primes of natural density $1/(dM(d))$ among primes. The union over all classes has density $1/d$. This gives the complete distribution of prime twists, up to the finitely many ramified primes.

## Removing projective symmetries in degree $d$

Choose a rational basis of $K$ and form $\alpha$ as a linear combination with variable coefficients. The $d$ conjugate linear forms are independent over $\overline{\mathbb Q}$ since the embedding matrix is nonsingular. Require distinct conjugates and unequal cross ratios for any two ordered quadruples of distinct indices whose underlying four-element sets differ. After clearing denominators each forbidden equality is a nonzero polynomial of degree at most four. Indeed an index occurring in just one quadruple makes its cross ratio nonconstant in that independent variable.

The product of all excluded polynomials has degree at most $d^2+4d^8$. A nonzero polynomial of total degree $b$ cannot vanish on $\{0,\ldots,b\}^d$ by univariate interpolation successively. Hence small nonnegative integral coefficients suffice. The resulting $\alpha$ is primitive by distinctness. A projective symmetry must preserve every four-element subset by cross-ratio invariance. Since $d\ge5$, intersecting all four-element subsets containing a given point recovers that point. The symmetry fixes all points and is trivial. Take $T$ to be multiplication by $\alpha$ and $A_0=I$. This realizes the claimed maximum.

## Bounds using the December statement

Put $D_F=|\operatorname{disc}F|$. By [Grenié and Molteni, theorem on p. 2](https://arxiv.org/pdf/1906.01994#page=2) for the identity class in $T_i/\mathbb Q$ and for each central class in $E/\mathbb Q$, one can choose
$$
p_i\le(1.075\log D_{T_i}+2[T_i: \mathbb Q]+15)^2,\qquad
p\le(1.075M(d)\log D_K+2dM(d)+15)^2 .
$$

For a transparent estimate put $L_{i-1}=\sum_{j<i}\log p_j$. Tensor the integer rings of the cyclotomic and $K_j$ factors defining $T_i$ with the orders defined by $X^{\ell_i}-p_j$ for $j<i$. This tensor order has rank
$$
R_i=\varphi(2\ell_i)\left(\prod_{j<i}\ell_j\right)\ell_i^{i-1}\le d^2,
$$
since the $\ell_j$ are nonincreasing. The compositum is a field factor over $\mathbb Q$, so its discriminant is bounded by the absolute discriminant of the tensor order. This follows by passage to the maximal order in the product of fields. The tensor trace matrix is a Kronecker product, so log discriminant divided by rank adds. The cyclotomic term is at most $\log(2\ell_i)$, each $K_j$ contributes at most $\log p_j$ by tame total ramification, and the radical orders contribute at most $\log\ell_i+\log p_j$ each by the polynomial discriminant. Thus
$$
\log D_{T_i}\le d^2\big(\log(2d)+2L_{i-1}\big).
$$
Inductively $p_i\le d^{20}$. Indeed if this holds for earlier indices then $L_{i-1}\le20(\log d)^2/\log2$, and the quantity being squared in the first prime bound is at most $130 d^2(\log d)^2\le d^{10}$ for $d\ge5$. Consequently $\sum_i\log p_i=O((\log d)^2)$, $\log D_K\le d\sum_i\log p_i$, and $\log M(d)=O((\log d)^2)$. The second bound gives $\log p=O((\log d)^2)$.

Finally in each $K_i$ take the sums of $\zeta_{p_i}^a$ over the cosets of the subgroup defining the field. They form a rational basis since the powers with $1\le a<p_i$ are a basis of the full cyclotomic field and the subgroup permutes them. Products have integral coordinates bounded by $p_i^2$ in absolute value, by counting pairs of exponents and replacing the constant $1$ by minus the sum of all those powers. The product basis of $K$ therefore has multiplication coefficients bounded by $\prod_i p_i^2$. Combining the small coefficients of $\alpha$ with this bound and the single diagonal twist proves the bit estimate. This bounds the size of individual representatives, without any assumption that listing all $M(d)$ of them takes polynomial time.
