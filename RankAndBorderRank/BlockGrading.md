# Exterior powers and schemes graded by copy

Let $P_n$ be the $n$-row permanent tensor, and let $P_n^{\otimes k}$ denote its external tensor power with all $nk$ row factors separate. The cactus rank is the least length of a finite scheme whose Segre span contains the tensor. In an affine chart on each row, a finite scheme is represented by a finite commutative algebra $A$ with normalized row coordinates $x_{bij}\in A$ and a linear functional $\phi:A\to K$. Here $b$ is the copy, $i$ the row, $j$ the label, and $x_{bi1}=1$. The coefficient of a row word is $\phi$ applied to the product of its coordinates. This representation suffices for the length upper bound by taking the scheme-theoretic image of $\operatorname{Spec} A$ in the product of row charts.

## A multiplicative lower bound from gradings

**Theorem.** Suppose that such an evaluation representation of $P_n^{\otimes k}$ has a grading by $\mathbb N^G$ for a set $G$ of copies. In a copy $b\in G$ let every $x_{bij}$ for $j\ge2$ have degree $e_b$, and let the coordinates of the other copies have degree zero. Suppose $\phi$ is concentrated in degree $(n-1)\sum_{b\in G} e_b$. Then

$$
\dim_K A\ \ge\ \bigl(2^{n-1}\bigr)^{|G|}
\binom{n}{\lfloor n/2\rfloor}^{\,k-|G|}.
$$

In particular the exact minimum length under the grading by every copy is $2^{k(n-1)}$. A sequence of copies in which $k-o(k)$ copies have the required gradings would suffice for the sharp asymptotic lower bound, as long as the lengths of the graded schemes exceed the unrestricted minimum by at most a factor with $k$-th root tending to one.

**Proof.** In each graded copy reserve the last row for the anchor. For a subset $S\subseteq\{2,\ldots,n\}$ use its labels, in order, in the first $|S|$ of the other $n-1$ rows. Its evaluation $L_S$ has degree $|S|e_b$. For a column subset $U$ use the labels of its complement $U^c$ in the last $n-1-|U|$ active rows, with evaluation $R_U$ of degree $(n-1-|U|)e_b$.

In any ungraded copy make a balanced bipartition of its rows into parts of size $\lfloor n/2\rfloor$ and $\lceil n/2\rceil$. For each subset of labels of the first size choose its sorted word on the first part. The matching column uses the sorted complementary word on the second part. The corresponding submatrix of the ordinary flattening is the identity.

Now index rows and columns by the product of these choices. Multiply the row evaluations over all copies to obtain $L_{\mathbf S}$ and the column evaluations to obtain $R_{\mathbf U}$ in $A$. Consider

$$
M_{\mathbf S,\mathbf U}=\phi(L_{\mathbf S}R_{\mathbf U}).
$$

If any graded copy satisfies $|S|\ne |U|$, the functional kills the product by its degree. Otherwise all prefix and suffix row positions in every copy are disjoint and all unused slots have anchor coordinate one. The entry is therefore an actual coefficient of $P_n^{\otimes k}$, equal to one precisely when all choices match. Thus $M$ is an identity matrix. Its rank is at most $\dim_K A$ by factorization through the bilinear form $(x,y)\mapsto\phi(xy)$.

For equality when all copies are graded, take the product algebra with a square-zero variable $z_{bj}$ for each copy $b$ and $2\le j\le n$. In every row of copy $b$ use $x_{bi1}=1$ and $x_{bij}=z_{bj}$ for $j\ge2$. Let $\phi$ extract the coefficient of the product of all the variables. A word has coefficient one precisely when it uses every label once in every copy. The algebra has dimension $2^{k(n-1)}$, and its grading has the required degrees. $\square$

The same bound holds if the grading hypothesis is replaced by annihilation of just the products that use at least $n+1$ non-anchor factors in any copy of $G$, counting repeated rows. To see this, use the first $|S|$ and the last $n-1-|U|$ positions among all $n$ rows. Each overlap uses at least $n+1$ factors in its copy and is killed by the hypothesis. In every other entry the used positions are disjoint, so the entry is an actual tensor coordinate and gives the same identity matrix.

## The cost of imposing the independent gradings

Start from an arbitrary finite evaluation scheme. One can choose the anchor chart in each row so that its unit covector $\alpha_{bi}$ has $\alpha_{bi}(e_1)=1$, and use the covectors $e_2^*,\ldots,e_n^*$ for the other coordinates. Over an algebraically closed field every finite support admits these choices. The primal chart basis is $e_1,e_j-\alpha_{bi}(e_j)e_1$ for $j\ge2$. In this basis the permanent has non-anchor degree at most $n-1$ in every copy, and its top part in each copy is the permanent written in the new basis. This follows by expanding each original $e_j$ into the new basis. The factor $e_1$ already present in every permutation ensures the degree bound.

For each $b\in G$ adjoin a parameter $t_b$ with $t_b^n=0$, and replace the normalized non-anchor coordinates of copy $b$ by $t_b x_{bij}$. Take the coefficient of $\prod_{b\in G}t_b^{n-1}$ and then apply the original functional. This realizes $P_n^{\otimes k}$ after returning each chart basis to the original basis. The algebra is graded by $\mathbb N^G$ and has length at most $n^{|G|}$ times the original length. One common parameter with truncation degree $k(n-1)+1$ imposes the total degree with only a polynomial factor in $k$. That degree condition distinguishes the sums of the copy degrees. The separate-copy proof uses equality of the degrees in each copy.

## What the total-degree moment matrix can certify by itself

The following statement concerns abstract matrix completions. It places no bound on the actual rank of a matrix obtained from a finite evaluation algebra.

Use the prefix and suffix positions among all $n$ rows in every copy. Prescribe the actual tensor entries whenever all positions are disjoint, and prescribe zero for every entry whose two total subset sizes differ. The minimum rank of a matrix satisfying these prescriptions has exponential growth base $\binom n{\lfloor n/2\rfloor}$ as $k$ grows.

For the lower bound, restrict every subset size to one of two adjacent central sizes in $\{0,\ldots,n-1\}$. All resulting pairs of position lists are disjoint. The resulting identity matrix has size $\binom n{\lfloor n/2\rfloor}^k$ by Pascal's identity.

For an upper bound on completion rank, partition the size profiles $\mathbf p=(|S_b|)_b$ by their total size and coordinate parities. If two different profiles lie in one class, some coordinate increases by at least two and some coordinate decreases by at least two. Thus the entry between them is unprescribed in either direction. In each class, assign its subset labels a palette of colors, injectively within each profile, reusing the same palette across different profiles. Take the palette size to be the largest number $\prod_b\binom{n-1}{p_b}$ of subset labels in any profile of the class. Put a one at entries within the class and of the same color, and zero elsewhere. This respects the identity on each profile and all prescribed zeros. Its rank is at most the total palette size. For a fixed total size, the sum over parity vectors of the palette sizes is at most

$$
\left(
\max_{p\ {\rm even}}\binom{n-1}{p}
+\max_{p\ {\rm odd}}\binom{n-1}{p}
\right)^k
=\binom n{\lfloor n/2\rfloor}^{\,k},
$$

where the maximum over an empty parity class is zero. There are at most $k(n-1)+1$ total sizes, proving the upper bound on the exponential base.
