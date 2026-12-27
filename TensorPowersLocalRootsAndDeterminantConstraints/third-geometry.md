# From input-dependent transporters to uniform actions

This note uses the finite-field width theorem in *Sharp finite-field width for enforcing determinant one by fixed tensors*, specifically its last section on input-dependent relations. We remove the requirement that auxiliary matrices be independent of the input. The replacement hypothesis concerns the degrees of their entries under composition. A separate example determines the sharp degree versus width tradeoff for uniform lifts on ordered frames.

## The variable-lift obstruction

Let $F=\mathbb F_q$ with $q>2$, $V=F^n$, $H=\mathrm{SL}(V)$, and $X\in V\otimes F^m$. Write $N=nm$. This includes an ordinary tensor with all but one mode grouped into the second factor. A system consists of named vertices of dimension at most $b$ and tensors $P_j(X)$ on these vertices and their duals, of arity at most $r\ge3$, with entries of total degree at most $h$. A vertex may be required to act by $g$ on $V$ or by the identity on a frozen space.

Suppose a group $E$ maps onto $H$, with image of $e$ denoted $g_e$. At every vertex $U$, suppose invertible maps $a_{e,U}(X)$ obey
$$
a_{ef,U}(X)=a_{e,U}(g_fX)a_{f,U}(X),\qquad
P_j(g_eX)=a_e(X)\cdot P_j(X).
$$
The maps meet all prescribed vertex requirements. Every entry of every $a_{e,U}$ is a polynomial function of degree at most $t$. Distinct elements above the same $g$ can have different lifts. For example, if for each $g,X$ there is a unique admissible tuple of matrices, the composition law is automatic with $E=H$.

**Theorem.** Put $u=h+rt$. For all sufficiently large $n$, if $u<n$ and
$$
\max\left\{n,\ b\binom{N+t}{t}\right\}
<\binom n{\lceil(n-u)/r\rceil},
$$
then for every $g\in\mathrm{GL}(V)$ and every $X$ there are admissible invertible maps taking the entire system at $X$ to the system at $gX$, meeting the same vertex requirements. In particular, this type of construction cannot distinguish a general linear twist from the special linear orbit whenever the two differ.

For fixed $r$, polynomially bounded $m,b$, and $t=o(n/\log n)$, the conclusion holds whenever $h\le (1-\epsilon)n$ for fixed $\epsilon>0$ and $n$ sufficiently large. Indeed the left side is subexponential by the elementary bound on the number of monomials, whereas the right side grows exponentially.

### Proof

At $U$ let $S_U$ be the span of the translates of constant sections $X\mapsto v\in U$ under
$$
(e\cdot s)(X)=a_{e,U}(g_e^{-1}X)s(g_e^{-1}X).
$$
The composition identity gives an ordinary linear representation of $E$ on this span. Define $R_U$ similarly using $U^*$ and the inverse transpose. Its degree bound is the same because $a_{e,U}(X)^{-1}=a_{e^{-1},U}(g_eX)$. All sections in either span have degree at most $t$, since the span is taken over translates of constants, including translates by every product in the group. Thus each dimension is at most $b\binom{N+t}t$. Both evaluations at each $X$ are surjective because the constant sections are present.

Replace the original data by the following tensors on these section spaces.

* Include the bilinear pairing $B_U(X)(s,z)=z(X)(s(X))$ on $S_U\times R_U$ for every $U$.
* For each $P_j(X)$, contract every ordinary leg at $U$ against a variable section in $R_U$ evaluated at $X$, and every dual leg against a section in $S_U$ evaluated at $X$. Record the resulting multilinear form.

The data have degrees at most $u$ and arities at most $r$. They admit **uniform** lifts of every $g_e$, namely the linear actions of $e$ on the section spaces. This follows by evaluating each translated section at $g_eX$, where its value is the original value transformed by the corresponding fiber map. For a prescribed vertex the section spaces consist only of constants, so its primal space retains exactly the prescribed action. Include a distinguished copy of $V$ with the natural action if necessary.

The uniform-lift theorem now yields linear transporters on the section spaces for every $g\in\mathrm{GL}(V)$, preserving the frozen primal vertices and acting by $g$ on the prescribed natural vertex. If several prescribed natural copies occur, identify them beforehand or include constant identity maps linking them.

The left and right radicals of $B_U(X)$ are precisely the respective evaluation kernels, by surjectivity of the two evaluations. Consequently the transporters descend to invertible maps on the fibers at $X$ and $gX$. Preservation of $B_U$ makes the two descended maps inverse transposes. Preservation of all contracted forms, together with surjectivity, then gives the original tensor transport equations. This proves the theorem.

The dimension bound may be replaced by the actual maximum of the two section dimensions over all vertices and $n$. Only degrees of the pairings and contracted forms are needed in the uniform step. The argument does not handle isolated low-degree choices whose products have unrestricted degree.

## Sharp uniform tradeoff for frames

Consider an ordered list $X=(x_1,\ldots,x_m)$ of vectors in $V$, with $m\ge n$. Keep the vectors as named unary tensors on $V$. Require that two resulting systems be isomorphic precisely when the lists are in the same $H$-orbit. Require uniform lifts of $H$ on all auxiliary vertices, independent of $X$. Measure the degree bound $h$ only on the additional data.

For $0\le h<n$, the exact minimum width for all sufficiently large $n$ is
$$
\binom n{\lceil(n-h)/r\rceil}.
$$
For $h\ge n$ it is $n$. Width counts the largest vertex, with no restriction on the number of relations.

Indeed, the lower bound for $h<n$ is the uniform-lift obstruction applied to the additional data alone. A full-rank frame and its twist by a matrix of determinant different from one are inequivalent under $H$. The unary tensors automatically transport by the prescribed matrix. Width is always at least $n$.

For the upper bound set $k=\lceil(n-h)/r\rceil$ when $h<n$. Use the exterior powers up to $k$, with ternary exterior multiplication maps forcing their actions as in the fixed-tensor construction. Partition $n-h$ into at most $r$ positive parts $b_1,\ldots,b_s$ at most $k$. For every increasing list $I=(i_1,\ldots,i_h)$ add the form
$$
(w_1,\ldots,w_s)\longmapsto
\mathrm{vol}(x_{i_1}\wedge\cdots\wedge x_{i_h}\wedge w_1\wedge\cdots\wedge w_s),
\qquad w_j\in\bigwedge^{b_j}V.
$$
For $h=0$ use the empty list. These forms have degree $h$ and transform under simultaneous transport of the arguments and vectors by the factor $\det g$. At full rank some form is nonzero, forcing the determinant to be one. At smaller rank any list transporter can be corrected to determinant one on a complement to the target span. Every determinant-one map lifts uniformly by exterior powers. For $h\ge n$ record the maximal minors as scalars, or as coefficients on a pinned line, with the same reasoning.

The frame construction concerns one moving mode and fixed vector labels. It does not give a reduction for tensors with freely mixing labels.
