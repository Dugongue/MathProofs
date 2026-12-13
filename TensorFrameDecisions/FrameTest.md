# Exact frame testing and enumeration with two full matrices

**Research draft for review.** Fix $k=\mathbb F_q$ and three distinguished $n$-spaces with independent changes of basis. Write $A(x)$ for the square matrix obtained by inserting a first-mode vector into a trilinear form. Given $A$, two square matrices $M_1,M_2$ and $w\in k^m$, ask for independent vectors $x_1,x_2,x_3$ and invertibles $P,Q$ satisfying
$$
   M_i=P A(x_i)Q^{-1}\quad(i=1,2),\qquad
   w=\Lambda(P A(x_3)Q^{-1}),                                   \tag{1}
$$
where $\Lambda$ is any fixed surjective linear map on matrices to $k^m$. This parametrizes the other two frame bases bijectively by transpose and inverse.

In the planted law $A$ is uniform and the ordered triple and two invertibles are sampled uniformly and independently of $A$. In the independent law all data $A,M_1,M_2,w$ are independent uniform. The observation with $m=3n$ consisting of three rows is the critical case in [Two matrices and three rows](../TensorRestrictionThresholds/ThreeRows.md).

**Theorem.** For every $\Lambda$ there is a deterministic polynomial-space algorithm correct on all inputs. Under **each** law the following bounds hold.

* Existence and recovery of one realizing frame take $q^{2n}\operatorname{poly}_q(n)$ time in mean.
* Full listing without repetition takes $\operatorname{poly}_q(n)(q^{2n}+\mathbb E Z)$ time in mean with write-only output, where $Z$ counts realizing frames. Uniformly in $\Lambda$,
$$
                          \mathbb E Z=O_q(1+q^{3n-m}).
$$

In particular the critical test and full recovery of all its possible frames take $q^{2n}\operatorname{poly}_q(n)$ mean time. A capped deterministic test with this **worst-case** cost has constant distinguishing advantage. The elementary exhaustive frame space has size $q^{2n^2+3n+O_q(1)}$. The improvement comes from streaming linear solution spaces with controlled mean size, including singular pencils. The exponent $2n$ is still too large for subexponential tensor comparison.

## 1. Algorithm

Loop over independent ordered $y_1,y_2$ in the first mode. Compute and stream a basis-parametrized enumeration of the entire linear space
$$
              P A(y_i)=M_i Q\quad(i=1,2)                          \tag{2}
$$
in the entries of $P,Q$. Skip singular solutions. Solve the remaining affine equations in $x_3$ in (1), using $x_i=y_i$ for $i=1,2$. At most $q^2$ possibilities per affine space fail the independence check. Thus when seeking one witness it suffices to try the first $q^2+1$ solutions or the whole space if smaller. Full listing pays polynomial overhead per output. Every realizing frame occurs exactly once.

It suffices to bound the expected **sum of cardinalities** of (2) by $O_q(n q^{2n})$. Charging singular solutions avoids any appeal to an algorithm for testing invertibility within a matrix space.

## 2. Type estimates

We detail some counts for arbitrary endomorphisms, including singular ones. Let $v_P(\lambda,i)$ count the Jordan blocks at $\lambda$ over an algebraic closure with size at least $i$. Write $s_P=\max v_P$, $D_P=\|v_P\|^2$ and $u_P$ for the invertible fraction of the commuting algebra. For $PX=XQ$ the solution dimension is $\langle v_P,v_Q\rangle$ by the minimum of each pair of block lengths. This applies over extensions without changing the rank of systems originally over $k$. The conjugacy class size of $P$ is at most $q^{n^2-D_P}/u_P$.

Over rational similarity types we need
$$
 \sum_{[P]}u_P^{-1}=O_q(q^n),\qquad
 \sum_{[P]:s_P=s}u_P^{-1}=O_q(q^{n-s}).                          \tag{3}
$$
For an irreducible of degree $e$ with partition of multiplicity $b$, the local factor of $u_P$ is the product over distinct lengths of $\prod_{i=1}^{l}(1-q^{-ei})$, where $l$ counts the blocks of that length. Indeed reduction modulo the irreducible gives a triangular block matrix on the cyclic summands ordered by length, with independent free diagonal blocks for equal lengths. Invertibility can be checked on this reduction by iterating surjectivity modulo successive powers. Thus the sum $w_e(b)$ of local reciprocal factors over the partitions is at most $\exp(O(\sqrt b))$ for $b\ge1$. There are at most $\sqrt{2b}$ distinct lengths, each costing at most four. The partition bound follows by evaluating $\prod_{i\ge1}(1-z^i)^{-1}$ at $z=\exp(-1/\sqrt b)$ and using $\sum_{j\ge1} j^{-1}(e^{j/\sqrt b}-1)^{-1}=O(\sqrt b)$.

The generating function of the first sum is the product over irreducibles of $\sum_{b\ge0}w_e(b)z^{eb}$. Each factor is bounded coefficientwise by
$$
 (1-z^e)^{-1}\left(1+(w_e(1)-1)z^e+\sum_{b\ge2}w_e(b)z^{eb}\right).
$$
The product of the initial factors is $(1-qz)^{-1}$ by unique factorization of monic polynomials. The remaining product is finite at $z=1/q$, since $w_e(1)-1=O(q^{-e})$ and there are at most $q^e$ irreducibles of degree $e$. This proves the first estimate.

For $s\ge2$, select an irreducible of degree $e$ with $s$ blocks and shorten all those blocks by one. This removes $es$ dimensions. Given the irreducible and $s$ the operation is reversible, and at most one distinct length disappears, changing the reciprocal factor by at most four. Thus the sum is at most $O_q(1)\sum_{e\le n/s}q^e q^{n-es}=O_q(q^{n-s})$. For $s=1$ use the first estimate. The same deletion at the specified eigenvalue zero gives a bound $O_q(q^{n-p})$ for the type sum with prescribed nullity $p$, including $p=0$.

## 3. Work on independent and planted data

Under independence, for fixed $P,Q$ of ranks $r,s$ a single equation $PX=YQ$ costs $n(r+s)-rs$ independent conditions on independent uniform matrices $X,Y$. The two image spaces have intersection of dimension $rs$. There are at most $4q^{2nr-r^2}$ matrices of rank $r$ by rank factorization. Consequently the expected size of (2) per candidate is bounded by
$$
                      16\sum_{r,s=0}^n q^{-(r-s)^2}=O_q(n).
$$

For planted data absorb the true $P,Q$ into the unknowns by invertible multiplications. Now $M_i=A(x_i)$. Condition on the true first frame and classify candidate pairs by the intersection of their span with $\langle x_1,x_2\rangle$. Disjoint spans give independent matrices as before.

**Two-dimensional intersection.** There are $O_q(1)$ candidates. With $X_1,X_2$ independent uniform matrices the equations have form $PX_i=\sum_j g_{ij}X_j Q$ with $g$ invertible. Triangularizing $g$ over an extension bounds the solution dimension in the two $X_i$ by $2\sqrt{D_P D_Q}$ using the block formula on the two diagonal equations. The expected number of pairs $P,Q$ is at most
$$
     \sum_{[P],[Q]}(u_Pu_Q)^{-1}q^{-D_P-D_Q+2\sqrt{D_P D_Q}}
                         =O_q(q^{2n})
$$
by (3).

**One-dimensional intersection.** There are $O_q(q^n)$ candidates by choosing the common line and a remaining vector. After invertible equation combinations, and choosing a basis of the true span beginning at the common vector, the equations are
$$
               PX=(\alpha X+\beta Z')Q,\qquad
               PY=(\gamma X+\delta Z')Q
$$
with $X,Y,Z'$ independent uniform and $\alpha\delta-\beta\gamma\ne0$.

If $\beta=0$, put $p=n-r$, $h=n-s$. The first equation has solution dimension at most $\sqrt{D_P D_Q}$ in $X$. The second costs $n^2-ph$ conditions on $Y,Z'$ for fixed $X$, if consistent. Including class sizes, the exponent in the sum over types is at most
$$
        -D_P-D_Q+\sqrt{D_P D_Q}+ph
           \le-\tfrac12(D_P-p^2+D_Q-h^2)
           \le-\tfrac12(2n-p-h).
$$
The last inequality uses the remaining mass after deleting the first column at eigenvalue zero. The fixed-nullity estimate of §2 gives total $O_q(\sum_{p,h}q^{(2n-p-h)/2})=O_q(q^n)$.

If $\beta\ne0$, put $e_P=\dim(\operatorname{im}P\cap\ker P)$ and similarly $e_Q$. Solvability in $Z'$ and then $Y$ requires
$$
                  X\ker Q\subseteq\ker P,\qquad
                  X\operatorname{im}Q\subseteq\operatorname{im}P .
$$
The second condition follows by substituting the first equation for $Z'Q$ modulo $\operatorname{im}P$. These conditions on $X$ together cost
$$
                 r(n-s)+(n-r)s-e_P e_Q
$$
equations, since the two spaces of linear tests are tensor products of the annihilators of the target spaces with the respective input spaces. Their intersection is the product of the intersections, by adapted bases. Solving for $Z'$ and $Y$ then costs $ns+nr$ equations. At fixed rank $r$ the kernel and image are independent uniform subspaces. The fraction with $e_P=e$ is at most $4q^{-e^2}$ by counting $e$-spaces in the image and bounding the probability of containment in the kernel. Therefore summing over ranks and overlaps costs at most a constant times
$$
             \sum_{r,s,e,f} q^{-(r-s)^2-e^2-f^2+ef}=O_q(n).
$$
Combining all cases gives $O_q(n q^{2n})$ expected streamed solutions to (2), as required for the stated polynomial overhead.

## 4. Expected number of outputs for arbitrary measurements

We first record a uniform orbit estimate that also handles third matrices of growing rank. Let $C$ have rank $j>0$. For two independent uniform matrices $X,Y$, let $b_j$ be the expected size of the simultaneous left-right stabilizer of $(X,Y,C)$. It depends only on $j$. We claim
$$
              b_1=O_q(n^2),\qquad b_j=O_q(1)\quad(2\le j\le n).  \tag{4}
$$
Replace $C$ by a uniform rank-$j$ matrix and use fixed invertible $P,Q$ for the stabilizer count. The constraints on $X,Y$ have probability $q^{-2n^2+2\langle v_P,v_Q\rangle}$. Including class sizes gives at most $(u_Pu_Q)^{-1}$ since the remaining exponent is $-\|v_P-v_Q\|^2$. Put $d=n-s_P$ and $e=n-s_Q$.

Write $C=UV$ with independent uniform full-rank rectangular matrices through a $j$-space. There is equality $PC=CQ$ precisely if $PU=US$ and $SV=VQ$ for some invertible $S$ on that space. For each fixed $S$ the first equation has probability at most $4q^{-jd}$ and the second at most $4q^{-je}$ by the block formula and conditioning on full rank. For $j=1,2$ union over at most $q^{j^2}$ choices. The weighted sum over $d,e$ using (3) is
$$
                  O_q\left(\sum_{d,e<n}q^{(1-j)(d+e)}\right)
$$
as claimed. For $j\ge3$ avoid this union. Conditional on $U$ the first equation determines $S$ if it exists, leaving probability at most $4q^{-je}$ from $V$. Conditioning instead on $V$ gives $4q^{-jd}$. Thus the sum is bounded by
$$
              O_q\left(\sum_{d,e<n}q^{d+e-j\max(d,e)}\right)=O_q(1).
$$
This proves (4).

Let $Z$ count frames in (1). Under independence
$$
           \mathbb E_{\rm ind}Z=
   \frac{(q^n-1)(q^n-q)(q^n-q^2)\,|\mathrm{GL}_n(k)|^2}{q^{2n^2+m}}
            \le q^{3n-m}.
$$
For an ordered frame choice let $R$ be the associated linear observation map in (1), and similarly $S$ for a second frame. Average over independent uniform frame choices. By rank-nullity,
$$
  \Pr_A[RA=SA]=q^{-2n^2-m}\sum_T {\bf1}\{R^*T=S^*T\},
$$
where the frames on the left are fixed and $T$ ranges over observation frequencies. Each adjoint gives a uniform translate of the frequency under the ambient tensor group when the frame is random. Identify $T$ with a matrix triple supported in the first three label directions, its third matrix in the $m$-space $\operatorname{im}\Lambda^*$. Thus
$$
          \mathbb E_{\rm plant}Z
       =\mathbb E_{\rm ind} Z\sum_T |\mathcal O(T)|^{-1},           \tag{5}
$$
using its ambient orbit $\mathcal O(T)$.

The zero frequency contributes one. First support dimensions one and two give $q^{-n+o(n)}$ in total by [Three rows, §3](../TensorRestrictionThresholds/ThreeRows.md), whose estimate for these dimensions already ignores the restrictions on the entries. For first support dimension three, moving that support contributes a factor at most $q^{-3(n-3)}$ to the reciprocal orbit size. For each fixed nonzero third frequency matrix of rank $j$, summing the reciprocal **matrix triple** orbit sizes over all first two frequency matrices gives exactly
$$
                         \frac{q^{2n^2}}{|\mathrm{GL}_n(k)|^2}\, b_j
$$
by orbit-stabilizer. Allowing all first two matrices only increases the sum. There are at most $q^{2n}$ rank-one matrices and at most $q^m$ other allowed matrices. Thus the sum in (5) is at most
$$
                 1+q^{-n+o(n)}+O_q(q^{m-3n}).
$$
Multiplying by $\mathbb E_{\rm ind}Z$ proves the stated bound on $\mathbb E_{\rm plant}Z$.

**Competing label spans.** In the planted law let $Z_{\rm diff}$ count frames giving the same observation but with a different first-mode three-space. Then
$$
 \mathbb E_{\rm plant}Z_{\rm diff}
       \le \mathbb E_{\rm ind}Z\,(1+q^{-n+o(n)}) .
$$
Indeed insert the indicator that the first spans differ before averaging the rank-nullity identity. Every frequency of first support dimension three vanishes from the sum. Its two images would have first supports equal to the respective three-spaces, ruling out equality. For the remaining terms drop the indicator and use the same low-support estimate. In particular at $m=4n$ the chance of even one incorrect span is at most $q^{-n}(1+q^{-n+o(n)})$.

**Testing.** The density of the planted law relative to independence is $Z/\mathbb E_{\rm ind}Z$, since all frames have equal prior weight. Consequently the sum in (5) is the independent second moment of the density. By Cauchy–Schwarz the total variation distance is at most
$$
                  q^{-n/2+o(n)}+O_q(q^{(m-3n)/2}).
$$
This proves the same measurement threshold for **every** linear surjection on the third slice. For $m=3n$, membership holds surely under planting and with probability at most $1/q^2$ independently by dividing the independent expected count by the free scalar multiplicity $(q-1)^2$ and retaining the displayed group orders. For $m>3n$ this upper bound decreases by a factor $q^{3n-m}$. To cap the test, stop after a sufficiently large constant times $nq^{2n}$ streamed linear solutions and reject on timeout. Markov's inequality in §3 makes the planted timeout probability at most $1/4$, so the gap for $m\ge3n$ is at least $3/4-1/q^2$. The enumeration overhead stays polynomial per candidate and per streamed solution. $\square$

**Scope.** The mean costs refer to the two specified laws, with arbitrary fixed linear measurements. No running-time assertion is made for a maximization over arbitrary auxiliary targets. Only the capped test has the stated worst-case bound, and a timeout can miss genuine embeddings. A test with cost $q^{o(n)}$ and gap $q^{-o(n)}$ at three rows would have much stronger consequences by the same-dimension recovery theorem in the cited study.
