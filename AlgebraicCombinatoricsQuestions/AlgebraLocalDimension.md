# Local dimension at the natural solution of the Brent equations

Work over $\mathbb C$ with the **ordered factor matrices**, keeping their rescaling parameters. The natural point has one term for each index triple, so $r=mnp$. Assume $m,n\ge p\ge2$, permuting the three underlying spaces if necessary. Put

$$
e=r(m+n+p-1),\qquad
d=r(m+n)+p(p-1),\qquad
h=e-d=p(p-1)(mn-1).
$$

**Theorem.** If $p<\min(m,n)$, the local dimension at the natural point is exactly $d$. The unique local analytic irreducible component of dimension $d$ is smooth there and comes from independent choices of product bases along the smallest space. This leaves room for components of smaller dimension.

For all $m,n\ge p\ge2$, including ties for the smallest dimension, the local dimension $\ell$ satisfies

$$
d\le\ell\le d+
\frac{1+1/p}{\min(m,n)}\,h .
\tag{1}
$$

In particular in square format $(n,n,n)$ the dimension is $2n^4+O(n^3)$. We do not claim an exact dimension when the minimum is repeated.

These are local dimensions of the original systems. The Jacobian nullity there is $e$, so the exact excess of that upper bound for a unique smallest dimension is $h$. For context see [Li, Bao and Zhang on the natural algorithm and dimension bounds](https://arxiv.org/abs/2303.09754) and [Li, Zhang and Ke, Table 2](https://arxiv.org/pdf/2310.11686#page=15) on deflation at natural solutions. Our proof estimates the tangent cone using its cubic equations. We include their derivation.

## 1. Free coordinates and cubics

Let $I,J,K$ denote the label sets of sizes $m,n,p$. Our system is

$$
\sum_{i,j,k} A_{ijk}\otimes B_{ijk}\otimes C_{ijk}
=
\sum_{i,j,k} E_{ij}\otimes E_{jk}\otimes E_{ki}.
\tag{2}
$$

The natural point has the factors displayed on the right. Label an output word by its three entries

$$
(i,j'),\quad(j,k'),\quad(k,i').
$$

A match is an equality $i=i'$, $j=j'$ or $k=k'$. Varying only $A$ gives exactly the coordinates with $k=k'$ because the other two matrix units determine the original triple. Likewise for $B,C$. Each output with at least one match therefore has an independent linear equation. Each factor variable occurs in just one linear equation, and the number of variables in that equation equals the number of matches.

Solve these equations locally by the implicit function theorem. The tangent coordinates of the resulting smooth ambient germ are as follows.

* There are two rescalings per triple from the words with three matches.
* Each ordered pair $\alpha=(i,i')$ with $i\ne i'$ gives a table $a_\alpha(j,k)$ of arbitrary entries. These are the first variations of the $(i,j)$ entry of $A_{i'jk}$, with opposite variations in the $(k,i')$ entry of $C_{ijk}$. Use $b_\beta(k,i)$ and $c_\gamma(i,j)$ cyclically for ordered pairs $\beta=(j,j')$, $\gamma=(k,k')$ of distinct labels.

Words with one match supply no further free coordinates. Thus the dimension is $2r+r(m+n+p-3)=e$.

For a word with no matches abbreviate the three functions by $a,b,c$, keeping their fixed ordered pairs implicit. The initial cubic of the remaining equation is

$$
\begin{aligned}
F_{\alpha\beta\gamma}
={}&[a(j',k')-a(j',k)] [b(k',i')-b(k',i)] [c(i',j')-c(i',j)]\\
 &+[a(j',k)-a(j,k)] [b(k',i)-b(k,i)] [c(i',j)-c(i,j)].
\end{aligned}
\tag{3}
$$

Here is the elimination. A first variation changes at most one endpoint of a matrix unit, so two first variations cannot supply three mismatches. Nor can a single correction in one slot. In degree three, three first variations supply the product at the three primed labels minus the product at the three unprimed labels. The only other possibility is one second-order correction changing two endpoints and a first variation changing the third.

To find the correction in $A$, let the third label be matched at $z$. In the word $(i,j'),(j,z),(z,i')$ the single change is in $A_{i',j,z}$ at $(i,j')$. Its second-order coefficient is the negative of

$$
D(z)=a(j',z)b(z,i')+a(j,z)b(z,i)-a(j',z)b(z,i).
$$

Indeed two separate first variations giving this word can change both starting endpoints, both ending endpoints, or the ending endpoint for the first mismatch and the starting endpoint for the second. The other choice would require changing $A$ twice in the same term. Thus the correction contributes $-c(i',j)(D(k')-D(k))$ to the cubic. Adding its cyclic versions to the two triple products gives (3) by expansion. Each cubic is nonzero since the two differences of each table there are independent.

## 2. A family of dimension $d$

Decompose the third space into ordered lines with basis generators $u_k$ near the coordinate vectors, normalized at coordinate $k$, and use their dual basis $u_k^*$. This gives $p(p-1)$ parameters. Put

$$
B_{ijk}=v_{ijk}u_k^*,\qquad C_{ijk}=u_k w_{ijk},
$$

where $v_{ijk}$ are columns of length $n$ and $w_{ijk}$ are rows of length $m$. Near $v_{ijk}=e_j$, $w_{ijk}=e_i^*$, the $mn$ products $v_{ijk}\otimes w_{ijk}$ for each fixed $k$ are a basis. Choose the unique first factors such that

$$
\sum_{i,j} A_{ijk}\otimes v_{ijk}\otimes w_{ijk}
=\sum_{i,j}E_{ij}\otimes e_j\otimes e_i^* .
$$

Equation (2) follows from $\sum_k u_k u_k^*=I$. The line of $u_k$ is recovered as an image of a third factor. In the indicated chart the normalized generators are therefore recovered regularly, and the columns and rows are then recovered by contraction. This is a smooth embedded germ of dimension $d$.

Its tangent space $L$ is given exactly by requiring each $c_\gamma$ constant in its two arguments. Indeed the first variation of $u_{k'}$ toward $e_k$ supplies the same value for each $i,j$, and variations of the $w$ do not affect that coordinate. This gives inclusion, and the dimensions agree since constancy imposes $h$ independent equations.

## 3. Fixing the third family of tables

Write $\mathcal Z$ for the zero set of all the cubics (3) in the $e$-dimensional tangent space. The tangent cone to (2) in our free coordinates is contained in $\mathcal Z$. We use the standard local dimension fact that a germ and its tangent cone have equal dimension, from the Hilbert–Samuel polynomial of the local ring and its associated graded ring.

For each $c_\gamma$ prescribe the partition of the $m$ by $n$ grid into classes of equal values. If it has $t_\gamma$ classes, it has $t_\gamma$ free values with distinctness open. Write

$$
s=\sum_\gamma(t_\gamma-1),\qquad
T=\sum_{\gamma:\ t_\gamma>1}t_\gamma.
$$

Before imposing (3), this stratum has dimension $d+s$. For $s>0$ we have $T>s$. For these fixed equality patterns put

$$
\begin{aligned}
D_H&=\#\{(\gamma,i',j,j'):\ c_\gamma(i',j')\ne c_\gamma(i',j)\},\\
D_V&=\#\{(\gamma,j,i,i'):\ c_\gamma(i',j)\ne c_\gamma(i,j)\}.
\end{aligned}
$$

Both counts are directed. We have

$$
\frac{D_H}{n-1}+\frac{D_V}{m-1}\ \ge\ 2T .
\tag{4}
$$

In fact for any proper nonempty class of one table, count edges directed from that class to its complement within rows and columns. A partially filled row contributes at least $n-1$ edges and a partially filled column at least $m-1$. If both kinds exist this suffices. If there is no partially filled row then every column is partially filled, and there are at least two columns. The other case is symmetric. Summing gives (4).

We now hold the numerical entries of the $c$ tables fixed and bound the codimension $b$ of (3) in the remaining variables. The bound will depend only on these equality patterns.

## 4. Selecting independent products

Let $q$ be either $p-1$ or $p$. The latter choice requires $m,n\ge p+1$. Define

$$
E_m=
\begin{cases}
(p-1)((m-1)p-1), & q=p-1,\\
(p+1)(m-1)(p-1), & q=p.
\end{cases}
$$

We prove

$$
b\ \ge\ \frac{E_m}{m(n-1)p(p-1)}D_H,
\qquad
b\ \ge\ \frac{E_n}{n(m-1)p(p-1)}D_V.
\tag{5}
$$

We give the horizontal proof. For each target $j'\in J$, choose $q$ different sources $j\ne j'$, hence $q$ pairs $\beta=(j,j')$. For these pairs choose distinct primary labels $s_\beta\in I$ and one additional common label $s_*\in I$. Use a directed cycle on the $p$ labels of $K$, including both opposite edges for $p=2$. Assign $q$ different cycle edges $\gamma_\beta$ to the chosen pairs. All choices here can be made anew for each $j'$.

Select triples $(\alpha,\beta,\gamma)$ as follows, for now ignoring the values of $c$.

1. For each chosen $\beta$, use all $\alpha=(s_\beta,i')$ with $i'\ne s_\beta$ and all cycle edges $\gamma$ other than $\gamma_\beta$.
2. For the same $\beta$, use $\alpha=(s_*,i')$ with $i'\notin\{s_*,s_\beta\}$ and the single edge $\gamma=\gamma_\beta$. When $q=p$ and $i'$ is outside the set of all primary labels and $s_*$, omit one such choice of $\beta$ at that $i'$.

The first rule contributes $q(m-1)(p-1)$ triples for this $j'$. The second contributes $(p-1)(m-2)$ when $q=p-1$. When $q=p$ it gives exactly $p-1$ per $i'\ne s_*$, since at a primary label one choice is already excluded. This proves the count $E_m$ per target.

Keep a selected triple only if its horizontal difference of $c$ in (3) is nonzero. Give $b_\beta(k,i)$ weight zero for $i=s_\beta$, one for $i=s_*$ and two otherwise. All $a$ entries and all unused $b$ entries have weight zero. These choices are consistent over all targets because $\beta$ determines $j'$. For every retained equation the weight at $i'$ strictly exceeds that at $i$. Hence the highest weight part is a nonzero scalar times

$$
[a_\alpha(j',k')-a_\alpha(j',k)]\, b_\beta(k',i').
\tag{6}
$$

The first factors of all these products are independent linear forms. Indeed for fixed $\alpha,j'$ the chosen $\gamma$ form a proper subset of the directed cycle. For a primary source this follows from the first rule and distinctness of primary labels. For the additional source it follows from the second rule, including the omission when needed. Differences on a proper subset of a cycle are independent, and different $(\alpha,j')$ use disjoint variables. The second factors in (6) are distinct coordinate variables. For fixed $\beta,i'$ the first rule uses distinct terminal labels $k'$, and the second uses the one terminal label reserved by removing $\gamma_\beta$.

Consequently the common zero set of the retained equations has codimension at least the number retained. To justify this directly, choose coordinates in the $a$ tables including the independent first factors of (6). This preserves weights. In a monomial order comparing total degree first, then weight, then any fixed monomial order, the indicated products are leading monomials. They are products of disjoint pairs of variables. Their monomial ideal has codimension the number of pairs, since one must set at least one variable from each pair to zero. The initial ideal of the equations contains that ideal and has the same dimension as the equation ideal by preservation of the Hilbert function. Here the equations are homogeneous in $a,b$ with $c$ fixed. This bound applies also after imposing the other equations.

Finally average the selection before retention over independent permutations of the three label sets. All triples of ordered mismatches have the same selection probability, namely

$$
\frac{n E_m}{m(m-1)n(n-1)p(p-1)} .
$$

There are $(m-1)D_H$ triples with nonzero horizontal difference. Some selection retains at least their expected number, which gives the first inequality in (5). The second follows by interchanging $I,J$ and reversing all three ordered pairs. More explicitly, exchange the first two families, transposing the arguments of each, and transpose the arguments of the third as well. Formula (3) then exchanges its two products up to a common minus sign.

## 5. Dimension and the maximal component

For $m,n\ge p+1$ use $q=p$ in (5). The two estimates become

$$
b\ge\frac{(p+1)(m-1)}{pm}\frac{D_H}{n-1},
\qquad
b\ge\frac{(p+1)(n-1)}{pn}\frac{D_V}{m-1}.
$$

Both prefactors are at least one. Taking the mean and using (4) gives $b\ge T$. For each equality stratum with $s>0$ the dimension of the solutions to (3) is therefore at most $d+s-T<d$, by the fiber dimension bound. There are only finitely many such strata. The remaining stratum $s=0$ is exactly $L$, of dimension $d$, on which (3) vanishes. In particular

$$
\dim(\mathcal Z\setminus L)<d .
\tag{7}
$$

The tangent cone bound gives $\ell\le d$, proving equality by §2.

To see that the family in §2 is the unique component of dimension $d$, split tangent coordinates as $(x,y)$ with $x$ along $L$ and $y$ the $h$ nonconstant coordinates in the $c$ tables, subtracting one reference value in each table. Use analytic coordinates with these linear parts in which that family is exactly $y=0$. This is possible by subtracting its graph, since its tangent space is $L$. All residual equations vanish on the family. They can therefore be written as

$$
f(x,y)=M(x,y)y
$$

where the matrix entries start in degree two and their quadratic parts form a matrix $M_2(x)$ independent of $y$. Indeed the cubic vector (3) is linear in $y$, so factor those terms first, then factor a $y$ coordinate out of each higher monomial. The higher series can equally be factored by integrating their $y$ derivatives along the segment from $0$ to $y$.

The matrix $M_2(x)$ has full column rank at generic $x$. Otherwise every $x$ would lift to some $y\ne0$ with $M_2(x)y=0$, contradicting (7) by projection. Take a corresponding $h$-row minor of $M$. Its leading form is the nonzero minor of $M_2(x)$ alone. On any other local irreducible component, $y\ne0$ on a dense open, forcing this minor of $M$ to vanish on the component. Its tangent cone is contained in $\mathcal Z$ and also in the zero set of the leading minor. Inside $L$ that zero set has dimension less than $d$, and outside $L$ we already have (7). Thus each other component has dimension less than $d$.

## 6. Ties for the smallest dimension

Take $q=p-1$. The first bound in (5) becomes

$$
b\ge \left(1-\frac{1+1/p}{m}\right)\frac{D_H}{n-1},
$$

and similarly with $n$ and $D_V$. Let

$$
\eta=1-\frac{1+1/p}{\min(m,n)}.
$$

Both prefactors are at least $\eta>0$. Hence (4) gives $b\ge \eta T\ge \eta s$. The dimension of every stratum in the cubic zero set is at most

$$
d+s-b\le d+(1-\eta)s\le d+(1-\eta)h.
$$

The tangent cone bound and §2 now prove (1).