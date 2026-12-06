# Universal sphere extensions with every single-simplex deletion solvable

There is one finite four-dimensional simplicial pair \((X,A)\) and a computable family of finite PL maps \(f_{e,n}:A\to S^2\) such that \(f_{e,n}\) extends to \(X\) exactly when \(n\in W_e\), where \((W_e)\) is a standard enumeration of the computably enumerable sets. Removing the open interior of **any** four-simplex of \(X\) makes every \(f_{e,n}\) extend, with a uniform polynomial bound on extension Lipschitz constants. On all of \(X\), the boundary maps extend after every strict rational localization of the target. For any index \(e\) with nonrecursive \(W_e\), the minimum global Lipschitz constant on its positive inputs has no total computable majorant. All the varying boundary data are the two prescribed degrees \(e,n\).

## 1. An arithmetic system with local solutions everywhere

By the Davis–Putnam–Robinson–Matiyasevich theorem, fix an integral polynomial \(F(E,N,x)\) with \(n\in W_e\) equivalent to \(F(e,n,x)=0\) for some integral \(x\). A presentation over natural witnesses gives such an integral presentation by replacing every nonnegative witness by a sum of four integer squares. Leave the two nonnegative inputs \(e,n\) as parameters. Use the single equation

\[
F(E,N,x)\Bigl((2+z_1^2+z_2^2+z_3^2+z_4^2)v-1\Bigr)=0.
\]

Write this equation as a fixed system of quadratic equations \(Q_i(E,N,\xi)=0\), \(1\le i\le m\), by adding a distinct output variable for each addition or multiplication gate and a zero-output constraint. Every evaluation over a commutative ring extends uniquely to the gate variables once the input variables are fixed. Over the integers the displayed second factor is nonzero because \((2+\sum z_j^2)\) is an integer at least two. Thus the system has exactly the required integral parameter spectrum. [Matiyasevich’s original theorem](https://www.mathnet.ru/eng/dan35274)

For any integer \(b\ge 2\), write \(b-2\) as four squares. Put \(x=0\), take the resulting \(z_j\), and put \(v=1/b\). Evaluating all the gates gives a solution over \(\mathbb Z[1/b]\) with the denominator-prime support of its entire degree vector exactly the primes dividing \(b\), since \(v\) is a separate variable. In particular, for any set \(S\) of inverted primes with \(S\ne\varnothing\), this provides a solution over \(\mathbb Z[S^{-1}]\). Every subring of \(\mathbb Q\) strictly containing \(\mathbb Z\) is of this form. Indeed a reduced fraction \(a/b\) in such a ring gives \(1/b\) by Bézout, hence the inverses of its denominator primes. Given finitely many primes at which the solution must be integral, choose a prime \(b\) outside that set. Taking \(b\) coprime to a given modulus likewise gives a solution modulo the modulus.

## 2. Making every individual equation dispensable for satisfiability

Keep \(E,N\) fixed and replace the equations \(Q_i=0\) by the following entire system, with all new variables distinct:

\[
\begin{aligned}
w_i&=1+2Q_i(E,N,\xi) &&(1\le i\le m),\\
s_i&=(w_i-1)^2 &&(1\le i\le m),\\
p_1&=w_1,\qquad p_i=p_{i-1}w_i &&(2\le i\le m),\\
p_m\,(s_1+\cdots+s_m)&=0.
\end{aligned}
\]

The relation \(p_1=w_1\) is included as one equation. All rows have degree at most two. Over the integers every \(w_i\) is odd, so \(p_m\ne0\). The last equation implies \(\sum_i(w_i-1)^2=0\), and hence \(Q_i=0\) for all \(i\). Conversely a solution of \(Q_i=0\) extends by \(w_i=p_i=1,\ s_i=0\). The latter prescription works over every commutative ring, so in particular all the local witnesses of §1 survive.

Deleting any one equation makes the remaining system integrally solvable for every \(e,n\). Start with \(\xi=0\), and use the corresponding construction in the following list.

- If a \(w_i\) equation is deleted, set its free \(w_i\) to zero and compute the other \(w\)'s, the squares, and the products. Then \(p_m=0\).
- If an \(s_i\) equation is deleted, compute the \(w\)'s, the products, and all the other squares. Set the free \(s_i\) to the negative of the other squares’ sum.
- If a \(p_i\) equation is deleted, set its output to zero, compute the earlier products and propagate the zero through the later products. This includes the case \(i=1\).
- If the last equation is deleted, simply compute all of the other variables.

Thus every deletion witness has maximum absolute coordinate at most \(C_0(1+e+n)^{\max(4,2m)}\), with a constant \(C_0\) depending only on the fixed system. In fact \(Q_i(e,n,0)=O((1+e+n)^2)\), the squares and their sums are \(O((1+e+n)^4)\), and a product contains at most \(m\) factors \(w_i\). The coordinates \(E,N,1\) obey the same bound.

## 3. A fixed pair of polyhedra and deletion of a simplex

Let \(B\) be a wedge of oriented two-spheres, with one sphere for each degree variable of §2, including the parameter spheres \(E,N\) and an extra unit sphere \(U\). Let \(A\subset B\) be the subwedge of \(E,N,U\). The map \(f_{e,n}\) on these three spheres has degrees \(e,n,1\), respectively, and sends the common point to the target basepoint. Choose uniformly computable based PL degree maps. For example, in a fixed flat square of a fixed triangulated sphere, take a square grid with side count \(\lceil\sqrt{|d|}\rceil\), and use a fixed degree-one disk map with collapsed boundary on \(|d|\) of the small squares. On the complement send everything to the basepoint. Reflect for negative degree and use the constant map for zero. This gives degree \(d\) at Lipschitz cost \(O(\sqrt{1+|d|})\). The boundary maps are finite simplicial maps on varying subdivisions, or equivalently finite PL maps on the same polyhedron \(A\).

Homogenize each row using the unit variable \(U\). For a row written as the homogeneous quadratic \(\sum_{a\le b}c_{ab}d_ad_b\), attach a four-cell by a fixed based PL representative of

\[
\sum_{a\le b}c_{ab}[\iota_a,\iota_b]\in\pi_3(B),
\]

where \(\iota_a\) denotes the inclusion of the indicated sphere. Pinches, reflections and fixed Whitehead-product representatives supply such a finite map. For a map \(g:B\to S^2\) with degree vector \(d\), its composite with that attaching map represents

\[
\left(\sum_{a\le b}c_{ab}d_ad_b\right)[\iota,\iota]\in\pi_3(S^2)
\]

by naturality and bilinearity. Here \(\pi_3(S^2)\cong\mathbb Z\) with generator the Hopf map and \([\iota,\iota]\) is twice a generator up to sign. Thus the attaching sphere can be filled exactly when its row vanishes. The independent four-cell interiors imply that any satisfying degree vector gives a full extension that agrees with the prescribed anchor maps. This construction works for every ring of rational localization coefficients \(R=\mathbb Z[S^{-1}]\), with target \(S^2_R\). Its \(\pi_2,\pi_3\) are each \(R\), and the bracket is the bilinear extension of the integral bracket. To check this last fact on fractions, clear the inverted denominators in each entry using integer bilinearity and then cancel them in \(\pi_3(S^2_R)\). Multiplication by two is injective in \(R\). Consequently **every** solution table over \(R\) gives an actual continuous lift of the composite boundary map to this target and every lift gives a table. The source remains the same finite pair. [Čadek, Krčál, Matoušek, Vokřínek and Wagner, §§4–5](https://arxiv.org/abs/1302.2370) · [Hilton, Mislin and Roitberg, Homotopical Localization](https://doi.org/10.1112/plms/s3-26.4.693)

Use a PL mapping cylinder of each attaching map, attached at its bottom to \(B\). Glue a separate PL product collar to its top sphere and cap that collar by a PL four-ball. The PL mapping cylinder is homeomorphic to the topological mapping cylinder relative to its two ends. Thus the block is a quotient of a collared four-ball \(D_i\) with only its outer boundary identified with \(B\). Its interior is embedded and disjoint from the other block interiors. Use compatible triangulations on the finitely many cylinders, collars and balls relative to \(B\) and \(A\). Each four-simplex has its open interior in the interior of just one \(D_i\). [Whitehead’s mapping cylinder, §10](https://doi.org/10.1112/plms/s2-45.1.243) · [Cohen’s PL construction, §4](https://annals.math.princeton.edu/1967/85-2/p03)

Let \(\sigma\) be any four-simplex, with open interior in block \(i\). Solve the equations for all other blocks by applying §2 with the \(i\)-th row deleted, and use the prescribed anchor degree maps when constructing \(g\) on \(B\). Fill all the intact blocks. For block \(i\), choose \(q\) in the preimage of the removed open simplex. The punctured ball \(D_i\setminus\{q\}\) retracts to its outer boundary, fixing that boundary, so its boundary map extends over the part left after removing the open simplex. On the outer boundary the map is still \(g\) composed with the attaching map, so the extension descends to the quotient and agrees with all adjacent pieces. This gives an extension on \(X\setminus\operatorname{int}\sigma\). Relative PL approximation gives a PL extension there as well. In particular, the least number of top-simplex deletions required for any negative input is exactly one.

On the full \(X\) the integral spectrum is exactly \(W_e\). On this same pair all boundary maps extend into \(S^2_R\) for every strict rational localization \(R\). This includes both \(\mathbb Z[1/2]\) and \(\mathbb Z[1/3]\), each \(p\)-local sphere, and the rational sphere. A single rational degree vector that is integral at all primes would be integral, and consequently cannot exist on a negative input. Given any finite set of primes, one common degree vector for those tests is obtained by choosing an inverted prime outside the set in §1.

## 4. Quantitative deletion and global distortion

Endow the fixed PL complexes with piecewise Euclidean length metrics and use the round metric on the target, identifying it with a fixed PL sphere by a fixed bi-Lipschitz map. For feasible \((e,n)\) let \(H(e,n)\) be the least maximum absolute sphere degree among integral solutions of §2 including the anchors. Put \(\Lambda(e,n)=\inf_g\operatorname{Lip}(g)\) over extensions of the prescribed boundary map on the full \(X\). Then there are constants \(c,C>0\) depending only on the fixed construction such that

\[
c\sqrt{H(e,n)}\ \le\ \Lambda(e,n)\ \le\ C\sqrt{H(e,n)}.
\]

For the lower bound the degree of the restriction of an \(L\)-Lipschitz extension to a two-sphere is at most a fixed constant times \(L^2\), by the area inequality for degree. The intrinsic distance on that sphere dominates the distance on \(X\), so restriction has Lipschitz constant at most \(L\). An arbitrary extension therefore supplies an integer witness of height at most a constant times \(L^2\).

For the upper bound use the grid construction of §3 for a minimizing degree vector, agreeing exactly with the selected boundary maps. It gives an \(O(\sqrt H)\)-Lipschitz map on the wedge, since \(H\ge1\) and all its spheres have fixed size. Its compositions with the fixed attaching maps are \(O(\sqrt H)\)-Lipschitz and nullhomotopic. Berdnikov’s linear homotopy theorem for \(S^3\to S^2\) gives nullhomotopies with the same bound up to a constant. On each mapping cylinder use the wedge map composed with a fixed PL map of the cylinder to \(B\), identity on \(B\) and equal to the attaching map on the top sphere. Such a PL map is a relative PL approximation to the continuous cylinder retraction, fixing both ends. Carry out the nullhomotopy on the separate product collar and use the constant map on its cap. These operations incur only fixed metric constants. Finite gluing in the length metric gives the stated bound on \(X\). Since \(X\) is compact, a sequence with constants tending to the finite infimum has a uniformly convergent subsequence giving an extension attaining that infimum. [Berdnikov, Theorem 1.1](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/topo.12239)

The same argument on intact blocks applies to a deletion witness. The radial map of §3 followed by the attaching map gives a continuous retraction from the surviving part of the punctured block together with \(B\) onto \(B\). Take a fixed relative PL approximation to that retraction, fixing \(B\), for each of the finitely many possible simplices \(\sigma\). Composing this fixed PL map with the degree map on \(B\) yields a map of Lipschitz constant \(O(\sqrt{H_{\rm del}})\) on the surviving block, uniformly in \(\sigma\). Together with the height bound of §2 this gives an extension on \(X\setminus\operatorname{int}\sigma\) with Lipschitz constant at most \(C_1(1+e+n)^{\max(2,m)}\).

Fix \(e\) with \(W_e\) nonrecursive. If a total computable function of \(n\) bounded \(\Lambda(e,n)\) on \(W_e\), its square times a fixed integer constant would bound \(H(e,n)\) there. Search the corresponding finite integer box and test the finitely many equations of §2. By the exact integral spectrum this would decide \(W_e\), a contradiction. Thus even with the polynomially bounded deletion extensions and all the local extensions above, no such global bound exists. The same argument rules out a computable bound in the length of the chosen finite boundary map encoding, since that length is computable from \((e,n)\).

## Comparison with the existing finite theorem

Ganz’s Theorem 4.19 already gives universal computably enumerable spectra with one fixed finite pair and fixed simply connected target, which includes \(S^2\). It also gives both \(\mathbb Z[1/2]\) and \(\mathbb Z[1/3]\) extensions and hence extension at each prime. The finite improvements here are the exact single-simplex deletion conclusion, simultaneous extendability over every strict rational overring of \(\mathbb Z\), and the gap between polynomial deletion bounds and global Lipschitz bounds without a computable majorant. The Whitehead encoding and the fixed-dimension undecidability baseline are established constructions. The arithmetic deletion transformation, fixed-pair realization, and quantitative comparison above are written proofs. [Ganz, Lemma 4.18 and Theorem 4.19, version 2](https://hexagonmath.org/pdf/2612.00484v2#page=45) · [Čadek, Krčál, Matoušek, Vokřínek and Wagner, Theorem 1.1](https://arxiv.org/abs/1302.2370)
