# The exact cost of unsatisfied clauses in determinants and branching programs

For a polynomial $F$, write $\mathrm{dc}(F)$ for the minimum size of an affine linear matrix with determinant $F$, and $\mathrm{sdc}$ for the symmetric version. Write $b(F)$ for the minimum number of internal vertices of an acyclic algebraic branching program with affine linear edge labels, evaluated by summing products over source-to-sink paths. Write $b_3$ for the homogeneous version with three successive edges per path, in three layers of edges. We count vertices, not edges.

**Theorem.** Given a CNF formula with $n\ge5$ clauses of three literal occurrences each, form a conflict edge between every two occurrences in different clauses carrying complementary literals. Let $m$ count these edges and let $h$ be the minimum number of unsatisfied clauses. There is an explicit squarefree homogeneous cubic $F$ with coefficients zero or one such that, putting $r=2n+8m+h$,
$$
                \mathrm{dc}(F)=1+r,\qquad
                b(F)=b_3(F)=r .
$$
These equalities hold over every field. If the characteristic differs from two, then $\mathrm{sdc}(F)=1+2r$. Over the complex numbers the same value $r$ holds for the border of the homogeneous three-layer branching program model. The argument does not identify unrestricted border determinantal complexity.

In particular each of the stated minimizations is NP-hard to approximate within some constant greater than one, even when each variable occurs in a bounded number of monomials. The objective values determine the entire optimum of the Boolean instance. The underlying geometry is the largest linear space on which the cubic and all first derivatives vanish.

## The cubic

Use one variable $x_i$ per occurrence. For each conflict edge $e=ij$ use a fresh scalar variable $s_e$ and seven private pairs $u_{ek},v_{ek}$. Put
$$
 F=\sum_{\text{clauses }C}\ \prod_{i\in C}x_i
       +\sum_{e=ij}s_e\left(x_i x_j+\sum_{k=1}^7 u_{ek}v_{ek}\right).
$$
An independent choice of one occurrence in each of some clauses, avoiding all conflicts, can be simultaneously satisfied. Conversely from a truth assignment choose one true occurrence in every satisfied clause. Thus the largest partial choice has size $n-h$.

## Largest singular linear space

The ambient dimension is $3n+15m$. We prove that every linear space $L$ on which the first derivatives vanish identically has dimension at most $n+7m-h$. One can extend scalars to an algebraic closure. All restrictions to subspaces are polynomial identities.

Call an edge active when $s_e$ is nonzero as a linear form on $L$. Let $a$ count these edges. Differentiating in the private variables shows that all fourteen private coordinates of an active edge vanish on $L$. Mark each clause meeting an active edge, and let $t\le 2a$ count the marked clauses. On every unmarked clause, derivatives in its occurrence variables force all pairwise products of its three coordinates to vanish. At most one is nonzero on $L$ by the integral domain property. Let $b$ count the unmarked clauses with none.

Project $L$ to the occurrence and $s$ coordinates. The image has dimension at most
$$
                        n+2t-b+a.
$$
For the kernel $K$ of this projection, each inactive edge contributes a private projection $K_e$ totally isotropic for $q_e=\sum_k u_{ek}v_{ek}$, by differentiating in $s_e$. The polar pairing is perfect, so $\dim K_e\le7$ even in characteristic two. If equality holds, every private projection of $L$ at $e$ lies in $K_e^\perp=K_e$. Indeed polarize $x_i x_j+q_e=0$ on $L$ against $K$. Thus $x_i x_j=0$ on $L$ in that case.

Let $c$ count the inactive edges with $\dim K_e<7$. Choose every surviving occurrence on unmarked clauses. The only conflicts are among those $c$ edges, so deleting at most $c$ choices leaves a consistent partial choice. Hence $h\le t+b+c$. Now
$$
 \dim L\le n+2t-b+a+7(m-a)-c
        \le n+7m-(t+b+c)\le n+7m-h,
$$
where $3t\le6a$ was used. Thus codimension is at least $r$.

For equality take a largest consistent partial choice. Put all occurrence variables except the chosen ones in a list, together with every $s_e$ and every $u_{ek}$. There are $r$ listed variables. Partition them into a left and a right list so each monomial contains one variable from each list. First split the two or three listed variables in each clause between both sides. For every edge at least one endpoint is listed. Put $s_e$ opposite any such endpoint and all seven $u_{ek}$ opposite $s_e$. This works simultaneously. Killing all listed variables gives the desired linear space. Writing the lists as columns $l,r_0$, we have
$$
                         F=l^{\mathsf T} B r_0
$$
for a matrix $B$ of linear forms, by choosing one pair for each monomial. This is also a homogeneous branching program with $r$ internal vertices.

## Why an affine determinant pays for the whole codimension

We give the argument to include all characteristics in the ordinary case. For related geometric lower bounds see [Alper, Bogart and Velasco](https://sites.math.washington.edu/~jarod/papers/determinantal-complexity.pdf), [Ju](https://arxiv.org/abs/2612.16495) and [Xu](https://hexagonmath.org/pdf/2612.04673v1).

In the full affine space the singular set of $F$ has codimension at least $n$. Fix all private and $s$ coordinates and use the top homogeneous parts of the occurrence derivatives in the occurrence variables alone. These are the three distinct pair products per clause. Their common affine zero set has dimension $n$ in $3n$ variables. Homogenizing the derivative equations of each fibre with one extra coordinate gives at infinity a set of dimension at most $n-1$. Every positive-dimensional affine component meets infinity in its projective closure with dimension one less. Thus each fibre has dimension at most $n$, giving even codimension at least $2n$.

Let $F=\det M$ for a size $d$ affine matrix. If $M(0)$ has corank at least two, the preimage of the corank-at-least-two locus contains zero and has codimension at most four by the dimension theorem, since the matrix locus has codimension four. It is singular for the polynomial by the cofactor derivative formula. This contradicts the preceding bound. Thus the corank is one. By constant row and column operations, up to a nonzero factor,
$$
                  M=\begin{pmatrix}I_{d-1}+A & u\\ v^{\mathsf T} & w\end{pmatrix}
$$
with $A,u,v,w$ linear homogeneous. The degree-one part gives $w=0$. Degree two gives $v^{\mathsf T}u=0$, and degree three gives $F$ proportional to $v^{\mathsf T}Au$ by expanding the Schur complement. The image of $x\mapsto (u(x),v(x))$ is totally isotropic for the split quadratic form $u\cdot v$, of nondegenerate polar pairing in every characteristic. Its dimension is at most $d-1$. The kernel is a singular linear space for $F$, so $d-1\ge r$.

For a symmetric representation use congruence over an algebraic closure in characteristic different from two to get $v=u$. The image of $u$ is then totally isotropic in dimension $d-1$ for the ordinary dot product, giving $d-1\ge 2r$.

## Constructions and gaps

Any acyclic branching program with $k$ internal vertices gives a determinant of size $k+1$. In topological order let $C$ be the strictly upper triangular internal adjacency matrix, $a^{\mathsf T},b$ the incoming and outgoing label vectors from the source and to the sink, and $w$ the direct label. Then
$$
       \det\begin{pmatrix} I-C & b\\-a^{\mathsf T}& w\end{pmatrix}
                    =w+a^{\mathsf T}(I-C)^{-1}b
$$
is the path sum. Together with the construction above this proves the ordinary equalities. For the symmetric upper bound write $F=z^{\mathsf T}Hz$ with $z$ the $r$ listed variables and $H$ symmetric linear homogeneous, by dividing the cross coefficients by two. Then
$$
        \det\begin{pmatrix}
              0&I&z\\ I&(-1)^r H&0\\ z^{\mathsf T}&0&0
             \end{pmatrix}=F .
$$
Indeed the leading block has determinant $(-1)^r$ and inverse with top left block $-(-1)^r H$.

For the homogeneous border assertion, killing all first and last edge labels of a three-layer program gives a singular space of codimension at most the internal vertex count, since each path contains two such factors. Having a singular space of at least a given dimension is closed by the projective Grassmannian incidence. This proves the same lower bound in the closure.

Finally apply the bounded-occurrence gap for MAX-3SAT-5 recalled in [Feige, Theorem 1](https://thibaut.horel.org/submodularity/papers/feige1998.pdf). It is NP-hard to distinguish $h=0$ from $h\ge\eta n$ for some absolute $\eta>0$. Then $m=O(n)$, every variable has bounded occurrence in the cubic, and all our affine formulas give a constant multiplicative gap. Taking a slightly smaller factor if necessary gives hardness under two-sided approximation. The construction writes the entire cubic in polynomial time.
