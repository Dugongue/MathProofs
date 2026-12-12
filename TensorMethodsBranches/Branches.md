# When can a branch return with prescribed Taylor coefficients?

Write $\tau=2\pi i$. Start at zero with the zero branches of $L_j(z)=\log(1-c_j z^M)$ for distinct positive integers $c_j$ and a positive integer $M$. Continue around any based loop avoiding the roots of these polynomials. A jet of length $M$ means the first $M$ Taylor coefficients, beginning with the constant term, after return.

**Theorem.** There is one fixed scalar germ $G$, a sum of polynomial multiples of products of two distinct such logs, and a fixed $M$, for which deciding whether a return jet equals

$$\tau^2(1,n,0,\ldots,0),\qquad n\in\mathbb N,$$

is computably enumerable complete under many-one reductions. The factors in every product come from opposite sides of a fixed bipartition. With only rational polynomial multiples of individual logs and a rational polynomial term, return to any specified finite jet over $\mathbb Q[\tau]$ is decidable, uniformly in all the data. Targets are exact expressions.

## From closed paths to integer equations

Every loop adds $\tau w_j$ to $L_j$, where $w_j$ is the sum of the winding numbers around its roots. Each root is simple and belongs to only one polynomial. Small based circuits and their inverses realize all integer vectors independently. Since each original log vanishes to order $M$, continuation gives

$$G=\sum_{r=0}^{M-1} z^r Q_r(L)\quad\Longrightarrow\quad
G_{\rm return}\equiv \tau^2 \sum_{r=0}^{M-1}z^r Q_r(w)\pmod {z^M}$$

for homogeneous quadratic forms $Q_r$. The high contact at zero prevents different equations interfering. For example, the forms $ab,xb,xy$ with targets $1,3,12$ require $x b=3$ and $a y=4$. The two anchor signs encode the same normalized answer.

Take a fixed computably enumerable complete set. By [Davis, Putnam, Robinson and Matiyasevich](https://www.isa-afp.org/browser_info/current/AFP/DPRM_Theorem/outline.pdf), membership is equivalent to solvability of one fixed polynomial equation with the input fixed as its first variable. Replace natural witnesses by sums of four integer squares. Write the resulting integer computation as a fixed list of addition, constant and multiplication gates with a final zero test.

For every wire take left and right integer windings $x_i,y_i$, and add anchors $a,b$ on the left and right. Use the first two forms $ab$ and $x_1 b$ with targets $1,n$ respectively, where wire 1 is the input. All other forms have target zero. Impose $x_i b-a y_i=0$ for each wire. The common value $u_i$ is its decoded integer. Addition uses $(x_i+x_j-x_k)b$, a constant uses $(x_k-c a)b$, multiplication uses $x_i y_j-x_k b$, and the last zero test uses $x_k b$. Indeed,

$$u_i u_j=(x_i b)(a y_j)=x_i y_j.$$

Conversely set $a=b=1$ and both copies of every wire equal to its value. Take $M$ equal to the number of forms. The congruence now proves both directions. Enumerating windings proves membership in the computably enumerable class.

For degree at most one, any prescribed truncation of each original log has computable rational coefficients. All return coefficients are affine in the windings with coefficients in $\mathbb Q[\tau]$. Transcendence of $\pi$ permits coefficient comparison in $\tau$. Clear denominators and solve the resulting linear integer system by Smith normal form.

## Connection to bilinear decidability

For any fixed integral bilinear map $B$, flatten a list of vector equations $\sum_{ij}d_{rij}B(u_i,v_j)=b_r$ into scalar coordinates. The same construction with one log per scalar variable and one slot per scalar equation gives an exact correspondence with jet targets $\tau^2 b_r$ in the flattened order. It preserves the bilinear map by evaluating it coordinatewise on the log vectors. Thus [Ganz, Theorem 2.7](https://hexagonmath.org/pdf/2612.00484v2#page=1) gives hardness for the varying systems of this restricted form for each nonzero $B$. The fixed-germ theorem above uses only ordinary integer multiplication and classical results.

The [Schanuel manuscript](https://github.com/openai/math/blob/main/preprints/Schanuels-conjecture-December-11-2026/build/main.tex) uses logarithmic periods and orders of vanishing in a transcendence argument. Here closed paths supply integer witnesses and the jets keep equations separate. This argument needs no transcendence conjecture. [Work on commuting unipotent maps](https://hexagonmath.org/pdf/2612.00876v1#page=18) already encodes Diophantine problems in orbits. The specific restriction investigated here is one scalar logarithmic germ, degree two, with a fixed truncation and one varying target coordinate. No priority claim is made.
