# Symmetric quartics of mode rank two realize every affine scheme

## Theorem

Every affine scheme of finite type over $\mathbb Z$ is effectively isomorphic to the scheme of symmetric four-index arrays satisfying the $3\times3$ minors of the one-against-three flattening and a list of individual entry prescriptions. Every prescription is zero or one on **four distinct indices**. The numbers of indices and observations are linear in the circuit presentation size. Both inverse maps are integral polynomials. Over every field each solution has mode rank exactly two and geometric border rank exactly three, also for symmetric border rank.

We use symmetric arrays, with no division by factorials. Geometric border rank is measured after algebraic closure, using the Zariski closure of sums of simple tensors, or of scalar multiples of fourth powers for the symmetric version. The defining equations here are the specified flattening minors and observations. Border rank is a consequence.

## A rigid frame

Write $e=(1,0), f=(0,1)$. Let $D$ be the symmetric four-linear form on pairs taking value one on basis quadruples with exactly two occurrences of $f$ and zero on the rest. Thus
$$
D((1,a),(1,b),(1,c),(1,d))=ab+ac+ad+bc+bd+cd.
$$

Use five disjoint pairs of indices, called blocks, each labeled by $e,f$. On every selection of four distinct blocks prescribe all sixteen entries according to $D$.

Work over any commutative ring with identity. In the flattening take the two rows from block one and the columns from blocks two through four labeled $(e,f,f)$ and $(e,e,f)$. This gives an identity submatrix. For each index $i$ let $v_i$ be its pair of entries in those columns. Expanding the three-row minors using this pivot expresses the entire row $i$ as the linear combination with coefficients $v_i$ of the two pivot rows. Symmetry allows this substitution in every position.

For any block other than the first take test columns from the three blocks excluding it and block one, again labeled $(e,f,f)$ and $(e,e,f)$. The pivot rows restrict to the identity there too. Therefore all frame coordinates are as labeled. The rows from any block can now serve as the same basis. Substituting in the four positions using respectively blocks one through four gives
$$
T_{ijkl}=D(v_i,v_j,v_k,v_l)
$$
including repeated indices. Conversely any additional pairs define such an array satisfying the minors by factorization through a free module of rank two.

## Arithmetic with unique extensions

For every scalar wire $x$ introduce an index of coordinates $(1,x)$ by prescribing its first pivot entry to be one. Its second pivot entry pins constants zero and one when desired. The following tests all prescribe zero. The identity
$$
D((1,a),(1,b),(1,c),f)=a+b+c
$$
gives negation by taking $c=0$, and a second negation gives a fresh equal copy. Use frame indices $e,f$ from distinct blocks in negations. Addition and subtraction are therefore available with unique auxiliary wires. Use fresh outputs and impose final zero tests on new copies.

To multiply $a,b$, form $s=a+b$ and $c=1-s$. Introduce $u,v$ by
$$
D((1,a),(1,b),(1,c),(1,u))=0,\qquad
D((1,s),e,(1,c),(1,v))=0.
$$
These equations read
$$
ab+sc+u=0,\qquad sc+v=0
$$
since $s+c=1$. Hence $v-u=ab$. Each equation is monic linear in its new unknown. Fresh copies ensure distinct indices even for squaring. Arithmetic tests use at most two frame indices, while pivot prescriptions use three.

Present the given scheme by finitely many polynomial equations, generate integer constants from zero and one, and execute the circuits in order. Each point determines every extra wire by integral polynomials and hence every tensor entry. Reading the original wires from the second pivot column recovers the point. These inverse constructions commute with base change, including over rings with nilpotents. Each gate costs constantly many indices and observations.

## Ranks and consequences

The pivot certifies mode rank two. In the two-against-two flattening select rows $ee,ef,ff$ from blocks one and two and columns $ff,ef,ee$ from blocks three and four. This gives an identity of size three, proving the border rank lower bound by closedness of the matrix rank condition. For the upper bound take $\lambda$ different from zero and one in the algebraic closure. With $P(t)=(e+t f)^{\otimes4}$ the family
$$
\frac{P(\lambda t)-\lambda P(t)+(\lambda-1)P(0)}
{(\lambda^2-\lambda)t^2}
$$
extends at zero with value the coefficient of $t^2$, namely the core array of $D$. Applying the matrix with rows $v_i$ in every position gives the claimed degeneration, including in characteristic two.

Over the integers, binary completion in this class is computably enumerable complete by the Davis–Putnam–Robinson–Matiyasevich theorem and enumeration. One fixed pattern with just one observation allowed to vary over the nonnegative integers also suffices. Take an integer polynomial representing a computably enumerable complete set, using four squares for nonnegative witnesses if necessary, and prescribe the parameter wire's second pivot entry to the input. Over a finite field the number of completions is exactly the point count of the input scheme, without a change-of-basis factor.
