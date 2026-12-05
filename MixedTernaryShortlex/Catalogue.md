# Minimal mixed ternary libraries

A table is an eight-bit mask with the bit at index \(x+2y+4z\) giving its output on \((x,y,z)\). A library is an unordered set of different masks. Each table contributes both of its output fibers as relations. For a table \(f\), let \(P(f)\) be the subset of \(\{A,O,M,X\}\) preserving both fibers, where the operations are coordinatewise AND, OR, ternary majority and ternary xor. Mark the table \(+\) if both fibers are delta-matroids and \(-\) otherwise.

A library passes the tractability criterion if every table is \(+\), or the intersection of its operation sets is nonempty. Call a library failing both tests a *failure*, and call it minimal if all proper sublibraries pass. The positive tests give polynomial-time shortlex algorithms by prefix feasibility, since pins preserve the indicated operations and restrictions preserve ternary delta-matroid exchange. For ordinary edge CSP with free unary pins, Schaefer's dichotomy together with Feder's theorem also gives NP-hardness of feasibility for every failure. In the fixed-family shortlex model, a hardness reduction must additionally realize the pins and supply a representative. The counts here concern the criterion and are independent of the form of those reductions. [Schaefer](https://doi.org/10.1145/800133.804350) · [Feder](https://doi.org/10.1016/S0304-3975(99)00288-1) · [Kazda, Kolmogorov and Rolínek](https://arxiv.org/abs/1602.03124)

## Operation profiles and the size threshold

| Shared operations of the two fibers | Both delta | Some non-delta |
|---|---:|---:|
| None | 40 | 80 |
| \(A\) | 8 | 0 |
| \(O\) | 8 | 0 |
| \(M\) | 8 | 36 |
| \(X\) | 2 | 0 |
| \(AM\) | 6 | 18 |
| \(OM\) | 6 | 18 |
| \(MX\) | 6 | 0 |
| \(AOM\) | 12 | 0 |
| \(AOMX\) | 8 | 0 |

Every failing library contains a non-delta table \(f\). If \(P(f)\) is empty, that singleton already fails. Otherwise the profile table shows that \(P(f)\) has at most two operations. For each operation in \(P(f)\), take one table in the library that does not preserve it. These exclusions together with \(f\) form a failing sublibrary of size at most three. This proves the bound for all libraries, including libraries with many duplicate profiles.

For a minimal pair, at least one table has profile \(M-\), \(AM-\) or \(OM-\). The other must have disjoint operations, hence lack \(M\). The only eligible profiles of that second table are \(\varnothing+\), \(A+\), \(O+\) and \(X+\). A minimal triple requires a non-delta table with exactly two operations, since a table with only one would already participate in a failing pair. If that table is \(AM-\), one other table retains \(A\) and excludes \(M\), so has profile \(A+\). The third retains \(M\) and excludes \(A\). It must be delta, since a non-delta table with no \(A\) already forms a failing pair with \(A+\). Thus the third profile is \(M+\), \(OM+\) or \(MX+\). For \(OM-\) the same argument exchanges \(A\) and \(O\). All these profile pairs and triples do fail, and the argument also verifies minimality. For example \(\{\texttt{0x08},\texttt{0x17},\texttt{0x2a}\}\) has profiles \(A+\), \(M+\) and \(AM-\), so size three is attained.

## Exact counts and pair types

The quotient column identifies input permutations and output complementation independently for each table. These operations preserve the profile. The last section gives a reproducible list of the quotient pair representatives.

| Minimal pair profiles | Raw libraries | Quotient pairs |
|---|---:|---:|
| \(\varnothing+,M-\) | 1,440 | 32 |
| \(\varnothing+,AM-\) | 720 | 16 |
| \(\varnothing+,OM-\) | 720 | 16 |
| \(A+,M-\) | 288 | 8 |
| \(O+,M-\) | 288 | 8 |
| \(A+,OM-\) | 144 | 4 |
| \(O+,AM-\) | 144 | 4 |
| \(X+,M-\) | 72 | 4 |
| \(X+,AM-\) | 36 | 2 |
| \(X+,OM-\) | 36 | 2 |
| **Total** | **3,888** | **96** |

| Minimal triple profiles | Raw libraries | Quotient triples |
|---|---:|---:|
| \(A+,M+,AM-\) | 1,152 | 8 |
| \(A+,OM+,AM-\) | 864 | 4 |
| \(A+,MX+,AM-\) | 864 | 4 |
| \(O+,M+,OM-\) | 1,152 | 8 |
| \(O+,AM+,OM-\) | 864 | 4 |
| \(O+,MX+,OM-\) | 864 | 4 |
| **Total** | **5,760** | **32** |

There are **80** literal minimal singletons and **11** quotient minimal singletons. Identifying just output complements gives **40**, **972** and **720** minimal libraries of sizes one, two and three. Under both per-table equivalences the 256 masks form 40 classes. If the 96 pair classes are further quotiented by simultaneously complementing all three inputs in both tables, there are **49** pair classes. Under this involution exactly two pairs are fixed, represented by \(\{\texttt{0x1b},\texttt{0x69}\}\) and \(\{\texttt{0x2e},\texttt{0x69}\}\). Changing selected input signs independently in a single table need not preserve the shared operations and is excluded from this quotient.

For comparison, there are 21,128 failing pairs and 2,318,736 failing triples before discarding libraries containing smaller failures. Each minimal pair consists of two genuinely ternary tables. A relation on at most two coordinates is majority-closed and satisfies delta-matroid exchange. Adding a completely free coordinate preserves both properties. Any table in a minimal pair with a non-delta member would share majority with that member if it depended on at most two positions.

### Small support and monotone examples

A minimum-support pair is \(\{\texttt{0x80},\texttt{0xa8}\}\), the tables \(x\land y\land z\) and \(x\land(y\lor z)\). Their profiles are \(A+\) and \(M-\). In the second table's zero fiber, exchange from \((0,1,1)\) towards \((1,0,0)\) fails upon flipping the first coordinate, even with either additional allowed flip. The two smaller fibers have one and three tuples. Any non-delta member of a minimal pair belongs to the signed orbit of \(\texttt{0x07}\) or \(\texttt{0x1b}\), whose smaller fibers have three and four tuples. The other table is nonconstant and contributes at least one tuple. Thus total smaller-fiber support four is minimal, and 480 literal pairs attain it. The signed orbits preserve delta-matroid exchange, while their operation profiles may vary.

There are 20 coordinatewise monotone ternary tables. The only minimal monotone failures are the 12 pairs formed by taking \(x\land y\land z\) or \(x\lor y\lor z\), and one of the six distinct permutations of either \(x\land(y\lor z)\) or \(x\lor(y\land z)\). The six latter tables all have profile \(M-\). No singleton or minimal triple is monotone. Hence among all \(2^{20}\) libraries of monotone tables, \((2^2-1)(2^6-1)2^{12}=774{,}144\) fail and 274,432 pass.

## Counting every library

The easy libraries are the union of five power sets. One consists of subsets of the 104 delta tables. The other four consist of subsets of tables preserving a specified operation, even if some of those tables are non-delta. For a nonempty operation set \(J\), let \(a_J\) count tables preserving every operation in \(J\) and let \(b_J\) count the delta tables among those. Inclusion-exclusion on the four operations outside the delta power set gives the count

\[
E=2^{104}+\sum_{\varnothing\ne J\subseteq\{A,O,M,X\}}
(-1)^{|J|+1}\bigl(2^{a_J}-2^{b_J}\bigr).
\]

The only contributions with \(a_J\ne b_J\) come from \(A,O,M,AM,OM\), with pairs \((a_J,b_J)\) given by \((52,34),(52,34),(118,46),(44,26),(44,26)\). Thus

\[
E=2^{118}+2^{104}+2^{53}-2^{46}-2^{45}-2^{35}+2^{27}
=332327281355832619905277324234326016.
\]

This includes the empty library. Every passing library consists of individually passing tables, so \(E\) is unchanged when the universe is restricted to the 176 individually passing tables. The respective failure counts are

| Available tables | Libraries failing both tests |
|---|---:|
| All 256 | 115792089237316195423570985008687907853269652338359208206837678730588895313920 |
| The 176 individually passing tables | 95780971304118053315069407841061704070893870902149120 |

## Reproducible check

The [enumeration source](Enumeration.md) tests exchange and closure directly on all 256 masks. It compares weighted enumeration of profile patterns with a separate scan of literal pairs and triples, and compares the four-operation formula above with direct inclusion-exclusion on all five power sets. Save the code as `Catalogue.py` and run `python -B Catalogue.py --pair-reps` to print the 96 normalized pairs and their profiles. The counts and orbit checks use only the Python standard library.
