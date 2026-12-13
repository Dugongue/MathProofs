# Linear dependence on the hidden matrix width in the exponent

Let $k=\mathbb F_q$. Suppose the first-mode projection $G_T$ of the automorphism group of a trilinear form $T$ admits hidden coordinates $X=\mathrm{Mat}_{m\times b}(k)$ with $m>3b$ and
$$
 \{u\mapsto A u:A\in\mathrm{SL}_m(k)\}
       \le G_T \le
 \{u\mapsto A u B:A\in\mathrm{GL}_m(k),\ B\in\mathrm{GL}_b(k)\}.
 \tag{1}
$$

**Theorem.** In [Recovering a hidden matrix structure with tensor isomorphism queries](MatrixStructure.md) the work and query count can be improved to
$$
                      q^{O(b)}\operatorname{poly}(L).
$$
In particular the reduction is polynomial for $b=O(\log_q L)$. It remains deterministic and exact on every input. The bound applies if (1) holds in any one mode, without specifying coordinates, mode or width. The output consists of an actual transporter for every attainable determinant triple between the two input forms, using only ordinary three-tensor isomorphism decision on instances of polynomial length.

We give the changes to that proof. The main step recovers a hidden linear space of codimension up to $4b^2$ by counting incidences on spaces of dimension $O(b+\log_q n)$, where $n=mb$.

## A test on short lists

Retain the frame terminology of the linked paper. For a frame of matrices with jointly independent columns, let $M$ be their combined column span and $r=m-\dim M$. Write $\bar u$ for reduction into $k^m/M$, and $W_M=\{u\mid \bar u=0\}$. A vector extends the frame if $\bar u$ has rank $b$.

Use a trace list $\mathcal L$ with additive error at most $\epsilon=q^{-10b}/16$ on every affine subspace. Its length is $q^{O(b)}\operatorname{poly}(n)$. The majority extension test of the linked proof is unchanged, since the same union bound with this error still gives
$$
                \frac{q^b-1}{q-1}(q^{-r}+\epsilon)<1/2
                \qquad(r>b).
$$

For $2b<r\le4b$ the following test still decides whether a specified $u$ belongs to $W_M$. Ask if the frame stabilizer can send $z$ to $z'$ while fixing $u$, for every pair of list entries $z,z'$ extending the frame. As before, the answer is always yes for $u\in W_M$. If $u\notin W_M$, put $D=\operatorname{im}\bar u$, of dimension $1\le s\le b$. Choose a fixed nonzero $v\in D$. Some list entry $z$ extends the frame and satisfies $\bar z e_1=v$. Indeed the fraction satisfying the latter condition is at least $q^{-r}-\epsilon$ and the fraction satisfying it with $\bar z$ noninjective is at most
$$
             \frac{q^b-1}{q-1}(q^{-2r}+\epsilon).
$$
For a kernel witness $a$ outside $k e_1$, the two constraints $\bar z e_1=v,\ \bar z a=0$ have codimension $2r$.

There is also a list entry $z'$ with $\bar z'$ injective and image disjoint from $D$ apart from zero. The fraction failing this requirement is at most
$$
                \frac{q^b-1}{q-1}(q^{s-r}+\epsilon)<1
$$
by testing $\bar z'a\in D$ for each line $ka$. Thus the dimensions of intersection with $D$ distinguish the two extensions and give a negative answer.

## Extracting a high-codimension kernel

Assume $2b<r\le4b$. We have the nonextension oracle
$$
       F(z)=\mathbf 1[\bar z\text{ is noninjective}]
           =\mathbf 1\left[\bigcup_{j=1}^h \{L_j z=0\}\right],
       \quad h=\frac{q^b-1}{q-1},\qquad L_j z=\bar z a_j ,
$$
where the $a_j$ represent the lines in $k^b$. Each $L_j$ is onto the $r$-dimensional space $k^m/M$ and each pair $L_i,L_j$ for $i\ne j$ is jointly onto. Their common kernel is exactly $W_M$. None of the maps $L_j$ is given.

Use an extension field $E/k$ of smallest size above $2nq^{2(r+b)}$. Enumerate $\beta\in E$ and form the linear map
$$
       U(\alpha)=\big(\operatorname{Tr}_{E/k}(\alpha\beta^i)\big)_{0\le i<n}
                    \quad(\alpha\in E)
$$
in the input coordinates. For some choice all $L_j U$ remain surjective and all distinct pairs remain jointly surjective. Indeed their dual images before restriction, including pairwise sums of these images, contain together at most $h^2 q^{2r}$ elements, allowing a repeated index for single images. For each nonzero functional in that union the failure of restriction to be nonzero forces $\beta$ to be a root of a nonzero polynomial of degree below $n$, by trace nondegeneracy. The chosen size excludes simultaneous failure of all choices.

Fix a good choice for analysis. Write $p=q^{-r}$ and $\delta=\binom h2 p^2$. On every translate $x+U(\alpha)$ with $\alpha$ uniform, the indicator $F$ differs from the sum of the $h$ individual event indicators by a nonnegative overcount of mean at most $\delta$, by pairwise surjectivity. In particular
$$
             \delta < \frac{p}{2q(q-1)^2}\le \frac p4.
$$

For every nonzero $k$-linear functional $\lambda$ on $E$ and every $c\in k$ compute
$$
        \Pr_{\alpha}\big[F(x+U(\alpha))=1\ \big|\ \lambda(\alpha)=c\big].
$$
These probabilities require only integer counts. If $\lambda$ lies in no dual image of the $L_j U$, all individual event probabilities conditioned this way still equal $p$, so the union probability is at most $hp$. Otherwise there is a unique $j$ and unique nonzero functional $f$ with $\lambda=f L_j U$. That event has conditional probability $qp$ for $c=-f L_j x$, and zero at all other $c$. The remaining event probabilities are $p$. The conditional overcount is at most $q\delta$ because the conditioning event has probability $1/q$. Thus at the correct $c$ the union probability is at least
$$
                     hp+(q-1)p-q\delta>hp.
$$
All other values give probability below $hp$.

Taking $x=0$ identifies precisely the restricted nonzero functionals in the dual images, using the strict threshold $hp$. Taking $x$ successively through the input basis recovers the corresponding unrestricted functionals $f L_j$ from the exceptional values of $c$. Intersect their kernels to obtain $W_M$.

For arbitrary choices of $\beta$, reject inconsistent counts or ambiguity in this reconstruction. Require that the answer have codimension $rb$ and pass the preceding membership test on every vector of a basis of the answer. Under (1) these checks guarantee equality with $W_M$ and some choice succeeds. Consequently the first successful choice suffices for each call separately. All field enumerations here, including the functionals and all pairs of list entries, have size $q^{O(b)}\operatorname{poly}(n)$.

## Reconstructing the matrix coordinates

Starting with a full-rank $x$, stop frame extension when $2b<r\le3b$. If the frame has one member, the preceding procedure already gives $W_x$, the maps into its image. Otherwise delete one member other than $x$ at a time. The residual dimension then remains in the allowed interval $(2b,4b]$. Intersecting the recovered spaces gives $W_x$.

Use the same graph construction as in the linked paper. The list vectors $y$ extending $(x)$ still span $X$, by the earlier union bound with $r=m-b>2b$. In $W_x\oplus W_y$ the space $W_{x+u}$ for $u=yC\in W_y$ is the graph of $P_u$ given by $P_u(xD)=yCD$. Hence $P_y^{-1}P_u$ depends linearly on $u$. It suffices to compute these operators on a basis of $W_y$, together with $P_y$.

For the resulting left multiplication algebra on $W_x$ compute its explicit split matrix algebra isomorphism by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), deterministic in time polynomial in the dimensions, characteristic and $\log q$. Here there is one matrix factor over $k$ and zero radical. Take the preimage of the first diagonal unit as the rank-$b$ idempotent used in the linked proof. The remaining right matrix-unit construction is unchanged.

## Certifying the upper inclusion with ranks one and two

We can verify (1) at the source without testing all row spaces. As before, test for the left special linear group by prescribing elementary generators. For the upper inclusion it suffices to verify that no element of the projected group sends a rank-one matrix to a rank-two matrix. This takes $q^{O(b)}$ queries. Under the left special linear group, representatives for those two ranks can be taken with at most the first two rows nonzero, since $m>2$.

Here is the sufficiency proof. Identify $X$ with $k^m\otimes k^b$. For an arbitrary $g\in G_T$ and $i\ne j$, put
$$
                   N=g(E_{ij}\otimes I_b)g^{-1}.
$$
Then $N^2=0$, $\operatorname{rank}N=b$ and $I+N\in G_T$. If for some nonzero $s,v$ the image of $x=s\otimes v$ under $I+N$ lies outside $k^m\otimes v$, choose a functional $\ell$ on $k^m$ such that
$$
              w=(\ell\otimes I_b)(I+N)x
$$
is independent of $v$. Choose $a$ independent of $s$ with $\ell(a)=0$ and $N(a\otimes w)=0$. These impose at most $b+1$ linear constraints and $m>3b$. Now
$$
        (I-N)\big((I_m+a\ell)\otimes I_b\big)(I+N)
$$
belongs to $G_T$ by the verified lower inclusion and sends $x$ to $x+a\otimes w$, a matrix of rank two. This contradicts the tests.

It follows that each $b$-by-$b$ block of $N$ preserves every line of $k^b$, hence is scalar. Since off-diagonal units generate the matrix algebra, $g$ normalizes $\mathrm{Mat}_m(k)\otimes I_b$. This forces $g=A\otimes B$. Indeed the conjugated matrix units on the first factor are simultaneously standard in the basis obtained by applying the conjugated first-column units to a fixed nonzero vector in the image of the conjugated first diagonal unit. Removing this change of basis leaves a map commuting with all first-factor matrix units, necessarily $I_m\otimes B$. This proves the upper inclusion.

## Recovering all determinant triples

At the target verify the left special linear group as well. For each $a\in k^\times$ put $A_a=\operatorname{diag}(a,1,\ldots,1)$. Require a transporter with first mode $u\mapsto A_a u B$ for **variable** invertible $B$. This is an ordinary marked query. Attach a row-vector space with $m$ embeddings into the separate rows at the source, using the corresponding embeddings followed by left multiplication by $A_a$ at the target. The common auxiliary space map is right multiplication by $B$.

If no comparison succeeds, discard the coordinate trial. Otherwise we have at least one product-form transporter. Every transporter then has product form in these coordinates because any two differ by a source automorphism, for which the upper inclusion was verified. Conversely when (1) holds and the reconstruction succeeds at both ends, some comparison succeeds as the two recovered identifications are compatible up to row and column bases. As in the linked proof, normalizing the left factor via the target special linear group preserves all determinant triples.

Complete each successful comparison by pinning images of a basis of the row-vector space with at most $q^b$ choices per vector. In source self-comparisons with $A_1=I_m$, complete a representative for each feasible next image with the preceding basis vectors fixed. By the stabilizer chain these representatives generate the projected subgroup with first action $u\mapsto u B$. Two transporters for the same $a$ differ by an element of this subgroup on the first mode. Use the fixed-matrix lifts and the determinant image of the kernel fixing the first mode from [the special linear block algorithm](../TensorQuotientSearch/HiddenBlock.md) to finish.

Retain the increasing-width trials, dimension and consistency checks and unnormalized fallback in the linked proof. Every rejection or accepted comparison uses only the bounded searches described above. The source tests and the successful product comparison certify any early acceptance independently of the coordinate recovery assumptions. This proves the theorem. $\square$
