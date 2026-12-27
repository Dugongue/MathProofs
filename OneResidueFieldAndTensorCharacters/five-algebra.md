# Recovering all three determinants from a two-mode compression

Let $k=\mathbb F_q$ have characteristic $p$. For a bilinear map $T:U\times V\to W$ put
$$
c(T)=\min_{T(X,Y)=0}(\operatorname{codim}_U X+\operatorname{codim}_V Y).
$$
This measures slice decompositions using the first two modes only. For three covariant modes one can choose any two by dualization.

**Theorem.** Given two tables $T,T'$ of matching formats, the full determinant coset of transporters $hT(u,v)=T'(fu,gv)$, including detection of emptiness, is recoverable deterministically in
$$
q^{O((1+c)^4)}\operatorname{poly}(N,p,\log q),
\qquad c=\min(c(T),c(T')),
$$
where $N$ is the table and format size. No compressing spaces or rank gap are required. In particular over a fixed field the bound is polynomial for $c=O((\log N)^{1/4})$. This is direct character recovery without an ordinary isomorphism oracle. It permits three unbounded concise modes. For instance $(s,x),(t,y)\mapsto(sy,tx)$ on $(k\oplus k^n)^2$ with output $k^n\oplus k^n$ has $c\le2$.

A slice decomposition in two modes vanishes on the product of the common kernels of its linear factors. Conversely choosing complements to $X,Y$ decomposes the table into slices on a basis of $U/X$ and then on a basis of $V/Y$. This explains the parameter. The key is to replace an unknown witness by a canonical, possibly larger compression and to retain **all** changes of complement.

## Finding intrinsic spaces

Suppose temporarily that $T(X,Y)=0$ with codimensions $a,b$. Put
$$
P=\operatorname{span}\{u\mid \operatorname{rank}T(u,-)\le b\},\qquad
Q=\{v:T(P,v)=0\}.
$$
Then $P\supset X$ and $Q$ has codimension at most $(a+1)b$. Indeed $T(X,-)$ kills $Y$ and at most $a$ further low-rank vectors suffice to complete $X$ to $P$. The same common-kernel bound holds for every space spanned by low-rank vectors, by containment in $P$.

To find $P$, process a basis of $U$, retaining representatives $r_i$ and low-rank residuals. For each new vector $u$ try every linear combination $r$ of the representatives. If some $u-r$ has rank at most $b$, retain it as a residual. Otherwise add $u$ as a representative. The representatives are independent modulo the unknown $X$, since membership in $X$ would have sufficed for acceptance. Thus there are at most $a$ representatives. The residual span $P_0$ has codimension at most $a$ and its common kernel $Q_0$ has codimension at most $(a+1)b$.

For each coset $u+P_0$, let $I=T(u,Q_0)$, constant on the coset. Discard the coset if $\dim I>b$. Otherwise the rank of $T(w,-)$ for $w$ in this coset equals $\dim I$ plus the rank of the induced map
$$
V/Q_0\longrightarrow W/I.
$$
To impose rank at most $b-\dim I$ on the induced map, enumerate subspaces of $V/Q_0$ of codimension at most $b-\dim I$ and require that they be killed. Each choice gives just affine linear equations on $w$. Taking the span of their affine solution sets over all cosets gives exactly $P$. In particular, a greedy choice alone need not be intrinsic, but the final answer is. There are at most $q^{O(a+((a+1)b)^2+1)}$ choices by enumeration of matrices.

If no witness is supplied, try $a,b$ by increasing sum, aborting a trial when the representative count or common-kernel bound fails. **Either** table may be used to begin a trial. Once one table succeeds, its intrinsic pair has the stated bounds. An arbitrary first success need not certify the guessed witness, so on the second table we use a larger threshold. If a first table succeeds, its intrinsic $P$ has codimension at most $a$ and annihilator of codimension at most $h=(a+1)b$. An isomorphic table must admit a compression of codimensions at most $a,h$. On the second table repeat the greedy step with **threshold $h$** and limits $a,(a+1)h$. Failure excludes isomorphism. Now recover the **original** rank-$b$ span on the second table by the coset step with this new $P_0,Q_0$. That step uses only the common kernel and the codimension bound on $P_0$, not the ranks of its generators. Enumerate the required kernels as kernels of matrices with $b-\dim I$ rows, allowing dependent rows. This costs at most $q^{b(a+1)h}$ per coset, within the claimed bound. The resulting $P,Q$ must have matching dimensions on the two sides or the tables are inequivalent. This rule terminates as soon as either first trial succeeds, at latest at the smaller parameter.

## Linearizing changes of complement

Use bases adapted to $P,Q$ and their counterparts. Enumerate the two invertible maps on the small quotients $U/P,V/Q$, of dimensions at most $a,h$. Absorb each choice by target basis changes, recording their determinants. For a fixed choice we are left with maps inducing identity on both quotients. Write $u_i,v_j$ for chosen quotient lifts and set
$$
A_j(x)=T(x,v_j),\quad B_i(y)=T(u_i,y),\quad C_{ij}=T(u_i,v_j)
$$
for $x\in P,y\in Q$. Use primes for the second table.

Consider a larger linear category of maps between such data. Objects have the same quotient labels. A map is a triple
$$
f=\begin{pmatrix}F&s\\0&\lambda I\end{pmatrix},\qquad
g=\begin{pmatrix}G&t\\0&\lambda I\end{pmatrix},\qquad H:W\to W'
$$
with a recorded common scalar $\lambda$, including when the quotient dimensions vanish. Require
$$
HA_j=A'_j F,\qquad HB_i=B'_i G,\qquad
HC_{ij}=\lambda C'_{ij}+B'_i t_j+A'_j s_i.
$$
All equations are linear. They are closed under composition because the new shear columns are $F's_i+\lambda s'_i$ and $G't_j+\lambda t'_j$. For $\lambda=1$ these equations are exactly the original transporter equations since $T'(P',Q')=0$. Invertible triples with nonzero scalar have inverses in the category, by dividing the entire morphism by its scalar and inverting an actual transporter.

## Determinants without a transporter oracle

Form the finite-dimensional algebra of two-by-two blocks of these morphisms between the two objects with multiplication by composition and addition. Its identity projections are $e,e'$ onto the two objects. This is a concrete matrix algebra by using the direct sum of the three mode spaces and one scalar line per object. Use the finite-field structure algorithm of Rónyai, as stated in [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf), for the radical and explicit matrix quotient maps in deterministic time polynomial in dimension, $p$ and $\log q$.

An isomorphism exists precisely when the two projections have equal ranks in each simple matrix quotient factor. Indeed mutual inverses necessitate equal ranks, and with equal ranks choose inverse maps between their images factor by factor. Lift the two maps to opposite corners by projecting arbitrary lifts. Both composites differ from corner identities by radical elements and hence are invertible there, proving that the lifts are isomorphisms. Dividing by the common scalar gives one genuine transporter.

All others at that quotient choice are obtained by composing with units of the source endomorphism algebra whose scalar is one. Decompose that algebra modulo its radical as $\prod_i M_{d_i}(E_i)$. For each of the three source mode modules and the scalar line, record the multiplicities $m_{ji}$ of the corresponding simple modules. These are found by filtering by successive radical powers and dividing the dimension of each central factor on each layer by $d_i[E_i:k]$. On these four modules the joint determinant of a unit is
$$
\left(\prod_i \operatorname{Nm}_{E_i/k}(\det g_i)^{m_{ji}}\right)_{j=1}^4
$$
where $g_i$ are its images. This follows from the filtration, and every tuple $g_i$ lifts to a unit by nilpotence. The scalar line selects exactly one factor with $d_i=[E_i:k]=1$. Fixing the scalar to one discards precisely that column. The remaining columns therefore give the full determinant subgroup by independent surjectivity of the finite-field norms. No primitive element is needed, since each column denotes the image of all field units under the indicated powers.

Compose with the recorded basis changes and take the union over successful quotient choices. This is exactly the desired coset because the intrinsic pair is respected by every transporter. A single coset description uses any representative together with all within-choice subgroups and the ratios of the representatives. Even direct enumeration of field units for the determinant test fits the bound. The quotient choices cost at most $q^{a^2+h^2}$, completing the proof.

In particular every determinant character test arising from the connected cube-zero star construction on a compressed input is resolved by the same result, including all seven ternary parity queries. No bound on the product rank or on the number of nonzero structure constants is needed. The parameter can be large on unrestricted tensors, so the argument gives no uniform polynomial bound there.
