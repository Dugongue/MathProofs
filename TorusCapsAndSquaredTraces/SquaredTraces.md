# What integral squared traces encode

For a determinant-one \(2\times2\) matrix write \(t(G)=(\operatorname{tr}G)^2\). This observable descends to projective matrices. The knot-bar construction uses it on characters of the pieces and follows its coefficients along arcs. Here the domains of the observations are specified explicitly. [Source manuscript, §§5, 7–10](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Exotic-four-spheres-detected-by-Khovanov-homology-December-4-2026/paper.pdf)

## All integral pairings occur in a second-order coefficient

Let \(e^3=0\) in any commutative ring. Set \(U(a)=I+eaE_{12}\), \(L(b)=I+ebE_{21}\), \(H=\mathrm{diag}(1,-1)\), \(D=\bigl(\begin{smallmatrix}2&1\\1&1\end{smallmatrix}\bigr)\), and use \([A,B]=ABA^{-1}B^{-1}\). For every finite list of pairs \((a_i,b_i)\),
\[
 t\left(D\prod_i[U(a_i),L(b_i)]\right)=9+6e^2\sum_i a_i b_i .
\]
Indeed direct multiplication gives \([U(a),L(b)]=I+e^2abH\). Terms containing two factors \(e^2\) vanish. Thus the entire product equals \(I+e^2 H\sum_i a_i b_i\). Now \(\operatorname{tr}D=3\) and \(\operatorname{tr}(DH)=1\). Squaring proves the formula, including for the empty list.

Over \(\mathbb Z[e]/(e^3)\), prescribe a fixed diagonal integral form with coefficients \(s_i\). Put one vector \(u\) at each left vertex of a bipartite graph and one \(v\) at each right vertex. On each edge use the same word with \(a_i=u_i,\ b_i=s_i v_i\). A target pairing value \(n\) holds exactly when the trace target is \(9+6ne^2\). Equality of coefficients is exact over the integers. Every solution gives the same vertex vectors in both formulations. The reductions are linear in the number of edges with polynomial bit cost for fixed coefficients. The first two coefficients, \(9\) and \(0\), carry no edge information. The formal proof covers arbitrary lists and rings. [Lean source](TorusTraceJets.lean)

## Integral word equalities of length at most four

Consider finite systems \(t(w)=t(w')\) in unknown matrices in \(\mathrm{SL}_2(\mathbb Z)\). Allow inverses and the fixed matrices \(U=I+E_{12}, L=I+E_{21}, S=\bigl(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\bigr)\). Feasibility is computably enumerable complete even when each word has at most four letters. The identity is the empty word.

First constrain each integer wire by \(t(G)=t(GU)=t(GU^{-1})=t(I)\). Writing \(\operatorname{tr}G=T\) and \(G_{21}=c\), the last two traces before squaring are \(T+c,T-c\). Their squared values and \(T^2\) all equal 4, so \(c=0\). The integral diagonal entries multiply to 1 and are equal to \(1\) or both \(-1\). Consequently \(G=\pm U(x)\) for a unique integer \(x\), with \(U(x)=I+xE_{12}\). Central signs disappear under \(t\).

For each \(\delta\in\{-1,1\}\) impose the following trace equalities for circuit gates.
\[
\begin{array}{ll}
x+y=z &: \quad t(G_x^\delta G_y^\delta L)=t(G_z^\delta L),\\
xy=z &: \quad t(G_x^\delta S G_y^{-1}S^{-1})=t(G_z^\delta L).
\end{array}
\]
The two equations for an addition gate compare \((2\pm(x+y))^2\) with \((2\pm z)^2\). For a product gate, conjugation sends \(U(-y)\) to \(I+yE_{21}\), giving \((2\pm xy)^2\) on the left. Subtracting the minus equation from the plus equation gives exactly the desired integer equality, and the converse follows by substitution. Constants 0 and 1 are represented by \(I\) and \(U\). Equating two output wires uses the same pair of \(L\)-tests. Thus the integer polynomial feasibility problem reduces effectively to this fixed alphabet by arithmetic circuits. The Davis–Putnam–Robinson–Matiyasevich theorem supplies hardness, and enumeration of integral determinant-one matrix tuples gives membership. The quantified group here is unrestricted \(\mathrm{SL}_2(\mathbb Z)\). These are arithmetic decision problems about the observable.

## A single finite-ring count recovers a semiprime

Let \(n=pq\) for distinct primes coprime to 30. Count matrices \(M\in\mathrm{SL}_2(\mathbb Z/n)\) satisfying \(4t(M)=25\). Then
\[
 C(n)=4n(p+1)(q+1).
\]
At a prime \(\ell\mid n\), the traces are \(5/2,-5/2\), distinct. The corresponding two eigenvalues are \(2,1/2\) or \(-2,-1/2\), distinct for either trace. Choosing the eigenline for the first eigenvalue and a different eigenline for the second specifies the matrix uniquely. This gives \((\ell+1)\ell\) matrices for each trace. The Chinese remainder theorem proves the count. Hence \(p+q=C(n)/(4n)-n-1\), and solving the monic quadratic recovers both primes in polynomial bit time. For \(n=77\) the count is 29,568.

## Shattering by translates of the same test

For squarefree \(n>1\) coprime to 30 with \(k\) prime factors, consider the family of subsets of \(\mathrm{SL}_2(\mathbb Z/n)\) given by \(4t(gx)=25\), with \(g\) varying. Its VC dimension is at least \(k\) and is \(O(k\log(k+1))\).

Use \(k\) sample matrices \(x_i\) whose \(i\)-th prime component is \(U\) and whose other components are the identity. In each component independently take \(g_c=\bigl(\begin{smallmatrix}2&0\\c&1/2\end{smallmatrix}\bigr)\), \(c=0\) or \(1\). The identity passes both tests. The trace of \(g_cU\) is \(5/2+c\). At \(c=1\) the squared test differs by \(49-25=24\), a unit. Hence the \(k\) sample points are shattered.

For the upper bound take \(m\) sample matrices. At each prime, membership of a given sample is the vanishing of a polynomial of degree at most two in the four entries of \(g\). For every attained nonzero-support pattern \(S\subseteq\{1,\ldots,m\}\), form the product of the test polynomials indexed by \(S\). Evaluating these products at one representative of each pattern gives a triangular matrix after sorting by size, with nonzero diagonal. Hence there are at most \(\binom{2m+4}{4}\) patterns, the dimension of polynomials of degree at most \(2m\) in four variables. Globally the success set is the intersection of the prime success sets. Shattering implies \(2^m\le\binom{2m+4}{4}^k\), giving the asserted order bound.
