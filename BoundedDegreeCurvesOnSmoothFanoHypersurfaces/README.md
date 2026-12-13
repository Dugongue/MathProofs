# Preserving bounded-degree rational curves inside a smooth Fano hypersurface

**Theorem.** Fix a number field $K$, a closed subscheme $S\subset\mathbb P^{s-1}_K$ and an integer $D\ge1$. There is a smooth degree-$d$ hypersurface $X\subset\mathbb P^N_K$ containing $S$ in a linear subspace, with the following property.

Every $K$-morphism $\mathbb P^1\to X$ of degree at most $D$ which takes one rational point into $S$ factors through $S$. Consequently every chain of such curves joined at rational points, starting at a point of $S(K)$, stays inside $S$. The embedding preserves all step degrees and all shortest chain lengths on those points.

One can make $N/d$ arbitrarily large, so $X$ may be taken Fano with arbitrarily large index. When $K$ has a real place the degree can be fixed as $N$ grows, and the conclusion holds over every ordered extension of $K$ simultaneously. The statement concerns curves over the indicated fields. It does not assert that the same geometric confinement holds over an algebraic closure.

## 1. A bound on cancellation

Suppose $a_i,b_i\in K[t]$ have degrees at most $D$ with $b_i(0)\ne0$, for at most $s$ indices. If $d\ge s$, then

$$
 H=\sum_i a_i b_i^{d-1}\ne0
 \quad\Longrightarrow\quad
 \operatorname{ord}_0 H\le s^2D+s-1 .
$$

Indeed, choose a basis of $r$ of the displayed summands for their $K$-span. Its Wronskian is nonzero in characteristic zero. This also follows by changing to a basis with distinct polynomial degrees, whose leading Wronskian coefficient is a nonzero multiple of a Vandermonde determinant. In column $i$ every derivative of order at most $r-1$ is divisible by $b_i^{d-r}$. After division, its degree is at most

$$
 \deg a_i+(r-1)\deg b_i\le rD.
$$

The factors removed are units at zero. Thus the Wronskian has order at most $r^2D$ there. Replacing one basis member by $H$ so as to keep a basis changes the Wronskian by a nonzero constant. Expansion along that column gives order at least $\operatorname{ord}_0H-r+1$, proving the bound.

## 2. The defining equation

Choose forms $E_1,\ldots,E_m$ in the coordinates $x$ of $\mathbb P^{s-1}$ of one common positive degree $a$ defining $S$. Multiply each original equation by all monomials of the required complementary degree to achieve this. A zero equation may be added so $m\ge1$.

Choose homogeneous forms $A(x)$ and $B(v_1,\ldots,v_m)$ anisotropic over $K$, meaning their only vector zero is the origin. Norms from extensions of degrees $s$ and $m$ work. In the ordered case take sums of squares instead. Write $\alpha=\deg A$ and $\beta=\deg B$.

Take an arbitrarily large multiple $k$ of $\alpha$ with $k>s^2D+s$ and put

$$
 d=a\beta(D+1)k .
$$

Let $G(U)$ be an anisotropic degree-$k$ form on $k^2$ new normal coordinates. For completeness, choose a finite place with uniformizer $\pi\in K$. Lift an irreducible monic polynomial of degree $k$ over the residue field to a monic polynomial over the ring of integers. Its power-basis norm $A_k$ reduces to the residue field norm. Therefore $v(A_k(z))=k\min_i v(z_i)$ for every nonzero $k$-vector. On $k$ blocks use $G=\sum_{j=0}^{k-1}\pi^j A_k(U_j)$. The nonzero terms have distinct valuations modulo $k$. In the ordered case choose $k$ even and use the sum of $k$th powers in arbitrarily many normal coordinates instead.

Distinguish $s$ of the normal coordinates as $u_1,\ldots,u_s$. Define

$$
 F=\sum_{i=1}^s u_i x_i^{d-1}
   + A(x)^{(d-k)/\alpha}G(U)
   + B(E_1(x),\ldots,E_m(x))^{(D+1)k}
   + P(x,U),
$$

where $P$ is a general form of degree $d$ in the $(Dk+1)$st power of the ideal of $U=0$. Then $S$ lies on $X=V(F)$ via $U=0$. There the derivatives in $u_i$ are $x_i^{d-1}$, so $X$ is smooth there. Elsewhere some normal coordinate $z$ is nonzero. The perturbations include $z^{d-1}$ times all linear forms and hence span all first jets. The incidence of a perturbation and a singular point off $U=0$ has dimension strictly less than the parameter space, since a specified point imposes $N+1$ independent conditions. A general rational choice therefore gives geometric smoothness. With $k^2$ normals we have $N=s+k^2-1$ and $d$ grows linearly in $k$. With the ordered construction one can fix $k$ and increase $N$ arbitrarily.

## 3. The curve cannot leave

Parametrize the curve in homogeneous coordinates by polynomials $(x(t),U(t))$ of degrees at most $D$ on an affine chart of the source, moving the specified point to zero. Thus $x(0)\ne0$, $U(0)=0$ and all $E_i(x(0))=0$.

In the sum $\sum u_i(t)x_i(t)^{d-1}$, terms with $x_i(0)=0$ have order at least $d$. The terms involving $B$ and $P$ have order strictly greater than $Dk$. The term involving $G$ has order at least $k$. Since $F$ vanishes, the partial sum over $x_i(0)\ne0$ has order at least $k$. Section 1 shows it vanishes identically.

If $U(t)$ is not identically zero, let $h$ be the minimum vanishing order of its coordinates. Then $1\le h\le D$. The leading coefficient vector of $t^{-h}U(t)$ at zero is nonzero, so anisotropy gives $\operatorname{ord}_0G(U(t))=kh$. Also $A(x(0))\ne0$. Thus this term has order at most $Dk$, strictly less than all other remaining terms, a contradiction.

Consequently $U=0$ on the whole curve. Now $B(E_1(x),\ldots,E_m(x))$ vanishes identically, and evaluating over the infinite ground field shows every $E_i(x)$ vanishes identically. This proves factorization through $S$. The argument applies to each successive step.

## 4. Undecidable chains on Fano hypersurfaces

By [Theorem 25.1 of Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/pdf/2612.00619v1#page=85), for each fixed $D$ there is a projective hypersurface $S/\mathbb Q$ with rational marks $o,v_w$ indexed by words. The words for which a chain of rational lines connects the marks form a computably enumerable complete set. Positive chains have rational junctions. On a negative word even allowing maps of degree at most $D$ over any characteristic-zero extension supplies no chain.

Apply the theorem above in its ordered version. On a fixed smooth Fano hypersurface the same decision problem is computably enumerable complete, simultaneously for every step bound from one to $D$. A negative input remains negative over every ordered extension. This uses the line-chain construction, independently of any Diophantine definition of the integers in the rationals.

**A different example with local chains of length two.** One can instead arrange that every pair of these marks is joined by at most two lines over every completion of $\mathbb Q$, while preserving exactly the same global decision problem. Let $E\subset\mathbb P^1$ be the finite reduced zero scheme of the homogenization of

$$
 (T^2-13)(T^2-17)(T^2-221).
$$

It has no rational point, but has a point over each completion. For odd primes away from $13,17$ use the quadratic character. At $13$ use $17$, at $17$ use $13$, and at $2$ use $17\equiv1\bmod8$. The real place is immediate.

In disjoint coordinate blocks $(x,z)$ form the projective join $S'$ cut out by the equations of $S$ in $x$ and of $E$ in $z$. It contains $S$ and every line joining $S$ to $E$. Its rational points all have $z=0$, so $S'(\mathbb Q)=S(\mathbb Q)$. Every rational map from the projective line defined everywhere over $\mathbb Q$ into $S'$ factors through $S$ by density of rational points on the source. Apply the theorem to $S'$. Globally the bounded-step chains from the chosen marks still stay in $S$. Locally any two marks can be joined through a common local point of $E$. This example makes no claim of persistence over ordered extensions.

**No recursive bound on global chain length.** In both examples, even restricting to positive words, no total computable function of the word bounds the shortest rational chain with step degree at most $D$. Otherwise, given a word, compute that bound and test on the original $S$ over the algebraic closure whether such a bounded chain exists. This is a finite algebraic decision problem. For each degree and each step write down homogeneous coordinate forms with no common projective zero, impose the target equations by coefficient comparison, and impose incidence at the junctions. Quantifier elimination over algebraically closed fields decides the resulting sentences. Positive instances have a rational chain of the bounded length in $S$ by the confinement proved above. Negative instances have no such chain even over the algebraic closure by the cited theorem. This would decide a computably enumerable complete set.

In neither example is a restriction proved for chains with unrestricted step degree.
