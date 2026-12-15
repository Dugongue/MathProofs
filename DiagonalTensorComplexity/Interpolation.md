# Exact symmetric subrank in fixed degree via interpolation

*Written proof for review. No formal verification or priority claim.*

Let $d\ge3$ be fixed. Let $k$ have characteristic zero and contain $\rho$ with $\rho^d=-1$. This includes $\mathbb C$ in every degree and every characteristic-zero field in odd degree. Coefficients in the input are rational, with the field used for witnesses.

**Theorem.** Deciding whether a degree-$d$ form restricts by a linear substitution over $k$ to $\sum_{i=1}^s z_i^d$ is polynomial-time equivalent to the existential theory of $k$ in the language of rings with integer constants.

This is the exact symmetric subrank problem of [Biaggi, Draisma, de Nooij and van Santen](https://arxiv.org/abs/2604.12801). The proof extends the derivative argument for [cubics](Cubics.md) and gives an alternative to the [degree-three construction](Exact.md) by controlling evaluation in every fixed degree. It gives no equivalence for the border problem.

## 1. An interpolation property

Feasibility of affine quadratic equations over $k$ suffices to express its existential theory. Introduce variables for arithmetic operations. For an equality with computed difference $f$, enforce $b^2=b$, $bf=0$, $fh=1-b$ with a fresh $h$. Then $b$ records its truth. Products and complements encode conjunction and negation, and the final truth value must be one. This uses polynomially many equations. Conversely coefficients of the substitution identity give a polynomial-size existential system at fixed degree. Thresholds greater than the input dimension are impossible by independence of the target's first partials.

For any fixed $s\ge1$ we transform affine quadratic feasibility into an affine quadratic system $f(x)=0$ of the same feasibility status, equipped with explicit rational linear subspaces $K_j$ of polynomials of degree at most $j$, $0\le j\le s$. In the feasible case $K_j$ extended to $k$ is exactly the space of polynomials of that degree bound vanishing on all $k$-solutions. In the infeasible case we do not require completeness. For $s\ge2$ include all defining equations in $K_s$ regardless of feasibility, adding them at the end if necessary. This construction uses no knowledge of a solution.

**Start at one.** From any initial affine system $g(x)=0$ introduce two copies $(x,w),(y,v)$ of the graph $w=g(x)$ and one selector $b$. Require

$$
w=g(x),\quad v=g(y),\quad b^2=b,\quad b w=0,\quad (1-b)v=0 .
$$

This system is feasible exactly when the original is. If feasible, the affine hull of the solutions is the full selector line times two copies of the affine hull of the graph of $g$. With $b=0$ the first graph point is arbitrary and with $b=1$ the second is arbitrary, keeping the other point fixed at a solution with zero output. Differences span the translation directions of the two graph hulls. A fixed solution in both positions allows the selector to vary as well. The graph hull is known by linear relations among $1,x_i,g_j(x)$ as polynomials, since $k$ is infinite. This gives $K_1$, with $K_0=0$.

## 2. One step of the induction

Given $f=(f_1,\ldots,f_m)$ and the spaces through $s$, discard any identically zero equations. Take $s+2$ independent blocks. A block has coordinates $x,u,v$ where both $u,v$ have length $m$, with equations

$$
f_j(x)+u_j v_j=0\quad(1\le j\le m).
$$

Call this affine set $Z$. Its subset $Y$ cut out by $u=0$ consists of the old solution set, $u=0$ and arbitrary $v$. Introduce one selector $b_i$ per block, with $b_i^2=b_i$, $b_i b_\ell=0$ for $i\ne\ell$, and $\sum b_i=1$. Require $b_i u^{(i)}=0$ in each block. Exactly one block is selected and must lie in $Y$. The others may range over $Z$, including $Y$. The system remains quadratic. It preserves feasibility since $Z$ is always nonempty, by setting $u_j=1$ and $v_j=-f_j(x)$.

**Functions on an inactive block.** Monomials containing no product $u_j v_j$ give a basis of polynomial functions on $Z$, filtered by total degree. Replacing each such product by $-f_j(x)$ never raises the degree and terminates. To prove independence let $u_j$ range over nonzero scalars and put $v_j=-f_j(x)/u_j$. A reduced polynomial becomes a Laurent polynomial. For each fixed exponent vector on these invertible variables the choice of powers of $u_j$ or $v_j$ is unique since both cannot occur. The coefficient is the original coefficient polynomial in $x$ times a product of nonzero polynomials in $x$. Over an infinite field vanishing on every such substitution forces each original coefficient polynomial to vanish. This proves independence and gives the product basis for several inactive blocks.

**Recovering the next kernel.** Reduce a polynomial of degree at most $s+1$ using selector identities and the reduction on all blocks, obtaining

$$
P+\sum_i b_i G_i,\qquad \deg P\le s+1,\quad\deg G_i\le s,
$$

where $P,G_i$ have no selector variables. Assume feasibility. If this polynomial vanishes on all new solutions, every degree-$s+1$ coefficient of $P$ is zero. Indeed each monomial at that degree misses at least one of the $s+2$ blocks. Select a missed block and fix any point of $Y$ there. The specified monomial in the remaining variables keeps its coefficient, because no term containing a variable in the fixed block can contribute to that degree and all $G_i$ have smaller degree. Independence on the other blocks gives the conclusion.

After requiring these top coefficients to be zero, test each $P+G_i$ on $Y$ in block $i$ and on the product of the other copies of $Z$. Expand in the product basis of the inactive blocks. Every coefficient must vanish on $Y$. To test this, put $u=0$ and expand in the free variables $v$. Test the resulting coefficient polynomials in $x$ in the old kernel $K_s$. These linear conditions are necessary and sufficient since they test precisely each selector value. They define the next kernel without using any particular point. Intersections with lower degree spaces give the lower kernels.

For fixed $s$ there are polynomially many variables and monomials at these degrees. Substitutions have bounded degree and all coefficient systems are rational and linear. Rational elimination has polynomial bit cost by determinant bounds. There are only a fixed number of induction steps for a fixed target degree. This proves the interpolation property.

## 3. From evaluation to powers

Use the property with $s=d-1$. Introduce a homogenizing coordinate $t$ and take the annihilator $W\subseteq\operatorname{Sym}^s E$ of the degree-$s$ homogenizations of $K_s$, where $E$ is the space of vectors $(t,x)$. The pairing is evaluation on powers, so $\langle a^s,h\rangle=h(a)$ for homogeneous $h$ on $E$. This defines a perfect pairing by polarization in characteristic zero.

If feasible, $W$ over $k$ is spanned by the powers $(1,x)^s$ of solutions, by taking annihilators twice. If infeasible, every $a^s\in W$ over $k$ has $t(a)=0$. Indeed the homogenized defining equations belong to the annihilator conditions and one could otherwise divide by $t$ to get an affine solution. If every member of $W$ pairs to zero with $t^s$, output a fixed negative instance, since feasibility would give pairing one. In every remaining negative case $W$ cannot be spanned by pure powers over $k$.

## 4. Exact derivatives in the Fermat form

Take $V\subseteq E$ to be the span of all contractions of members of $W$ against $s-1$ covectors. Then $W\subseteq\operatorname{Sym}^s V$, as is seen by taking coordinates adapted to $V$ and using symmetry. Put $n=\dim V$, $r=\dim W$. If $W$ has a basis of powers $\ell_i^s$, then the $\ell_i$ span $V$ by contraction. We may output a fixed negative instance when $n>r$ or $n=0$. Otherwise take $h=2r-n\ge r$, choose a rational basis $q_1,\ldots,q_r$ of $W$ and use variables $X\in V^*$ and $z\in k^h$. Use one new variable $y_{\alpha,\gamma}$ for each indicated monomial in

$$
F=\sum_{i=1}^r z_i q_i(X)
+\sum_{\substack{|\alpha|+|\gamma|=d-1\\|\gamma|\ge2}}
y_{\alpha,\gamma}X^\alpha z^\gamma.
$$

The threshold is $2r$. Suppose first that $\ell_i^s$ form a basis. Embed $V^*$ by

$$
A(X)=(\ell_1(X),\rho\ell_1(X),\ldots,\ell_r(X),\rho\ell_r(X)).
$$

The Fermat form $\Phi$ on $k^{2r}$ vanishes on the image and the derivatives $(D_u\Phi)(AX)$ as $u$ varies span $W$, because the individual coordinate derivatives include $d\ell_i^s$. This linear map from directions to $W$ kills the image of $A$. On a complement choose a basis taking values $q_1,\ldots,q_r$ and then zeros. In the associated coordinates $(X,z)$ on $k^{2r}$ the Fermat form therefore has exactly the displayed constant and linear terms in $z$, with constant term zero.

Every higher term has at least two $z$ factors. Remove one $X$ factor if available, and otherwise remove a $z$ factor, leaving at least two $z$ factors even for $d=3$. Assign the removed factor with its coefficient to the corresponding auxiliary variable, summing contributions. Thus a linear substitution followed by the inverse coordinate change gives $\Phi$.

Conversely suppose a substitution gives $\Phi$. The joint map to $X,z$ must be invertible since a nonzero vector in its kernel would annihilate the substituted form by its second directional derivative. For $\Phi$ this is impossible because that derivative has coefficients $d(d-1)v_i^2$ at the distinct monomials of degree $d-2$ on individual coordinates. Denote the inverse joint map on $(X,0)$ by $B X$. At $B X$ the derivatives of the substituted form in all directions span exactly $W$. Indeed only the derivatives of the single $z$ factors in the first sum contribute, and the map onto the $z$ coordinates is surjective. But coordinate derivatives of $\Phi$ at $B X$ are $d$ times pure $s$-th powers. Hence $W$ is spanned by powers. This is impossible in the remaining negative cases of §3.

All sizes and bit lengths are polynomial for fixed $d$. The only use of $\rho$ was in the positive witness, so the input form has rational coefficients. Scaling each basis polynomial separately to clear denominators also permits integer output, since the proof works for any choice of basis. This completes the reduction. $\square$
