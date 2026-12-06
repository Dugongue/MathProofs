# Exact pairing heights, certificate counts, and lexicographic selection

Fix a scalar integral pairing of Smith rank two. Work in the integral radical quotients and in fixed Smith coordinates, with \(B(u,v)=u^{\mathsf T}Dv\) and \(D=\operatorname{diag}(d,dq)\), where \(d,q\) are positive integers. An observation specifies one integer pairing value between a left and a right vertex. The coordinate height of an assignment is the largest absolute coordinate among all vectors. A frame is a pair of two left and two right vertices with observed pairing block \(D\). Normalization sends that frame to the coordinate bases, simultaneously preserving every pairing.

## 1. Exact height and count on a binary path

**Theorem 1.** For every \(n\ge1\) there is a connected instance with \(8n+4\) vertices, maximum degree four and pathwidth at most seven, using labels in \(\{0,d,dq\}\). It has one normalized solution. Its minimum raw coordinate height is \(\Theta_q(\lambda_q^{n/2})\), where
\[
 \lambda_q=\frac{q+2+\sqrt{q(q+4)}}2.
\]
For \(q=1\), the minimum raw height is exactly \(F_{n+1}\), and precisely eight raw solutions attain it. Here \(F_0=0\) and \(F_1=1\). In this case the alphabet is binary.

Use \(2n+1\) disjoint frames with left and right column matrices \(A_i,C_i\), indexed \(0\le i\le 2n\). In addition to the internal blocks \(A_i^{\mathsf T} D C_i=D\), impose
\[
 A_i^{\mathsf T} D C_{i+1}=D T_i,\qquad
 T_i=\begin{cases}
 T_+=\begin{pmatrix}1&q\\0&1\end{pmatrix}&i\text{ even},\\
 T_-=\begin{pmatrix}1&0\\1&1\end{pmatrix}&i\text{ odd}.
 \end{cases}
\]
Both interframe blocks have entries in the stated alphabet. Each observed block uses four distinct left-right pairs. Each vertex meets at most two blocks. Bags containing two consecutive frames give the path decomposition.

The determinant of the internal block implies \(\det A_i\det C_i=1\). Hence both frames are unimodular, and the two block equations give
\[
 C_{i+1}=C_iT_i,\qquad A_i=D^{-1}C_i^{-\mathsf T}D.
\]
Both \(T_\pm\) and \(D T_\pm D^{-1}\) are integral unimodular matrices. This ensures every admissible frame at any layer uniquely propagates in both directions. In particular, prescribing the identity at layer zero gives the unique normalized solution. All raw solutions are in one orbit under the integral pairing-preserving frame action.

Put \(T=T_+T_-\) and write \(\|\cdot\|_{\max}\) for the largest absolute matrix entry. The determinant and trace of \(T\) are \(1\) and \(q+2\), so it has distinct eigenvalues \(\lambda_q,\lambda_q^{-1}\). The maximum absolute row sum bounds the spectral radius, so \(\|T^n\|_{\max}\ge \lambda_q^n/2\). For any raw solution of height \(H\), the inverse of a unimodular \(2\times2\) matrix has the same maximum absolute entry as the original. Therefore
\[
 2H^2\ \ge\ \|C_0^{-1}C_{2n}\|_{\max}
 =\|T^n\|_{\max}\ \ge\ \lambda_q^n/2.
\]
For the upper bound take \(C_{2m}=I\) with \(m=\lfloor n/2\rfloor\). Then \(C_{2j}=T^{j-m}\) and \(C_{2j+1}=T^{j-m}T_+\) where those indices exist. Diagonalizing the fixed matrix \(T\) bounds their heights by a fixed constant times \(\lambda_q^{\lceil n/2\rceil}\). The same holds for the left matrices by the inverse formula and multiplication by \(D^{-1}\) and \(D\). This proves the stated two-sided order.

For the exact binary case, set \(q=1\) and start at the central frame \(C_n\). Its left-to-right and right-to-left half paths, read outward, each apply \(n\) alternating shears. For \(M=F_{n+1}\) and \(L=F_n\), multiply the shears to get the endpoint transforms
\[
\begin{array}{c|c|c}
 & C_n^{-1}C_0 & C_n^{-1}C_{2n}\\ \hline
 n\text{ even} &
 \begin{pmatrix}F_{n-1}&-L\\-L&M\end{pmatrix}&
 \begin{pmatrix}M&L\\L&F_{n-1}\end{pmatrix}\\[2mm]
 n\text{ odd} &
 \begin{pmatrix}L&-M\\-F_{n-1}&L\end{pmatrix}&
 \begin{pmatrix}L&F_{n-1}\\M&L\end{pmatrix}.
\end{array}
\]
For a verification, a forward shear adds one of the two columns to the other, and the column updated alternates. Applying successive shears to the identity therefore gives the two adjacent Fibonacci entries at each update by \(F_{j+1}=F_j+F_{j-1}\). Replace the updated column by its difference for the inverse shears. Equivalently every inverse binary shear is its corresponding positive shear conjugated by \(\operatorname{diag}(1,-1)\). Starting from either parity gives the displayed four forms. The same computation at distance \(j\) from the center bounds every transform entry by \(F_{j+1}\).

For a row \((a,b)\) of \(C_n\), the endpoint constraints include the two forms \(Ma+Lb,-La+Mb\) when \(n\) is even, and \(La+Mb,-Ma+Lb\) when \(n\) is odd. At height at most \(M\), the sum of their squares gives
\[
 (M^2+L^2)(a^2+b^2)\le 2M^2.
\]
Since \(L>0\), a nonzero integral row is a signed coordinate vector. Unimodularity then makes \(C_n\) a signed permutation. For every choice of signed permutation the transform bounds just proved keep all \(C_i\) within \(M\). The same holds for \(A_i=C_i^{-\mathsf T}\). Each such choice attains \(M\) on an endpoint, and there are exactly eight choices. This also rules out height below \(M\).

## 2. Parsimonious counting in the optimum box

**Theorem 2.** For each fixed \(D\) there are a finite scalar alphabet and a fixed height \(M=\max(12q,24)\) with the following properties. In polynomial time, a Boolean formula in 3-CNF yields a one-value pairing instance of maximum degree five with a designated frame. The number of normalized certificates of height at most \(M\) is exactly the number of satisfying assignments. On every feasible instance produced in this way, \(M\) is the minimum raw height. The number of raw certificates at height at most \(M\) is
\[
 \begin{cases}
 8\,\#\mathrm{SAT}(\varphi),& q=1,\\
 4\,\#\mathrm{SAT}(\varphi),& q>1.
 \end{cases}
\]
The normalized bounded-count problem is parsimoniously \(\#\mathrm P\)-complete. The raw bounded-count problem is \(\#\mathrm P\)-complete under one-query polynomial-time metric reductions. With the convention of returning zero on an infeasible instance, the same formula counts raw height minimizers on the constructed family.

Use Barbanchon's parsimonious reduction to 3-colorings, whose two named palette vertices have distinct colors in every coloring. His count is stated modulo permutation of the three colors. Fixing the two named colors gives exactly one coloring for each such orbit. Denote the graph by \(G\) and the two vertices by \(b,g\). An empty conjunction can start with the single edge \(bg\). If the formula declares unused variables, apply the reduction to its occurring variables and add a leaf adjacent to \(b\) for each unused variable. This gives exactly the two separate choices for each. Add a vertex \(w\) adjacent to all of \(G\). Prescribe the colors of \(b,g,w\) to be \(-2,-1,2\) respectively from the palette \(\{-2,-1,1,2\}\). The other vertices have exactly the three remaining color options, and the permissible colorings are counted by \(\#\mathrm{SAT}(\varphi)\). [Barbanchon, Proposition 5 and its two-vertex color convention](https://www.dil.univ-mrs.fr/~regis/papers/report-and-article.greyc-2003-and-tcs-2004.on-unique-3-colorability-and-linear-parsimonious-reductions-in-the-plane.pdf)

Work first in the normalized frame. Coordinate pins are observations against opposite frame axes. A left graph row \((x,1)\) has its second coordinate pinned to \(1\). Observe value \(2d\) with a fresh right column \((a,0)\) whose second coordinate is pinned. This gives \(xa=2\), so precisely the four palette values occur and \(a\) is determined. Impose the designated colors by pins of the first coordinates.

For an oriented graph edge \(i\to j\), add a fresh right column \((u,v)\) and pair it with its two endpoint rows at \(12dq\) and \(0\). This gives
\[
  x_i u+qv=12q,\qquad x_j u+qv=0.
\]
There is no solution if \(x_i=x_j\). Otherwise the unique solution is
\[
 (u,v)=\left(\frac{12q}{x_i-x_j},-\frac{12x_j}{x_i-x_j}\right).
\]
Nonzero palette differences have absolute value \(1,2,3,4\), so both coordinates are integral. The two coordinates are bounded in absolute value by \(12q\) and \(24\), respectively. Thus all normalized graph and auxiliary coordinates are within \(M\). They are uniquely determined by the coloring, including every column.

Add two left marker rows pinned to \((M,M)\) and \((M,-M)\) in normalized coordinates. If the actual frame is \(A,C\), these two vectors in raw coordinates are \(M A(1,1)^{\mathsf T}\) and \(M A(1,-1)^{\mathsf T}\). At raw height at most \(M\), each row \((a,b)\) of \(A\) has \(\lvert a+b\rvert,\lvert a-b\rvert\le1\). Since \(\max(\lvert a+b\rvert,\lvert a-b\rvert)=\lvert a\rvert+\lvert b\rvert\), unimodularity forces a signed permutation. At height below \(M\) both displayed bounds are strict, making every row zero. An admissible signed permutation \(A\) must give integral \(C=D^{-1}A^{-\mathsf T}D\). This holds exactly when it preserves the diagonal entries of \(D\). The four diagonal sign matrices always qualify, and the four signed swaps qualify exactly when \(q=1\). Each admissible pair preserves the height of all vectors. Every normalized certificate therefore has exactly the stated number of raw representatives in its minimum box.

For degree five, split each graph row into a chain of copies, one per incidence at a palette column, graph-edge column, or fixed-color pin. Pin the second coordinate of every copy to \(1\). Between consecutive copies add a fresh right column \((q,u)\) with first coordinate pinned and with zero observations at the two copies. The equation against a copy \((x,1)\) is \(dq(x+u)=0\). This enforces equality of copies, determines \(u\), and stays inside the normalized box. The split row meets at most two equality columns, the one reference pin, and the one old incidence. Each equality column has degree three.

Assign each pinned vertex its own full frame. Use one initial observed \(D\) block, followed by frames linked in a chain. For each successive frame, observe \(D\) on the block from its left side to the preceding right side and \(D\) on the block from the preceding left side to its right side. Induction in the initial normalized coordinates fixes both sides of every successive frame. A frame vertex has at most four chain neighbors and at most one pin on its assigned vertex. The new observations neither add free choices nor increase the normalized height. Every scalar label, including all marker pins, depends only on \(D\). The size grows polynomially. No new constraints coincide on the same edge.

The coloring correspondence and its inverse prove the counts. For membership in \(\#\mathrm P\), guess the box coordinates in a fixed injective binary encoding, reject invalid encodings, and check all observations and, for the normalized version, the frame coordinates. Dividing the raw count by the known gauge multiplicity yields the one-query metric reduction.

## 3. A fixed scalar mask separates two orders on witnesses

**Theorem 3.** Fix a scalar integral pairing of Smith rank \(r\ge3\), with its radical quotients and coordinates fixed. There is a single finite ordered observation mask with only one varying scalar observation, indexed by a nonnegative integer \(e\). All inputs in this family are feasible. The minimum-height, lexicographically tie-broken certificate is computable in time polynomial in the binary length of \(e\), in raw or frame-normalized coordinates. The frame-normalized ordinary lexicographic first-or-failure function on the same family has Turing degree \(0''\). Failure here means the feasible certificate set has no least element in ordinary lexicographic order.

Write \(D=\operatorname{diag}(d_1,\ldots,d_r)\) with positive divisibility-ordered entries, and \(h=d_r\). Let \(e_i\) denote a coordinate vector in the construction. This is separate from the input index \(e\). As before, start with a full frame whose observed block is \(D\). An actual normalized left vector with entries \((h/d_i)p_i\) will be described by its chart vector \(p\). A right vector is described by its actual coordinates \(v\). A chart observation \(p\cdot v=c\) is implemented by observing \(hc\). Each normalized coordinate pin uses one opposite frame axis. If desired use a private copy of the frame for each pinned vertex, forced as in Section 2.

**Scalar wires and routing.** Represent a scalar \(x\) by a right wire \(x e_k+e_i\) with \(k\ne i\). All other coordinates of a wire are pinned. In the two elementary routing steps below, specified constant coordinates in auxiliary vertices are pinned and each displayed orthogonality is a single observed zero.

- To move the data from \(k\) to \(j\) while keeping reference \(i\), use a left chart vector \(e_k+e_j+u e_i\) orthogonal to the incoming \(x e_k+e_i\) and the outgoing \(x' e_j+e_i\). This forces \(u=-x\) and \(x'=x\).
- To change the reference from \(i\) to \(j\) while keeping data at \(k\), use \(e_k+u e_i+v e_j\), orthogonal to the incoming wire, the pinned right vector \(e_i-e_j\), and the outgoing \(x' e_k+e_j\). This forces \(u=v=-x\) and \(x'=x\).

The two moves reach any ordered distinct pair. When one desired index conflicts with the other current index, move the latter temporarily to a vacant axis. This uses \(r\ge3\). A final data move can instead use \(a e_j+e_k+u e_i\) to pass from an input \(x e_j+e_i\) to an output \(a x e_k+e_i\). Same-slot copying uses \(e_k+u e_i\) orthogonal to both columns. Copies can be routed in chains, with one dedicated copy for each use. A right view with additional fixed coordinates is obtained by copying to a column whose data and reference slots have the same types, with the copying row supported on those two slots. The additional fixed coordinates then play no role in copying. The auxiliary variable coordinates in all these rules are uniquely determined.

For completeness, ordinary polynomial arithmetic uses the first three axes. A left chart vector \((x,y,1)\) is formed by pairing it at zero with the routed right views \((1,0,-x)\) and \((0,1,-y)\). Obtain the latter views by moves and a final scaling by \(-1\). Observing an additional zero with \((1,1,-z)\) enforces \(x+y=z\). The last right view is made by a copy and its additional fixed coordinate. Similarly the left chart vector \((x,z,1)\) paired with \((y,-1,1)\) at chart value \(1\) enforces \(xy=z\). All coordinates beyond the first three are pinned to zero in these gates. Constants, including zeros of polynomial outputs, are enforced by coordinate pins. This implements any fixed integer polynomial system by adjoining a variable for each arithmetic gate output. The output variables and every auxiliary vector are determined by the underlying free integer variables. Every valid chart assignment is integral since its source values are actual right coordinates and each remaining variable is forced by the stated equations. Divisibility \(d_i\mid h\) gives the corresponding actual left coordinates. The sole input pin fixes the first coordinate of the parameter wire \((e,1,0,\ldots)\), with observed value \(d_1 e\).

**Two branches of arithmetic.** Use a fixed Diophantine system \(F_j(e,z,\mathbf w)=0\) whose possible \(z\) are exactly \(1+y\) for \(y\in W_e\), where \(W_e\) ranges over the standard computably enumerable sets. Such a system exists by Diophantine representation of the uniform enumeration relation, using four squares for its nonnegative variables, an equality \(z=y+1\), and integer witnesses. Add \(\beta(\beta-1)=0\) and replace the equations by \(\beta F_j=0\). For every source variable \(x\) other than the parameter and \(\beta\), including \(z\) and each witness in \(\mathbf w\), require \((1-\beta)x=0\). The branch \(\beta=0\) has a single source assignment at every input and has \(z=0\). Call it the seed. The branch \(\beta=1\) has exactly the positive \(z\) values just specified. Give the right readouts of \(-z\) and then the squares of all free source variables other than the parameter the first positions in the vertex order. Each readout is of the form \((a,1,0,\ldots)\), and every listed value is computed by the fixed arithmetic gates. [Matiyasevich](https://www.mathnet.ru/eng/im1910)

Put \(L=(e+2)^{2^s}\), using a fixed number \(s\) of squarings, and take \(J=hL\). Compute a further right readout \(V=(\beta L)^2\), performing the multiplication by \(\beta\) before squaring. The coordinates of the original seed circuit are bounded by a fixed polynomial in \(e\), since the seed source coordinates are zero other than the parameter and every gate is fixed. Choose \(s\) large enough that \(L>h\) and \(L\) dominates that bound for all \(e\ge0\). Squaring to generate \(L\) has intermediates at most \(L\) and the computation of \(V\) at the seed has both intermediates zero. Thus all normalized circuit and copy coordinates at the seed are within \(J\), including the chart scaling on the left. The further marker and scaling vertices are treated next.

**Forcing the raw minimum box.** For every pair of axes \(i,j\), choose a third axis \(k\). For all signs \(\epsilon_i,\epsilon_j,\sigma\), force a left row with actual normalized coordinates
\[
  J(\epsilon_i e_i+\epsilon_j e_j)+\sigma(h/d_k)e_k.
\]
Pin the \(k\)-th coordinate and the zeros. Route \(L\) to two right columns \(aL e_k+e_i\) and \(bL e_k+e_j\), with \(a=-\sigma\epsilon_i d_i\) and \(b=-\sigma\epsilon_j d_j\). Pair each of these columns with the marker row at zero. The two equations force the \(i\)-th and \(j\)-th coordinates of the row as displayed. For example the first equation on a candidate left coordinate \(u_i\) is \(d_i u_i+\sigma h aL=0\).

The unscaled routing auxiliaries have variable chart coordinates of absolute value \(L\). In the last scaling move for the first right column, its left variable has chart magnitude \(\lvert a\rvert L=d_iL\) in slot \(i\), the reference slot of the right wire. Its actual magnitude is \((h/d_i)d_iL=J\). The other variable magnitude in that right output is \(d_iL\le J\), and the fixed left coefficients have actual magnitude at most \(h^2\le J\). The second right column is handled by the same computation with \(j\). The constant reference of the marker has magnitude at most \(h\). Consequently all these vertices also fit the normalized box of height \(J\).

For a raw solution let \(A,C\) be its frame matrices, so \(A^{\mathsf T}DC=D\). They are unimodular and \(C=D^{-1}A^{-\mathsf T}D\). If the raw height is \(H\le J\), apply the bounds from the two reference signs of the marker to any row \((a_\ell)\) of \(A\). Taking their average gives \(\lvert\epsilon_i a_i+\epsilon_j a_j\rvert\le H/J\) for both relative signs. Thus \(\lvert a_i\rvert+\lvert a_j\rvert\le H/J\) for every pair. If \(H<J\) all entries vanish. If \(H=J\) every row has at most one nonzero integer entry and its magnitude is \(1\). Unimodularity makes \(A\) a signed permutation. Its admissible permutations preserve the Smith diagonals, since the nonzero magnitudes of \(D^{-1}A^{-\mathsf T}D\) are positive integer ratios whose product is \(1\). These gauges preserve normalized coordinate height.

The seed fits within \(J\) and hence attains the raw minimum. Every nonseed branch has a normalized right coordinate \(V=L^2>J\), so cannot fit the raw minimum box. There is exactly one normalized minimizer. If \(m_a\) is the multiplicity of a distinct diagonal entry \(a\) of \(D\), the admissible gauges give exactly \(2^r\prod_a m_a!\) raw minimizers. They are distinct because the certificates record the frame. Evaluate the seed circuit, apply every admissible signed permutation, and compare the resulting raw certificates for the lexicographic tie. For fixed \(D\) this takes polynomial time in the binary length of \(e\). The mask, the exponents, and the gauge list are fixed, and the seed circuit produces numbers of polynomial bit length.

The mask is fixed because the arithmetic representation, routing, marker pairs, and frame copies are all fixed once \(D\) is given. Every constant used in the construction is supplied by a fixed pin. The large marker entries arise from routing the computed \(L\); no pin elsewhere varies with \(e\). For a degree bound one can put each reused wire on a chain as above and give each pinned vertex its own forced frame. Each right data occurrence then needs at most \(r-1\) pins, two chain edges and one use. The routing rows need at most \(r+1\) total edges, the gate rows at most \(r+1\), the marker rows at most \(r\), and a fully pinned constant vector can have one private use. The parameter wire has at most one extra pin and can begin its chain. The private frame has degree at most \(2r+1\), which also bounds every other vertex.

**Ordinary lexicographic order after frame normalization.** If \(W_e\) is infinite, the first coordinate \(-z\) of the priority list is unbounded below, so there is no least certificate. If \(W_e\) is finite, choose the largest available \(z\), with the seed available when \(W_e\) is empty. The subsequent priority coordinates are a finite tuple of nonnegative squares. Among witnesses with the selected \(z\), these tuples have a lexicographic minimum. The square tuple fixes all source magnitudes, so only finitely many signed source assignments remain. All other normalized coordinates are determined by a source assignment. Therefore the ordinary lexicographic minimum exists.

The finiteness set of the \(W_e\) is \(0''\)-complete. To see hardness, for a predicate of the form \(\exists i\forall j\,R(e,i,j)\) with \(R\) computable, enumerate the least \(i\le t\) passing all tests \(j\le t\) at each stage \(t\), using \(t+1\) if none passes. The enumerated sequence eventually stabilizes when such an \(i\) exists and tends to infinity otherwise. The resulting computably enumerable range is finite exactly on the predicate. Finiteness itself has a \(\Sigma^0_2\) definition by eventual absence of any elements above a bound. A query to the ordinary lexicographic selector decides this finiteness set. Conversely \(0''\) decides whether a certificate exists that is at most every competing normalized certificate, a \(\Sigma^0_2\) predicate. When one exists, enumeration with a \(0'\) check for the minimum returns it. This proves the exact degree.

## Scope and source comparison

The previous scalar decision theorem supplies the four-color palette for arbitrary unequal Smith entries. The minimum-height selector construction already proves a fixed optimum and restricts the optimal gauges to signed permutations. Its clause gadget preserves decision and projection to satisfying assignments. The present counting reduction replaces that gadget with an orbit-parsimonious source, proves unique extension through every pairing constraint, and gives the resulting exact raw multiplicity. The exponential-height construction concerns scalar observations and a connected degree-four path of frames. The prior vector-output chain has exponential height with a different pairing.

Ganz's bilinear theorem obtains feasibility hardness for sums of values of every nonzero integral bilinear map. The scalar frame calculation in Section 3 gives a separate order-theoretic distinction for single-value observations. Every input has a witness and the smallest coordinate box is efficiently searchable, while the existence of an ordinary lexicographic minimum is \(0''\)-complete. The earlier symmetric rank-three completion version concerns a different observation and output representation. These are written mathematical proofs. [Ganz, Manin's bilinear conjecture and the decidability of map extension](https://hexagonmath.org/2612.00484v2)
