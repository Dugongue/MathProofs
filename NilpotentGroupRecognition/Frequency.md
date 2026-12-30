# Sparse determinants for abelian actions

For a finite vertex-colored graph let $K$ be its full color-preserving automorphism group. A proposed abelian $p$-subgroup $H$ can be tested by its normalizer in a range which includes nonsquarefree orbit multiplicities. The argument uses each character of $H$ on one small linear system. The number of variables is controlled by the number of $H$-orbits, even when the vertices support very large permutation representations.

## Theorem

Let $H\le K$ be an abelian $p$-group of exponent $p^e$. Suppose there are $r<p$ vertex orbits of $H$ in total, and within each color all these orbits have equal size. Write $b$ for the maximum number of these orbits in any one color. For each prime $\ell$ with $\ell^2\le b$ and each $1\le a\le e$ impose the following test.

The powers of $\ell$ modulo $p^a$ contain an arithmetic progression of length $2^{\lfloor r/2\rfloor}$ with step coprime to $p$.

Then
$$
N_K(H)=H\quad\Longrightarrow\quad K=H.
$$
In particular, the conclusion needs no nilpotence assumption on $K$. A simple sufficient arithmetic condition is that $2^{\lfloor r/2\rfloor}<p$ and every tested $\ell$ generates the units modulo every indicated prime power. The progression can then start at one with step one.

The arithmetic tests take polynomial time. The exponent of a permutation $p$-group of degree $n$ is the largest cycle length attained, at most $n$. It can be read for an abelian group from its generators. For each modulus list the powers up to repetition, discard a test as failed if the required length exceeds the modulus, and try every start and every unit step. The progression condition is only imposed when there is a tested prime and modulus.

## The normal complement and its small orbits

Suppose $N_K(H)=H$. The normalizer condition inside a Sylow $p$-subgroup containing $H$ forces $H$ itself to be Sylow. By [Burnside's normal complement theorem, Theorem 1.13](https://assets.cambridge.org/97811070/05969/excerpt/9781107005969_excerpt.pdf#page=9), $K=N\rtimes H$ with $N$ of order prime to $p$.

On each $K$-orbit there are $s\le b$ orbits of $H$ of a common size $p^j$. All $N$-orbits there have a common size prime to $p$, and $H$ acts transitively on the set of those orbits. Their size is therefore exactly $s$ since $s<p$. A member of $H$ carrying two points of one $N$-orbit to one another preserves the orbit setwise and acts trivially there, since its size is less than $p$.

Assume $N\ne1$. Pick any prime $\ell$ dividing its order. Some Sylow $\ell$-subgroup $S$ of $N$ is normalized by $H$. Indeed their number divides $|N|$, so the action of the $p$-group $H$ by conjugation has a fixed point. The elements of the center of $S$ of order dividing $\ell$ form a nonzero elementary abelian group $R$ normalized by $H$. No solvability of $N$ is needed.

For each nonsingleton $R$-orbit $O$ let $V_O=R/D_O$, where $D_O$ fixes $O$ pointwise. This quotient acts regularly on $O$ because $R$ is abelian. Write its dimension over $\mathbb F_\ell$ as $d_O$. The action of $H$ carries each such quotient to the quotient for the transported orbit. Take representatives $O_i$ of the $H$-orbits on these nonsingleton orbits. The points of any $O_i$ are in distinct vertex orbits of $H$ by the preceding observation on $N$. Two different representatives use disjoint collections of vertex orbits. Hence
$$
 \sum_i \ell^{d_{O_i}}\le r,\qquad
 D=\sum_i d_{O_i}\le\lfloor r/2\rfloor .
$$
Also $|O_i|\le b$, so $\ell<p$.

## Realizing a common assignment

Consider assignments $v_O\in V_O$ satisfying one condition for each pair $O,O'$. The pair of values must belong to the image of the diagonal map $R\to V_O\oplus V_{O'}$. Their space $W$ is linear and $H$-invariant. It contains a faithful copy of $R$ by simultaneous projection. Every such assignment gives a graph automorphism, acting on each orbit by the specified translation and fixing singleton orbits. Indeed the images of any two vertices are simultaneously realized by some element of $R$. For a singleton and another orbit any lift of the latter value suffices. The same argument preserves vertex colors. A nonzero $H$-fixed vector of $W$ would yield an automorphism of order $\ell$ centralizing $H$, contradicting $N_K(H)=H$.

If $\ell^2>b$, all active quotients have dimension one. Choose one kernel $D_O$ and a nonzero coset modulo that kernel. Transport it by $H$ to the conjugate kernels. The choice is well defined because a $p$-group stabilizing a kernel acts trivially on its quotient of order $\ell<p$. Give this value to every orbit having the corresponding kernel, and zero to all remaining quotients. Equal kernels receive equal values, while distinct hyperplanes give a surjection onto the two quotients. This is the forbidden nonzero fixed vector.

## An eigenvector forces a sparse polynomial

It remains to consider $\ell^2\le b$. Extend scalars to an algebraic closure of $\mathbb F_\ell$. The fixed space remains zero, since it is the kernel of linear equations over the ground field. The commuting operators from $H$ on the nonzero space $W$ diagonalize simultaneously, as their orders are prime to $\ell$. Choose a nonzero common eigenvector. With the inverse eigencharacter denoted by $\chi$, its values obey
$$
 v_{hO_i}=\chi(h)\,h v_{O_i}.
$$
Here the second factor uses the linear identification induced by conjugation. The character is nontrivial, of order $m=p^a$ for $1\le a\le e$. Choose a generator $\zeta$ of its image and write $\chi(h)=\zeta^{j(h)}$ with $0\le j(h)<m$.

Make a system in $D$ scalar unknowns, grouped into vectors $x_i\in V_{O_i}$, with an indeterminate $T$. For every $h$ stabilizing $O_i$ impose
$$
 x_i-T^{j(h)}h x_i=0 .
$$
For every $i,j,h$ require the pair $(x_i,T^{j(h)}h x_j)$ to be in the prescribed diagonal image for $O_i,hO_j$, using linear equations for that image. At $T=1$ these equations describe precisely $H$-fixed assignments. The first equations give consistency of transport, and every pair can be moved by $H$ to one of the tested pairs. At $T=\zeta$ the eigenvector gives a nonzero solution.

Choose $D$ rows with nonsingular determinant at $1$. Their determinant $F(T)$ has at most $2^D$ monomials, since each row is a sum of two constant rows multiplied respectively by one and a power of $T$. Reduce modulo $T^m-1$. The resulting polynomial $f$ still has $f(1)\ne0$ and $f(\zeta)=0$. Its distinct exponents lie between $0$ and $m-1$.

The coefficients belong to $\mathbb F_\ell$, so $f(\zeta^{\ell^q})=0$ for all $q\ge0$. Write $f=\sum_{j=1}^w c_j T^{u_j}$ with $w\le 2^D$. By the progression test there are residues $s,s+t,\ldots,s+(w-1)t$ among the powers of $\ell$ with $t$ a unit modulo $m$. The resulting equations are
$$
 \sum_{j=1}^w c_j \zeta^{s u_j}(\zeta^{t u_j})^i=0
 \qquad(0\le i<w).
$$
The bases of this Vandermonde system are distinct. All coefficients vanish, a contradiction. This proves the theorem.

## Recognition

Use the [canonical group table](Recognition.md) and the [normalizer verification](Hall.md) on its stated domain. Require a nontrivial abelian $p$-group, with $p$ determined by its order, and the orbit, arithmetic and verification bounds on the proposed table. Require the normalizer test to certify $N_K(H)=H$. This yields a total UP language for the corresponding full groups when the verification procedure is deterministic, sound on every candidate and succeeds for the full group on that domain. The theorem eliminates false tables even on graphs with nonnilpotent full group.

For a self-contained domain fix a constant $c$ and require $r$ and the number of generators of each induced orbit group to be at most $c$. Each induced group is regular abelian. Enumerate the at most $r!$ orbit permutations. Between any two matched orbits enumerate all conjugating bijections of the regular groups by specifying the image of one point and the images of at most $c$ generators. The generators can be found by enumerating tuples in each orbit group, whose order is the orbit size. A prescribed generator correspondence extends to at most one homomorphism, tested by propagation through the group. With the point image it determines the bijection. Test the resulting combinations on the graph and for normalization of $H$ by checking the conjugated generators. These lists contain every normalizer element and have polynomial size. The only guessed word is the canonical table. Thus the domain just specified needs no other recognition theorem.

## Four orbits and growing degree

Let $q=11^a$ for $a\ge1$ and $V=(\mathbb Z/q\mathbb Z)^2$. Use four copies of $V$ as the vertices of an **uncolored** graph. Let $m=11^{a-1}$ and let $S$ be the square of the interval of residues $-m,\ldots,m$. For different layers $i,j$ join $(i,x)$ to $(j,y)$ if $y-x\in d_{ij}+S$, using $d_{ji}=-d_{ij}$. There are no other edges. Define
$$
 \lambda_1=e_1+3e_2,\quad \lambda_2=-2e_1-4e_2,\quad
 \lambda_3=e_1,\quad \lambda_4=e_2 .
$$
Set $d_{1j}=0$ for $j>1$, $d_{34}=-\lambda_2$, $d_{24}=\lambda_3$ and $d_{23}=-\lambda_4$. The graph has degree $3(2m+1)^2$. It is connected since two steps between the first two layers can change a point in the first layer by either coordinate unit and every other layer meets the first.

Simultaneous translations form $H\simeq V$. Any element of its normalizer in the graph group has the form $(i,x)\mapsto(\sigma(i),Mx+t_i)$, since conjugation induces one automorphism $M$ of the translation group. The mean of $d_{ij}+S$ is $d_{ij}$ in $V$ since $|S|$ is a unit modulo $q$. Thus
$$
 d_{\sigma(i),\sigma(j)}=Md_{ij}+t_j-t_i.
$$
The oriented sum around the triangle with vertex $i$ omitted, taken in increasing order and multiplied by $(-1)^{i-1}$, equals $\lambda_i$. Permuting the four indices changes these oriented face conventions by the sign of the permutation, as follows by moving the omitted index to the first position. Summing the displayed equations gives $\lambda_{\sigma(i)}=\operatorname{sgn}(\sigma)M\lambda_i$.

Over $\mathbb F_{11}$ the relations among the four columns $\lambda_i$ are spanned by $(1,1,1,1)$ and $(0,1,2,4)$. Both are relations and the last two columns are independent. Thus $\sigma$ induces an affine permutation of $\{0,1,2,4\}$ in $\mathbb F_{11}$. Its affine stabilizer has order dividing both $24$ and $10$, since it acts faithfully on the four points and no nonidentity translation preserves the set. An involution would be $x\mapsto b-x$, with $4b=2(0+1+2+4)$, hence $b=9$, which fails at zero. Therefore $\sigma$ is the identity. The original equations over $\mathbb Z/q\mathbb Z$ now force $M=I$ by the last two columns and all $t_i$ equal.

Here $r=b=4$. The only tested prime is $2$. Its order modulo $11$ is ten and $2^{10}-1=11\cdot93$ is not divisible by $11^2$. Taking eleventh powers increases the valuation of the difference from one by exactly one by the binomial expansion. Hence $2$ generates the units at every required power of $11$. The theorem gives $K=H$ on this family with a nonsquarefree number of equal orbits, and the direct recognition bound applies with $c=4$.
