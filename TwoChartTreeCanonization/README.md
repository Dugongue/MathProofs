# Canonical tree realizations from two polynomial charts

Fix a field $k$ and $R=k[x,y]/(x,y)^h$. The size parameter includes $h$ and all local arrays. A behavior consists of scalar answers on observed finite ground terms of a fixed sorted signature. The input is any realization by finite free states, multilinear operations and linear observations over $R$. High-arity operations may be supplied as arrays on prescribed trees. Use the same signature, layouts, order conventions and coefficient coordinates for comparisons.

**Theorem.** There is a deterministic polynomial field-operation algorithm for the following tasks, with polynomial bit complexity over explicitly represented finite fields.

1. Construct a canonical free realization satisfying the simultaneous bounds of [two-variable Hankel lattices](../TwoVariableHankelLattices/README.md). In particular its rank at a sort or prescribed transition bond of generic rank $\rho$ and generic length $L$ is at most $\min\{L,(h+1)\rho-L\}$.
2. At each sort or bond compute a second rank, the generator number of the original Hankel row module, and allow a mixture of the two constructions. Minimize an arbitrary nonnegative weighted sum of ranks over the mixtures closed toward operation outputs, as defined below. A canonical optimal mixture and realization can be returned, also with prescribed upper bounds on individual ranks when feasible in this class.

The optimization is over the two specified module choices with a closure rule. No assertion of minimum rank over all free realizations is made. The main issue for the algorithm is that the lattice is defined by simultaneous conditions at infinitely many irreducible polynomials. We replace these conditions with two bounded univariate linear systems. No enumeration of irreducibles or choice of a generic field element is needed.

## 1. Finite intrinsic matrices

Expand the layouts by using a new sort at every internal bond and a separate operation label at each vertex. Resolve larger vertices into binary operations if given in that form, or use the explicit input tuples at an uncompressed vertex. To keep arity bounded one can always expand an explicit array by binary tuple formation in the input order and a final linear map. The artificial tuple dimensions and local array sizes are polynomial in the explicit array size, with a zero map handled separately if an input is zero-dimensional. Contract only artificial edges after the construction. The expanded observed terms correspond bijectively to the original ones.

A Hankel matrix pairs terms of a sort with observed one-hole contexts by substitution. Write $B_s,C_s$ for its row and column modules over $R$. They are finite-dimensional over $k$. Reachable submodules of input states are obtained by forward closure from constants, and context functionals by backward closure from observations using reachable siblings. All submodule operations reduce to $k$-linear algebra by taking scalar multiples by the basis monomials of degree below $h$. Each strict enlargement increases dimension. Pairing the two generating lists represents $B_s,C_s$ faithfully, since agreement on the opposite generators is agreement everywhere.

Select intrinsic finite lists by the following convention. Let
$$
a=\sum_s\dim_k B_s,\qquad b=\sum_s\dim_k C_s.
$$
Terms of height at most $a$ span the row modules. Indeed operations descend to rows by the one-hole substitution property, and their closure from zero becomes permanent at a stationary round. Similarly contexts of hole depth at most $b$ using sibling terms through cap $a$ span the columns. Order capped terms by root label and recursively by child tuple. Order capped contexts by bare observation or the operation adjacent to the hole, hole position, remaining parent context and sibling terms, recursively decreasing the depth cap on the parent context. Fix all these orders once.

On the complete capped lists select the first rows and columns strictly increasing the earlier $R$-span. This can be done with polynomial storage and work. At intermediate caps retain only the first evaluations increasing the previous $R$-span on input states and duals. A discarded evaluation is a combination of earlier ones, so its use anywhere in a tuple adds only combinations of earlier tuples by multilinearity. All prefix spans are preserved, including after the final pairing with opposite generators. Store terms and contexts by pointers to earlier lists and compare them using comparisons of subexpressions. The resulting Hankel blocks and the values on operations of selected tuples against selected contexts depend only on the behavior. Their computation requires polynomially many operations on the input arrays.

## 2. Two intrinsic modules

Put $S=k[x,y]$, $K=k(x,y)$, $A=S[t]/(t^h)$ with $x,y$ of degree one and $t$ of degree minus one. Substitute $x\mapsto xt$, $y\mapsto yt$ in every selected Hankel block and let $N$ be the $A$-span of its rows. It is an $S$-module generated by all $t^j$ multiples of the rows for $0\le j<h$. Write $M=K\otimes_S N$, $L=\dim_K M$ and $\rho=\dim_K M/tM$. The selected lists preserve all these objects by taking the same generating combinations as for the original rows and columns.

Inside $M$ let
$$
E=\bigcap_{\pi}N_{(\pi)}
$$
where $\pi$ runs over irreducibles of $S$ and localization inverts polynomials not divisible by $\pi$. The lattice theorem shows that $E$ is a finite graded free $S$-module inside the substituted coordinate space. It carries the action of $t$. All transitions and observations descend to $N$ and extend to $E$ by multilinearity and localization.

A module choice $Q=N$ or $Q=E$ gives rank
$$
d(Q)=\dim_k Q/(x,y,t)Q.
$$
For $E$ the lattice theorem gives the bound of the statement. For $N$, $d(N)=\dim_k B_s/(x,y)B_s$. In fact substituted rows generate $N$ and any original row generating list suffices, so one inequality follows. For the other, take a relation of their degree-zero images modulo $(x,y,t)N$. In expressions in terms of rows, the degree-zero scalar coefficients in $(x,y,t)A$ are sums of monomials $x^i y^j t^{i+j}$ with $i+j>0$. Taking the degree-zero part of the relation and setting $t=1$ modulo $(x,y)^h$ gives a relation modulo $(x,y)B_s$. This proves the reverse inequality.


## 3. Replacing all prime localizations by two charts

Inside the common rational space one has
$$
E=N[x^{-1}]\cap N[y^{-1}]. \tag{2}
$$
Indeed every irreducible misses at least one of $x,y$, giving the inclusion from right to left. Conversely the double dual description $E=N^{**}$ over $S$ from the lattice theorem commutes with these localizations by finite presentation. Over the first chart any graded module localized at $x$ is obtained from its degree-zero part by adjoining $x,x^{-1}$, since $x$ is a homogeneous unit of degree one. The degree-zero part of $N[x^{-1}]$ is a finite torsion-free module over $k[y/x]$, hence free. Torsion-freeness follows from the coordinate embedding, and finite generation from the homogeneous generators by shifting their degrees with powers of $x$. Thus $N[x^{-1}]$ agrees with its double dual there. The same argument works for $y$, proving (2).

Only graded pieces of degrees $1-h\le e\le0$ of $E$ are needed to choose generators. The lower limit follows from the ambient truncated coordinates. For the upper limit use a homogeneous free basis over $S$. No basis vector can have positive degree since $N$ is generated over $S$ in nonpositive degrees and spans $E$ over $K$. The same interval suffices for $N$ by its explicit generators. At $e=0$ one also needs the degree-one piece to account for $tQ_1$ in forming the quotient, which we compute by the same method.

A candidate homogeneous vector of degree $e$ in the ambient coordinates has homogeneous polynomial coefficients of degrees $e+j$ at $t^j$, with negative degrees zero. On the $x$ chart dehomogenize by setting $x=1$, $y=z$. Membership in $N[x^{-1}]$ is exactly membership in the $k[z]$-span of the dehomogenized $S$-generators. Indeed an expression after dehomogenization can be homogenized using any required powers of the invertible $x$, respecting the degree of each generator. On the second chart interchange $x,y$.

Here is an elementary degree bound making these tests linear. Suppose a univariate matrix and a right side have degrees at most $H$ and the matrix has rank $l$. If the system has a polynomial solution, it has one with coefficients of degree at most $(2l+2)H$. For $l=0$ the assertion is immediate. Choose $l$ independent columns and a nonzero square minor $\Delta$ on these columns. Reduce each remaining coefficient of any solution modulo $\Delta$. Each removed multiple of $\Delta$ times a column is a polynomial combination of the chosen columns by Cramer's rule on the selected rows and independence. Recover the chosen coefficients by the same rule on the new right side, of degree at most $H+lH$. The bound follows by expanding the determinants.

In our two chart tests $H=h$ suffices. Use unknowns for the candidate homogeneous vector and both bounded polynomial solutions, and equate coefficients over $k$. Projection of the solution space onto the candidate coordinates gives exactly $E_e$. The corresponding $N_e$ uses just the homogeneous multiples of its explicit generators. Compute $d(Q)$ and choose homogeneous lifts of a basis by eliminating the subspaces
$$
xQ_{e-1}+yQ_{e-1}+tQ_{e+1}
$$
in each required degree. These lifts generate $Q$ over $A$ by nilpotence modulo $(x,y)$ followed by induction on the bounded-below degree. In particular one can recover $L$ and $\rho$ by first taking the quotient by $(x,y)$ alone on $E$ to find an $S$-basis and then taking the rank of multiplication by $t$ over $K$. Polynomial matrices here have bounded degrees. Rational rank can be obtained by elimination over a single variable after homogeneous dehomogenization, or by polynomial minor ratios in two variables with degrees bounded by matrix size times entry degree.

## 4. Choosing modules and realizing transitions

Declare a choice closed toward outputs if every operation with at least one $E$ input has $E$ output. A transition respects these choices. With only $N$ inputs its image lies in $N$, and with any extended inputs its image lies in $E$. Scalar observations are unrestricted.

For each tuple of chosen homogeneous generators, compute the required output by expressing the inputs on the original substituted row generators after localization. Concretely use the $x$ chart solutions from Section 3, homogenized with powers of $x$. Transition values on original row tuples are already known from Section 1. Multiply the expressions and use multilinearity over the localized truncated ring. In binary arity only products of two such lists occur. Laurent powers of $x$ have polynomially bounded size. The final output belongs to the required unlocalized module, so all negative powers cancel. Solve for homogeneous coefficients on the chosen output generators by equating coordinates. The degrees are fixed by the difference between total input degree and output generator degree, so only polynomially many coefficients in $S[t]/(t^h)$ are needed. Use the same procedure for observations and constants.

Lift the resulting coefficients to their representatives of $t$-degree below $h$, then set $t=1$ and reduce modulo $(x,y)^h$. To verify this step, contract a complete observed term before setting $t=1$. The result has degree zero because the internal basis degrees cancel. Modulo $t^h$ it equals the original substituted answer by construction. Thus the discarded terms have coefficients in $(x,y)^h$, proving correctness after specialization. All decisions on intrinsic finite matrices may use fixed ordered elimination. The final arrays are identical for equal behaviors.

For the optimization assign each sort a vertex and place it on the source side for $E$, sink side for $N$. Join the source to the vertex at cost the weighted $N$ rank and the vertex to the sink at cost the weighted $E$ rank. From each child to the operation output draw a directed edge of cost greater than the sum of all finite choice costs. Forbid choices above prescribed rank caps by likewise charging that larger cost to their respective cut edges. Then a minimum cut avoiding large edges is exactly an optimal admissible mixture, and a cut of at least the large cost certifies infeasibility within this class. Standard polynomial minimum cut with nonnegative rational weights suffices. Break ties canonically by fixing sides in vertex order when the optimum can still be attained. All-$E$ gives the first assertion independently of this optimization.

## 5. Neither choice always dominates

For $h=3$, consider a signature of two constants and linear observations only. The displayed rows can be realized as constant vectors with coordinate projections.

* For rows $(x^2)$ and $(y^2)$ the original module needs two generators. The substituted lattice is $S t^2$ after the two chart intersections, giving rank one.
* For rows $(x,x^2)$ and $(y,0)$ the original module needs two generators, as seen from the independent linear parts. Write
$$
f_1=(xt,x^2t^2),\quad f_2=(yt,0),\quad g=(t^2,0).
$$
These are independent over $K$. The module $N$ is $Sf_1+Sf_2+(x,y)g$, since $tf_1=xg$ and $tf_2=yg$. Its two-chart extension is $Sf_1+Sf_2+Sg$. Multiplication by $t$ vanishes modulo $(x,y)$ there, so the extended rank is three.

Disjoint sorts with these two behaviors therefore strictly benefit from mixing. The construction adds the closure restriction precisely to retain a direct proof of compatibility where operations connect sorts. $\square$
