# Sharp coordinate height for unit lattice-area data

Given lattice vectors \(v_i\in\mathbb Z^2\), prescribe any subset of their signed pairwise determinants using labels in \(\{-1,0,1\}\). These are exactly the doubled areas of observed triangles with a shared vertex at the origin. The height of a realization is \(\max_i\|v_i\|_\infty\). Put \(F_1=F_2=1\) for the Fibonacci numbers.

**Theorem.** If the constraints admit a realization with \(D\ge1\) distinct nonzero projective directions, they admit one preserving the direction partition and circular order with height at most
\[
 F_{\lceil D/2\rceil}.
\]
For each \(D\ge2\) this value is sharp, even for realizations of a linear number of signed unit tests. For \(D=1\) it is sharp with the nonzero direction retained. In the bipartite rank-two completion model, linear-size binary instances force some completed entry to have magnitude at least \(F_{D-1}\). Thus even an exact algorithm supplied with only binary observations sometimes has to output exponentially large integers.

The comparison is with the earlier \(F_{D-1}\) reconstruction bound obtained by successively reinserting ears. Using the center of the triangulation dual in place of an arbitrary starting triangle gives the exact worst-case height. Conway–Coxeter frieze theory relates polygon triangulations to Farey determinants. Cheah and de Saint Germain determine the maximum frieze entry. The coordinate objective here minimizes over the choice of lattice basis. [Farey graph and its determinant model](https://doi.org/10.1007/s00208-021-02259-7) · [Cheah and de Saint Germain, upper bounds for frieze entries](https://arxiv.org/abs/2407.16717)

## Upper bound using the center triangle or center edge

Each endpoint of a unit observation is primitive. Any other nonzero vector is needed only for zero observations, and can be replaced by its signed primitive representative without changing the constraints. Identify vectors on the same projective direction. Place the \(D\) distinct direction labels in their observed circular order at the vertices of a polygon.

Unit observation edges cannot cross. If two did, normalize the first pair to the coordinate axes in a unimodular basis, selecting signs to make its determinant \(1\). The endpoints of the second edge then lie on different open arcs in the complement of the axes in the projective line. They can be signed to have coordinates \((a,b)\) and \((c,-d)\) with \(a,b,c,d\) positive integers. Their determinant has magnitude \(ad+bc\ge2\), contradicting a unit label. Thus the unit edges and polygon boundary extend to a triangulation by adding noncrossing diagonals.

The dual graph of the triangulation is a tree with \(D-2\) vertices. Let its diameter be \(\ell\), the number of edges in a longest path. When \(\ell\) is even, its center is a triangle with every triangle at distance at most \(\ell/2\). Realize the three center directions by \((1,0),(1,1),(0,1)\) in circular order. When \(\ell\) is odd, use both triangles of the central dual edge. Realize their shared primal edge by the coordinate axes. The two opposite vertices correspond to \((1,1)\) and \((1,-1)\), in the two complementary open arcs. Every triangle is then at distance at most \((\ell-1)/2\) from this pair. All initially placed representatives have height one.

Expand outward in the dual tree. To cross a primal edge with endpoint vectors \(u,v\), sign them to bound the open projective arc containing the new vertex. The pair is unimodular, so the direction of \(u+v\) lies strictly inside that arc, is primitive, and has determinant magnitude one with each endpoint. The resulting assignment has the polygon's circular order. One way to verify this is to cut along the initial triangle or two triangles. Each unused polygonal component attaches along one edge. Its new direction splits the component's designated arc into two disjoint open arcs for its remaining components. The process therefore places each direction exactly once.

At a child triangle the two inherited representatives have been seen on its root path. The new vector's norm is at most the sum of the two largest norms previously seen on that path. The second largest norm after insertion is at most the previous largest. Starting with bounds \(1,1\), induction gives height at most \(F_{r+2}\) after \(r\) outward steps. Here \(r\le\lfloor\ell/2\rfloor\) and \(\ell\le D-3\). Thus \(r+2\le\lceil D/2\rceil\). For \(D=1,2\) choose the corresponding axes, with no triangulation required.

The assignment preserves signed observations as well. Choose corresponding cuts in the two projective circular orders, disjoint from all of the occupied directions. Normalize one primitive representative of each direction into the open half-plane beginning at the cut. Its determinant with another normalized representative is positive exactly when the second occurs later after the cut. Assign every vector its former sign relative to its old normalized representative. Its new signed determinants and zeros then agree with the prescribed data. Zero vectors remain zero.

## A zigzag that attains the bound

For \(D\ge2\), start with \(v_0,v_1\) having determinant \(1\) and prescribe, for \(1\le i\le D-2\),
\[
\det(v_{i-1},v_{i+1})=(-1)^{i-1},\qquad
\det(v_i,v_{i+1})=(-1)^i.
\]
These two signed values force \(v_{i+1}=v_i+v_{i-1}\), by expressing the new vector in its two predecessor directions. Hence all \(\mathbb Z\)-realizations are related by a global determinant-one change of basis. For \(i<j\), the determinant has magnitude \(F_{j-i}\), by induction on the separation, so all \(D\) directions are distinct.

Let \(w_i\) be the value of an integer linear functional on \(v_i\). This sequence obeys the same Fibonacci recurrence. For consecutive values \(w_j=A,w_{j+1}=B\), the forward values and the backward values are
\[
w_{j+t}=F_{t-1}A+F_t B\quad(t\ge1),\qquad
w_{j-t}=(-1)^t(F_{t+1}A-F_tB)\quad(t\ge0),
\]
where \(F_0=0\).

For \(D=2k\), take \(j=k-1\). Every nonzero functional has \((A,B)\ne(0,0)\). If \(B\ne0\) and \(AB\ge0\), the forward value \(w_{2k-1}\) has magnitude at least \(F_k\). Otherwise \(A\ne0\) and \(AB\le0\), and the backward value \(w_0\) has magnitude at least \(F_k\). This handles all possibilities. For \(D=2k+1\), take \(j=k\) and a functional with \(A\ne0\). If \(AB\le0\), the backward endpoint gives magnitude at least \(F_{k+1}\). If \(AB>0\), the forward endpoint has magnitude at least \(F_{k-1}+F_k=F_{k+1}\). One of the two coordinate functionals must be nonzero on \(v_k\). It follows that every realization has height at least \(F_{\lceil D/2\rceil}\), so the general upper bound is attained. The case of one nonzero primitive direction has exact height one.

## Binary rank-two matrices with forced large entries

For each vector label of the zigzag, make a row vector \(u_i\) and an oppositely typed column vector \(w_i\), writing entries as \(\det(u_i,w_j)\). This is ordinary dot-product factorization after rotating every column vector by a quarter turn. Prescribe a zero at \((i,i)\). For every signed unit test \(\det(v_i,v_j)=d\), prescribe the two entries
\[
\det(u_i,w_j)=d,\qquad \det(u_j,w_i)=-d.
\]
Every row and column participates in a unit entry, so all are primitive. The diagonal zero implies \(w_i=\epsilon_i u_i\) with \(\epsilon_i\in\{\pm1\}\). The two measurements for each edge force equal signs \(\epsilon_i=\epsilon_j\). The constraint graph is connected, so one common sign changes all signed tests at once. A global reflection changes that sign back. Therefore every signed instance has the zigzag height lower bound and forces
\[
|\det(u_0,w_{D-1})|=F_{D-1}.
\]
This holds for every integral width-two factorization. Such a factorization exists for every integer matrix of rank at most two by taking a basis of its integer column module.

Here is a direct conversion to binary observations. In dot-product coordinates, replace each \(-1\) observation at row \(u\) by a \(1\) on a new row \(\bar u\), with the same column. Use one new row per affected original row, and force \(\bar u=-u\) by private binary observations. Introduce rows \(t,q\) and columns \(c_1,c_2,d\). Give the \(u,t\) rows the \(2\) by \(2\) identity observations on \(c_1,c_2\), and give \(q\) the observations \(1,1\) on those columns. Require \(t\cdot d=1\) and \(q\cdot d=0\). Then \(q=u+t\) and \(u\cdot d=-1\). Finally require \(\bar u\cdot c_2=0\) and \(\bar u\cdot d=1\). These two requirements force the opposite row. The identity observations allow this construction for any primitive \(u\), by choosing a unimodular partner \(t\) and its dual columns. This proves both directions of the replacement.

The binary construction has \(O(D)\) row and column labels and \(O(D)\) prescribed entries. Every rank-two completion still has the same forced magnitude in its original corner, because the replaced signed tests are implied. The required entry \(F_{D-1}\) grows exponentially as a number and has \(\Theta(D)\) binary bits.

The written proof covers every \(D\). The independent replay enumerates all polygon triangulations through nine vertices and tests the sharp zigzags and their binary encodings. [Replay checker](check-geometry.py)
