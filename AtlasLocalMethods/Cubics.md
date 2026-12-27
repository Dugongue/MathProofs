# Descending singular orbits on cubics

Let $X$ be the zero locus of a cubic over a number field $k$ in at least ten variables. A point always means a projective point. The following are sufficient conditions for $X(k)\ne\varnothing$ in the setting of Atlas 464.

1. There is a singular closed point of degree at most seven, with the possible exception of degree six with primitive Galois action.
2. A singular point is defined over a finite Galois extension whose group has order $2^a3^b$, has elementary abelian Sylow three-subgroups and has a Sylow three-subgroup with an orbit of size one or three on the conjugates of that point.
3. There is a singular closed point of degree $d$ whose geometric conjugates span a vector space of dimension $r$. Put $b=d-3-3\lfloor(d-1)/r\rfloor$. It suffices that $d\equiv1\bmod3$ and $b\le4$, or $d\equiv2\bmod3$ and $b\le2$.

Each condition can also be imposed after a tower of quadratic and quartic field steps. There is no hypothesis that the intermediate extensions are normal.

## Two inputs

Over any number field, a cubic in this dimension with a conjugate triple of singular points has a rational point by [Colliot-Thélène and Salberger](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/CTSalberger.pdf), including their local-solubility observation in projective dimension at least nine.

A point over a quadratic or quartic extension descends in the sense of existence. Its conjugates lie in a rational vector space of dimension at most four, obtained for instance by expanding a coordinate vector in a field basis. Enlarge to dimension four. If the restriction vanishes identically the conclusion is immediate. Otherwise this cubic surface has a point of degree dividing two or four, so apply [Alexeev and Schreieder, Theorem 6.1](https://arxiv.org/pdf/2609.15930#page=13), which permits singular surfaces. This explains descent through the stated towers.

## Interpolation with a common scalar

Let $K=k(\theta)$ be the residue field of the singular point, $[K:k]=d$, with monic minimal polynomial $q$ of $\theta$. Work in a rational basis of the conjugate span, which descends by Galois invariance. Represent the point by a nonzero vector $(a_1,\ldots,a_r)$ over $K$. Put $h=\lfloor(d-1)/r\rfloor$. Choose $\lambda\ne0$ in $K$ so that in each power-basis representative of $\lambda a_i$ the top $h$ coefficients vanish. This is possible by $rh<d$ homogeneous linear constraints over $k$.

The resulting polynomial vector has degree at most $d-1-h$. Divide out any common factor, necessarily prime to $q$, and homogenize to its actual maximum degree $e$. There is no base point on the projective line. If the cubic pulls back identically to zero, evaluate at any rational parameter. Otherwise the pullback has degree $3e$ and vanishes to order at least two at all $d$ conjugates of $\theta$ by singularity and the chain rule. Subtracting twice this divisor leaves an effective rational divisor of degree

$$
0\le 3e-2d\le b,\qquad 3e-2d\equiv d\pmod3.
$$

Under condition 3 the only possible degrees are one, two and four. A divisor of degree four has a point of degree one, two or four by the partitions of four. Evaluation followed by descent proves the claim. This covers five and seven even at full span. Degrees one to four follow from the two inputs and immediate rationality.

## The imprimitive sextic

If the orbit is partitioned into two invariantly permuted triples, fix one triple by a step of degree at most two. If it splits further into smaller orbits, there is a rational point or a quadratic point, and otherwise use the conjugate triple theorem.

For three invariantly permuted pairs consider the four choices of one member per pair modulo simultaneous complementation. A group on four objects has an orbit of size one, two or four, by the partitions of four. Over the corresponding extension we have an unordered partition into two complementary triples. Take a further step of degree at most two to select a triple and proceed as above. These are all nontrivial block sizes for six.

## Descent for larger orbits

For a group $G$ as in condition 2 there is a subgroup chain from $G$ down to a Sylow three-subgroup with indices two or four. By Burnside's two-prime theorem the group is solvable. Induct on its order using a minimal normal subgroup $N$, elementary abelian of prime-power order. The quotient retains the Sylow hypothesis. Pull back its chain. If $N$ is a three-group, the last preimage is already a Sylow three-subgroup. Otherwise it has the form $N\rtimes P$ where $P$ is a Sylow three-subgroup, since $P$ intersects $N$ trivially and has order equal to the final quotient subgroup. The $\mathbb F_2[P]$-module $N$ is semisimple and its simple factors have dimensions one or two. Indeed the commuting actions diagonalize over $\mathbb F_4$ and Frobenius orbits of characters have size at most two. Remove one summand at a time while retaining $P$. This proves the chain claim, including the cases of a trivial Sylow subgroup or trivial quotient.

Conjugating the chain gives the desired Sylow subgroup. Over its fixed field apply rationality or the conjugate triple theorem. Descend the resulting point along the chain. In particular this covers any splitting group of order $2^a$ or $3\cdot2^a$.

The proof gives no general reduction of a primitive sextic orbit and does not cover arbitrary singular loci. It uses the cited surface theorem only in dimension two.
