# A parity obstruction for Koszul determinant lines and a degree-six replacement

Let $A$ be a finite-dimensional commutative local algebra over $k=\mathbb F_3$ with residue $k$ and radical $J$ satisfying $J^3=0$. Write $V=(J/J^2)^*$, $Q=(J^2)^*\subset S^2V$ via multiplication, and $n=\dim V$, $m=\dim Q$. The orientation problem asks for the possible determinants of isomorphisms to a second algebra in ordered bases.

There are two results. First, the alternating determinant lines of ordinary homogeneous Koszul strands in *both* the quadrics and their annihilator can miss both signs simultaneously through any prescribed degree above two. Second, two explicit maps of weights at most six always transfer the desired sign to the joint action on their kernels and cokernels. The latter gives a reduction with a remaining subquotient determinant problem. It does not in general solve that problem.

## Orientation and determinant bookkeeping

Choose splittings of the two radical filtrations. A transporter is an isomorphism $g:V\to V'$ inducing $u:Q\to Q'$ by symmetric square. It lifts to an algebra isomorphism by inverse duality, since multiplication within the radical factors through the two tangent inputs. Extra shear maps have determinant one. Write $v=\det g$, $w=\det u$. The desired determinant is $vw$, up to the fixed changes from adapted frames to external frames. Inverses have the same sign. If $n$ is odd, negative scalar dilation on $V$ already reverses orientation. Below take $n=2h>0$.

For a natural complex with chosen frames on its terms, the product of term signs equals the product of homology signs up to a computable source-target frame correction. Indeed at each term take a boundary basis, homology lifts and lifts of a basis of the next boundaries. The matrices in these frames are triangular by blocks, and each boundary determinant occurs twice. If $P_i,P'_i$ are these frame matrices in the original bases, the product correction is $\prod_i\det P'_i/\det P_i$. This applies in particular to a single map, with homology its kernel and cokernel. On automorphisms in fixed frames no correction occurs.

## Exact obstruction for homogeneous strands

At total degree $d$, take the Koszul complex with terms $S^{d-2i}V\otimes\bigwedge^i Q$ and differential induced by multiplication by the quadrics. In monomial and wedge frames its product of term signs is $v^{A_d}w^{B_d}$, with generating series modulo two
$$
A(t)=\frac{t}{1-t}\frac{(1-t^2)^m}{(1-t)^n},\qquad
B(t)=\frac{t^2}{1-t^2}\frac{(1-t^2)^m}{(1-t)^n}.
$$
Indeed the determinant exponents of $S^a$ and $\bigwedge^a$ in dimension $r$ are $\binom{r+a-1}{a-1}$ and $\binom{r-1}{a-1}$ for positive $a$, by counting occurrences of a given basis vector on a diagonal map. Elementary shears act unipotently, giving the formulas for general maps. Multiply each exponent by the other tensor dimension and sum. We assume $m>0$ when reading $B$, otherwise its formal exponent acts on the trivial sign.

Since $B=t^2(1+t^2)^{m-h-1}$ and $tA=(1+t)B$, strands $2r-1,2r$ have respective characters
$$
v^{b_r},\qquad(vw)^{b_r},\qquad b_r=\binom{m-h-1}{r-1}\bmod 2 .
$$
The binomial series includes negative exponents. Beyond the tautological first pair the earliest even degree detecting orientation is $2+2^{1+\nu_2(m-h-1)}$, with infinity when the argument vanishes. This follows by factoring the exponent into a power of two times an odd integer and using Frobenius in the formal series ring.

Now take the annihilator $Q^\perp\subset S^2(V^*)$ under the perfect symmetric pairing. Its determinant sign is $v^{n+1}w=vw$ with the corresponding annihilator frames. Its binomial parameter is $2h^2-m-1$.

**Simultaneous failure.** Fix any cap $D$. Choose $t$ so $2^{t+1}>D$. There are arbitrarily large even $h$ with $2h^2-h-2\equiv0\pmod{2^t}$: start at zero modulo two and lift one bit at a time since the derivative is odd. Put $m=h+1$. Both binomial parameters vanish modulo $2^t$. The product of all homology signs in each whole strand of either system at degrees $3$ through $D$ is therefore trivial on automorphisms. Nevertheless take $Q$ spanned by the $h$ pair products $x_{2i-1}x_{2i}$ and the extra square $x_1^2$. Negating $x_1$ gives $(v,w)=(-1,-1)$, and swapping $x_3,x_4$ gives $(-1,1)$. They generate both signs. These independent quadrics have zero common radical and define actual local algebras by dual multiplication. Their dimensions $1+2h+m$ are even. The obstruction applies only to the whole-strand characters, not to individual homology groups, chosen decompositions or all low-degree constructions.

## Two maps suffice for a universal transfer

First take $M:V\otimes Q\to S^3V$ by multiplication. Alternatively compose with quotient by the span of cubes of linear forms. That span is a natural copy of $V$ over the ternary field. The two products of term determinants thus have respective characters
$$
v^{m+\binom{n+2}{2}},\qquad v^{m+\binom{n+2}{2}+1},
$$
up to fixed frame corrections, because $w^n=1$. Either parity can be chosen before any transporter is known.

For the second map use the following table.

| Dimension condition | Natural map $D$ | Source determinant |
|---|---|---|
| $m$ even | $S^2Q\to S^4V$ by multiplication | $w^{m+1}=w$ |
| $m\equiv1\pmod4$ | $S^3Q\to S^6V$ by multiplication | $w^{\binom{m+2}{2}}=w$ |
| $m\equiv3\pmod4$ | $\bigwedge^3 Q\to S^3V\otimes\bigwedge^3V$ by the wedge of differentials | $w^{\binom{m-1}{2}}=w$ |

The last map sends $q_1\wedge q_2\wedge q_3$ to $dq_1\wedge dq_2\wedge dq_3$ in polynomial differential forms. Each differential has linear coefficients, and the construction commutes with linear substitutions in characteristic three. No independence or separability criterion for Jacobians is used. For $m=0$ omit this second map.

Its target sign is $v^e$, with $e$ given by the symmetric and exterior exponents above and the tensor product rule. Choose the first map's exponent congruent to $1-e$ modulo two (take $e=0$ for an omitted map). The product of the four term determinants is now exactly $vw$. Consequently the joint residual sign, up to the explicit frame correction, is the determinant on
$$
\mathcal H=\ker M\oplus\operatorname{coker} M\oplus\ker D\oplus\operatorname{coker} D.
$$
Here $M$ denotes the selected version. Dimensions are $O((n+1)^6)$ because $m\le n(n+1)/2$. All constructions are elementary linear algebra at fixed weight.

## Ordinary queries and the exact remaining step

All these spaces with their **induced** maps can be included in ordinary tensor queries. Use the inclusion of quadrics, multiplication maps determining symmetric powers and exterior products determining wedge powers. The products span the next degree. Include subspaces by injections and quotients by surjections. The ordinary query therefore retains exactly the original transporters on the original spaces. Named ports and arrows can be packed using the fixed-signature construction described in *Determinant transport through large nonsplit simple factors* and [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135).

If the residual spaces admit compatible flags with steps of dimension at most $b$ after polynomial-degree field extensions, the top exterior line at each step recovers their determinants with $2^{O(b)}$ overhead. On extended steps multiply conjugate-block determinants in the splitting field, with basis corrections, to recover the original rational determinant. Equivalently if a whole residual space has such a flag over one extension, the determinant after extension is already the original base-field element. This proves a polynomial ordinary decision reduction for constructible logarithmic steps. The same conclusion applies to any chosen Koszul strand detecting orientation when its homology meets that condition.

The exact unresolved step is to constrain the determinant on $\mathcal H$ for **extendible** maps in polynomial-size ordinary queries without a small-step hypothesis. The two-map identity gives equivalence in both directions between that joint residual sign problem and the original orientation problem on these tables. A small list of homogeneous degrees or the dimensions of syzygies alone do not supply the missing sign.

For context, [Fröberg and Löfwall, *Generic forms and algebras*, Theorem 4.1](https://arxiv.org/pdf/2504.13591) concerns genericity of the Koszul dual under strict genericity of quadratic relations. That hypothesis involves algebraic independence and does not hold for the ternary tables here. Their duality result does not identify the determinant action on these homology spaces. Our annihilator construction stays in symmetric powers and is distinct from replacing a commutative quadratic algebra by its associative Koszul dual.
