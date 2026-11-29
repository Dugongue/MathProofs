# Three coefficients of the cross-polytope chromatic polynomial

Peter Kagey's OEIS A334279 note asks for three coefficient identifications. The linear and third-highest identifications hold. The second-highest coefficient has a minus sign. At \(n=2\) the cross-polytope graph is the square, whose polynomial is \(x^4-4x^3+6x^2-3x\), whereas A046092(1) = 4. [A334279](https://oeis.org/A334279)

Write \(P_n\) for the chromatic polynomial of the complete multipartite graph with \(n\) parts of size 2. In a proper colouring, one may use a colour on both vertices of a part, but no colour may cross parts. Fix the set of \(j\) parts whose vertices have one common colour. The proper colourings in this case are injections from a set of size \(2n-j\) into the colour palette. Summing over the choice of parts gives
\[
P_n(x)=\sum_{j=0}^n {n\choose j}(x)_{2n-j},
\]
where \((x)_r=x(x-1)\cdots(x-r+1)\).

For \(n\ge1\) the linear coefficient is
\[
-\sum_{j=0}^n (-1)^j{n\choose j}(2n-1-j)!=-\mathrm{A161131}(2n-1).
\]
The coefficient of \(x\) in \((x)_r\) is \((-1)^{r-1}(r-1)!\). Inclusion–exclusion on the \(n\) odd positions gives the permutation count in A161131. [A161131](https://oeis.org/A161131)

There are \(E=2n(n-1)\) edges and \(t=8{n\choose3}\) triangles. Inclusion–exclusion over edges gives the second-highest coefficient \(-E\) and the third-highest coefficient \({E\choose2}-t\). Imposing equality along selected edges reduces the number of free colours by exactly two only for two-edge sets and triangles. These have opposite inclusion–exclusion signs. The corrected identification is \([x^{2n-1}]P_n(x)=-\mathrm{A046092}(n-1)\). [A046092](https://oeis.org/A046092)

For the remaining identification put \(m=n-1\) and \(q=2m+1\). A212689(q) counts ordered quadruples of elements in a \(q\)-point interval with \(2|w-x|>q+|y-z|\). Set \(|w-x|=m+1+j\), where \(0\le j<m\). There are \(2(m-j)\) choices for \((w,x)\). The permitted \((y,z)\) have distance at most \(2j\), so there are \(q+2\sum_{e=1}^{2j}(q-e)=(2m+1)+(8m+2)j-4j^2\) choices. The resulting sum is
\[
\sum_{j=0}^{m-1}2(m-j)\big((2m+1)+(8m+2)j-4j^2\big)
 =\frac{m(m+1)(6m^2+2m+1)}{3}.
\]
The identity follows from the sums of powers through degree three. This is exactly \({2m(m+1)\choose2}-8{m+1\choose3}\), and the empty sum covers \(m=0\). [A212689](https://oeis.org/A212689)

The Lean statement gives the literal conjunction for a polynomial realizing the count of finite proper colourings. The Lean proof constructs that polynomial for every \(n\), proves uniqueness and gives the corrected second-highest coefficient for every positive \(n\). The case \(n=2\) then refutes the published positive sign.

