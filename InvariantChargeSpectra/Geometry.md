# A single smooth projective family realizes the spectra

**Theorem.** There are a smooth projective geometrically simply connected variety $Y/\mathbb Q$ with ample canonical bundle, a rational point $a$, an elliptic curve $E$ with a rational point $P$ of infinite order, a positive integer $m$ and a closed family $L\subset Y^m\times E^3$, smooth and proper over $E^3$, with the following property. Over every field $F$ of characteristic zero the events

$$
A_{e,i}=\{n:L_{eP,iP,nP}(F)\cap [a^m]_{R,Y^m(F)}\ne\varnothing\}
$$

are a universal enumeration of computably enumerable arrays. Here $R$ denotes connection by a finite chain of rational curves over $F$. All positive instances already have rational witnesses.

Consequently under ZF with a charge, every spectrum in the [characterization theorem](Spectra.md) occurs at some fixed $e$, uniformly over all such fields, with the same computable labeling and the full prescribed marginal property. In a single row $i=0$ the [five index classifications](Diophantine.md) hold as $e$ varies. A single charge attaining a prescribed interior rational on every row is a $\Pi^0_3$-complete existence test. Here “single” requires the same charge on all rows of the given input. The incidence sets themselves do not change on extending the field.

## A quadratic orbit

Take $E:y^2=x^3-2$, $P=(3,5)$, of infinite order by Nagell–Lutz since $25$ does not divide $108$. On $B=E^2$ use the automorphism $T(x,y)=(x+P,y+2x+P)$. Its two-sided orbit of $(0,0)$ is precisely $(hP,h^2P)$ for integral $h$. We construct $Y$ containing $B$ so that the intersection of the class of the origin with $B$ is exactly this orbit.

For a very ample line bundle $J$ on $B$, embed the vertices by $J^2$. In the direct sum of this coordinate space with the dual sections of $J\otimes T^*J$, map the projective bundle of lines in $J^\vee\oplus T^*J^\vee$ by the functionals

$$
s\mapsto (u\otimes u)s(x)+(v\otimes v)s(Tx),\qquad
t\mapsto (u\otimes v)t(x)
$$

at $[u:v]$ over $x$. These give a morphism by basepoint freeness in the interior and at the endpoints. Write $Z\subset\mathbb P^r$ for the reduced image. Each fibre is an embedded conic joining $x$ to $Tx$, since these distinct vertices are linearly independent as projective representatives and the mixed coordinate is in a separate space. Its interior determines $x$ by the very ample mixed system. Properness ensures that every geometric point of $Z$ comes from the bundle.

A rational curve meeting an interior therefore induces a rational map from the projective line to $B$, extending by properness and constant since an abelian variety contains no rational curves. The whole curve lies on that one conic by closedness. A curve in the vertices is constant. Distinct interiors are disjoint. Thus vertex reachability is precisely the orbit relation, with every edge accessible over the field of its initial vertex.

## Making the target smooth

We include the construction so the geometric input can be checked independently. Take $c$ equations of one sufficiently large degree $b>r+1$ generating the ideal sheaf of $Z$, and $N>c+r+2$. A smooth hypersurface $D\subset\mathbb P^{N+1}$ with no rational curve through $p=(1:\cdots:1)$ is given, for $k=N+2$ and $d>k(k-2)$, by

$$
X_1^d+\cdots+X_{k-1}^d=(k-1)X_k^d.
$$

Here is the polynomial argument, related to [de Bondt's polynomial Fermat decomposition](https://arxiv.org/abs/0707.0434). Over an algebraically closed field of characteristic zero dehomogenize the coordinate forms of a proposed curve through $p$ in a chart containing that parameter. All are nonzero. Powers of pairwise nonproportional polynomials in this list are independent. Otherwise take a minimal dependence with $s\ge3$ terms and divide the underlying polynomials $g_i$ by their common gcd. Write $D_0>0$ for their maximum degree. The Wronskians omitting any one power are nonzero scalar multiples of each other by minimality and multilinearity. Nonvanishing follows by choosing a basis of distinct degrees and taking the leading Vandermonde determinant. At each finite root omit a term nonvanishing there. Each remaining column loses at most $s-2$ orders from differentiation. Summing at roots gives

$$
d\sum\deg g_i-(s-2)\sum\deg\operatorname{rad}(g_i)
\le\deg W\le d(\sum\deg g_i-D_0)-(s-1)(s-2)/2,
$$

where the upper bound omits a maximal-degree term. This contradicts $d>s(s-2)$. Grouping proportional forms in the hypersurface equation therefore gives a vanishing subsum for each group. At $p$ the coefficients $1,\ldots,1,-(k-1)$ have no proper nonempty vanishing subsum. All coordinates are proportional.

On $\mathbb P^r\times D$ lift the equations to sections of $\mathcal O(b)\boxtimes\mathcal O_D(h)$ with the prescribed restrictions over $p$, for $h\ge3$. For every initial segment of $j$ equations, at any common zero over $p$ their transverse derivatives vary freely by first-jet separation. Rank failure has codimension $N-j+1>r$. Away from this fibre variations prescribe arbitrary first jets, by multiplying a section separating jets by the square of a linear form on the base vanishing at $p$ and nonzero at the given base point. Thus simultaneous vanishing and derivative rank failure there have codimension $j+(r+N-j+1)$, greater than the ambient dimension. Incidence dimension bounds for all initial segments leave a nonempty parameter open, hence rational choices.

The final smooth complete intersection $Y$ has fibre $Z$ over $p$. It has ample canonical bundle by adjunction in both factors. Geometric connectedness and simple connectivity follow by the Lefschetz hyperplane theorem applied first to $D$ and then to the successive smooth ample sections, all of dimension at least two. A chain through the origin projects constantly to $p$ one curve at a time, proving the desired orbit assertion. The argument through geometric points works over any characteristic-zero field, and the actual orbit steps from the origin are rational.

## The fixed family

Apply [Davis–Putnam–Robinson–Matiyasevich](https://www.mathnet.ru/eng/im1910) to one universal c.e. relation on triples $(e,i,n)$. Express nonnegativity by sums of four squares and compile the polynomial into finitely many integer variables, affine equations and multiplications. Include input variables and constrain them to the three parameters. Let the number of variables be $t$.

Start with $t$ pairs $(z_j,w_j)\in E^2$ and the three base coordinates. Output these pairs themselves as slots of $B\subset Y$. Append one slot $(0,D)$ per affine residual $D$, evaluated by the elliptic group law with constants in multiples of $P$. For a multiplication $h_k=h_i h_j$ append

$$
(z_i+z_j,w_i+w_j+2z_k).
$$

The graph over the base of this list is closed and isomorphic to $E^{2t}\times E^3$ because the initial slots retain all inputs. This is the claimed smooth proper family. Membership in the product class is coordinatewise, by projection and by moving one factor at a time. The initial slots impose $(z_j,w_j)=(h_jP,h_j^2P)$. The orbit test on the appended slots enforces every affine residual and the identity $(h_i+h_j)^2=h_i^2+h_j^2+2h_k$ exactly, since $P$ has infinite order. Conversely any integer solution supplies rational slots in the class. Standard universal indexing lets one repeat a single set on every row or put any given uniformly enumerable array into one slice. This proves all claims.
