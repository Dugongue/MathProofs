# The permanental rank spectrum of Cauchy matrices in small characteristic

Let $K$ be algebraically closed of characteristic $p>0$. Choose pairwise distinct $a_1,\ldots,a_n,b_1,\ldots,b_m$ in $K$, with $n,m\ge1$, and put
$$
C_{ij}=(b_j-a_i)^{-1}.
$$
The permanental rank is the maximum order of a square submatrix with nonzero permanent. Every square submatrix here has nonzero determinant.

**Theorem.** Full rank $\min(n,m)$ occurs. For $1\le r<\min(n,m)$ write $d=n-r$ and $\ell=m-r$. Then permanental rank $r$ occurs if and only if
$$
r\ \ge\ \min_{1\le x\le\min(d,p-2)}
\big\{x\ell+(p-1-x)(d-x)\big\}.                       \tag{1}
$$
The minimum of the empty set is infinite. All attainable ranks occur even for a common nonempty Zariski open set of prescribed column parameters. The rows can instead be prescribed generically by transposition.

For odd $p$ the criterion is symmetric. If $d+\ell\le p-1$ the minimum is $d\ell$. Otherwise it is
$$
d\ell-\max_{\substack{x+y=p-1\\1\le x\le d,\ 1\le y\le\ell}}(d-x)(\ell-y).
$$
Indeed the expression in (1) equals $d\ell-(d-x)(\ell-y)$ with $y=p-1-x$. For a square matrix, writing $h=(p-1)/2$, a positive deficiency $d$ is possible precisely when
$$
n\ge
\begin{cases}
d^2+d & d\le h,\\
pd-h^2 & d\ge h .
\end{cases}
$$
Thus for each fixed odd characteristic the largest deficiency grows linearly in the order. In characteristic three the largest deficiency is $\lfloor(n+1)/3\rfloor$.

The distinction comes from the size of a space of polynomials over the differential constants $K(z^p)$. We also determine which sizes occur when $n\le m$.

## 1. Two ranks of the kernel

Every square Cauchy submatrix $T$ of order $s$ is invertible. A linear combination of its rows vanishing at the $s$ column parameters is given by a rational function with numerator of degree at most $s-1$. The function must vanish identically, so all its residues are zero.

By Borchardt's identity, $\det(T^{\circ 2})=\det(T)\operatorname{per}(T)$, with entrywise squaring. See also [Dan Singer, A Bijective Proof of Borchardt's Identity](https://doi.org/10.37236/1801). Here is the argument over $K$. Vary the last column parameter $z$. Clearing its poles in $\det(T)$ gives a polynomial of degree at most $s-1$ with the other $s-1$ column parameters as its simple roots. Thus $\det(T^{\circ 2})/\det(T)$ has removable singularities there and tends to zero at infinity. At each row parameter it has at most a simple pole with residue the smaller quotient deleting that row and the last column. Induction from order one identifies its partial fractions with the last-column expansion of the permanent.

Consequently the permanental rank equals the ordinary rank of $C^{\circ 2}$. Full rank is available for any distinct columns because the functions $(b_j-z)^{-2}$ are linearly independent by their poles, even after finitely many possible evaluation points are forbidden.

Put $A(z)=\prod_i(z-a_i)$ and let
$$
U=\{H\in K[z]_{\le n}:(H/A)'(b_j)=0\ \text{for all }j\}.
$$
As $H/A$ runs over arbitrary constants plus arbitrary linear combinations of $(z-a_i)^{-1}$, the derivative conditions are precisely the left kernel equations for $C^{\circ 2}$. Thus $\dim_K U=d+1$.

For each residue modulo $p$ represented among the degrees of nonzero members of $U$, choose a member $H_i$ of least such degree $e_i$. All the polynomials
$$
z^{pa}H_i,\qquad 0\le a\le\lfloor(n-e_i)/p\rfloor
$$
remain in $U$ by the product rule. They have distinct degrees, and span by cancelling leading terms. The $H_i$ are independent over $K(z^p)$ by clearing denominators and using the same degree argument. Write $k=x+1$ for their number. If $d>0$, then $k\ge2$. Otherwise all $H/A$ have derivative identically zero since $A\in U$, which forces their simple-pole coefficients to vanish.

**Refinement.** When $n\le m$ and $d,\ell>0$, a specified $x$ occurs for rank $r$ exactly when $1\le x\le\min(d,p-2)$ and $r\ge x\ell+(p-1-x)(d-x)$. This also holds with generic prescribed columns.

## 2. Necessary inequality

Use ordinary Wronskians, with consecutive derivative orders beginning at zero. The Wronskian $D$ of the chosen $k$ members is nonzero of degree $\sum_i e_i-k(k-1)/2$, by the leading Vandermonde determinant in the distinct degree residues. The remainders of $n-e_i$ modulo $p$ are distinct. The sum of the quotients is $d+1-k$. Hence
$$
\deg D\le k(n-k+1)-p(d+1-k).                            \tag{2}
$$
At every $b_j$ the value and derivative rows are proportional. After constant changes of basis at this point, at least $k-1$ of the polynomials vanish to order at least two. Adapting the basis further to distinct vanishing orders gives lower bounds $0,2,3,\ldots,k$. Expanding the determinant, differentiation lowers orders by at most the derivative order. Hence $D$ vanishes to order at least $k-1$.

If $k=p$, then $D'=0$ since the last differentiated row is zero and all other terms have repeated rows. Each vanishing order is then at least $p$. This contradicts $pm\le\deg D\le pr$ for $\ell>0$. Otherwise $(k-1)m\le\deg D$ combined with (2) gives exactly
$$
r\ge g(x),\qquad g(x)=x\ell+(p-1-x)(d-x).
$$

## 3. A dominance lemma in positive characteristic

Let $k<p$, and let $0\le s_0<\cdots<s_{k-1}$ have spread $s_{k-1}-s_0<p$. Then the map
$$
(f_i)_{i=0}^{k-1}\longmapsto \operatorname{Wr}(f_0,\ldots,f_{k-1}),
\qquad \deg f_i\le s_i,
$$
is dominant onto polynomials of degree at most $M=\sum_i s_i-k(k-1)/2$. It has surjective differential at some tuple of exact degrees.

**Proof.** For $s_i=i$ the nonzero constant determinant can be varied by scaling its first column. Otherwise, if any gap between consecutive degrees is greater than one, decrease the upper degree of that gap by one. If all gaps are one, decrease $s_0$ by one. In this case $s_0>0$ and the new spread is $k<p$. Both moves preserve the required conditions.

Induct on $M$. At a tuple of exact lowered degrees giving surjectivity onto degrees at most $M-1$, vary the lowered column by the newly allowed highest monomial. The derivative in this direction has nonzero coefficient in degree $M$ by the Vandermonde for the original degrees. The differential is therefore onto. Surjectivity is open and so also occurs at a tuple of exact original degrees. The Jacobian criterion for dominance gives the claim. $\square$

In particular a general degree-$M$ polynomial with distinct roots occurs. Indeed the image contains a dense open set by constructibility. Any tuple giving degree $M$ has exact degrees.

## 4. Choosing degrees and constructing rows

Suppose (1) holds. For $n\le m$ choose any allowed $x$ with $g(x)\le r$. For $n>m$ choose a minimizer. Set
$$
k=x+1,\quad u=d-x,\quad r-g(x)=xq+t,\quad 0\le t<x,\quad M=m+q .
$$
Our first construction uses $M$ columns. Write $u=kw+v$ with $0\le v<k$. For $0\le i<k$ put
$$
\rho_i=i+\mathbf{1}_{i\ge k-t},\qquad c_i=w+\mathbf{1}_{i<v},
\qquad s_i=M+x-n+\rho_i+p c_i.
$$
The $\rho_i$ are distinct in $[0,p-1]$ with $\rho_0=0$. In increasing order the $s_i$ have indices $v,\ldots,k-1,0,\ldots,v-1$. Their spread is less than $p$, since the first $v$ residues have been lifted by one period relative to the others. Their minimum is at least
$$
M+x-n+v+pw=\ell+q+(p-k)w>0 .
$$
Using $\sum c_i=u$ and $\sum\rho_i=k(k-1)/2+t$ gives
$$
\sum_i s_i-k(k-1)/2=k(M+x-n)+t+pu=M
$$
by the choice of $q,t$. By §3 choose $f_i$ of degrees $s_i$ whose Wronskian $W$ has $M$ distinct roots, to be our columns. These roots may form a general ordered $M$-tuple.

Let $H_i$ now denote the complementary Wronskians omitting $f_i$, with cofactor signs. Their degrees are
$$
e_i=M+x-s_i=n-\rho_i-pc_i
$$
by the leading Vandermondes. Write $R_j=(f_i^{(j)})_i$. At any root $b$ of $W$ the rows $R_0,\ldots,R_{x-1}$ are independent since $W'(b)\ne0$. The row $R_x$ is a linear combination of them there. Thus the vector $H=(H_i)_i$ is nonzero at $b$, and its derivative is proportional to it because differentiating the complementary minors replaces only their last row by $R_x$. Away from those roots $H,H'$ are independent, since the underlying two lists of rows differ by replacing $R_{x-1}$ with $R_x$ in an independent family.

Consider
$$
L=\operatorname{span}_K\{z^{pa}H_i:0\le a\le c_i\}.
$$
It has dimension $d+1$ by distinct degrees and contains a polynomial of degree $n$ since $\rho_0=0$. A general $A\in L$ has degree $n$, avoids the roots of $W$ and has no repeated root. Indeed the excluded evaluations at the roots impose proper hyperplanes. At every other point a double root imposes two independent linear conditions by independence of $H,H'$, so the incidence allowing this point to vary has dimension at most $\dim L-1$. Take the $n$ roots of such an $A$ for the rows. At the $M$ columns all of $L$ obeys the derivative conditions because the multipliers $z^{pa}$ have zero derivative.

## 5. Exactness and deletion of extra columns

For these $M$ columns the Wronskian $D$ of the $H_i$ has degree $xM$ by their degrees and distinct residues. It vanishes to order at least $x$ at every column by §2, so $D$ is a nonzero scalar multiple of $W^x$.

Let $P$ be any polynomial of degree at most $n$ satisfying the same derivative conditions. Adjoin it to the list of $H_i$ in a Wronskian $E$ of size $k+1$. If nonzero, $E$ has degree at most $xM+n-k$, and order at least $k$ at every column. This forces $n\ge M+k$.

When $n\le m$ this is impossible. When $n>m$ and $x<p-2$, either $x=d$, in which case $M+x-n=\ell+q$, or minimality gives
$$
0\le g(x+1)-g(x)=\ell-u-(p-1-x)+1 .
$$
In both cases $M+x-n=\ell+q-u\ge0$, again impossible. In the remaining case $x=p-2$ the determinant $E$ has size $p$, so its derivative vanishes identically. Its column zeros have order at least $p$, requiring $n\ge2M+k$. Yet $r\ge g(x)=(p-2)\ell+d-(p-2)$ gives $2M-n=r+2\ell+2q-d>0$. Thus always $E=0$.

Solve for rational functions $a_i$ in
$$
P^{(j)}=\sum_i a_i H_i^{(j)},\qquad 0\le j<k .
$$
The determinant is $D$. By Cramer's rule the numerators are Wronskians with one column replaced by $P$, hence divisible by $W^x$ by the same local order bound. Thus all $a_i$ are polynomials. The equation also holds for $j=k$ because $E=0$. Differentiating and subtracting the next equation for each $j<k$ gives $a_i'=0$ by invertibility. Therefore $a_i\in K[z^p]$. Since the $e_i$ have distinct residues, the degree bound on $P$ forces every nonzero $a_i$ to have degree at most $pc_i$. This proves $P\in L$.

The matrix of entrywise squares now has rank exactly $r$. Retain any $m$ columns containing $r$ independent ones. Its rank stays $r$, so the derivative kernel stays $L$ as well. This gives the refinement in §1.

Finally the prescribed-column assertion survives this deletion. For each choice of $m$ positions consider the constructible set of ordered $M$-tuples for which suitable rows exist giving rank $r$ on both the full and retained matrices. Their finite union contains a dense open set by the construction. At least one is dense, and its projection to the retained positions is dense constructible, hence contains a nonempty open set. The same argument applies to the refinement, since the dimension over $K(z^p)$ is determined by which degrees occur in the ordinary kernel, a finite list of matrix rank conditions. Intersect the finitely many resulting open sets. $\square$

All lower bounds hold over arbitrary fields of the indicated characteristic by base change. The existence statements over the algebraic closure of a finite field also give realizations over some finite extension for each admissible format and rank. They make no uniform claim over a specified finite field.

## 6. A family where prescribing special columns changes the minimum

In characteristic three take $m=6s+2$ and $n=3s+2$ for any $s\ge1$. Then $m=2n-2$. The theorem gives rank $n-1$ for generic columns. If the columns are all the $m$-th roots of unity, **every** allowed choice of rows has rank $n$.

Indeed if the rank drops, take an element $B\in U$ independent of $A$. Then $AB'-A'B$ is nonzero by the simple-pole argument of §1. Its degree is at most $2n-2$ by cancellation of the possible highest term. It vanishes on all $m$ columns, which are distinct. Scaling $B$ therefore gives $AB'-A'B=z^m-1$.

Write the pair $(A,B)$ as $v_0+zv_1+z^2v_2$ with row vectors $v_i$ over $K[z^3]$. The Wronskian is
$$
\det(v_0,v_1)+2z\det(v_0,v_2)+z^2\det(v_1,v_2).
$$
Comparing residue classes gives $\det(v_0,v_1)=-1$, $\det(v_0,v_2)=0$ and $\det(v_1,v_2)=z^{6s}$. Thus $v_2=z^{6s}v_0$ and $v_0\ne0$. Some entry of the pair has degree at least $6s+2>n$, a contradiction. $\square$
