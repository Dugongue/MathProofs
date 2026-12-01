# Reconstructing words in polynomial-growth regular languages

For finite words \(w,v\), let \(\binom wv\) count the index subsets whose increasing readout is \(v\). A query consists of a fixed word \(v\) and returns this integer. The queried word \(w\) belongs to a known regular language \(\mathcal L\).

**Theorem 1.** A regular language admits a finite set of fixed queries distinguishing every pair of its words if and only if it has polynomial growth. For a polynomial-growth language the queries can be constructed explicitly. Besides the one-letter queries, they all have the form \(a^j b\) with two distinct letters \(a,b\), using just one orientation of each pair. Their number and lengths depend on the language and are independent of the unknown length or loop multiplicities.

For fixed \(\mathcal L\), the algorithm recovers a random-access representation of \(w\) in deterministic time polynomial in the bit length of the answers. It can emit \(w\) with an additional cost of \(O(|w|\operatorname{polylog}(|w|+2))\). It works without knowing the length beforehand and even when multiple regular expressions or different exponent tuples describe the same word.

This answers the length-dependence and sufficient-query parts of Golafshan, Huch and Rigo's Problem 1 for any number of loops, and for a finite union of loop expressions at once. The query bound here is explicit and does not claim the minimum for a specified language. Their exact two-loop query analysis and sufficient real-injectivity test are complementary. [Golafshan–Huch–Rigo, Problem 1 and Proposition 7](https://orbi.uliege.be/bitstream/2268/336473/1/temp.pdf)

## 1. A polynomial that records how two letters interleave

Order the alphabet once. For \(a<b\), define
\[
G_{a,b}(w;X)=\sum_{i:\,w_i=b}X^{r_i},
\qquad
r_i=|\{j<i:w_j=a\}|.
\]
If \(w\) contains \(A\) copies of \(a\), the coefficient of \(X^r\) is the number of \(b\)'s in gap \(r\) of the \(a\)-skeleton, for \(0\le r\le A\). Therefore \(G_{a,b}\) and \(A\) determine the projection of \(w\) onto \(\{a,b\}\). Also
\[
\binom{w}{a^j b}=\sum_{i:\,w_i=b}\binom{r_i}{j}=[T^j]G_{a,b}(w;1+T).
\]
Thus these ordinary queries give consecutive Taylor coefficients of a concrete polynomial at \(X=1\).

The one-letter counts and all two-letter projections determine the original word. Distinguish each copy of each letter by its occurrence number from the left. The projections specify the order of every pair of copies of different letters, and the labels prescribe the order of copies of the same letter. This gives the original total order, including all repeated letters.

## 2. One finite difference makes the polynomial sparse

A regular language of polynomial growth is a finite union of templates
\[
u_0v_1^{\gamma_1}u_1\cdots v_t^{\gamma_t}u_t,
\qquad \gamma_i\in\mathbb Z_{\ge0},
\]
with fixed words \(u_i\) and nonempty fixed words \(v_i\). The templates can be computed from a deterministic automaton. For completeness, trim the automaton to useful states. If a useful strongly connected component has a state with two distinct outgoing edges inside the component, determinism gives different first letters for two positive return walks based at that state. Raise the two return words to powers to make their lengths equal. Arbitrary concatenations of \(r\) such blocks give \(2^r\) distinct words of a common length after appending fixed entrance and exit words. Hence polynomial growth forces every component containing an edge to be a single directed cycle internally. A singleton with no internal edge contributes no loop. The component graph is acyclic. There are finitely many choices of component path, entry and exit states, and transitions between them. Inside each cyclic component the path is some number of complete turns followed by a fixed segment. This gives the templates and shows the regular growth dichotomy used below.

Fix \(a<b\). For this pair let \(D\) be the least common multiple of the positive values \(|v_i|_a\) across all the templates, with \(D=1\) if there are none. Write \(E_w(X)=(1-X^D)G_{a,b}(w;X)\). A segment starting after \(A_0\) letters \(a\) contributes with a shift \(X^{A_0}\).

For a fixed \(u\), the unshifted contribution to \(E_w\) has at most \(2|u|_b\) terms. For a loop \(v^\gamma\), put \(p=|v|_a\). If \(p=0\), the contribution is \(\gamma|v|_b(1-X^D)\), with at most two terms if \(|v|_b>0\). If \(p>0\), let \(c=D/p\). The contribution is
\[
G_{a,b}(v;X)(1-X^{p\gamma})\sum_{r=0}^{c-1}X^{pr}.
\]
Indeed \(G_{a,b}(v^\gamma;X)=G_{a,b}(v;X)\sum_{r=0}^{\gamma-1}X^{pr}\), and multiplying this geometric sum by \(1-X^{pc}\) gives \((1-X^{p\gamma})\sum_{r=0}^{c-1}X^{pr}\). This is valid also when \(\gamma=0\). The displayed contribution has at most \(2c|v|_b\) terms. Actual coincidences and cancellations can only reduce the count.

Take \(B_{a,b}\) to be the maximum of one and the largest sum of these term bounds over a template. This is a computable constant. In any word of the language \(E_w\) has at most \(B_{a,b}\) monomials. The number of probes is at most
\[
|\Sigma|+\sum_{a<b}(2B_{a,b}-2),
\]
and their maximum length is at most \(\max(1,\max_{a<b}(2B_{a,b}-1))\), interpreted as one when there is no pair.

## 3. Exact recovery from short Taylor series

Put \(B=B_{a,b}\). Query \(\binom{w}{a^j b}\) for \(1\le j\le 2B-2\) and use the one-letter count for \(j=0\). The factor \(1-(1+T)^D\) has zero constant term. These answers therefore give every Taylor coefficient of \(E_w(1+T)\) through degree \(2B-1\), including its known zero constant term.

Write \(E_w(X)=\sum_{\ell=1}^s c_\ell X^{t_\ell}\) with \(s\le B\), distinct integral exponents \(t_\ell\ge0\), and nonzero signed integer coefficients \(c_\ell\). The Taylor data give \(\sum_\ell c_\ell\binom{t_\ell}{j}\) through \(j=2B-1\). The binomial polynomials form a triangular basis for ordinary powers, giving the signed moments \(m_j=\sum_\ell c_\ell t_\ell^j\) through the same degree. The rank of the \(B\)-by-\(B\) matrix \(H=(m_{i+j})_{0\le i,j<B}\) is \(s\), since it factors as \(V\operatorname{diag}(c_\ell)V^{\mathsf T}\) for a full-column-rank Vandermonde matrix \(V\). The leading \(s\)-by-\(s\) block is invertible by the same factorization with square \(V\). If \(s=0\), \(E_w=0\) and \(G_{a,b}=0\).

Otherwise solve for \(h_0,\ldots,h_{s-1}\) from
\[
\sum_{j=0}^{s-1}h_j m_{i+j}=-m_{i+s},\qquad 0\le i<s .
\]
The resulting monic polynomial \(Y^s+\sum_j h_jY^j\) has exactly the roots \(t_\ell\), since the equations force it to vanish at every exponent by the invertible weighted Vandermonde matrix. Obtain them by exact integer root recovery, then solve one Vandermonde system for the coefficients. For example, since all roots are distinct nonnegative integers at most \(|w|+D\), standard rational real-root isolation to intervals of length less than one identifies them. This is the signed finite-moment recovery step, so zero and negative weights from differencing cause no ambiguity. [Prony systems and their exact algebraic recovery](https://doi.org/10.1016/j.laa.2015.10.023)

Recover \(G_{a,b}\) by its exact rational expression \(E_w/(1-X^D)\). More directly, for integer \(R\), its coefficients through exponent \(R\) sum to
\[
\sum_{\ell:\,t_\ell\le R}c_\ell\bigl(1+\lfloor (R-t_\ell)/D\rfloor\bigr).
\]
This follows by expansion of \(1/(1-X^D)\). It permits rank and selection queries in either letter of a two-letter projection without expanding it. In particular the number of copies of \(b\) preceding the \(i\)-th \(a\) is the formula at \(R=i-1\). The number of copies of \(a\) preceding the \(i\)-th \(b\) is the least \(R\) for which the formula is at least \(i\), found by binary search. The position of the \(i\)-th occurrence of any letter in the full word is \(i\) plus the number of preceding occurrences of all other letters, computed from its two-letter projections. For a position query one can binary-search these increasing position lists for each letter. This gives a random-access representation with polynomial bit complexity for fixed \(\mathcal L\). The moment degrees, system sizes and \(D\) are fixed for that language. The responses and integer nodes and weights have \(O_{\mathcal L}(\log(|w|+2))\) bits, by the query length bounds and the coefficient interpretation. All matrix operations and fixed-degree real-root isolation have polynomial bit complexity.

Finally a fixed family of queries of lengths \(l_1,\ldots,l_h\) has at most \(\prod_i(1+n^{l_i})\) possible answers on words of length \(n\), for \(n\ge1\). A language distinguished by it therefore has polynomial growth. This proves the converse, even without regularity. The forward proof also applies to any language contained in a known finite union of the displayed templates, with the same upper bound.
