# Over three elements the two rank bounds force a reflection

Let $A$ be a commutative associative local algebra with identity and residue $k=\mathbb F_3$. Write $J$ for its radical, $N=\dim A$, and $t=\dim\operatorname{Ann}_A J$ for its socle dimension. Put
$$
        r=R_k(A)-(2N-1),\qquad
        s=N-\max_{\lambda\in A^*_{\bar k}}
                   \operatorname{rank}\big((u,v)\mapsto\lambda(uv)\big).
$$
Here $R_k(A)$ is the **ordinary** tensor rank of multiplication over the base field. The maximum contraction may be taken over the algebraic closure as displayed, even with no large-rank rational witness.

**Theorem.** There is an absolute constant $C$ such that
$$
                   N>C\,3^t\big((r+1)^2+s\big)
                   \tag{1}
$$
implies that $A$ has a unital automorphism of determinant $-1$. More precisely there is $x\in J$ with
$$
                   xJ=k x^2,\qquad 0\ne x^2\in\operatorname{Ann}_A J .
                   \tag{2}
$$
One can use $C=10^6$. The theorem needs neither smoothability nor a bound on the nilpotency index.

Consequently on independently based multiplication cubes of bounded socle dimension with $r=o(\sqrt N)$ and $s=o(N)$, special-linear comparison reduces to ordinary TI. For example, this holds at socle dimension two with **both deficits at most $N^\epsilon$ for any fixed $0<\epsilon<1/2$**. Once ordinary isomorphism is known, all comparison determinant triples can be read off without a witness. Section 6 gives the basis corrections. Thus in this range an embedding that preserves a nonempty singleton determinant set by such padding over $\mathbb F_3$ is impossible.

The result complements the separate transfers of [LowProduct](LowProduct.md) and [TwoSocle](TwoSocle.md) for the ordinary rank and the third contraction. The argument starts with the near-equality normalization for the local Alder–Strassen bound from [LowProduct, Section 2](LowProduct.md). See [Bläser on minimal rank](https://epubs.siam.org/doi/10.1137/S0097539703438277), [the multilinear Alder–Strassen bound](https://drops.dagstuhl.de/storage/00lipics/lipics-vol254-stacs2023/LIPIcs.STACS.2023.12/LIPIcs.STACS.2023.12.pdf) and [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) for context. For related distinctions between tensor operations over different fields see [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). Our use of the ordinary decomposition over three elements enters in the graph degree bound below.

## 1. Two bases, including their deep layers

Put $m=N-1$ and $d=3r+1$. There are bases $u_i,v_j$ of the entire radical $J$, a space $D\subseteq A$ of dimension at most $d$ containing $1$, vectors $\widehat u_i\in u_i+D,\ \widehat v_j\in v_j+D$, and coefficients satisfying
$$
            u_i v_j=p_{ij}\widehat u_i+q_{ij}\widehat v_j+e_{ij}.
            \tag{3}
$$
The $D$-valued array $e$ is a sum of at most $d$ rank-one tensors.

Indeed take a minimal decomposition into $\alpha_i\otimes\beta_i\otimes w_i$. Choose $m$ indices for which the restricted $\alpha_i$ form a basis on $J$. Some $a\in1+J$ annihilates them all. Multiplication by $a$ is invertible, so the remaining $\beta_j$ span $A^*$, proving $r\ge0$. Choose from those a second list of $m$ indices giving a basis on $J$ and annihilate the corresponding $\beta_j$ at some $b\in1+J$. Precompose inputs by multiplications by $a,b$ and postcompose the output by multiplication by $(ab)^{-1}$. Use the bases of $J$ dual to the two new lists of restricted forms. The first list of input forms now vanishes at $1$ on the first slot, and the second list on the second slot. The remaining $r+1$ terms have outputs spanning a space $D_0$ containing $1$. Evaluating $(u_i,1)$ shows $u_i\in\beta_i(1)w_i+D_0$, and similarly $v_j\in\alpha_j(1)w_j+D_0$ in the new coordinates. At most $r$ indices per list have zero displayed coefficient. Adjoin these terms to the remainder, taking $D$ the span of its outputs. Scale the surviving outputs by the respective unit coefficients to obtain the hatted vectors, and for a missing term use zero for the hatted vector and its coefficients. This gives (3).

Use the quotient
$$
                     Q=J/(J^2+(J\cap D)).
$$
Call rows and columns active if their basis vectors have nonzero image in $Q$, and inactive otherwise. Normalize all nonzero images on each projective line to the same representative by rescaling the corresponding basis vectors and hatted vectors together, updating the coefficients and the error array accordingly. Projecting (3) modulo $J^2+D$ gives the following rules.

* Between active indices the coefficients vanish unless the lines agree. When they agree $p_{ij}=-q_{ij}$.
* Between an active row and inactive column $p_{ij}=0$. Between an inactive row and active column $q_{ij}=0$.

Throughout put $h=d^2+s$. All constants in $O(h)$ are absolute.

## 2. Controlling inactive positions and neighborhoods

For each $v_j$, multiplication on $J$ by $v_j$ has rank at most $3(d+1)$. Indeed, for fixed $a\in k^\times$ and every $i$ with $p_{ij}=a$, the invertible multiplication by $v_j-a$ sends $u_i$ into $D+kv_j$. Hence there are at most $d+1$ such indices per nonzero $a$. All remaining products lie in $D+kv_j$. The same argument applies to $u_i$.

**At most $O(h)$ rows and columns are inactive.** To prove this for rows, let $V_a$ be the span of the active columns. On an inactive row define the functional $p_i(v)=\sum_j p_{ij}v^{(j)}$ in the column basis. For $v\in V_a$ we have $u_i v\equiv p_i(v)u_i\bmod D$. At most $d$ of these rows have $p_i(v)=1$ for any fixed $v$, by invertibility of multiplication by $v-1$. Averaging over $V_a$ leaves at most $3d$ inactive rows where this functional is not identically zero on $V_a$.

On the other inactive rows both coefficients in (3) vanish against active columns. Impose the vanishing of the at most $d$ first-slot forms of the error terms on their span. This leaves a space $H$ annihilating $V_a$, of dimension at least the inactive count minus $4d$. It annihilates the whole ideal $I=V_a+JV_a$. The quotient $A/I$ has dimension $O(d^2)$. Indeed at most $d$ further columns suffice along with the active columns to span $J/J^2$, by the definition of $Q$. These generate the quotient radical as an ideal by nilpotence. Each contributes at most $1+3(d+1)$ dimensions by the multiplication bound. Over the algebraic closure a functional achieving rank $N-s$ gives a map $A_{\bar k}\to A^*_{\bar k}$ with kernel of dimension $s$, taking $H_{\bar k}$ into the annihilator of $I_{\bar k}$ in the dual. Thus $\dim H\le s+\dim A/I$, proving the claim. The transpose argument gives the column assertion.

Make a bipartite graph on the active rows and columns with an edge for $p_{ij}\ne0$, labeled by $p_{ij}$. It has maximum degree at most $\Delta=2(d+1)$ by the same invertibility argument, using $q_{ij}=-p_{ij}$. For any column set $S$ its row neighborhood satisfies
$$
                           |\Gamma(S)|\le 2|S|+3d.          \tag{4}
$$
Choose $v$ uniformly in the span of $S$. On rows with $p_i(v)=1$ the map $v-1$ sends $u_i$ into $D$ plus the span of columns having nonzero coordinates in $v$. The expected number of such rows is $|\Gamma(S)|/3$, and the expected support size is $2|S|/3$. This proves (4), also valid with sides reversed. In particular a fixed-radius neighborhood of $O(h)$ vertices has size $O(h)$.

**Except at $O(d^2)$ vertices the degree is at most two and the two labels at a degree-two vertex are opposite.** Mark every column having two equal incident labels and choose one such pair of rows per marked column. Choose marked columns independently with probability $\rho=1/(4\Delta)$. Retain a chosen column if neither row of its pair is adjacent to any other chosen column. Each marked column is retained with probability at least $\rho/2$ by the union bound. For $b$ retained columns their pairs consist of $2b$ distinct rows. Choose coefficients on exactly those columns making $p_i(v)=1$ on all $2b$ rows, possible by equality of the two labels. Multiplication by $v-1$ yields $2b\le d+b$, whence the marked count is at most $2d/\rho=O(d^2)$. The same applies to rows. Since there are just two nonzero labels this gives the assertion.

## 3. Varying the high-rank contraction

Work temporarily over $\bar k$. Choose a functional $\lambda$ of rank $N-s$ and put
$$
               \lambda_z(y)=\lambda((1+z)y),\qquad z\in J_{\bar k}.
$$
Every such contraction has the same rank. Define affine functions
$$
          a_i(z)=\lambda_z(\widehat u_i),\qquad
          b_j(z)=\lambda_z(\widehat v_j)
$$
with linear parts $\phi_i,\psi_j$. Each full list of linear parts spans a space of dimension at least $m-s-1-d$. Indeed restricting both slots of the product pairing to $J$ loses at most two in rank, and changing to the hatted vectors costs at most $d$.

On the active rectangle define
$$
                    M(z)_{ij}=p_{ij}(a_i(z)-b_j(z)).
$$
This matrix has rank at least $m-O(h)$ for **every** $z$. The pairing on $J$ has rank at least $m-s-1$, the inactive positions cost $O(h)$ and the scalar error has rank at most $d$. This uniform bound will be used to force local relations without a rational choice of $\lambda$.

At rows of degree one or two consider the lists
$$
                         (\phi_i-\psi_j)_{j\in\Gamma(i)} .
$$
Greedily select a maximal family of rows for which the concatenation of their lists is linearly independent. Then all equations $a_i(z)=b_j(z)$ from the selected rows have a simultaneous solution, so $M(z)$ can be made zero on those rows. Hence there are $O(h)$ selected rows. Do the same for columns. Let $P$ be the span of both selected families of differences, of dimension $O(h)$, and put bars on linear parts taken modulo $P$.

By the dimension bounds we may discard $O(h)$ vertices on each side so that the remaining $\bar\phi_i$ are linearly independent and the remaining $\bar\psi_j$ are linearly independent, separately. Also mark as exceptional the selected vertices, the vertices with repeated incident labels, and the isolated vertices. There are only $O(h)$ isolated vertices by the rank bound. Include the discarded vertices among these exceptions. At every nonexceptional row whose neighbors are nonexceptional,
$$
                   \bar\phi_i=\sum_{j\in\Gamma(i)} c_{ij}\bar\psi_j,
                 \qquad \sum_j c_{ij}=1.                   \tag{5}
$$
Indeed maximality gives a nontrivial dependence among the differences modulo $P$. The sum of its coefficients cannot be zero by independence of the neighboring column forms. The analogous assertion holds at columns.

There are only $O(h)$ four-cycles avoiding exceptions. Such cycles are isolated components since all their vertices have degree two. Choose $z$ making $b_j(z)=0$ simultaneously for all columns on all those cycles, using independence of the linear parts. Both rows on each cycle are then multiples of the row $(1,-1)$ on its two columns by the labels, costing at least one in rank per cycle. Add the vertices of these cycles to the exceptions.

For every row at distance greater than two from the exceptions, (5) gives
$$
                              \bar\phi_i=\bar\psi_{j(i)}
                              \tag{6}
$$
for one incident column. In fact, if two coefficients were nonzero, substitute the two corresponding column expressions into (5). Neither column can use a row other than $i$ with nonzero coefficient since the other rows would be distinct by absence of a four-cycle, and the row forms are independent. Both column forms would therefore equal $\bar\phi_i$, contradicting independence of the column forms. The case of one neighbor follows immediately. The columns in (6) are distinct by row independence. By (4) this matches $m-O(h)$ rows to as many columns.

In particular on these matched pairs,
$$
                       \dim\operatorname{span}_k\{u_i-v_{j(i)}\}=O(h).
                       \tag{7}
$$
Indeed the hatted differences map into $P$ under $w\mapsto[z\mapsto\lambda(zw)]$, whose kernel on the full algebra has dimension at most $s+1$. Removing the hats adds at most $d$. Ranks of lists of rational vectors are unchanged by the field extension.

## 4. Commutativity removes the remaining edges

Reindex matched columns by their rows. On that square submatrix, $M(z)-M(z)^t$ has rank $O(h)$ uniformly in $z$. Replace $M(z)$ by the corresponding matrix of $\lambda_z(u_i v_j)$ at rank cost at most $d$. Replacing the matched $v_j$ by $u_j$ costs $O(h)$ by (7), and gives a symmetric matrix.

Every off-diagonal edge in the matched submatrix has no reverse edge, since together with the matching edges a reverse edge would form an excluded four-cycle. Its entry is a nonzero affine polynomial since $\bar\phi_i=\bar\psi_i\ne\bar\psi_j$ at an off-diagonal edge $(i,j)$. Over the infinite field choose $z$ where every such entry is nonzero. The skew difference has at most two nonzeros per row, since each row and column had at most one off-diagonal neighbor. A row basis must cover all nonzero columns, so the number of these edges is $O(h)$. Edges to unmatched columns touch only $O(h)$ rows by (4).

Consequently there is a set $I$ of $m-O(h)$ matched rows each of which has only its matched edge in the **original** active graph. For these put
$$
                       c_i=p_{ii}(\widehat u_i-\widehat v_i).
$$
Their span has dimension $O(h)$ by (7). All but $O(h)$ have $c_i\ne0$ since an identically zero row contradicts the rank bound when too many occur. Remove such rows from $I$.

## 5. A large supply of socle products

Return to $k$. For $x=\sum_{i\in I} x_i u_i$ impose vanishing of the first-slot forms of the error terms of (3), and impose $\sum_i q_{ij}x_i=0$ for each inactive column $j$. These conditions define a subspace $L\subseteq k^I$ of codimension $O(h)$. By (3) we have the exact identities
$$
                   x v_j=
                \begin{cases}
                    x_j c_j & j\in I,\\
                    0       & j\notin I .
                \end{cases}
                \tag{8}
$$
All but $O(h)$ of the coordinate functionals on $L$ are nonzero and not proportional to any other coordinate functional on $L$. To see this select a basis among the coordinate functionals. There are only $O(h)$ left over and each nonzero one can collide with at most one basis member.

For every such unpaired index $i$ and every $j\in I$ different from $i$, choose $x\in L$ with $x_i=1$ and $x_j=0$. By associativity,
$$
                    c_i v_j=(xv_i)v_j=(xv_j)v_i=0 .
$$
This holds for $j\notin I$ as well by just using $x_i=1$. Among these indices the $c_i$ with $c_i v_i\ne0$ are linearly independent by multiplying a putative relation by the individual $v_i$. There are at most $O(h)$ of them. Thus $m-O(h)$ nonzero $c_i$ lie in the socle.

Choose a common projective socle line for a largest group $I_0$ of these indices. Its size is at least $(m-O(h))/3^t$. Write $c_i=\gamma_i c$ there with all $\gamma_i\ne0$. Restrict $x$ to this group, retaining the membership in $L$, and impose also
$$
                    \sum_{i\in I_0} x_i(u_i-v_i)=0 .
$$
The total codimension inside $k^{I_0}$ is $O(h)$ by (7). Now (8) gives
$$
               xJ\subseteq kc,\qquad
               x^2=\left(\sum_{i\in I_0}\gamma_i x_i^2\right)c .
$$
A subspace on which the displayed nondegenerate quadratic form vanishes identically has dimension at most half by polarization. Taking the absolute constant of (1) large enough ensures the surviving subspace has larger dimension. This proves (2).

Finally $J=kx\oplus\ker(L_x|_J)$ where $L_x$ denotes multiplication by $x$. The kernel contains $J^2$ since $xJ$ lies in the socle. Fixing this kernel and $1$, and negating $x$, preserves all products. It gives the claimed determinant $-1$.

**Constants.** To make the threshold explicit, each inactive count is at most $4d+s+1+d(3d+4)\le12h$. Thus $M$ has rank at least $m-27h$. The selected families have size at most $27h$ each and $\dim P\le108h$. Per side at most $111h$ forms need discarding for independence, at most $32h$ vertices have repeated labels and at most $27h$ are isolated. Including selected vertices and the at most $4\cdot27h$ four-cycle vertices gives at most $502h$ exceptions across both sides. Applying (4) on both sides twice, at most $4542h$ vertices have distance at most two from an exception. This leaves a matching of size at least $m-4554h$. The dimension in (7) is at most $111h$, and the skew rank in Section 4 at most $224h$, hence at most $448h$ off-diagonal edges since each column has at most one incoming off-diagonal edge of the matched matrix. At most $9111h$ rows meet unmatched columns by (4), and at most $27h$ more are lost to zero rows. Thus $|I|\ge m-14140h$. The $c_i$ span at most $112h$ dimensions. Membership in $L$ costs at most $13h$ equations, so at most $26h$ indices are lost to zero or proportional coordinates. This leaves at least $m-14278h$ nonzero socle products after the independence argument. The final codimension on $I_0$ is at most $124h$. Since $h\le9((r+1)^2+s)$, the indicated $C$ suffices.

## 6. Consequence for special-linear comparison

Use the basis-unit normalization of [LowProduct, Section 1](LowProduct.md) on both raw inputs. If the target is arbitrary one can first test ordinary TI and reject on failure. For clarity, if the raw product is $T$ choose basis vectors $x_0,y_0$ giving invertible slices $L=T(x_0,-)$ and $P=T(-,y_0)$. They exist since the nonunits form a hyperplane. On the output space use the normalized product $T(P^{-1}z,L^{-1}w)$. This gives the algebra up to unital isomorphism, since in algebra coordinates the new product is the old one divided by the unit corresponding to $T(x_0,y_0)$.

Under (1) an ordinary yes answer gives **both** possible determinants of unital isomorphisms between the normalized algebras by the reflection on the source. Every independent comparison has the form $(u\phi,v\phi,uv\phi)$ for units and a unital isomorphism, by evaluating on the identities. Multiplication by a unit of residue $a$ has determinant $a^N$, using the radical filtration. Thus return all triples
$$
          \left(\frac{\det P}{\det P'}a^N e,\quad
                \frac{\det L}{\det L'}b^N e,\quad
                (ab)^N e\right),
          \qquad a,b,e\in\{1,-1\},
$$
in the convention $hT(x,y)=T'(fx,gy)$. Primes denote the target choices. This is deterministic and uses only one ordinary TI decision. The proof uses rank decompositions for existence alone. No decomposition or high-rank functional is required by the algorithm.

For fixed bounded $t$ and promises $r,s\le N^\epsilon$ with $0<\epsilon<1/2$, (1) holds for all sufficiently large $N$ and the finitely many smaller sizes can be handled by direct enumeration. More generally the same applies to any fixed promised bounds with $3^t((r+1)^2+s)=o(N)$. The theorem does not control arbitrary socle dimensions or ranks. Over larger fields the two-label conclusion of Section 2 fails, so this proof gives no corresponding obstruction there.
