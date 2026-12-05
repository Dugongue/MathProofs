# A spectral formula for Lovász theta of distance powers

## Theorems

Let $H$ be a finite connected distance-regular graph of diameter $D$, whose distinct adjacency eigenvalues are $\lambda_0>\cdots>\lambda_D$ with multiplicities $m_0,\dots,m_D$. Let $G_k$ be the graph on $V(H)$ joining distinct vertices at distance at most $k$ in $H$, where $0\le k\le D$. Then
$$
\vartheta(G_k)=
\min\left\{\sum_{j=0}^{D}m_j f(\lambda_j):
\deg f\le k,\ f(\lambda_0)=1,\ f(\lambda_j)\ge0\ (1\le j\le D)\right\}.
\tag{1}
$$
This is the optimized ratio bound, or minor-polynomial linear program. Delsarte's linear program for minimum distance $k+1$ on $H$ is the corresponding Schrijver $\vartheta^-(G_k)$. Consequently, the two linear programs coincide exactly when $\vartheta(G_k)=\vartheta^-(G_k)$.

Now take $H$ to be the alternating forms graph on $m\times m$ alternating matrices over $\mathbb F_q$, with $m\ge2$ and $q$ any prime power. Join $X,Y$ in $H$ when $\operatorname{rank}(X-Y)=2$. Put $D=\lfloor m/2\rfloor$, $b=q^2$, and $C=q^{m(m-1)/(2D)}$. Fix $1\le d\le D$ and let $G=G_{d-1}$. Thus $X,Y$ are confusable precisely when $X\ne Y$ and $\operatorname{rank}(X-Y)<2d$. Then
$$
\vartheta(G)=\vartheta^{-}(G)=C^{D-d+1}.
\tag{2}
$$
In (1), an optimal polynomial has exactly the $d-1$ smallest eigenvalues as roots. For example, the graph radius $k=4$ gives the bound $\alpha_4(H)\le C^{D-4}$ when $D\ge5$, the case singled out by Abiad–Alfarano–Ravagnani. In particular, for every $t\ge1$,
$$
q^{\,t m(m-2d+1)/2}\ \le\
\alpha(G^{\boxtimes t})\ \le\
\alpha_*(G^{\boxtimes t})\ \le\
C^{\,t(D-d+1)}.
\tag{3}
$$
Here $\alpha_*$ is the entanglement-assisted zero-error message count. For odd $m$ or $d=1$, the endpoints agree and the classical and entanglement-assisted capacities both equal the one-shot independence number. All formulas use nonlogarithmic capacity. For even $m$ and $d>1$ the two displayed budgets differ by $q^{t(d-1)}$. When $q$ is even and $d=D$, the known Kerdock construction attains the upper endpoint, giving equality of both message counts with that endpoint.

## Exact reduction to the ratio linear program

Write $N=|V(H)|$, $A$ for the adjacency matrix of $H$, $A_i$ for the distance-$i$ matrix, and $J$ for the $N\times N$ all-ones matrix. The Bose–Mesner algebra $\mathcal A$ has bases $\{A_i:0\le i\le D\}$ and $\{E_j:0\le j\le D\}$, where $E_j$ is the orthogonal projection onto the $\lambda_j$-eigenspace of $A$, of rank $m_j$. The three-term distance-regular recurrence shows $A_i=p_i(A)$ with $\deg p_i=i$. It follows that the span of $A_0,\ldots,A_k$ consists exactly of the matrices $p(A)$ with $\deg p\le k$.

Use the dual semidefinite formulation of $\vartheta(G_k)$. Minimize $s$ over real symmetric matrices $M$ with $M_{xx}=s$, $M_{xy}=0$ at distinct nonedges of $G_k$, and $M\succeq J$. This is the dual of the primal with trace one, positive semidefinite matrix and zeros on edges. Strict dual feasibility follows from $M=(N+1)I$. Orthogonally project $M$ onto $\mathcal A$ in the trace inner product. In the $A_i$ basis, the projection averages entries at each distance, so it preserves the diagonal and all specified zeros. In the $E_j$ basis it sends $X$ to $\sum_j \operatorname{tr}(E_jX)E_j/m_j$. It therefore preserves positive semidefiniteness, and fixes $J=NE_0$. We may consequently assume $M=p(A)$ with degree at most $k$.

On the principal eigenspace $M\succeq J$ is $p(\lambda_0)\ge N$. On all other eigenspaces it is $p(\lambda_j)\ge0$. If $p(\lambda_0)>N$, scaling $p$ by $N/p(\lambda_0)$ preserves feasibility and decreases the positive diagonal value. Thus $f=p/N$ has $f(\lambda_0)=1$, and the objective is $s=\operatorname{tr}(p(A))/N=\sum_j m_j f(\lambda_j)$. This proves (1), including $k=0$ and $k=D$.

Schrijver's $\vartheta^-$ adds entrywise nonnegativity to the theta primal. The same projection preserves this constraint, trace, edge zeros, and the objective $\langle J,X\rangle$. Write a projected primal matrix as $X=N^{-1}\sum_i (u_i/v_i)A_i$, where $v_i>0$ is the row sum of $A_i$. The resulting constraints are $u_0=1$, $u_1=\cdots=u_k=0$ and $u_i\ge0$. The eigenvalue inequalities are $\sum_i u_i Q_j(i)\ge0$: if $P_i(j)$ is the $A_i$ eigenvalue on $E_j$, then $Q_j(i)=m_jP_i(j)/v_i$, by taking $\operatorname{tr}(A_i E_j)$ in the two bases. The objective is $\sum_i u_i$. This is Delsarte's primal. [Schrijver, exact association-scheme forms of theta and theta-minus](https://ir.cwi.nl/pub/9904/9904D.pdf) · [Abiad–Alfarano–Ravagnani, Sections 2.3 and 3.2](https://arxiv.org/pdf/2405.09254)

## Alternating forms

The graph distance in $H$ is $i=\operatorname{rank}(X-Y)/2$. Rank subadditivity gives the lower bound and the symplectic normal form of an alternating matrix decomposes a rank-$2i$ difference into $i$ rank-two summands. The scheme is self-dual. Its eigenvalues at the distance-one matrix, in rank-class order, and their multiplicities are
$$
\lambda_j=C \,[D-j]_b-[D]_b,\qquad
m_j={D\brack j}_b \prod_{a=0}^{j-1}(C-b^a),\qquad
[r]_b=\frac{b^r-1}{b-1}.
\tag{4}
$$
The eigenvalues follow from the $j=1$ case of the Gaussian moment identity in the alternating scheme. To see the multiplicity expression directly, the scheme is self-dual so $m_j$ is the number of rank-$2j$ alternating matrices. Choose a radical of dimension $m-2j$, then a nondegenerate alternating form on the $2j$-dimensional quotient. This gives ${m\brack 2j}_q|\mathrm{GL}_{2j}(q)|/|\mathrm{Sp}_{2j}(q)|$, which cancels to (4) by grouping the factors $q^{m-a}-1$ in pairs of odd and even exponents. [Delsarte–Goethals, 1975](https://doi.org/10.1016/0097-3165(75)90090-4) · [Schmidt, equations (2)–(3)](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Diskrete_Mathematik/Publications-schmidt/bilinear.pdf#page=4) · [Distance and eigenvalues, Abiad–Alfarano–Ravagnani §3](https://arxiv.org/pdf/2405.09254#page=4)

Let $k=d-1$ and put
$$
f(x)=\prod_{a=0}^{k-1}\frac{x-\lambda_{D-a}}{\lambda_0-\lambda_{D-a}} .
\tag{5}
$$
Its denominators are positive. At every eigenvalue it is either zero or nonnegative, because each root is one of the $k$ least eigenvalues. From (4), $f(\lambda_j)={D-j\brack k}_b/{D\brack k}_b$, including the zero cases. The Gaussian flag identity then gives
$$
\begin{aligned}
\sum_{j=0}^D m_jf(\lambda_j)
&=\sum_{j=0}^{D-k}{D-k\brack j}_b\prod_{a=0}^{j-1}(C-b^a)
=C^{D-k}.
\end{aligned}
$$
For the last equality, first take $C=b^s$ with $s\ge D-k$. Count linear maps $\mathbb F_b^{D-k}\to\mathbb F_b^s$ by the codimension $j$ of their kernel. Both sides are polynomials in $C$, so the equality holds at the alternating-form parameter $C=q^{m(m-1)/(2D)}$ as well.

Schmidt and Weiß prove the matching value $C^{D-d+1}$ of Delsarte's linear program in Theorem 3.1(4), equation (17). Their notation $cb^n$ is $C$ here. Equation (1) and the Delsarte identification now give (2) and optimality in (5). Alternatively, the matrix obtained from the singleton polynomial in their Proposition 6.1 is positive semidefinite with zeros at all nonedges by their calculation, and is a theta dual certificate after normalization. The normalized polynomial in (5) gives a direct expression in the ordinary adjacency eigenvalues. [Schmidt–Weiß, Theorem 3.1 and Propositions 6.1 and 7.1](https://arxiv.org/html/2508.12806v2#S3)

## Zero error, with and without entanglement

Write $B=f(A)$. It is positive semidefinite, has each row sum one, and has each diagonal entry $s=C^{D-k}/N$. A Gram factorization $B/s=(\langle u_x,u_y\rangle)$ gives unit vectors with zero inner product at distinct nonedges of the confusability graph $G$, namely differences of rank at least $2d$. The normalized sum of the $u_x$ is a unit handle $h$ with $\lvert\langle h,u_x\rangle\rvert^2=1/(Ns)=1/C^{D-k}$ for every $x$. Tensoring the representation gives the same property with overlap $C^{-t(D-k)}$ for the strong power. This bounds classical messages by Bessel's inequality. Lovász theta also upper bounds the entanglement-assisted one-shot message count and is multiplicative under strong products, giving the last inequality of (3). Santonastaso's Proposition 5.3 gives an $\mathbb F_q$-linear one-shot code of size $q^{m(m-2d+1)/2}$. Its products give the first inequality. When $m=2D+1$, the exponent $m(m-2d+1)/2$ equals $m(D-d+1)$, giving equality. When $d=1$, the graph has no edges so again equality holds. In the even-$q$, even-$m$ case at $d=D$, the classical Kerdock construction supplies $q^{m-1}=C$ alternating forms with every distinct pair having nonsingular difference. Products therefore attain the upper endpoint at every length. [Classical Kerdock-set result recalled by the 1976 paper](https://www.sciencedirect.com/science/article/abs/pii/0097316576900315) [Beigi, entanglement-assisted theta bound](https://doi.org/10.1103/PhysRevA.82.010303) · [Santonastaso, Proposition 5.3](https://arxiv.org/pdf/2611.22622#page=19)


## An unbounded exact gain from pairing a channel with its complement

Take $m\ge5$ odd, $d=2$, and $N=|V(H)|$. Then
$$
\alpha(G)=N/q^m,\qquad
\alpha(\overline G)=q^{m-1},\qquad
\alpha(G\boxtimes\overline G)=N.
\tag{6}
$$
Thus the joint one-shot code is exactly $q$ times as large as the product of the best separate one-shot codes, over every finite field. More generally, for all integers $r\ge s\ge0$,
$$
\alpha(G^{\boxtimes r}\boxtimes\overline G^{\boxtimes s})
=\alpha_*(G^{\boxtimes r}\boxtimes\overline G^{\boxtimes s})
=N^s(N/q^m)^{r-s}.
\tag{7}
$$
The first equality of (6) is (3). To prove the second, translate a clique of $G$ to contain the zero form. Identify alternating matrices with elements of $\bigwedge^2\mathbb F_q^m$, taking the coefficients of $e_i\wedge e_j$ for $i<j$ as the upper-triangular matrix entries. A nonzero element has rank two exactly when it is a decomposable bivector $u\wedge v$, in which case its support is the plane $\langle u,v\rangle$. Two distinct support planes of rank-two forms in the clique must meet in a line. If they were disjoint, a basis of their direct sum would put the difference of the forms into two nondegenerate alternating $2\times2$ blocks of total rank four. This argument works in characteristic two.

A family of pairwise intersecting planes either has a common line or is contained in a single three-dimensional space. To prove this, pick two distinct planes $U,V$ of the family and put $L=U\cap V$, $W=U+V$. Any family member $T$ missing $L$ meets $U$ and $V$ in distinct lines and hence lies in $W$. If there is such a $T$, every member containing $L$ also lies in $W$, since one outside $W$ would intersect $W$ in $L$ and would miss $T$. The cases of an empty family or a single support plane trivially satisfy the common-line bound. In the common-line case, fix a generator $u$ of that line. All the clique forms lie in $u\wedge\mathbb F_q^m$, which has dimension $m-1$. In the three-dimensional case they lie in $\bigwedge^2W$, of dimension three. Both bounds are at most $q^{m-1}$. The first subspace itself is a clique of this size because every nonzero difference in it is decomposable. This proves the second equality of (6).

The diagonal $\{(X,X):X\in V(G)\}$ is an independent set in $G\boxtimes\overline G$, because each pair of distinct labels is nonadjacent in one of the factors. The graph $G$ is vertex-transitive by translations, so the vertex-transitive Lovász identity gives $\vartheta(G)\vartheta(\overline G)=N$. Multiplicativity and the entanglement-assisted upper bound show that the diagonal code is optimal. For (7), take $s$ copies of the diagonal code and $r-s$ copies of an optimal one-shot code for $G$. Multiplicativity gives the same upper bound, also with entanglement. The gain in (6) compares one-shot codes. Equation (7) allows arbitrary repetitions of those pairings with at least as many copies of $G$ as of $\overline G$. [Lovász, vertex-transitive identity and multiplicativity](https://doi.org/10.1109/TIT.1979.1055985)

## A case where the two linear programs differ

For the Johnson graph $J(6,3)$ and $k=1$, the ratio program gives 5 whereas the Delsarte program gives 4. Indeed, $J(6,3)$ has 20 vertices, valency 9 and least eigenvalue $-3$. Every feasible affine $f$ has $f(x)=1+a(x-9)$ and $a\le 1/12$ by evaluation at $-3$. The optimal trace is $20-180/12=5$. For Delsarte, the three distance matrices have valencies $9,9,1$, and their eigenvalues on the three nonprincipal eigenspaces are $(3,-3,-1)$, $(-1,-1,1)$, and $(-3,3,-1)$, respectively with entries listed in distance order. Thus $u_2,u_3\ge0$ and the first eigenspace inequality $1-u_2/3-u_3\ge0$ give $1+u_2+u_3\le4$. The choice $(u_2,u_3)=(3,0)$ satisfies all three inequalities. For a direct verification of the spectrum, multiplying the distance matrices by adjacency gives the rows $(0,1,0,0)$, $(9,4,4,0)$, $(0,4,4,9)$, and $(0,0,1,0)$ in the basis $(A_0,A_1,A_2,A_3)$, by counting single-element replacements of triples. The four listed spectral rows, including the valencies, satisfy the resulting recurrence and have distinct adjacency eigenvalues. Fiol compares the two bounds on a larger Johnson graph and also observes strict inequality. [Fiol, §5.2](https://upcommons.upc.edu/server/api/core/bitstreams/5f65d446-d6c9-45c5-817a-4e5966d12923/content#page=15)

## Comparison with prior work

Schrijver already gives the exact reductions of both theta programs to linear programs in a symmetric association scheme. Fiol's Proposition 4.2 proves the minor-polynomial upper bound on Shannon capacity and numerically compares it with Delsarte's bound. Abiad–Dalfó–Fiol study further Shannon bounds for graph powers. Gao–Ma–Pikhurko prove $\vartheta(G_k)$ is at most the ratio bound for regular graphs. Equation (1) supplies the reverse inequality under distance-regularity by projecting the exact theta dual. Abiad–Alfarano–Ravagnani explicitly leave the all-distance equality of the ratio and Delsarte programs for alternating forms as a question in Section 5. Equations (1)–(5) answer it and give the specific optimal polynomial. Schmidt–Weiß already determine the exact Delsarte value, and their Gaussian dual yields the theta upper bound by the usual semidefinite identification. The added ingredients here are the general ratio/SDP identity, the explicit roots for the alternating-form ratio polynomial, and the combined classical and entanglement-assisted strong-power statements, including the exact gain $q$ for the pair of rank-two companion channels. [Fiol, §§4.1 and 5](https://upcommons.upc.edu/server/api/core/bitstreams/5f65d446-d6c9-45c5-817a-4e5966d12923/content#page=13) · [Abiad–Dalfó–Fiol](https://arxiv.org/abs/2510.16151) · [Gao–Ma–Pikhurko, Theorem 3](https://arxiv.org/html/2606.01761v1) · [Abiad–Alfarano–Ravagnani, Section 5](https://arxiv.org/pdf/2405.09254#page=14)
