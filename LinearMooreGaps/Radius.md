# Linear Moore gaps for diameter five and girth eleven

Write
$$
 M(d,k)=1+d\sum_{j=0}^{k-1}(d-1)^j.
$$

**Theorem.** There are absolute constants $\kappa>0$ and $d_0$ with the following properties for every integer $d\ge d_0$ and every nonempty finite simple undirected graph on $n$ vertices.

* Maximum degree at most $d$ and diameter at most five imply $n\le M(d,5)-\kappa d$.
* Minimum degree at least $d$ and girth at least eleven imply $n\ge M(d,5)+\kappa d$.

This improves the respective exponents $3/10$ and $3/5$ of [Garbe, Theorems 1.4 and 1.2](https://arxiv.org/abs/2611.26037). It gives an upper bound in [ProofAtlas 500](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The determination of the extremal order and constructions remains open here.

We follow Garbe's defect and excess matrix method and draw on two arguments of [OpenAI and Cinna Davis](https://itsdavis.com/) for [fixed-radius gaps](https://itsdavis.com/solved-conjectures/results/moore-fixed-radius/), namely [discriminants of spectral factors](https://itsdavis.com/solved-conjectures/results/moore-fixed-radius/proof/) and [moving repeat sequences](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/moore-fixed-radius/diameter-three/SEQUENCES.md). At radius five the endpoint weights are rational, so testing their rationality gives no contradiction. We combine two integral traces of each small factor to constrain the numbers of roots in the different clusters. For large factors we retain the second moment in the discriminant estimate, down to constant factors. In the diameter problem, moving twice from the middle edges of a family of paths supplies the required second moment bound.

## 1. Matrices

Suppose towards a contradiction that $d\to\infty$ with
$$
 f=|M(d,5)-n|=o(d)
$$
in one of the two settings. Counting nonbacktracking walks through length five gives the usual Moore bounds. In the diameter setting their endpoints cover the graph from each root. In the girth setting their endpoints are distinct. The graphs must be $d$-regular since a deviation at a root costs at least $1+(d-1)+\dots+(d-1)^4$ positions. In the diameter case they have girth at least nine. Otherwise choose two arcs of lengths at most four splitting a shortest cycle, then append to both walks each of the $d-2$ edges at the far end off the cycle. This gives at least $d-2$ duplicated endpoints.

Let $z=d-1$, let $A$ denote the adjacency matrix and $J$ the all-ones matrix. The polynomials
$$
 P_0=1,\quad P_1=X,\quad P_j=XP_{j-1}-zP_{j-2}
$$
give the walk matrix $P_j(A)-P_{j-2}(A)$ for nonbacktracking walks of length $j\ge2$. This follows at length two from $A^2-dI$ and at each subsequent length by subtracting extensions with a final reversal. The sum through length five is $F(A)$, where
$$
 F(X)=P_5(X)+P_4(X)
 =X^5+X^4-4zX^3-3zX^2+3z^2X+z^2 .
$$

Put $E=F(A)-J$ for diameter and $E=J-F(A)$ for girth. This is a nonnegative integral symmetric matrix commuting with $A$, with row sums $f$. We shall prove
$$
 s:=\frac1n\operatorname{tr}(E^2)=o(d)
 \tag{1}
$$
and derive a contradiction from integrality of the spectrum's defining polynomials. For girth we have (1) immediately since every entry of $E$ is zero or one and $s=f$.

## 2. Two moves in the diameter case

Here an ordered pair $u,v$ is called a repeat if $E_{uv}>0$. Its multiplicity $E_{uv}$ is the number of nonbacktracking walks of lengths zero to five between the endpoints in excess of one. Call an edge bad if it belongs to a cycle of length nine or ten. At any vertex at most $2f$ incident edges are bad. Indeed each gives a walk of length five starting with that edge to a repeat, and at most $2f$ walks go to repeats. A length-five nonbacktracking walk using a nonbad edge is the unique walk of lengths at most five without backtracking between its endpoints. Two different such walks would together contain a cycle of length at least nine, so, since they have total length at most ten, they must be internally disjoint arcs of that cycle. Indeed both walks are simple, and the symmetric difference of their edge sets is nonempty and decomposes into edge-disjoint cycles. There is room for exactly one cycle and no shared edge, hence no shared interior vertex either.

We claim
$$
 (d-18f-2)^2\operatorname{tr}(AE^3)\ \le\ n f^3 .
 \tag{2}
$$

Here are the transport details. Fix a repeat $u,v$ with $e=E_{uv}$. The block of $E$ on rows $p\sim u$ and columns $q\sim v$ has every row and column sum at least $e$, by $EA=AE$. Its total is
$$
 (AEA)_{uv}=(A^2E)_{uv}\le de+f
$$
since $A^2$ is at most one off the diagonal. Decrease entries nonnegatively until each row has sum $e$, then decrease columns above $e$ to $e$. The second operation costs at most $f$ since the original column sums were all at least $e$. Delete the rows and columns whose steps from $u,v$ are bad, and any column $q$ adjacent to a repeat of $u$ other than $v$. These cost at most $5f$ lines since any other repeat has at most one common neighbor with $v$.

Set deleted lines to zero and divide by $e$. The resulting matrix $K(u,v)$ has row and column sums at most one, total at least $d-6f$, and
$$
 e K(u,v)_{pq}\le E_{pq}.
$$
At a positive entry, given $u,q$ one recovers $v$ as the unique repeat of $u$ adjacent to $q$.

Give each sequence $v_0,v_1,v_2,v_3$ of consecutive repeats weight $\prod_i E_{v_{i-1}v_i}$. Move every vertex $v_i$ to a neighbor $p_i$, using the factor
$$
 \prod_{i=1}^3 K(v_{i-1},v_i)_{p_{i-1},p_i}.
$$
Even excluding one prescribed value at each end, the sum of these factors is at least $d-18f-2$. Indeed the product of the three matrices has row and column sums at most one. Starting from the identity, each multiplication on the right lowers the total by at most the sum of the next matrix's row deficits, at most $6f$. Excluding a row and a column loses at most two. Each positive term is again a sequence of repeats and its transferred weight is at most its own weight.

Start with $v_0\sim v_3$, excluding $p_0=v_3,p_3=v_0$. Move a second time from $p_i$ to $q_i$, excluding $q_0=v_0,q_3=v_3$, and multiply the transferred weights by the second set of factors. From the resulting sequence alone we recover the path
$$
 q_0,p_0,v_0,v_3,p_3,q_3 .
$$
It is nonbacktracking and uses nonbad edges. Starting with $p_0$ and the $q_i$ we recover all $p_i$, then recover all $v_i$ in the same way. Thus no positive terms from different histories reach the same sequence. The total weight of all sequences without endpoint restrictions is $nf^3$, proving (2).

For any ordered pair $x,y$, list its $m=m_{xy}$ length-five paths as
$$
 x,a_i,b_i,c_i,d_i,y .
$$
They have disjoint interiors by girth. For each ordered triple of distinct indices $i,j,k$, take the sequence
$$
 b_i,\ c_j,\ b_k,\ c_i .
$$
Its endpoints are adjacent and consecutive pairs are repeats, being opposite on ten-cycles. We recover $x$ as the midpoint of the unique length-four path from $b_i$ to $b_k$, and $y$ from $c_j,c_i$. The three original paths are determined by their distinct interior vertices at the indicated positions. Hence
$$
 \sum_{x,y}m_{xy}(m_{xy}-1)(m_{xy}-2)
 \le\operatorname{tr}(AE^3)
 \le \frac{nf^3}{(d-18f-2)^2}.
$$
Since there is at most one shorter walk, $E_{xy}\le m_{xy}$. Thus $E_{xy}^2\le 2E_{xy}+m_{xy}(m_{xy}-1)(m_{xy}-2)$, which proves (1).

## 3. Five clusters and their weights

For each eigenvalue $\lambda$ of $A$ on the orthogonal complement of the constant vector write $\mu=F(\lambda)$. We have
$$
 |\mu|\le f,\qquad \sum_\lambda\mu^2\le ns
 \tag{3}
$$
with multiplicities. Put
$$
 p(Y)=Y(Y^2-1)(Y^2-3),\qquad g(Y)=Y^4-3Y^2+1,\qquad t=z^{-1/2}.
$$
Then $z^{-5/2}F(\sqrt z Y)=p(Y)+t g(Y)$. The five simple roots $\alpha$ of $p$ continue to real roots $r_\alpha(t)$ for small real $t$. Put $\xi_\alpha=\sqrt z\,r_\alpha(t)$. Every $\lambda$ belongs to a cluster with
$$
 |\lambda-\xi_\alpha|\ll |\mu|z^{-2}.
 \tag{4}
$$
Indeed all factors other than the closest in $\prod_\alpha(\lambda-\xi_\alpha)$ have size $\gg\sqrt z$.

The expansion of each center is
$$
 \xi_\alpha=\alpha\sqrt z-c_\alpha+
 w_\alpha/\sqrt z+e_\alpha/z+O(z^{-3/2}),
 \qquad
 \begin{array}{c|ccc}
 \alpha& c_\alpha &w_\alpha&e_\alpha\\ \hline
 0&1/3&0&5/81\\
 \pm1&1/4&3\alpha/32&0\\
 \pm\sqrt3&1/12&\alpha/32&-5/162 .
 \end{array}
 \tag{5}
$$
For clarity, use the simple-root recursion of [GLn, theorem `seriesRoot`](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/HeightInequalities/Towers/TorusInequality/PowerSeriesRoot.lean), also used for coefficient recovery in *A determinant formula for the Tammes distance at every size*. Adding a term $u t^j$ to a trial root changes the degree-$j$ coefficient by $p'(\alpha)u$ for $j\ge1$. With derivatives evaluated at $\alpha$, the three equations giving (5) are
$$
 \begin{aligned}
 p'c&=g,\\
 p'w&=g'c-\tfrac12 p''c^2,\\
 p'e&=p''cw+\tfrac16 p'''c^3-g'w-\tfrac12 g''c^2.
 \end{aligned}
$$

Write $c=(c_\alpha)_\alpha$ and $P$ for the vector of proportions of the $n-1$ eigenvalues in the five clusters. We have
$$
 \|c\|^2=\frac14,\qquad P=c+O(z^{-1/2}).
 \tag{6}
$$
Indeed the first five moments of $A/\sqrt z$ at orders zero through four, normalized by $n$, are
$$
 1,\quad0,\quad d/z,\quad0,\quad d(2d-1)/z^2 .
$$
These follow by counting closed walks using girth at least nine. Removing the constant mode and renormalizing changes each by $O(d^{-3})$ since $n\sim d^5$. The vector $c$ gives moments $1,0,1,0,2$ on the five numbers $\alpha$. Equations (4)–(5) and invertibility of the fixed Vandermonde matrix give (6).

## 4. Rigidity of the small factors

Factor the monic integral polynomial $\det(XI-A)/(X-d)$ over the rationals. For a monic irreducible factor $Q$ of degree $D$, write $n_\alpha$ for its cluster counts and $v_Q=(n_\alpha/D)_\alpha$. Use distinct roots of $Q$ throughout this section.

**Lemma.** If $D\le(\log d)^2$ and all roots of $Q$ satisfy $|\mu|\le d^{3/4}$, then for all sufficiently large $d$,
$$
 2n_0=n_{\sqrt3}+n_{-\sqrt3},\qquad
 c\cdot v_Q=\frac14-\frac{n_0}{4D}.
 \tag{7}
$$

**Proof.** Put $a=n_1-n_{-1}$ and $b=n_{\sqrt3}-n_{-\sqrt3}$. The two numbers
$$
 S_1=\sum(\lambda+c_\alpha),\qquad
 S_2=\sum(\lambda^2-z\alpha^2-c_\alpha^2-2\alpha w_\alpha)
$$
are rational of bounded denominator, absolutely and independently of $Q,d$. Indeed the first two power sums of the roots are integers and the subtractions and additions use only rationals of fixed denominator.

By (4)–(5) each $\lambda$ has the expansion (5) with error $O(z^{-5/4})$. Thus
$$
 \begin{aligned}
 S_1&=U\sqrt z+W/\sqrt z+X/z+O(Dz^{-5/4}),\\
 U&=a+b\sqrt3,\qquad W=(3a+b\sqrt3)/32,\qquad X=\sum e_\alpha,\\
 S_2&=\sum\left[-2\alpha c_\alpha\sqrt z+
 (2\alpha e_\alpha-2c_\alpha w_\alpha)/\sqrt z\right]+O(D z^{-3/4}).
 \end{aligned}
$$
In particular the outer leading terms cancel in
$$
 L=-3(S_2+S_1/6)
 =a\sqrt z+\frac{3a/32+(5/27)b\sqrt3}{\sqrt z}
 +O(D z^{-3/4}).
$$
The coefficient of $b$ in the correction survives because $e_{\sqrt3}\ne0$. It follows that
$$
 L^2-a^2z-3a^2/16=(10/27)ab\sqrt3+O(D^2 z^{-1/4}).
$$
If $ab\ne0$, the difference between the left side and $(10/27)ab\sqrt3$ has magnitude $\gg D^{-2}$. In fact it is nonzero, its product with its quadratic conjugate has fixed bounded denominator, and the conjugate has size $O(D^2)$. This contradicts the stated error. Hence $ab=0$.

Now $U^2$ and $UW$ have fixed bounded denominators in $\mathbf Q$. If $U\ne0$, then
$$
 S_1^2-U^2z-2UW=2UX/\sqrt z+O(D^2 z^{-3/4}).
$$
The left side tends to zero, so must vanish. Since $|U|\ge1$ and $X$ has bounded denominator, this gives $X=0$. If $U=0$, then $a=b=W=0$ and $S_1=X/z+O(Dz^{-5/4})$ gives first $S_1=0$ and then $X=0$. By (5) this is precisely the asserted count relation. Substitution gives the second identity. $\square$

## 5. Large factors and the mean square

Assign weight $\omega_Q=D\,\operatorname{mult}(Q)/(n-1)$ to each factor. Thus
$$
 \sum_Q\omega_Q=1,\quad \sum_Q\omega_Q v_Q=P,\quad
 S_Q:=\frac1D\sum_{\lambda:\ Q(\lambda)=0}(1+\mu^2),\quad
 \sum_Q\omega_Q S_Q\le 1+\frac{ns}{n-1}=o(d).
 \tag{8}
$$
Call $Q$ large if $D>(\log d)^2$. The weight of small factors failing the hypothesis on $\mu$ in the lemma is $O((\log d)^2d^{-1/2})$ by (8), since for them $S_Q\ge d^{3/2}/(\log d)^2$.

For a large factor write
$$
 B_Q=\|v_Q\|^2-1/D .
$$
This is the number of ordered distinct pairs of its roots belonging to a common cluster divided by $D^2$, and is at least $1/6$ for large $d$. All root differences are $O(\sqrt z)$. For pairs within a cluster the root mean square of the differences is $O(z^{-2}\sqrt{S_Q})$ by (4), since each root occurs at most $2D$ times among at least $D^2/6$ pairs. The absolute discriminant is an integer at least one. Taking logarithms of its product over ordered distinct pairs, dividing by $D^2$ and using the root mean square bound on the geometric mean gives
$$
 0\le \tfrac12\log z-2 B_Q\log z
       +\tfrac12 B_Q\log(S_Q/z)+O(1).
 \tag{9}
$$
Indeed replacing a factor of scale $\sqrt z$ by one of scale $z^{-2}\sqrt{S_Q}$ costs $2\log z-\tfrac12\log(S_Q/z)$ in the logarithm.

Using $2c\cdot v_Q\le 1/4+\|v_Q\|^2$ and $D>(\log d)^2$, we obtain
$$
 4\log z\,(c\cdot v_Q-1/4)
 \le \tfrac12 B_Q\log(S_Q/z)+O(1).
 \tag{10}
$$
The left side averaged over **all** factors is $o(1)$ by (6). Over small factors its weighted sum is at most $o(1)$ by (7) and the exceptional weight estimate. Thus
$$
 \sum_{Q\ {\rm large}}\omega_Q B_Q\log(S_Q/z)\ge -O(1).
 \tag{11}
$$

The total weight of large factors is bounded below by a positive constant. Otherwise along a subsequence of vanishing large weight the small factors satisfying (7) would contribute $1/3+o(1)$ to $P_0$, so their penalty $n_0/(4D)$ in (7) would have weighted sum tending to $1/12$. This contradicts $c\cdot P\to1/4$. Consequently $H=\sum_{Q\ {\rm large}}\omega_Q B_Q$ is bounded below. By concavity of the logarithm the left side of (11) is at most
$$
 H\log\left(\frac{\sum_Q\omega_Q S_Q}{zH}\right),
$$
which tends to $-\infty$ by (8). This contradiction proves both assertions.
