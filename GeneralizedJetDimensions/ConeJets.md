# Iterated jets of isolated homogeneous hypersurface singularities

We give a partial answer to [Mustaţă, Question 5.10](https://arxiv.org/pdf/1404.7731#page=20). Let $k$ be algebraically closed of characteristic zero, and let $f$ be homogeneous of degree $d\ge2$ in $n$ variables with smooth projective zero locus. Write $X$ for the affine cone. Fix $r\ge2$.

**Theorem.** Put
$$
 \delta=n-2r-r!(d-1)^r .
$$
If $\delta\ge0$, all $r$-fold iterated jets of $X$ are irreducible, reduced local complete intersections of expected dimension. More generally this holds for the scheme of $A$-points for **every** finite local $k$-algebra $A$ of residue field $k$ and embedding dimension at most $r$, with no grading requirement. The inverse image of the cone vertex has codimension at least $\delta+r$. In particular these schemes are normal.

The necessary condition $n\ge d^r$ for pure dimension of all $r$-fold iterated jets is [Mustaţă, Proposition 5.8](https://arxiv.org/pdf/1404.7731#page=19). We do not close the gap in general or claim priority for the special cases. For $r=d=2$ we prove the assertion of irreducibility throughout the necessary range in §4.

## 1. Two multiplicity estimates

Put $L=\dim_k A$. Write $A=S/I_0$ where $S$ is the local ring of affine $r$-space at zero. Such a presentation follows by lifting generators of the cotangent space, using nilpotence. All statements below also apply over algebraically closed extension fields. For a proper ideal $I\supseteq I_0$, denote its Hilbert–Samuel multiplicity by $\mu(I)$.

We recall
$$
 \ell(S/I)\le\mu(I)\le r!\ell(S/I).
$$
For the first inequality take $r$ general constant linear combinations of generators as a reduction of $I$. Indeed the special fibre of the Rees algebra has dimension at most $r$, so linear Noether normalization gives these combinations. Finiteness in large degrees and Nakayama give $I^{j+1}=PI^j$ for all large $j$, with $P$ the ideal of the combinations. It is a parameter ideal, so the regular sequence formula gives $\ell(S/P)=\mu(P)=\mu(I)$, the last equality also following from the inclusions $P^j\subseteq I^j\subseteq P^{j-c}$ for fixed $c$ and large $j$. This argument applies if some of the original generators, such as those of $I_0$, are retained in addition to the $r$ combinations. In particular modulo $I_0$ one may take $r$ general linear combinations of the other generators alone.

For the second inequality take an initial monomial ideal $M$ of the contraction to the polynomial ring. All relevant quotients are supported at the origin. The initial ideal of the $j$-th power contains $M^j$. Rounding down each exponent after division by $j$ maps the monomials outside $M^j$ to those outside $M$, with at most $j^r$ preimages. Hence $\ell(S/I^j)\le j^r\ell(S/I)$, proving the bound by leading coefficients. In particular if $\overline I$ is the integral closure of $I$, then
$$
 \ell(S/\overline I)\ge\mu(I)/r!.
$$
Indeed the integral closure has the same multiplicity as $I$, by finiteness of the corresponding integral extension of Rees algebras and the same reduction argument.

Take $x\in\mathfrak m_A^n$. Put $I=I_0+(x_1,\ldots,x_n)$ and $J=I_0+(\partial_1 f(x),\ldots,\partial_n f(x))$, using any lifts. Write $p=d-1$. Then
$$
 \mu(J)\le p^r\mu(I).
$$
The homogeneous partials have no common projective zero by smoothness and Euler's identity. Thus every form of sufficiently large degree belongs to their ideal. Iterating this homogeneous expression shows every form of degree at least $pj+C$ belongs to its $j$-th power, for a fixed $C$. Substitute the lifts of $x$ and include the $I_0$ factors to get $I^{pj+C}\subseteq J^j$. In a product with $i<j$ factors from $I_0$, the remaining degree is at least $p(j-i)+C$. Comparing leading coefficients proves the claim.

## 2. Bounding the fibre by two linear projections

For $z\in A$ consider $f(x)=z$ in $A^n$. We claim that the locus with $x\in\mathfrak m_A^n$ has dimension at most $(n-1)L-\delta-r$ if $\delta\ge0$. Take the generic point of any irreducible component of this locus and work in an algebraically closed overfield $\Omega$ of arbitrarily large transcendence degree. Its coordinates in a basis of $A$ have transcendence degree equal to that component's dimension over $k$. In this paragraph $I,J,S$ are formed over $\Omega$ and $\mu=\mu(I)\ge1$.

Apply a constant linear change of coordinates $x\mapsto y$, over $k$. We may arrange simultaneously that

* $P=I_0+(y_1,\ldots,y_r)$ is a reduction of $I$,
* $Q=I_0+(\partial f/\partial y_{r+1},\ldots,\partial f/\partial y_{2r})$ evaluated at this point is a reduction of $J$, with $f$ written in the new coordinates.

Indeed the first $r$ rows of the coordinate matrix and the indicated columns of its inverse separately range over all independent frames of the required types. Each condition is true on a nonempty open by §1. Their inverse images intersect on the irreducible general linear group. The $k$-points are Zariski dense even after extending scalars to $\Omega$. We retain the original generators of $I_0$ in both reductions, as in §1.

First count the $r$ controlling coordinates $y_1,\ldots,y_r$, contributing at most $r(L-1)$ to transcendence degree because the residues are zero. Next count $y_{2r+1},\ldots,y_n$. Each belongs to $\overline P/I_0$, a subspace of $A_\Omega$ of dimension at most $L-\mu/r!$. Crucially this subspace is defined over the algebraic closure in $\Omega$ of the field generated by the controlling coordinates over $k$. Here coordinates refer to coefficients in the chosen $k$-basis of $A$. Indeed every automorphism fixing that field preserves $P$ and its integral closure. The unique row-reduced matrix of the subspace is therefore fixed by those automorphisms, so its entries belong to that algebraically closed field. Thus these $n-2r$ coordinates contribute at most $(n-2r)(L-\mu/r!)$.

Finally hold all those coordinates fixed and vary the other $r$ coordinates subject to $f(y)=z$. The differential in these variables has image $Q/I_0$ of dimension at least $L-p^r\mu$ by §1. Thus the remaining transcendence degree is at most $rL-L+p^r\mu$. This follows from the tangent-space bound on the fibre at the given geometric point, or directly by differentiating over the preceding field in characteristic zero. Summing gives
$$
 (n-1)L-r-\big((n-2r)/r!-p^r\big)\mu .
$$
For a bound independent of $\mu$, note more precisely that the saving beyond the initial $r$ is at least
$$
 (n-2r)\ell(S/\overline P)-p^r\mu
 \ \ge\ \delta\ell(S/\overline P)\ \ge\ \delta
$$
by §1, as claimed.

## 3. Consequences

For $z=0$ the scheme of $A$-points is cut out by $L$ equations in $nL$ variables. Over the smooth locus of $X$ it is locally an affine-space bundle by étale coordinates. This part is irreducible of dimension $(n-1)L$. The strict bound over the vertex forces every component to meet this open. This proves irreducibility, and the expected codimension gives the local complete intersection property. Smoothness of this scheme along the open and Cohen–Macaulayness give reducedness. With saving at least two we obtain normality by Serre's criterion. Taking
$$
 A=k[t_1,\ldots,t_r]/(t_i^{m_i+1}:1\le i\le r)
$$
proves the statement for iterated jets by the representing property.

The same proof applies in [the terminal incidence construction](../TerminalQuartics/README.md) with the power-sum block length $R\ge 2r+r!(D-1)^r+q$ for degree $D$. In place of the two-variable estimate there, apply §2 to the homogeneous sum of $D$-th powers in $R$ variables. For a nonzero centre the differential is surjective, so the unrestricted fibre bound is $(R-1)L$ for any right side. Thus every finite local test algebra of embedding dimension at most $r$ gives normal integral incidence schemes with the same codimension saving $q$. Every iterated jet of at most $r-1$ stages has terminal singularities by the same inversion of adjunction argument, taking one additional jet to bound discrepancies. The dimension of the original construction is chosen after $r$.

## 4. The sharp two-stage quadratic case

Suppose $r=d=2$ and $n\ge4$. Write $f=x_1y_1+x_2y_2+g$ in split coordinates, with $g$ in the remaining variables. For the two $x_i$ let $h$ be the colength of their ideal in $A$. At the vertex $h\ge1$. The ideals of colength $h$ vary in dimension at most $h-1$. Indeed a framed quotient is given by two commuting nilpotent matrices and a cyclic vector. With the first matrix of fixed Jordan type and centralizer dimension $z$, its orbit has dimension $h^2-z$. The second belongs to its centralizer and has trace zero, costing at least one dimension since the identity has nonzero trace. The cyclic vector contributes at most $h$. Subtract $h^2$ for the framing, as in [the length estimate](../TerminalQuartics/README.md). This proves the bound.

Thus the $x_i$ together vary in dimension at most $2(L-h)+h-1$. After fixing the remaining $n-4$ variables the linear equation on the $y_i$ has rank $L-h$, allowing dimension at most $L+h$. The sum is at most $(n-1)L-1$. Section 3 now proves irreducibility and the expected dimension for all such test algebras, including the boundary $n=4$.
