# Formal circuit cost of a determinant character in every positive characteristic

Let $k$ have characteristic $p>0$ and let $T$ be an $N$-cube with independent entries. Write $M_T(z)=\sum_{i=1}^N z_i T_i$ for its matrix of linear forms and define
$$
        I_N(T)=[z_1^{p-1}\cdots z_N^{p-1}]\det M_T(z)^{p-1}.
        \tag{1}
$$

**Theorem.** For fixed $p$ the formal polynomial (1) needs arithmetic circuits of size at least
$$
             \exp\left(\Omega\left(\frac{(\log N)^2}
                                           {(\log\log N)^2}\right)\right)
             \tag{2}
$$
for every sufficiently large $N$, using [OpenAI, Circuit lower bounds for Hamiltonian cycle and the permanent, Theorem 1.1](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026). The following formal substitutions give the transfer.

* In characteristic two, a projection at side $2n$ gives the directed Hamiltonian cycle polynomial on $n$ vertices. At side $O(n^2)$ one can require every basis contraction in all three modes to have rank at most two. Alternatively one can require support degree at most three and no repeated index pairs.
* In odd characteristic, the degree-$n$ part after an affine substitution at side $3n$ over an extension gives a nonzero constant times the permanent of size $n$. Two modes have basis contractions of rank at most three. Each individual matrix block is only three by three. The construction chooses a root of a fixed polynomial of degree $(p-1)/2$.

The lower bound therefore applies even to formal restrictions where the determinant decision has quite different algorithms. For example the sparse family in characteristic two admits [oracle-free comparison, search and counting](Sparse.md) over fixed finite fields, allowing hidden bases. This is a distinction between **computing a formal relative invariant** and deciding whether there is an isomorphism having a given determinant. The lower bound does not address arbitrary algorithms on finite points or oracle reductions in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

## 1. Transformation law

Use natural action on all three tensor factors. For $g=(g_1,g_2,g_3)$ we have
$$
       I_N(gT)=(\det g_1\det g_2\det g_3)^{p-1} I_N(T).
       \tag{3}
$$
Indeed left and right matrix actions give the last two factors immediately. For the label action take the top degree of the truncated ring $k[z]/(z_i^p)$. The ideal is preserved by substitution since $p$-th powers are additive. In degree $N(p-1)$ just one monomial survives. Elementary shears fix its class, permutations fix it as their sign to the power $p-1$ is one in $k$, and diagonal maps act by the stated power. This proves (3) over every extension.

A diagonal cube with diagonal entries one has value one. Adjoining isolated unit triples preserves (1), since on a block sum both the matrix determinant and the top coefficient factor. Thus projections of smaller sides suffice for all larger sides. For an actual comparison with nonzero source value, the ratio determines the indicated character. On the prime field that character is trivial. Over $\mathbb F_{p^e}$ for $e>1$ it is nontrivial, but a single character need not decide the special-linear question.

## 2. Characteristic two by coloring cycles

In characteristic two (1) is the weighted perfect matching sum of a tripartite three-uniform hypergraph. The determinant expansion has no signs and the label coefficient uses every label exactly once.

For each vertex $i$ of the complete loopless directed graph on $n\ge2$ vertices use two row indices $R_{i,c}$ and two column indices $S_{i,c}$ for $c\in\{0,1\}$, and two labels $B_i,E_i$. Give the following triples nonzero entries.
$$
\begin{array}{ll}
 (B_i,R_{i,c},S_{i,c}) & 1,\\
 (E_i,R_{i,c},S_{j,c}) & x_{ij}\quad (j\ne i).
\end{array}
$$
At vertex 1 omit the first type with $c=0$.

Exactly one color of row and column at each vertex is used internally. The other color must be used for both its outgoing and incoming edge. Thus matchings correspond to directed cycle covers with one constant color per cycle and the color at vertex 1 fixed. A cover with $b$ cycles contributes $2^{b-1}$ copies of its monomial. Only Hamiltonian cycles survive. This gives
$$
                           I_{2n}(T(x))=\mathrm{HC}_n(x).
$$
Two modes have all basis contraction ranks at most two, since each label uses at most two rows and each row at most two labels. The column mode may have large rank. We give two separate refinements with side $O(n^2)$.

### All three basis ranks at most two

For any original vertex of degree $d\ge1$ in a tripartite matching sum, call its mode $X$ and the others $Y,Z$ in some order. Split it into $d$ clones $x_i$ with one old edge each. Add new vertices $x_*$, $y_1,\ldots,y_d$, $z_1,\ldots,z_{d-1},z_*$ and unit edges
$$
    (x_i,y_i,z_i),\quad(x_{i+1},y_{i+1},z_i)\quad(1\le i<d),
            \qquad(x_*,y_i,z_*)\quad(1\le i\le d).
$$
The last type selects one $y_j$ and forces exactly $x_j$ to take its old edge. Indeed the $d-1$ chain vertices of $Z$ must use all other pairs $(x_i,y_i)$. For any omitted position $j$ there is one solution, matching $z_i$ to the left for $i<j$ and right for $i\ge j$, forced from the ends. The procedure adds $d$ net vertices per mode.

Apply this simultaneously to all original vertices, retaining old weights between the corresponding clones. Every original matching extends uniquely. Both $x_i$ and $y_i$ see two chain edges at most which share a partner, and one other edge, hence have contraction rank at most two. Each $z_i$ has degree two. Each starred vertex sees a single partner in one other mode and has rank one. This proves the first refinement.

### Degree at most three with no repeated pairs

Instead split every vertex into $d$ clones as above, again giving each one old edge. Between consecutive clones $x_i,x_{i+1}$ attach the following component with two additional local vertices $a,b$ in their mode, and three fresh vertices in each other mode, numbered $0,1,2$ locally. Give all six edges weight one:
$$
 \begin{array}{ccc}
 (x_i,0,0)&(a,1,1)&(b,2,2)\\
 (b,0,1)&(x_{i+1},1,2)&(a,2,0).
 \end{array}
$$
The last two coordinates form a six-cycle with exactly two perfect matchings, the displayed rows. Thus both $a,b$ are covered and exactly one of the two clones is consumed. The chain again gives a unique extension for any one omitted clone. No pair of indices is repeated inside this component. Distinct components share at most a clone, and original edges now use disjoint sets of clones. This gives the second refinement. There are $3(d-1)$ net additions per mode. Both size bounds follow since the initial number of edges is $O(n^2)$.

## 3. Odd characteristic by a cubic block

Write $p=2m+1$. Work over the algebraic closure for the substitution. Put
$$
                 H(t)=\sum_{j=0}^m \binom mj^2 t^j .
$$
There is a simple root $\lambda$. In fact $H(0)=1$ and $H(1)=\binom{2m}m\ne0$. The coefficient recurrence $(j+1)^2 H_{j+1}=(m-j)^2 H_j$ gives
$$
 t(1-t)H''+(1+(2m-1)t)H'-m^2H=0 .
$$
At any other point a root of multiplicity $e\ge2$ would give an uncancelled term of order $e-2$, as $e\le m<p$. Choose any root, which uses an extension of degree at most $m$.

For independent permanent variables $a_{ij}$ set $L_i=\sum_j a_{ij}z_j$. Use the label variables $(x_i,y_i,z_i)_{i=1}^n$ and a block diagonal matrix with $i$th block, suppressing subscripts,
$$
 \begin{pmatrix}
 x&0&y\\
 0&z&x\\
 y&x-L&(1+\lambda)x-\lambda z-L
 \end{pmatrix}.
$$
Its determinant is $-x(x-z)(x-\lambda z-L)-zy^2$. Each matrix row and column lies in one three-dimensional block, so the two matrix modes have basis ranks at most three.

In its $2m$-th power the coefficient of $x^{2m}y^{2m}$ is exactly
$$
          c z^{2m} H(\lambda+L/z),\qquad
                  c=(-1)^m\binom{2m}m .
$$
This is a polynomial identity after multiplication by the displayed power of $z$. Indeed the $y$ coefficient selects $m$ copies of the second term and one then takes the coefficient of $x^m$ in $(x-z)^m(x-\lambda z-L)^m$.

In each block the constant term in $L$ vanishes. The linear term is $c H'(\lambda)z^{2m-1}L$. If any block contributes a higher power, the total degree in the $a_{ij}$ exceeds $n$. To isolate the degree $n$ part replace $L_i$ by $t L_i$ throughout with one new variable $t$ and extract $[t^n]$. Thus
$$
 [t^n] I_{3n}(T(t,a)) =
       (c H'(\lambda))^n [z_1\cdots z_n]\prod_i L_i
       = (c H'(\lambda))^n \operatorname{per}_n(a).
$$
The extraction is necessary for this argument, since larger powers can also supply legal exponents of the $z_i$. The scalar is nonzero.

## 4. Circuit transfer and limits

An exact circuit of size $s$ for (1) over $k$ can be run over its algebraic closure. In characteristic two use the projection directly. In odd characteristic work with truncated coefficient lists through degree $n$ in $t$, using convolution at every multiplication. Including all input substitutions and final rescaling gives circuit size $\operatorname{poly}(n)(s+1)$ for the indicated hard polynomial in either case. The same reasoning applies to circuits for (1) with all coordinates outside the displayed support set to zero. Even if the matrix entries are independent indeterminates on that support, the rank bounds hold by the position arguments above. With unit padding choose $n=\Theta(N)$ or $\Theta(\sqrt N)$ as appropriate. The exact circuit lower bound in the cited theorem then gives (2). The implication uses the stated external lower bound. The substitution identities are independent of it.

In characteristic two every gradient coordinate of $I_{N+1}$ is a copy of $I_N$ on the cube deleting its three indices. The same circuit lower bound therefore holds for any specified coordinate as a formal polynomial. More generally for fixed $p$ the coefficient of $w^{p-1}$ in $I_{N+1}(T\oplus w)$ equals $I_N(T)$.

No pointwise lower bound over a fixed finite field follows from this transfer. For instance identities modulo the input field equations need not survive the substitutions and the coefficient step over an extension. Comparing a ratio only on pairs promised to be isomorphic is also a different computational task. This leaves both potential routes to ordinary TI available.
