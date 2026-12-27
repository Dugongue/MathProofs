# Joint signs from bounded-degree transporter equations

Work over $k=\mathbb F_3$ with named spaces, linear and bilinear maps and vector pins. Encode forms using dual spaces and evaluation. Include the residual spaces by kernel inclusions, quotient arrows and induced maps. Fix a product of determinants on specified vertices, for instance the four spaces of the degree-six transfer or the two spaces of the quartic transfer.

In *Adaptive determinant recovery using normalizers* transporters normalize an algebra. Here the linear spaces between two objects contain the transporters themselves. They may admit spurious maps. Cancellation on this larger class still certifies an answer.

## A composition lemma

For objects $A,B$ of the same format take variables for forward matrices $X_i$ and reverse matrices $Y_i$. Require both inverse identities, all intertwining equations in both directions and $z^3-z$ for every scalar variable. In polynomials $P_D$ of total degree at most $D\ge3$ take the linear span $I_D(A,B)$ of these equations multiplied by all monomials within the degree budget. Charge uniform template degrees even on special pairs where an equation drops degree. These are one for linear maps or pins, two for bilinear maps and inverse equations, three for field equations.

Take all linear functionals killing this span, without normalizing the value on one. Their values on the matrix variables give pairs $(X,Y)$ forming a linear space $L(A,B)$. Evaluation includes every actual transporter and its inverse. Exchanging forward and reverse gives an involution $*$ taking $L(A,B)$ to $L(B,A)$.

**Lemma.** For $(X,Y)\in L(A,B)$ and $(U,V)\in L(B,C)$ one has $(UX,YV)\in L(A,C)$.

Substitute formal matrix products in a degree-$D$ polynomial and apply the tensor product of the witnessing functionals in the two groups of variables. Each group has degree at most $D$. Substituted defining equations with all allowed multiples lie in
$$
I_D(A,B)\otimes P_D(B,C)+P_D(A,B)\otimes I_D(B,C).
$$
Indeed the composite bilinear error is the second error evaluated on the first input matrices plus the second output matrix times the first error. Each group costs at most two degrees before the multiples. The inverse error is $U(XY-I)V+(UV-I)$. Linear and vector errors telescope likewise. For field equations use cubing of sums and
$$
(ux)^3-ux=(u^3-u)x^3+u(x^3-x).
$$
The resulting functional kills the required relations and its first moments are the stated products.

Identity evaluations give identities. The four spaces between two objects thus assemble into a finite-dimensional algebra by block multiplication, with involution transposing the object blocks and exchanging forward and reverse. Each forward vertex gives a representation. The object projections are self-adjoint. This takes $N^{O(D)}$ work for diagram length $N$.

## Extracting the joint sign

Test ordinary equivalence first, with all markings. On success find one partial isometry $r$ between object projections in the linear category. It exists because a true pair gives one. This reference need not preserve the tensors.

For detail take the radical and matrix quotient using [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf). In the quotient the involution exchanges paired factors by anti-isomorphism or is adjoint to a symmetric, alternating or Hermitian form. Indeed remove transpose and the center action and use innerness of matrix algebra automorphisms, solving intertwining equations for the Gram matrix. Its conjugate transpose is proportional to it by involutivity. In the Hermitian case rescale to equality by a scalar linear equation over the fixed field. On exchanged factors match the projection images on the first side and take the inverse adjoint on the other. On fixed factors match the nondegenerate image forms by finite-field diagonalization or symplectic bases. Lift to the corresponding corner $x$. Then $x^*x=e+u$ for source identity $e$ and nilpotent radical element $u$. Right multiply by the polynomial inverse square root of $e+u$, obtained coefficient by coefficient dividing by two. The complementary error at the other projection is an idempotent in the radical, hence zero. The same construction lifts every source quotient isometry. This is the partial-isometry argument of *Determinant recovery at bounded three-sided slice rank*.

Let $R=L(A,A)$, with its composition algebra structure. In each selected source vertex filter by powers of $\operatorname{rad}R$ and refine into simple modules of the quotient using matrix units. For every orbit $o$ of simple factors under involution, add the multiplicities across **all** selected vertices and all factors in that orbit. Write $p_o$ for the result modulo two. Write $a_o$ for the matrix size over the factor field $E_o$.

Every genuine transporter $g$ has $r^{-1}g$ a source isometry. On the chosen product its sign is therefore
$$
\chi(g)=\chi(r)\prod_o\eta_o(r^{-1}g)^{p_o},
\qquad \eta_o(u)=N_{E_o/k}(\det_{E_o} u_o),
$$
where $u_o$ is the residue of $u$ on either representative. Indeed each simple module contributes the displayed norm once. The exchanged residues have the same norm sign by inverse transposition and field isomorphism. Radical contributions are triangular with unit diagonal for units congruent to one.

Discard alternating and Hermitian factors by determinant one and the unitary norm equation, respectively. Discard symmetric factors of even field degree since both orthogonal determinants have norm one there. Keep exchanged factors and odd-degree symmetric factors with $p_o=1$. Put $b_D$ equal to the largest retained $a_o$, or zero for an empty list. This is exact for the linear category: any retained orbit can reverse the sign there by a nonsquare diagonal entry in an exchanged pair or a reflection in an orthogonal factor, identity elsewhere, and radical lifting. Such a reversal need not be a true tensor automorphism.

**Joint theorem.** The sign set is recoverable with $N^{O(D)}2^{O(b_D)}$ work and query size, with at most two further ordinary tensor tests after equivalence. When $b_D=0$ the reference alone suffices.

For each retained orbit choose one occurrence on a selected source vertex. Carry its flag segment across by $r$ using transported bases. Every true transporter respects this match because its ratio with $r$ belongs to $R^\times$. In these bases the induced map is $E_o$-linear by the simple module description. Pin by inclusions and quotient arrows. Force the top exterior action over $E_o$ by successive exterior multiplications starting at degree one. Mark multiplication by a field basis as endomorphisms. These ternary spaces cost at most $[E_o:k]2^{a_o}$ in dimension. On the field line multiply Frobenius conjugates of its scalar by field multiplication, linking conjugates by linear cubing. Link the ground-field line to the norm line by inclusion. Multiply the resulting signs and pin only the product after division by the reference sign. Every true transporter extends with exactly the asserted product.

Keep the actual tensor equations in every test. Pack arrows with disjoint ports linked by identities and coordinate projections on the direct sum. The projections are enforced by the action of a coordinate algebra fixed by a first basis vector and shift. Sum disjoint bilinear maps and linear maps separately and apply [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). This proves the theorem. For a fixed number of products use simultaneous pins.

## Completeness and its cost

With $l$ scalar variables, $D=2l+3$ suffices to obtain the exact linear span of true pairs. Modulo the field equations every function has a reduced representative with individual degrees at most two. Reduction by monic cubics respects the total degree bound. For each nonsolution $x$ multiply its point indicator $\prod_i(1-(z_i-x_i)^2)$ by a defining equation nonzero there and divide by its value there. Reduction gives the indicator itself. Hence every polynomial in the budget vanishing on solutions belongs to the span, proving the assertion by duality.

Even the span of true automorphisms can have extraneous isometries. Nevertheless if the true source group is abelian, the exact end algebra is commutative and all $a_o$ are one. More generally they are bounded by the largest absolute simple degree of that group, since its group algebra surjects onto the exact end algebra. For the cyclic order-four promise use the graded diagram alone to exclude shear automorphisms. No assertion that a constant $D$ reaches this span follows. The degree bound just proved is too large for a polynomial algorithm in general.

## Arbitrary polynomial depth without a search tree

The fixed-depth condition in the recursive use of *Adaptive determinant recovery using normalizers* can be relaxed. Here are precise sufficient conditions. Choose a sequence of source markings of polynomial total length. At each stage one can construct a polynomial list of candidate images of the next marking on any feasible marked partner, containing the image under every surviving transporter. Require that each match be imposed exactly by ordinary queries and the cumulative diagrams remain polynomial in size. The pins must describe genuine data attached to the original maps, so any two transporters with the same marked images differ by a source automorphism fixing those markings. The choices of later source markings may depend on the earlier source markings. On every completed feasible branch needed below, suppose one can recover one attainable original sign vector in polynomial time, and on the fully fixed source obtain the full kernel sign image. For example the preceding joint theorem with fixed degree and logarithmic surviving size suffices. Its size condition need only be checked on the fully marked source, since the source end algebra is independent of the matched target.

Then the entire original sign image is recoverable with polynomially many ordinary tests. Let $G_j$ be the original source group fixing the first $j$ markings. For each $j$ start a fresh source self-comparison fixing that prefix, and try all possible images of marking $j+1$. For each success finish with **one** greedy continuation, always taking a feasible next image. No feasible prefix can become stuck by coverage. Obtain one sign vector on that completion. These representatives cover the cosets of $G_{j+1}$ in $G_j$, even when later target lists depend on the match. Together with the final kernel image their signs generate the entire source image by descending induction. Find one original transporter sign by one greedy continuation on the original pair and translate. For length $l$ and maximum candidate count $p$, $O((1+lp)^2)$ feasibility tests suffice in addition to the terminal sign procedures. No recursion on all branches of later stabilizers occurs.

A useful terminal optimization is to include several representations of the same character. For example the [cubic kernel](ten-cubic.md) and the output quotient have identical signs up to a known ratio. For any polynomial list of such proved multiplicative identities, each identity gives a binary vector of orbit exponents with a known constant on true transporters. Add any combination of these vectors to the requested exponent vector, retaining the constants including reference corrections. Linear elimination decides whether all entries on retained factors above a given size can be killed simultaneously. The remaining small factors are tested jointly as above. Relations known only for true transporters are valid because the query retains their original equations.

Neither the bounded-degree calculation nor the adaptive argument guarantees a polynomial list of useful images on every instance. In particular a small *actual* orbit of a source point does not locate that orbit in a different presentation. This is the unresolved coverage question.
