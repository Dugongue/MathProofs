# A fixed integral bilinear map with six left variables

Assume Theorem 1.1 of Sun and Xie’s preprint. There is a fixed integer bilinear map \(B\colon\mathbb Z^6\times\mathbb Z^N\to\mathbb Z^p\) and a fixed polynomial vector \(c(a)\) such that deciding \(c(a)\in B(\mathbb Z^6,\mathbb Z^N)\), for \(a\in\mathbb N\), is complete among computably enumerable problems under computable many-one reductions. For every input \(a\), the same equations have explicit solutions over both \(\mathbb Z[1/2]\) and \(\mathbb Z[1/3]\). With seven left variables, the varying part of the right-hand side can be confined to a single entry. The right dimension \(N\) is fixed by the construction. [Sun and Xie, Theorem 1.1](https://hexagonmath.org/pdf/2612.00568v1#page=2)

## Exact encoding over a ring

Let \(R\) be a commutative ring with identity. Write an integer polynomial in a parameter \(a\) and \(r\) indeterminates \(z\) as
\[
F(a,z)=\sum_{k,\mu} c_{k,\mu}a^k z^\mu .
\]
Choose \(d\) at least the degree in \(a\), and let \(M\) be a finite set of exponent vectors containing \(0\) and all exponents appearing in \(F\). Include all predecessors along one path from each exponent to \(0\), with one predecessor \(\mu-e_i\) fixed for every nonzero \(\mu\in M\). This gives a finite set by taking, for example, all coordinatewise divisors of the exponent vectors appearing in \(F\).

Use left variables \(x_0,\ldots,x_r\) and right variables \(y_{k,\mu}\) for \(0\le k\le d\), \(\mu\in M\). Write these equations:
\[
\begin{aligned}
x_0 y_{k,0}&=a^k && (0\le k\le d),\\
x_0 y_{k,\mu}-x_i y_{k,\mu-e_i}&=0 &&(\mu\ne0),\\
x_0\sum_{k,\mu}c_{k,\mu}y_{k,\mu}&=0 .
\end{aligned}
\]
The matrix coefficients are fixed. Only the seed rows depend on the input, and the zeroth seed is \(1\).

If the equations hold, \(u=x_0\) is a unit because \(x_0y_{0,0}=1\). Put \(z_i=u^{-1}x_i\) and \(b_{k,\mu}=u y_{k,\mu}\). The seed and predecessor rows force \(b_{k,\mu}=a^kz^\mu\) by induction on \(|\mu|\). The last row is exactly \(F(a,z)=0\). Conversely, any such \(z\) and any \(u\in R^\times\) give a solution by taking \(x_0=u\), \(x_i=uz_i\), and \(y_{k,\mu}=u^{-1}a^k z^\mu\). The formulas give inverse maps over every \(R\), including rings with zero divisors. In particular the integral bilinear solution set has two points over each integral root, one for each sign of \(u\). Setting \(x_0=1\) makes the solution set the exact graph of the monomial evaluations.

For the alternative with one varying right-hand entry, move \(a\) into the list of monomial indeterminates and add one left coordinate \(x_a\). Use a single seed \(x_0y_0=1\) and one more row \(x_a y_0=a\). Apply the same predecessor construction to monomials in \(a,z\). The extra row gives \(u^{-1}x_a=a\), so the identical proof applies. This formulation uses \(r+2\) left variables. Its right-hand side is \((1,a,0,\ldots,0)\) in the order with the anchor and pin first.

There is a version with at most three signed products per row, at most two rows per right variable, and primal pathwidth at most \(r+3\) in the first encoding or \(r+4\) in the second. The primal graph joins variables occurring in the same row. Use separate monomial chains, with a fresh seed \(x_0y=c_{k,\mu}a^k\) for each term in the first encoding. In the second, seed with \(c_{k,\mu}\) and take \(k\) additional steps multiplying by the normalized \(x_a\). Each later row computes the next product by one left coordinate. Accumulate the evaluated terms in order using right variables \(s_j\) with rows \(x_0s_0=0\), \(x_0s_j-x_0s_{j-1}-x_0y_{\mathrm{end},j}=0\), and \(x_0s_{\mathrm{last}}=0\). The unit row and, in the second encoding, the parameter pin share one other right variable. Each right chain variable appears in its defining row and its unique next use. A path decomposition keeps the left variables in every bag, and includes at most three right variables: the old sum and two adjacent wires during a chain, or the old sum, new sum and term at the addition. The anchor and pin fit in initial bags. For \(r=5\) this gives pathwidth eight with six left variables and nine with seven.

## Local solubility at the same width

Let \(K\subseteq\mathbb N\) be a fixed computably enumerable complete set. By Theorem 1.1 there is a fixed integer polynomial \(Q(a,z)\) in five witness variables \(z_1,\ldots,z_5\) whose integral zero set at \(a\) is nonempty exactly when \(a\in K\). Use
\[
g(T)=(2T-1)(3T-1),\qquad F(a,z)=g(z_5)Q(a,z).
\]
The factor \(g\) has no integer root, so \(F\) has exactly the same integral roots as \(Q\) for each \(a\). Over \(\mathbb Z[1/2]\), set \(z_5=1/2\) and the other \(z_i=0\). Over \(\mathbb Z[1/3]\), use \(z_5=1/3\). These two sections also give points over \(\mathbb Q\), \(\mathbb R\), \(\mathbb Z_{(\ell)}\), and \(\mathbb Z_\ell\) for every prime \(\ell\), since at least one of 2 and 3 is invertible in each local ring. Solutions modulo every positive integer follow from solutions at prime powers and the Chinese remainder theorem. The exact bilinear encoding carries each point across with \(u=1\).

Using \(r=5\) gives the claimed six and seven left variables. Membership on the designated inputs is c.e. by enumeration of integral left and right tuples. The equivalence with membership in \(K\) proves c.e.-completeness. More generally, using the representation for any c.e. set in place of \(K\) realizes that set exactly on the polynomial right-hand-side curve.

The stronger promise of a solution over every \(\mathbb Z[1/q]\) for \(q\) prime uses the same five coordinates. Replace \(g(z_5)\) by
\[
M(z)=(z_1z_2-1)^2+(z_1-2-z_3^2-z_4^2-z_5^2-z_5)^2 .
\]
If \(M(z)=0\) over \(\mathbb Z\), the first square forces \(z_1=\pm1\) and the second forces \(z_1\ge2\), a contradiction. For a prime \(q\), set \(z_1=q\) and \(z_2=1/q\). Every nonnegative integer \(m\) has the form \(r^2+s^2+t^2+t\) for integers \(r,s,t\). Apply the three-square theorem to \(4m+1\), which is outside the excluded form \(4^j(8b+7)\). Exactly one square is odd, and writing its root as \(2t+1\) and the others as \(2r,2s\) gives the formula. Use it for \(m=q-2\) to obtain \(M(z)=0\) over \(\mathbb Z[1/q]\). Thus \(M Q\) preserves the integral predicate and gives the same bilinear bounds with a solution over every ring obtained from \(\mathbb Z\) by inverting a nonempty set of primes. It also supplies \(\mathbb Z_\ell\)-points, by choosing \(q\ne\ell\). [Three-square formula, also used by Sun and Xie](https://hexagonmath.org/pdf/2612.00568v1#page=2)

There is also a version preserving all the original rational roots while supplying points over every \(\mathbb Z_\ell\) and over \(\mathbb R\). For this use
\[
 h(T)=(T^2-13)(T^2-17)(T^2-221),\qquad F(a,z)=h(z_5)Q(a,z).
\]
The factor \(h\) has no integer root. Since \(\mathbb Z\) is a domain, the integral roots of \(F(a,\cdot)\) equal those of \(Q(a,\cdot)\) for every \(a\). The same equality holds over \(\mathbb Q\), since an integer that is a rational square is an integer square.

There is a root of \(h\) over \(\mathbb R\) and over every \(\mathbb Z_\ell\). For an odd prime \(\ell\) different from \(13\) and \(17\), at least one of \(13,17,13\cdot17\) is a nonzero square modulo \(\ell\), by multiplicativity of the quadratic character, and its square root lifts by Hensel’s lemma. At \(\ell=13\), \(17\equiv2^2\), and at \(\ell=17\), \(13\equiv8^2\). At \(\ell=2\), \(17\equiv1\bmod 8\) is a square in \(\mathbb Z_2\). Over \(\mathbb R\) take \(\sqrt{13}\). Choosing \(z_5\) equal to a local root and the other witnesses zero gives a solution of \(F\) for every parameter. The exact bilinear encoding carries each local solution across with \(u=1\). It also gives a solution modulo every positive integer by the Chinese remainder theorem. The five original witness slots suffice because the new factor uses the existing coordinate \(z_5\).

## Natural-number and rank-one forms

Sun–Xie’s four-natural-witness representation yields a fixed integer bilinear map with five left coordinates whose c.e.-complete test uses natural-number left and right tuples. The anchor \(x_0y_{0,0}=1\) forces both factors to be \(1\), and the seeded products \(a^kz^\mu\) are natural numbers. The integer coefficients in the equations may have either sign. [Sun and Xie, Proposition 9.4](https://hexagonmath.org/pdf/2612.00568v1#page=63)

The signed result also has an exact rank-one formulation. Replace each product \(x_i y_{k,\mu}\) by a matrix entry \(Z_{i,(k,\mu)}\), impose the same linear equations on the entries, and require all \(2\times 2\) minors to vanish. The observed entry \(Z_{0,(0,0)}=1\) shows that all entries factor as
\[
Z_{i,(k,\mu)}=Z_{i,(0,0)}Z_{0,(k,\mu)}.
\]
Thus the six-row matrices satisfying these equations are in bijection, over every commutative ring with identity, with the roots of \(F\). The last five entries of the anchor column read the five witnesses and uniquely determine the matrix for fixed input. The local roots therefore yield rank-one solutions over all of the same local rings. This problem uses linear constraints on entries of the unknown matrix.

## A determinant with five scalar slots

Normalize \(x_0=1\) in the six-left system. The seed and predecessor rows give \(L(z)y=b(a)\), where \(L(z)\) is unit lower triangular after ordering columns and rows by monomial degree. The vector \(b(a)\) has the specified powers of \(a\) on seed rows and zero on predecessor rows. The last equation is \(\lambda y=0\) for a fixed coefficient row \(\lambda\). The block matrix
\[
D(a,z)=\begin{pmatrix} L(z)&b(a)\\ \lambda&0\end{pmatrix}
\]
has determinant \(-\lambda L(z)^{-1}b(a)=-F(a,z)\) over every commutative ring. This follows by subtracting from the last row the combination of preceding rows with coefficient row \(\lambda L(z)^{-1}\) and using \(\det L(z)=1\). Over any field its rank is at least its size minus one, and singularity has corank one. Integral singularity with five scalar slots shared by repeated entries of this single fixed-size template is therefore c.e.-complete. The input sits in one column, and the construction with \(M Q\) gives a singular matrix over every prime inversion.

## Preserving free integer parameters

The same witness counts apply to any c.e. relation \(S\subseteq\mathbb Z^j\) with fixed \(j\ge1\). The polynomial \(J(n)=2n^2+n\) injects \(\mathbb Z\) into \(\mathbb N\), since \(J(n)-J(m)=(n-m)(2(n+m)+1)\). The polynomial \(C(s,t)=(s+t)(s+t+1)+2t\) injects \(\mathbb N^2\) into \(\mathbb N\), since it is twice the Cantor pairing function. Applying \(J\) in each slot and iterating \(C\) gives an injective integer-polynomial tuple code \(E\). The image \(E(S)\) is c.e., so compose its Sun–Xie representation in the parameter with \(E\). This produces a polynomial in the original free arguments with four natural or five integer witnesses, without allocating a separate witness for the tuple code. [Sun and Xie, Theorem 1.1 and Proposition 9.4](https://hexagonmath.org/pdf/2612.00568v1#page=2)

## A fixed marked extension problem

There is one finite four-dimensional CW pair \((X,A)\), with \(A=S^2\vee S^2\), such that extending the marked based map \(f_a:A\to S^2\) of degrees \((1,a)\) is c.e.-complete as \(a\) ranges over the natural numbers. For every \(a\), the composites of \(f_a\) with rationalization, localization at any prime, and completion at any prime all extend. Every Whitehead product in the attaching maps uses at least one sphere from a distinguished set of seven, consisting of the two marked spheres and the five signed witness spheres.

Use the seven-left system for \(F=M Q\), with right-hand side \((1,a,0,\ldots,0)\). Put the left anchor and the parameter on the two marked spheres, and put the remaining left and right variables on distinct unmarked two-spheres, all in a wedge at the basepoint. For each equation attach one four-cell using the corresponding integer combination of Whitehead products. Replace the anchor right-hand side \(1\) by \([\iota_0,\iota_0]\) and the parameter right-hand side \(a\) by \([\iota_a,\iota_0]\), both subtracted in their respective rows. Here \(\iota_0,\iota_a\) are the marked sphere inclusions. All coefficients and attaching maps are now fixed. A candidate map on the wedge is given by the degrees on the unmarked two-spheres. Since \([\iota,\iota]=\pm2\eta\) for a generator \(\iota\) of \(\pi_2(S^2)\) and \(\eta\) of \(\pi_3(S^2)\), the image of each attaching map is the corresponding bilinear residual times \(\pm2\eta\). All cells fill exactly when the equations hold with left anchor \(1\). The normalized solutions constructed above give that anchor. The converse follows from the same degree equations, so the marked extension problem is c.e.-complete. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, §§ 5–6](https://arxiv.org/abs/1302.2370)

For the completed sphere, \(\pi_2\) and \(\pi_3\) are \(\mathbb Z_\ell\), with the completion map sending the integral generators to their images. The Whitehead product on these groups is multiplication followed by multiplication by \(\pm2\). Indeed it is additive in each argument and consequently continuous for the \(\ell\)-adic topologies, since a difference in \(\ell^m\mathbb Z_\ell\) in one argument gives a difference in \(\ell^m\mathbb Z_\ell\) in the result. Naturality identifies the pairing on the dense subgroup of integral arguments, so the formula follows everywhere. The \(\mathbb Z_\ell\)-solutions with anchor \(1\) therefore give maps of the wedge extending the specified boundary composite, and every attaching map has zero image. This yields the extension to \(X\). [Bousfield–Kan, *Homotopy Limits, Completions and Localizations*](https://link.springer.com/book/10.1007/978-3-540-38117-4)

For rationalization or localization at any set of primes, \(\pi_2\) and \(\pi_3\) are the corresponding localization of \(\mathbb Z\). Multiplication by every inverted integer is invertible on both groups, so the pairing is bilinear over the localized ring. Naturality again gives the same formula. The localized solutions with anchor \(1\) give extensions whenever at least one prime is inverted.
