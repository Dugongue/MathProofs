# Boolean witnesses on powers of one smooth surface

**Theorem.** There is a fixed smooth geometrically integral projective surface $Y/\mathbb Q$ with ample canonical bundle, a line $C\subset Y$ and a rational anchor $a\in C$. From a Boolean circuit with designated instance and witness inputs, and a fixed assignment to the instance inputs, one can construct a smooth closed subvariety $\Gamma\subset Y^N$ isomorphic to a power of an elliptic curve. The number of coordinates is linear in the number of wires, inputs and gates in a fixed Boolean basis.

* The scheme $\Gamma\cap C^N$ is a finite disjoint union of copies of $\operatorname{Spec}\mathbb Q$, one per accepting witness.
* For every field $K/\mathbb Q$, its $K$-points are precisely the points of $\Gamma(K)$ joined to $a^N$ by a chain of rational curves over $K$. A single rational curve suffices, with a distinguished parametrization determined by the witness.
* Writing $s$ for the number of witnesses and $h$ for the common number of changed coordinates specified below, the reduced complex space of minimal-degree two-pointed genus-zero stable maps from the anchor to $\Gamma$ has compactly supported Euler characteristic $h!\,s$. The space in this formula is taken in degree $h$, including when it is empty.

The target surface and the two possible coordinate values of every solution are independent of the circuit. The exponent $N$ varies. The use of a special fibre and an abelian graph is inspired by David Ganz, [*Undecidable connectivity by rational curves on a fixed smooth projective variety*, §§2–3 and 8](https://hexagonmath.org/pdf/2612.00539v1). We give the geometric construction directly.

## 1. A line meeting an elliptic curve in two points

Take the projective cubic $E$ given in affine coordinates by $y^2=x^3-2$, with origin $O$ at infinity. The point $P=(3,5)$ has infinite order by Nagell–Lutz, since $25$ does not divide $108$. Its tangent line $C$ cuts out the divisor $2P+Q$ on $E$, where $Q=-2P$. Thus $Q\ne P$, and the intersection at $Q$ is simple. Put $p=P-Q=3P$, also of infinite order.

Let $D$ be another copy of $E$, with origin $d$, and $L=\mathcal O_D(4d)$. On $\mathbb P^2\times D$ consider the sections of $\mathcal O(4)\boxtimes L$ restricting over $d$ to the quartic equation of $E\cup C$, using a fixed trivialization at $d$. They form a nonempty rational affine space. We claim that some rational member cuts out a smooth surface $Y$.

Indeed the allowed variations are sections with the extra vanishing at $d$. Off that fibre they separate first jets, since $\mathcal O(4)$ and $L(-d)$ are very ample and the vanishing factor is locally invertible. At any point off the fibre, vanishing of the value and three first derivatives imposes four independent conditions. This exceeds the dimension of the ambient threefold. The incidence of singular points there therefore projects into a proper closed subset after taking closure. On the special fibre only $P,Q$ can be singular on the surface. At either point the derivative in the base direction can be changed freely since $L(-d)$ is globally generated. Avoiding two further proper affine hyperplanes suffices. Over the infinite field $\mathbb Q$ a rational choice in this open set exists.

The exact sequence of the divisor and the Künneth formula give $H^0(Y_{\overline{\mathbb Q}},\mathcal O)=\overline{\mathbb Q}$, since the inverse ambient line bundle has vanishing $H^0$ and $H^1$. Thus $Y$ is geometrically connected and, by smoothness, geometrically integral. By adjunction its canonical bundle is $(\mathcal O(1)\boxtimes L)|_Y$, which is ample. Use this bundle to measure degree. The line $C$ has degree one.

Identify $E,C$ with their copies in the special fibre. Write $a=Q$, $b=P$ and let $j:E\hookrightarrow Y$ be $j(z)=Q+z$ on that cubic. We have $j(O)=a$, $j(p)=b$. Every projective-line map to $D$ is constant by Riemann–Hurwitz in characteristic zero. Thus every chain starting at $a$ stays over $d$. In that fibre a nonconstant projective-line map must have image in $C$, since the other component is elliptic. It follows over every $K/\mathbb Q$ that the entire rational-chain class of $a$ is $C(K)$. Conversely any point on the line can be reached in one step. In $Y^N$ the same projection argument gives $C(K)^N$, with a single step obtained by choosing maps on the factors with common source endpoints.

## 2. A graph encoding all gates

Use NOT and AND gates. Introduce one variable $z_j\in E$ for each wire, and one additional variable for each AND gate. Write $m$ for the total number of variables. A bit $t$ is represented by $[t]p$. Form a list of elliptic expressions $\ell$ using the following rules.

| Constraint | Expression $\ell$ |
|---|---|
| Wire $j$ fixed to $c\in\{0,1\}$ | $z_j-[c]p$ |
| NOT from $i$ to $k$ | $z_i+z_k-p$ |
| AND from $i,j$ to $k$ with auxiliary $t$ | $z_i+z_j-z_t-[2]z_k$ |

Fix the prescribed inputs and constants and require the output wire to be one. For binary values the third equation $\ell=O$ uniquely determines both output and auxiliary, by the quotient and remainder of the sum of the two input bits upon division by two.

For $r$ expressions use $N=2m+1+r$ and define $\Gamma$ as the image of $E^m$ given by the coordinate list
$$
  \big((j(z_i),j(p-z_i))_{1\le i\le m},\ j(p),\
       (j([2]\ell))_{\ell}\big).
$$
The first member of each pair recovers the variable. This is a closed graph, isomorphic to $E^m$, and in the copy of $E^N$ it is a translate of an abelian subvariety. For a fixed circuit the linear part is independent of the instance bits.

Membership in $C^N$ forces each $z_i$ to be $O$ or $p$. Then each $\ell$ is $[u]p$ for an integer $u$. The condition $[2]\ell\in\{O,p\}$ forces $u=0$, by infinite order and parity. Thus the circuit equations hold. Conversely any accepting assignment determines all wire and auxiliary values uniquely and satisfies every test. This argument applies to all geometric points. All such points are rational. In each pair exactly one coordinate is $b$, each test coordinate is $a$, and the extra fixed coordinate is $b$. Hence the number of coordinates differing from the anchor is always
$$
 h=m+1.
$$

The complementary coordinates also remove the possible scheme multiplicity at the tangent point. In each pair, the coordinate equal to $a$ pulls the ideal of $C$ back to a local parameter on the corresponding elliptic factor because $E$ meets $C$ simply at $Q$. This uses either a translation or a translation after inversion, both isomorphisms. The $m$ parameters generate the maximal ideal in the local ring of $E^m$. The intersection therefore has residue field as its whole local ring at each solution, proving the reduced scheme assertion.

## 3. Decision, counting and transport

The input format consists of an acyclic circuit and prescribed instance bits, or equivalently the just-described list with its gate and wire labels. The surface, embeddings and group law are fixed. The size bound counts gates and coordinates, with indices written in binary for a polynomial bit bound. No expansion of the graph into a dense polynomial system is required.

The number of points, also the scheme length, is exactly the number of accepting witness strings. Existence is therefore $\mathsf{NP}$-complete and counting is $\#\mathsf P$-complete under parsimonious reductions in this format. Indeed a nondeterministic verifier guesses just the witness bits, with no choices for internal wires. Conversely any fixed polynomial-time verifier with a polynomial number of witness bits can be unrolled into polynomial-size Boolean circuits uniformly by writing its successive configurations and transition tests. For variable-length witnesses use an injective padded encoding and reject malformed codes. For counts of machine paths use one canonical string of choices per path, requiring unused bits to be zero. The construction preserves the count in every case.

Restricting to families generated by unambiguous verifiers gives at most one geometric point for each instance. Every $\mathsf{UP}$ language has such a family. This is a statement about unambiguous families and does not require a test for whether a given circuit is unambiguous on all inputs.

For two such verifiers with a PV proof of equivalence of their existential statements, a supplied incidence point gives the source witness by reading its designated coordinates. The witness translation in the [main proof](README.md) gives the other witness, and evaluating the other circuit gives every coordinate of its incidence point. All steps take polynomial time in the binary labels. The reverse map is inverse on accepting sets by uniqueness. As the finite schemes are split and reduced, the resulting bijections are also isomorphisms over $\mathbb Q$, compatible with all field extensions. The PV argument uses the finite labels and gate tests. It requires no internal formalization of the surface.

Conversely, recovering the labels just from the instance in polynomial time on all positive inputs of every such unambiguous family would imply $\mathsf P=\mathsf{UP}$, since one could check the proposed witness. Equality suffices as well, since existence of an accepting witness with any prescribed bit equal to one is itself unambiguous. This concerns extraction without any supplied point.

## 4. Minimal stable maps and a factorial count

Use the exterior product of the chosen ample bundles on $Y^N$, so degree is the sum of the coordinate degrees. For any incidence point choose one fixed isomorphism $\mathbb P^1\to C$ over $\mathbb Q$ taking $0,\infty$ to $a,b$. Use that same isomorphism on every changed coordinate, and the constant $a$ on the others. This distinguished connector has degree $h$ and is recovered from the labels. Its image is a copy of $\mathbb P^1$ since at least one coordinate is an isomorphism.

Over $\mathbb C$ let $M$ be the reduced locus in the coarse moduli space of genus-zero stable maps of total degree $h$ with two ordered markings, required to evaluate at $a^N$ and in $\Gamma$, respectively. Equivalently, sum over the possible curve classes below. We use the existence of the coarse spaces and the evaluation morphisms as in W. Fulton and R. Pandharipande, [*Notes on stable maps and quantum cohomology*, Theorem 1](https://arxiv.org/pdf/alg-geom/9608011#page=11).

Every source is a tree of projective lines. Its image lies in $C^N$ by the same fibre argument, applied along all components from the first mark. The second endpoint is one of the $s$ incidence points. Fix that endpoint and write $J$ for the $h$ changed coordinates. Along the path between the two marked vertices in the dual tree, each coordinate in $J$ must have positive degree somewhere. Therefore the total degree is at least $h$. At equality each changed coordinate has degree one on exactly one component of the path and is constant on all others. All unchanged coordinates are constant. In particular the curve class for this endpoint is the sum of the classes of the $h$ coordinate lines, as also follows in the product of projective lines $C^N$.

There is no tree off the path, since it would have a contracted unmarked leaf. On the path every component must carry positive degree by stability, since it has only two special points counting nodes and marks. Thus the domain is a chain. The coordinates changing on its successive components form an ordered partition of $J$ into $k$ nonempty blocks, for some $1\le k\le h$.

For a fixed ordered partition choose source coordinates on each component so its two special points are $0,\infty$ in path order. In the chosen target line coordinate each active map is $t\mapsto c\,t$ with $c\ne0$. The inactive maps are forced by continuity and the endpoints. One source rescaling per component sets the first active coefficient in that block to one. The resulting parameter space is
$$
 (\mathbb C^\times)^{h-k}.
$$
Indeed the normalized maps give an algebraic family and distinct parameters give nonisomorphic marked maps. The path order is fixed by the labels of the two marks, and the chosen degree-one map on each component removes its remaining automorphisms.

For the Euler characteristic it suffices that each such family maps injectively on complex points onto its constructible image. To see why, an injective morphism from an irreducible complex variety is generically finite of degree one onto the closure of its image, by the fibre dimension theorem and separability in characteristic zero. It is an isomorphism on suitable dense open subsets. Applying the same argument on the remainder, split into irreducible locally closed pieces, gives a finite piecewise isomorphism. Hence compactly supported Euler characteristic is preserved. This reasoning makes no assertion of smoothness or reducedness of the original stable-map scheme.

The constructible images are disjoint and exhaust $M$. A positive-dimensional torus contributes zero since $\chi_c(\mathbb C^\times)=0$. The only contributions come from the $h!$ orders of singleton blocks per endpoint. Additivity now gives
$$
 \boxed{\chi_c(M)=h!\,s.}
$$
In particular counting accepting witnesses reduces to recovering this Euler characteristic followed by exact division by the known factorial. It is the finite intersection points that count accepting witnesses one for one.
