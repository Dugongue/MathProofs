# Equivariant log-concavity for two-row representations and matching quotients

We address [Hai Zhu, *Plethysm and orbit harmonics*, Conjecture 4.2](https://arxiv.org/pdf/2602.12623#page=20). Write $A_d$ and $B_d$ for the degree-$d$ components of the quotients by $I(n)$ and $J(n)$, respectively, at a fixed positive integer $n$. By [Zhu, Theorems 3.14 and 3.15](https://arxiv.org/pdf/2602.12623#page=15),
$$
A_d=\bigoplus_{\mu\vdash 2d,\ \mu\text{ even},\ \mu_1\le n-2d} S^{(n-2d,\mu)},
\qquad B_d=S^{(n-2d,2d)}.
$$
Here the Specht modules are complex, even means every part is even, the empty partition has first part zero, and the second expression is zero if $4d>n$. All tensor products of symmetric group modules in an inequality have the diagonal action. Write $U\le V$ for existence of an equivariant injection, equivalently nonnegativity of the multiplicities in $[V]-[U]$.

**Theorem.** For $1\le i\le j$,

1. $B_{i-1}\otimes B_{j+1}\le B_i\otimes B_j$ for all $n$.
2. $A_{i-1}\otimes A_{j+1}\le A_i\otimes A_j$ if $i=1$ or $n\ge 3i+4j-1$.

In particular this proves the full $J(n)$ assertion and the $I(n)$ assertion at every interior degree $d$ with $n\ge 7d-1$, as well as degree one for all $n$. The $I(n)$ result leaves a range of higher degrees open.

## 1. A positive difference formula for ordinary two-row Kronecker products

Put $T_p=S^{(n-p,p)}$ for $0\le p\le\lfloor n/2\rfloor$. For the symplectic group $\mathrm{Sp}_4$ on $V=\mathbb C^4$, put
$$
M_{a,b}=\operatorname{Hom}_{\mathrm{Sp}_4}(L_{a,b},V^{\otimes n})\quad(a\ge b\ge0),
$$
where $L_{a,b}$ has highest weight $(a,b)$ in partition coordinates. The symmetric group permutes the tensor positions.

For $1\le p\le q$ and $q+1\le\lfloor n/2\rfloor$, define $r=n-p-q$ and $s=q-p$. Then
$$
[T_p\otimes T_q]-[T_{p-1}\otimes T_{q+1}]
=\sum_{k=0}^{p}[M_{r+2k,s}].
\tag{1}
$$
Thus the inward comparison holds even when the second rows change by one. For context, [Tao Gui, Theorem 5.4](https://arxiv.org/pdf/2210.14668#page=8) proves inward inequalities for reduced Kronecker coefficients with one-part inputs. Formula (1) concerns ordinary coefficients for every admissible $n$.

Consider the character $F(u,v)$ of $V^{\otimes n}$ on the diagonal torus with entries $u,v,v^{-1},u^{-1}$, with coefficients in the representation ring of $S_n$. That is, the coefficient of a weight is its weight space as an $S_n$-module. Substitute $u=xy$, $v=x/y$. This is the torus action on the tensor product of two two-dimensional spaces with respective weights $x,x^{-1}$ and $y,y^{-1}$. Regrouping the tensor positions and using Schur–Weyl duality gives
$$
F(xy,x/y)=\sum_{a,b=0}^{\lfloor n/2\rfloor}
[T_a\otimes T_b]\,\chi_{n-2a}(x)\chi_{n-2b}(y),
\qquad
\chi_m(x)=x^m+x^{m-2}+\cdots+x^{-m}.
$$
This uses only equality on the indicated tori. No containment of the tensor product group in the symplectic group is required.

Let $D=(1-u^{-1}v^{-1})(1-u^{-1}v)=(1-x^{-2})(1-y^{-2})$. Since $(1-x^{-2})\chi_m(x)=x^m-x^{-m-2}$, the coefficient of $u^rv^s$ in $DF$ is $[T_p\otimes T_q]$. Indeed this monomial gives $x^{n-2p}y^{n-2q}$, and the substitution is injective on Laurent monomials. The coefficient at $u^rv^{s+2}$ gives $[T_{p-1}\otimes T_{q+1}]$ by the same rule. Hence the left side of (1) is
$$
[u^rv^s]\,(1-v^{-2})DF.
$$

The full type $C_2$ Weyl denominator in negative-root form is $\Delta=(1-u^{-2})(1-v^{-2})D$. By the [symplectic Weyl character formula, §3.5, equation (3.28)](https://arxiv.org/pdf/1601.06536#page=14), $\Delta F$ is the sum over $a\ge b\ge0$ of $[M_{a,b}]$ times
$$
u^{-2}v^{-1}\left[
(u^{a+2}-u^{-a-2})(v^{b+1}-v^{-b-1})
-
(u^{b+1}-u^{-b-1})(v^{a+2}-v^{-a-2})
\right].
$$
Among dominant exponents $(c,e)$ with $c\ge e\ge0$, the only one in this bracket after the shift is $(a,b)$, with coefficient one. The swapped positive powers give $(b-1,a+1)$, outside that region. Dividing by $1-u^{-2}$ means summing coefficients at $(r+2k,s)$ for $k\ge0$, all dominant since $r\ge s\ge0$. Only $r+2k+s\le n$ can occur in the tensor power, giving exactly (1).

For the $B$ assertion, when the source is nonzero apply (1) successively with $(p,q)=(2i-1,2j+1)$ and $(2i,2j)$. This proves part 1.

## 2. A diagram identity with a finite value of $n$

For a set $R$ of $m$ slots define
$$
X_R=\mathbb C[\operatorname{Inj}(R,[n])],
$$
with commuting actions by relabeling slots and values. Define virtual modules $H_R$ recursively via
$$
X_R=\bigoplus_{C\subseteq R}H_C .
\tag{2}
$$
A sum indexed by subsets is transported by relabeling. For example, summing over $|C|=a$ means inducing from $\mathfrak S_a\times\mathfrak S_{m-a}$ with the trivial module on the complement. We use (2) for $m\le n$, with the empty slot set giving the trivial module.

For each $\lambda\vdash m$, the Frobenius characteristic on $\mathfrak S_n$ of the $S^\lambda$ multiplicity space of $\mathfrak S_R$ in $H_R$ is the Jacobi–Trudi determinant
$$
s_{(n-m,\lambda)}.
\tag{3}
$$
The displayed sequence may fail to be a partition. To see the identity, the corresponding multiplicity in $X_R$ has characteristic $h_{n-m}s_\lambda$ by the regular bimodule on bijections and induction on the values. Inverting (2) on the slot side uses the signed sign representations $(-1)^a\mathrm{sgn}_a$ on discarded slots, since $\sum_a h_a z^a$ and $\sum_a(-1)^a e_a z^a$ multiply to one. Pieri’s rule therefore gives
$$
\sum_{a=0}^m (-1)^a h_{n-m+a}s_{\lambda/(1^a)},
$$
which is the first-row expansion of (3). In particular, $H_R$ is genuine when $n\ge 2m$. Also the determinant in (3) vanishes if $n-m=\lambda_1-1$ because its first two rows coincide.

Let $R,B$ be red and blue slot sets, with $|R|+|B|\le n$. Denote by $\mathcal D(R,B,K)$ the partitions of $R\sqcup B\sqcup K$ into blocks of size two or three, each meeting each of the three sets at most once. Use $K=[k]$ as a separate set of labels. The following is an identity in the representation ring, with $\mathfrak S_n$ acting diagonally on the left.
$$
H_R\otimes H_B =
\bigoplus_{k=0}^{|R|+|B|}
\left(\mathbb C[\mathcal D(R,B,K)]\otimes H_K\right)^{\mathfrak S_K}.
\tag{4}
$$

Indeed, first use $X_R\otimes X_B$. Two injections give a partition of $R\sqcup B$ by equality of values. Each block meets each color at most once. The set of blocks is injected into $[n]$, so (2) expands this last module over subsets of distinguished blocks. Mark those blocks bijectively by $K$, adding one mark per distinguished block. Taking $\mathfrak S_K$-invariants removes the auxiliary ordering, since the choices of marking for a fixed distinguished subset form a free transitive $\mathfrak S_K$-set. The resulting diagrams are precisely the displayed diagrams with additional unmarked red or blue singletons allowed. Separating those singletons gives the sum of the right side of (4) over all subsets of the two slot sets. The left side summed in the same way gives $X_R\otimes X_B$ by (2). The subset expansions are triangular, proving (4).

## 3. Passing to matchings

The case $i=1$ of part 2 follows from the surjective multiplication $A_1\otimes A_j\to A_{j+1}$ and semisimplicity, since the algebra is generated in degree one. Assume henceforth $2\le i\le j$, $n\ge 3i+4j-1$, and put $D_0=i+j$. In particular $n\ge 4(j+1)$ and $n\ge 2D_0$.

For $m=2a$ choose a fixed pairing on the slots and let $G_a$ be its stabilizer. The permutation module on pairings consists of the Specht modules of even shape, each once, as in [Zhu, equation (3.4) at $q=1$](https://arxiv.org/pdf/2602.12623#page=9). Hence for $n\ge4a$ the $G_a$-invariants in $H_{[2a]}$ give precisely $A_a$ by (3) and Frobenius reciprocity.

For $a+b=D_0$, take $2a$ red and $2b$ blue slots and let $P_k(a,b)$ be the permutation module of $\mathfrak S_K$ on $G_a\times G_b$-orbits of diagrams in (4). For the two choices $(a,b)=(i,j),(i-1,j+1)$, taking invariants in (4) gives
$$
[A_a\otimes A_b]=\sum_{k=0}^{2D_0}
\left[\big(P_k(a,b)\otimes H_K\big)^{\mathfrak S_K}\right].
\tag{5}
$$
The terms are virtual at this stage.

The orbit description has a useful graphical form. Make each block a vertex, marking it by its label from $K$ if present. Draw an edge of the appropriate color for each slot pair. No loop occurs. A vertex has degree one or two, with both colors occurring at degree two. Every degree-one vertex is labeled, while a degree-two vertex may be labeled or unlabeled. Thus the graph is a disjoint union of alternating paths and even cycles, including a doubled edge as a cycle of length two. Conversely every such graph with all $k$ labels used once and with $a,b$ edges of the two colors gives a diagram orbit. Indeed assigning paired slots to the edges and their ends recovers a diagram, and all assignments differ by the pairing stabilizers. We take graph isomorphism preserving colors and individual labels.

## 4. Balancing the colored paths and bounding the first row

We prove that the difference
$$
Q_k=[P_k(i,j)]-[P_k(i-1,j+1)]
$$
is genuine, and each constituent $S^\lambda$ of $Q_k$ satisfies
$$
k+\lambda_1\le 4D_0-i.
\tag{6}
$$

Use the odd-path recoloring principle of [Shiyue Li, *Equivariant log-concavity of graph matchings*, §2.1](https://arxiv.org/pdf/2202.08828#page=3). Here the graph is a diagram orbit with some labels missing, and the first-row estimate will control the virtual terms in (5).

Forget colors on the odd-length paths only, retaining all other data. Each odd path has distinct labeled endpoints and is individually identifiable from them. A choice of majority color on that path determines its alternating coloring. For a fixed resulting object with $q$ odd paths, colorings with $i$ red edges correspond to $c$-subsets of those paths, where
$$
c=i-(D_0-q)/2\le q/2.
$$
For $i-1$ red edges one takes $(c-1)$-subsets. Negative ranks give empty sets. The stabilizer of the resulting object in $\mathfrak S_K$ acts on both fibers via its permutation action on the $q$ paths. In particular no graph automorphism fixing all labels identifies different choices.

For $c\ge0$, the difference of these two subset representations of $\mathfrak S_q$ is $S^{(q-c,c)}$ by Pieri’s rule, including the trivial representation for $c=0$. For $c<0$ both fibers are empty. Thus $Q_k$ is a direct sum, over object orbits with $c\ge0$, of the inductions from their stabilizers of the pulled-back $S^{(q-c,c)}$. This proves genuineness.

Let $h$ of the paths consist of a single edge, and put $\delta=2D_0-k$. We claim
$$
\delta\ \ge\ (D_0-q)/2+(q-h)=i-c+q-h.
\tag{7}
$$
Each path of $e$ edges contributes at least $e-1$ to the excess of twice the edge count over the number of labels, since it has $e+1$ vertices. For even $e$ this covers $e/2$. For odd $e$ it covers $(e-1)/2$ plus one if $e\ge3$. Each cycle contributes at least its number of edges and so covers half that number. Summing proves (7).

Suppose $S^\lambda$ occurs in the induced representation for this object and set $b=k-\lambda_1$. By the branching rule $S^\lambda$ has invariants under the symmetric group on a fixed set of $k-b$ labels. In the induced representation a nonzero invariant vector has a nonzero component over some relabeling of the object. That component must be invariant under every permutation of the $k-b$ labels stabilizing this relabeling. At least $h-b$ single-edge paths lie wholly among those labels. They can be freely permuted by permuting their pairs of labels, so the component in $S^{(q-c,c)}$ has invariants under the symmetric group permuting these paths. By branching, their number cannot exceed $q-c$. Hence
$$
b\ge h-q+c\ge i-\delta
$$
by (7). It follows that
$$
k+\lambda_1=2k-b\le 4D_0-i-\delta,
$$
which proves (6).

## 5. Specializing the difference

Subtract (5) for the two choices of edge counts. Every copy of $S^\lambda$ in $Q_k$ contributes the determinant $s_{(n-k,\lambda)}$ to the Frobenius characteristic of the difference by (3) and self-duality of Specht modules. Since $n\ge 4D_0-i-1$, inequality (6) gives $n-k\ge\lambda_1-1$. Thus each determinant is an ordinary Schur function or vanishes by coincident rows. All multiplicities in the difference are nonnegative, proving part 2.
