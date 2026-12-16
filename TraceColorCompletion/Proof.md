# Hard completion at geometric rank two with exponential arithmetic rank

Fix any order $m\ge3$. Given a finite simple graph $G$, we construct a partial symmetric binary tensor over $\mathbb F_2$ with a bijection between its completions of geometric rank at most two and the proper three-colorings of $G$ with labeled colors. Every prescribed entry has distinct indices. The number of indices is $2(m+1)+2|V(G)|$ and the number of observations is at most
$$
4\binom{m+1}{2}+m+1+2|V(G)|+|E(G)|.
$$
The same bijection works with geometric symmetric rank, either geometric border rank, or mode rank at most two. All these ranks are exactly two on the solutions. Yet every solution has **ordinary tensor rank over the ground field** at least
$$
\left\lceil (3/2)^{m-1}\right\rceil .
$$
All solutions for a fixed order even have the same ordinary rank over the ground field, independent of the graph. For $m\ge4$ none has a decomposition into symmetric powers over the ground field.

Consequently the decision problems for these geometric constraints are NP-hard even with a fixed order. The observation list remains polynomial in the graph size when $m$ grows polynomially with the number of vertices. In that regime the completed arrays themselves can be exponentially long, and the bijection counts arrays, without any multiplicity from decompositions.

## The core

Let $L=\mathbb F_4=\mathbb F_2[t]/(t^2+t+1)$, and take the ordered basis $1,t$. Use the symmetric multilinear form
$$
B_m(z_1,\dots,z_m)=\operatorname{Tr}_{L/\mathbb F_2}(z_1\cdots z_m).
$$
Its trace is zero on $0,1$ and one on $t,t^2$. Over $L$ the array is the sum of the two powers of the independent vectors $(1,t)$ and $(1,t^2)$, each raised to tensor order $m$. In particular this is an ordinary extension of the array's coefficients, with the two linear forms corresponding to the two embeddings of $L$.

## Forcing coordinates economically

Take $m+1$ disjoint pairs of indices called blocks, each labeled $1,t$. For each two blocks use the remaining $m-1$ blocks to form two columns in the single-mode flattening, one using only labels $1$ and the other replacing one $1$ by $t$. Prescribe the entries in these columns in each of the two selected blocks to the matrix
$$
\begin{pmatrix}0&1\\1&1\end{pmatrix}.
$$
These are the values of the core. Additionally, on the first $m$ blocks prescribe one entry for each number $j=0,\ldots,m$ of labels $t$, with value $\operatorname{Tr}(t^j)$.

In any completion of mode rank at most two the indicated columns test the row space injectively, by the invertible matrix. Thus the corresponding rows of any two blocks coincide. Every index $i$ determines a unique row coordinate $z_i\in L$ relative to the common pair of basis rows. By symmetry one may expand in this basis in each position, using a different block in each position. The entries of the resulting core depend only on the count of labels $t$ because equal labels in different blocks have identical rows. Our extra $m+1$ prescriptions therefore give every entry of the core. It follows that the full array is precisely
$$
T_{i_1\cdots i_m}=B_m(z_{i_1},\ldots,z_{i_m}).
$$
Conversely arbitrary coordinates for the other indices define such an array. The frame recovers the core by restriction, and the coordinate map gives the array from the core by the same linear map in each mode. These operations preserve the ranks in both directions. The frame pivot forces mode rank two, which bounds all the claimed geometric ranks from below, including border ranks by closedness of the flattening constraint. The two powers give their upper bound.

## Encoding the graph

For each vertex $v$ use two new indices with coordinates $x_v,y_v$. Prescribe
$$
\operatorname{Tr}(x_vy_v)=0,\qquad \operatorname{Tr}(t x_vy_v)=1.
$$
These are single entries using $m-2$ additional frame indices from distinct blocks, all labeled $1$ except for one $t$ in the second test. Together the tests force $x_vy_v=1$. Hence $x_v$ is one of the three nonzero field elements and uniquely fixes $y_v$. For each edge choose an orientation $v\to w$ and prescribe $\operatorname{Tr}(x_vy_w)=1$ using frame labels $1$. This says precisely $x_v\ne x_w$. Coordinates are recovered from the array, giving the asserted bijection even for isolated vertices. NP-hardness follows from classical three-colorability.

## Arithmetic rank

More generally for a quadratic extension of $\mathbb F_q$, the product trace on $m$ arguments has ordinary ground-field rank at least $(1+1/q)^{m-1}$. Evaluate on the $(q+1)^m$ tuples of projective directions in the two-dimensional extension space, choosing one representative of each direction. Given the first $m-1$ arguments the last functional is nonzero by nondegeneracy of the trace pairing. Exactly $q$ last directions give nonzero values. A nonzero simple multilinear form has support of size $q^m$ on this grid. Covering the support of the product trace requires at least $q(q+1)^{m-1}/q^m$ summands. This proves the ordinary rank bound, which transfers unchanged from core to completion.

Finally over $\mathbb F_2$ any sum of symmetric powers on the binary core is a sum of powers of $(1,0),(0,1),(1,1)$. All entries with label counts strictly between zero and $m$ must then agree. For $m\ge4$ the counts two and three give different traces. For $m=3$ the interior counts one and two agree, and in fact the core **does** admit a sum of three symmetric powers, one of each kind. Thus the absence of a ground-field symmetric decomposition applies precisely for $m\ge4$ in the stated range.

## Every finite ground field

For any fixed prime power $q\ge3$ the analogous construction gives a bijection with proper $q$-colorings. Use $L=\mathbb F_{q^2}$ with basis $1,t$ for any $t\notin\mathbb F_q$. Use the same block tests with the displayed pivot replaced by the Gram matrix of the trace pairing in this basis. It is invertible by separability. Set the count observations to the corresponding traces. The two geometric powers now use $(1,t)$ and $(1,t^q)$, still independent. As above, any desired constant coordinate can be prescribed by its two trace-pairing values against $1,t$, with the remaining positions padded by distinct frame indices labeled $1$.

Choose a nonzero trace-zero element $a$ and pin a fresh constant index to it. Use the following vertex tests with padding as above.
$$
\operatorname{Tr}(x_v)=1,\qquad
\operatorname{Tr}(x_vy_v)=0,\qquad
\operatorname{Tr}(t x_vy_v)=\operatorname{Tr}(ta).
$$
Thus $x_v$ is any of the $q$ elements of trace one, and $y_v=a/x_v$. For each oriented edge add one new index $s$ and impose
$$
\operatorname{Tr}(as)=0,\qquad
\operatorname{Tr}(x_v y_w s)=1.
$$
The kernel of $u\mapsto\operatorname{Tr}(au)$ is precisely $\mathbb F_q$ because it is a line containing one. Therefore $s$ is a ground-field scalar, uniquely determined if $x_v/x_w$ lies outside $\mathbb F_q$, with no choice possible otherwise. Two trace-one elements are proportional over the ground field exactly when equal. This proves the bijection. Fixed $q$-colorability is NP-hard for $q\ge3$, for instance by adjoining a clique of $q-3$ universal vertices to a three-colorability instance. The same ground-field support bound applies. For $q>2$ the prescribed values are allowed to be arbitrary elements of the fixed ground field.
