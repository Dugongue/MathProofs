# A sharp growth test for powers of spaces of forms

Let $R$ be a polynomial ring in $n=m+1\ge2$ variables over any field and $N_s=\dim R_s=\binom{s+m}{m}$. Fix integers $e\ge1$, $q\ge2$, $h\ge0$ and $T=qe+h$. Powers of a subspace denote spans of all products of the indicated number of factors.

**Theorem.** The inequality

$$
\frac{\dim(W^q R_h)}{N_T}\ge\frac{\dim W}{N_e}
$$

holds for every subspace $W\subseteq R_e$ if and only if

$$
\frac{N_{T-q}}{N_T}\ge\frac{N_{e-1}}{N_e}. \tag{1}
$$

The least padding $h$ working simultaneously for every positive degree is $\lceil (q-1)n/2\rceil$. One principal ideal tests the assertion in each degree.

The starting point is the use of products of kernel spaces in the catalecticant argument of David Ganz, [Fröberg's Conjecture in Large Degree](https://hexagonmath.org/2612.06320). We give the growth argument in full.

## The scalar comparison

Necessity follows by taking $W=x_1 R_{e-1}$. Write $t=qe$. Condition (1) says

$$
\prod_{i=0}^{q-1}\left(1+\frac{m}{t+h-i}\right)\le 1+\frac{qm}{t}. \tag{2}
$$

If it holds, it persists on decreasing $m$ to any positive integer, by expanding the product and dividing its excess over one by $m$.

We show it also persists on decreasing $e$ to any positive integer. For $h=q-1$ the product equals $\prod_{j=0}^{m-1}(1+q/(t+j))$, at least $1+qm/t$ by induction using $(t+qj)/(t+j)\ge1$. Thus smaller $h$ never works.

For $h\ge q-1$ take logarithms. Put $L=qm$ and let $f$ be the sum of the indicators of the $q$ intervals $[h-i,h-i+m]$ for $0\le i<q$. The test becomes

$$
\int_0^\infty \frac{g(x)}{t+x}\,dx\ge0,\qquad
g=\mathbf 1_{[0,L]}-f .
$$

Both densities have mass $L$. The intervals cover their joint span without gaps. Thus $G(x)=\int_0^x g(u)\,du$ first increases weakly, then decreases weakly, then increases weakly to zero, allowing empty phases. It has at most one sign change, from positive to negative. By integration by parts the test is $\int_0^\infty G(x)/(t+x)^2\,dx\ge0$. For $0<t'<t$ the weight ratio $((t+x)/(t'+x))^2$ decreases in $x$. Bounding it on both sides by its value at the sign change proves persistence. The constant-sign cases are immediate.

Multiplying this last integral by $t^2$ and sending $t$ to infinity gives

$$
\int G(x)\,dx=-\int xg(x)\,dx
=L\left(h-\frac{(q-1)(m+1)}2\right).
$$

A negative value precludes uniform validity. A nonnegative value suffices by the same decreasing-weight argument applied directly to $G$, including when the integral vanishes.

## Reduction to sorted monomials

Choose a basis with distinct leading monomials $A$ under a monomial order. Every monomial in $A^q M_h$, with $M_h$ the degree $h$ monomials, leads a polynomial in the product space. It suffices to prove the cardinality bound.

For variables $i<j$, fix all other exponents and replace the allowed exponents of $x_j$ in each fiber of $A$ by an initial interval starting at zero of the same size. In a given output fiber each decomposition into nonempty input fibers gives an integer sumset, including the full interval from $M_h$. Its size is at least one plus the sum of the individual sizes less one per summand, by following an increasing path through the summands. After replacement these sumsets are initial intervals of precisely their respective lower bounds, so their union has size at most the original size. Repeat until stable. Each actual change decreases the sum of variable labels over all letters of all monomials in $A$.

A degree $s$ monomial is a sorted word on $1,\ldots,m+1$ with cuts $0\le c_1\le\cdots\le c_m\le s$, where $c_i$ counts letters at most $i$. At stability $A$ is upward closed in these coordinates, since increasing cuts corresponds to decreasing individual letters of the sorted word.

## Coupling and splitting

For a uniform degree $T$ monomial with cuts $C$ put $B_i=\min(e,\lfloor C_i/q\rfloor)$. We claim that $B$ dominates the cuts $D$ of a uniform degree $e$ monomial, meaning there is a coupling with $B\ge D$ coordinatewise.

A uniform weakly increasing integer sequence of fixed length on $[a,b]$ increases stochastically when $a$ increases. Adding the position minus one gives a uniform subset of the enlarged interval. Assign independent continuous uniform priorities and keep the required number of lowest priorities. Removing the smallest available integer can only increase the sorted selection.

Induct on $m$, with the empty vector and degree zero immediate. For $1\le j\le e$,

$$
\Pr(B_1\ge j)=N_{T-qj}/N_T\ge N_{e-j}/N_e=\Pr(D_1\ge j)
$$

by multiplying (1) for successive residual degrees. Couple the first entries in order by a common quantile. Given $B_1=j<e$, the remaining original cuts are a mixture of uniform sequences on $[a,T]$ with $a\ge qj$, by conditioning on the exact first cut. They dominate a uniform sequence on $[qj,T]$. Subtracting $qj$ and invoking induction with $m-1,e-j,h$ shows that the remaining capped cuts dominate a uniform sequence on $[j,e]$. This dominates the required conditional sequence on $[D_1,e]$. For $j=e$ all capped cuts are maximal. These conditional couplings prove the claim.

Discard the last $h$ letters of the long word and distribute the rest cyclically into $q$ words. Each word has degree $e$ and cuts at least $B$. Whenever $D$ represents a member of $A$, every word therefore belongs to $A$. The discarded letters supply the last factor. Taking probabilities proves the theorem. $\square$
