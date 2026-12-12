# Class groups, Euclidean algorithms and the number of twists in a Manin parametrization

**Status.** These implications take [OpenAI, The extended Riemann hypothesis for Dedekind zeta functions, Theorem 1.1 and Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf) as mathematical input. They use Dedekind zeta functions of number fields and finite-order Hecke characters, including those coming from ideal and ray classes. Assertions about published computations retain their original numerical evidence. The counts below were recomputed from the displayed tables. The underlying field computations and the input manuscript have not been independently certified here.

## A finite census and its application to Manin's conjecture

[Tommy Hofmann and Carlo Sircana, Theorem A and Corollaries B–C](https://arxiv.org/pdf/2011.12089) exclude normal CM-fields of degrees 64 and 96 with relative class number one. Their classification gives exactly **227 normal CM-fields with class number one** and **368 with relative class number one**. Here normal means Galois over $\mathbb Q$, and the relative class number is $h_K/h_{K^+}$ for the maximal real subfield. This is an exhaustive result within that family.

Counting the ordinary class number column in [Hofmann's list of defining polynomials](https://www.thofma.com/tables/cm/) gives the following distribution. The last three columns are deductions explained below.

| Ordinary $h_K$ | Fields with $h_K^-=1$ | Euclidean rings | Fields admitting a Euclidean ideal class | Euclidean ideal classes summed over fields |
|---:|---:|---:|---:|---:|
| 1 | 227 | 223 | 223 | 223 |
| 2 | 113 | 0 | 113 | 113 |
| 3 | 20 | 0 | 20 | 40 |
| 5 | 2 | 0 | 2 | 8 |
| 6 | 3 | 0 | 3 | 6 |
| 10 | 1 | 0 | 1 | 4 |
| 14 | 2 | 0 | 2 | 12 |
| **Total** | **368** | **223** | **364** | **406** |

Every displayed class number is squarefree, so the abelian class group is cyclic. In degree at least four, the unit rank is positive. Lenstra's criterion below gives exactly $\varphi(h_K)$ Euclidean ideal classes in each such field. The nine imaginary quadratic entries all have class number one, and precisely five are Euclidean, of discriminants $-3,-4,-7,-8,-11$. Thus **223 is also the count of Euclidean integer rings among all normal CM-fields**, since Euclidean implies class number one and hence relative class number one. The count 364 for ideal classes is confined to the relative class number one family. The last column counts classes in one representative of each field, without dividing by field automorphisms.

**Twisted universal torsors.** [Christopher Frei and Marta Pieropan, Theorem 2.7(ii)–(iii) and p. 19](https://arxiv.org/pdf/1312.6603) give a disjoint parametrization under their hypotheses on the graded torsor and proper model over a Dedekind ring $A$. For split rank $r$, twist indices run over $\operatorname{Pic}(A)^r$. Their quartic del Pezzo surface of type $A_3+A_1$ uses $r=6$. For $A=\mathcal O_K$, the above family therefore gives the following exact number of indices across all 368 fields.

$$
227+113\cdot 2^6+20\cdot 3^6+2\cdot 5^6+3\cdot6^6+10^6+2\cdot14^6
=16\,252\,329.
$$

For each of the 141 fields with $h_K>1$, inverting one prime representing a generator collapses its index set to a singleton. This is optimal. A bound on the norm and control over excluded primes appear below. Base change to the localized ring preserves properness and the generic fiber. The original height conditions at the inverted places still have to be imposed when counting rational points. The calculation counts indexing tuples, allows empty images, and gives no new asymptotic by itself.

## Prime ideals for class group algorithms

Write $D=|\operatorname{disc}K|$, $n=[K: \mathbb Q]$, and $T_K$ for the least norm cutoff at which prime ideals generate the ordinary class group.

1. [Eric Bach, Explicit bounds for primality testing and related problems, Theorem 4](https://doi.org/10.1090/S0025-5718-1990-1023756-8), as [stated by Elsenhans and Voight, Theorem 4.11](https://arxiv.org/pdf/2510.05501), gives $T_K\le12\log^2 D$ for $n\ge2$. This establishes completeness of a factor base. Relations and saturation remain distinct issues.
2. [Karim Belabas, Francisco Diaz y Diaz and Eduardo Friedman, Theorem 2.1 and Corollary 2.2](https://www.math.u-bordeaux.fr/~kbelabas/research/OnBach.pdf) give a field-specific test. For $T>1$, all primes of norm below $T$ generate if
   $$
   2\sum_{q^m<T}\frac{\log q}{q^{m/2}}\left(1-\frac{m\log q}{\log T}\right)>
   \log D-n\left(\gamma+\log(8\pi)-\frac{\pi^2}{2\log T}\right)
   -r_1\left(\frac{\pi}{2}-\frac{4C}{\log T}\right).
   $$
   Sum over prime ideals and $m\ge1$, with $q=N\mathfrak p$. Here $C$ is Catalan's constant, $\gamma$ Euler's constant and $r_1$ the real place count.
3. [Loïc Grenié and Giuseppe Molteni, Explicit bounds for generators of the class group, Corollary 3.8 and Theorem 4.4](https://arxiv.org/pdf/1607.02430) give $T_K\le4.01\log^2 D$ for $n\ge2$. The earlier Belabas–Diaz y Diaz–Friedman algorithm's own bound has order $(\log D\log\log D)^2$ at fixed degree, combining their upper bound with the earlier lower bound.
4. [Grenié and Molteni, Breaking the 4 barrier, Theorems 1–4](https://arxiv.org/pdf/2212.09461) improve this to $T_K\le(4-1/(2n)+1/(2n^2))\log^2D$. For odd class number the coefficient may be $4-2/(3n)+3/(8n^2)$. When $n\ge5$ the positive $1/n^2$ terms may be omitted. The paper also specifies smaller-degree ranges.
5. [Benjamin Wesolowski, Theorems 1.1–1.3 and Remark 2](https://arxiv.org/pdf/1807.01561) handles a nontrivial subgroup $H$ of index $i$ in a ray class group of modulus $\mathfrak m$. For any nonzero integral ideal $\mathfrak b$, put $\mathfrak a=\mathfrak b\mathfrak m_0$ with $\mathfrak m_0$ the finite part. Degree-one primes coprime to $\mathfrak a$ whose classes lie in $H$ generate $H$ with norm below
   $$
   \big(i(2.71\log(DN\mathfrak a)+1.29|\mathfrak m_\infty|+1.38\omega(\mathfrak a))+4.13\big)^2,
   $$
   where $\omega$ counts distinct prime divisors. For $\mathfrak b=(1)$, a character nontrivial on $H$ can be detected on such a prime. In particular, a nontrivial index-$i$ subgroup of $(\mathbb Z/m)^\times$ is generated by primes in it up to $16(i\log m)^2$. For a cyclotomic field the relative class group has prime-norm generators below $(2.71h_{K^+}\log D+4.13)^2$.
6. [Grenié and Molteni, Conditional upper bound for the k-th prime ideal with given Artin symbol, p. 2](https://arxiv.org/pdf/1906.01994) give at least $k+1$ unramified primes of $K$ with Frobenius class $C$ in a finite Galois extension $L/K$, of norm at most
   $$
   (1.075\log D_L+\sqrt{2gk\log(gk)}+2g+15)^2,\qquad
   g=[L:K]/|C|,\quad k\ge0.
   $$
   The square root is zero for $k=0$. This controls prescribed representatives, a stronger requirement than generating a group.

## Euclideanity and norm division

7. [Peter Weinberger, On Euclidean rings of algebraic integers](https://doi.org/10.1090/pspum/024/0337902) gives a Euclidean algorithm when $h_K=1$ and the unit rank is positive. [Hendrik Lenstra Jr., Theorem 9.1 and (9.2)](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1977d/fulltext-12.pdf#page=18) gives the minimal algorithm for principal rings $R=\mathcal O_{K,S}$ with $S$ containing the archimedean places and $|S|\ge2$. For $x\ne0$ it is $\sum_{\mathfrak p\notin S}n_{\mathfrak p}v_{\mathfrak p}(x)$, with weight 1 when $R^\times\to(R/\mathfrak p)^\times$ is onto and 2 otherwise. The zeta functions required are those of finite extensions obtained from roots of unity and roots of finitely generated unit groups.
8. [Lenstra, Euclidean ideal classes, Theorem 1.6 and Propositions 2.1–2.2](https://www.numdam.org/article/AST_1979__61__121_0.pdf) gives the corresponding criterion for ideal classes. In positive unit rank the Euclidean classes are exactly the generators of the class group. See also [Hester Graves, Theorem 1](https://arxiv.org/pdf/1008.2479) for the integer ring formulation. In particular, existence is equivalent to cyclicity there. The finite-unit cases are separate.
9. [Yutaro Matsuno, Theorems 1.1 and 1.2](https://arxiv.org/pdf/2607.01703) gives a ray class analogue. For totally real Galois $K/\mathbb Q$ of degree at least three, an odd prime $p$ not splitting completely, and integer $N>0$, a subset of $\mathrm{Cl}_K^{(p)^N}$ is a Euclidean system exactly when it generates. The necessity was unconditional. Taking $H$ equal to the whole nontrivial group in item 5 now gives a Euclidean system represented by explicitly bounded prime ideals avoiding any specified finite set.
10. [Kevin McGown, Norm-Euclidean Galois fields and the Generalized Riemann Hypothesis, Theorem 1.1](https://archive.numdam.org/articles/10.5802/jtnb.804/) gives the cyclic cubic norm-Euclidean conductors $7,9,13,19,31,37,43,61,67,103,109,127,157$. [Bagger, Booker, Kerr, McGown, Starichkova and Trudgian](https://arxiv.org/pdf/2507.05862) already give an independent unconditional argument.
11. [Pierre Lezowski and Kevin McGown, Theorems 1.3–1.5](https://arxiv.org/pdf/1601.03433) determine the norm-Euclidean cyclic quintic conductors as $11,31,41$ and septic conductors as $29,43$. No cyclic field of degree $19,31,37,43,47,59,67,71,73,79$ or $97$ is norm-Euclidean. Their Table 1.1 gives a necessary list for all odd prime degrees below 100. For the remaining degrees the table alone does not give sufficiency.

## Computation, local power tests and explicit fields

12. [James Hafner and Kevin McCurley](https://doi.org/10.1090/S0894-0347-1989-1002631-0) give a Las Vegas algorithm for imaginary quadratic class groups. For fundamental discriminant $-d$, write $L(c)=\exp((c+o(1))\sqrt{\log d\log\log d})$. The original expected time bound $L(\sqrt2)$ improves to $L(3/\sqrt8)$ for the modified algorithm of [Jean-François Biasse and Muhammed Rashad Erukulangara](https://www.aimsciences.org/article/doi/10.3934/amc.2021055), who treat imaginary quadratic orders. These are expected times. Smoothness heuristics for other algorithms require separate analysis.
13. [Jean-François Biasse, Claus Fieker, Tommy Hofmann and Aurel Page, Theorem 4.11](https://arxiv.org/pdf/2002.12332) give a finite local test for $d=p^a$, $a\ge1$. Let $S$ be finite primes, $M=\prod_{\mathfrak q\in S}N\mathfrak q$, and $\alpha\in K^\times$ have valuations divisible by $d$ off $S$ and the primes above $p$. Test whether $\alpha$ is a local $d$th power at every degree-one prime outside those exceptions with $N\mathfrak q\equiv1\bmod p$ and
   $$
   N\mathfrak q\le18d^2(2\log D+6n\log d+\log M)^2.
   $$
   Passing implies $\alpha\in K(\zeta_d)^{\times d}$, and implies $\alpha\in K^{\times d}$ if $K(\zeta_d)/K$ is cyclic. The cyclicity qualifier matters for powers of two.
14. In [the same paper, Corollary 4.13 and Theorem 4.18](https://arxiv.org/pdf/2002.12332), generators of $(V\cap K^{\times d})/V^d$ are computable deterministically in polynomial time from generators of $V\subset K^\times$ for $d=2$ or an odd prime power. For $G\hookrightarrow\operatorname{Aut}(K)$ admitting a norm relation with respect to a set of subgroups, and $G$-stable finite $S$, the $S$-unit basis problem reduces deterministically in polynomial time to bases in the corresponding fixed fields. This is a reduction with those bases supplied.
15. [Biasse and Fang Song, Corollary 1, Proposition 8 and §§8.2–8.5](https://arxiv.org/pdf/2510.02280) give quantum polynomial-time algorithms for the ordinary, $S$-, relative and ray class group tasks, relative units and ideal class decomposition. In the ordinary case a polynomial-size set of generating primes permits Smith reduction of the valuation matrix of compactly represented $S$-units. The authors separately list the principal ideal problem and norm equations without a GRH tag. Those entries are excluded here.
16. [Andreas-Stephan Elsenhans and John Voight, introduction and §§4–5](https://arxiv.org/pdf/2510.05501) distinguish the rigorous GRH modes in Magma V2.29 from earlier nonrigorous Euler-product evaluations. Their class group method using a GRH generator bound and a separate saturation check admits an exact route. A zeta theorem cannot repair a missing numerical error bound in a historical computation.
17. [John Miller, Real cyclotomic fields of prime conductor, Theorem 1.1](https://arxiv.org/pdf/1407.2373) gives $h(\mathbb Q(\zeta_p)^+)=1$ for primes $p\le241$ except $p=163,191,229$, with respective values $4,11,3$. His $p\le151$ portion is independent of GRH. Thus for $p\ge5$ in this range the class-number-one entries are Euclidean. At 191 and 229 there are respectively 10 and 2 Euclidean ideal classes by cyclicity. The number 4 alone does not decide cyclicity at 163.
18. [Miller, Theorem 2.2](https://arxiv.org/pdf/1405.1094) gives $h(\mathbb Q(\zeta_{512})^+)=1$. [Jon Grantham and Michael Smith, December 3, 2026](https://arxiv.org/pdf/2612.04342) also give an unconditional argument predating the input manuscript. This is a historical dependency.
19. [Akinari Hoshi, Theorem 1.1 and the set $X$ on p. 1](https://arxiv.org/pdf/1402.3678) uses norm computations for a rationality obstruction. For all 28 primes in $X$ below 20,000, the regular permutation invariant field $\mathbb Q(C_p)$ fails stable rationality. The paper proves the same conclusion for primes outside $R\cup U\cup X$ without GRH. See [Bernat Plans](https://arxiv.org/pdf/1605.09228) for the later unconditional classification of rationality.

## Three explicit computations and a bound for eliminating twists

[Biasse, Fieker, Hofmann and Page, Examples 5.1–5.3](https://arxiv.org/html/2002.12332v4#S5) report three calculations under GRH. Their Tables 1–2 were separately certified in Theorem 4.29. The following deductions use the reported examples.

* The splitting field of $x^{10}+x^8-4x^2+4$ has Galois group $C_2\times A_5$ and trivial class group. Its ring of integers is Euclidean by item 7 and the split torsor index set has one element in every rank.
* For $\mathbb Q(\zeta_{216})$, the group is cyclic of order $1\,714\,617=9\cdot19\cdot37\cdot271$. This gives $1\,049\,760$ Euclidean ideal classes. In rank six there are $1\,714\,617^6$ twist indices over the integers, and one well-chosen inverted prime suffices to collapse them.
* For $\mathbb Q(\zeta_{6552})$, the real subfield has class number $70\,695\,077\,806\,080$. The full field's displayed class group has **112 cyclic factors, all even**, counted with multiplicities $6+2+2+5+2+8+2+1+4+26+2+1+3+29+8+11$. Its quotient modulo 2 has dimension 112. Exactly 112 primes must be inverted to get one index in any positive split rank, and exactly 111 to admit a Euclidean ideal class.

**Proof and effective form.** Start with a finite $S$ containing the archimedean places and with positive unit rank. Write $A=\operatorname{Cl}(\mathcal O_{K,S})$, $d=\max_\ell\dim_{\mathbb F_\ell} A/\ell A$, and let $F$ be any finite forbidden set of $k$ finite primes. Localizing at one more prime quotients $A$ by its class. Thus the minimum possible numbers of additional primes to make $A$ trivial and cyclic are bounded below by $d$ and $\max(d-1,0)$.

To attain these bounds, whenever $d>0$, let $m$ be the product of the distinct primes $\ell$ attaining that maximum. Choose one nonzero linear form on each corresponding quotient. Together they give a surjection $A\to C_m$ by the Chinese remainder theorem. Via the ordinary ideal class group, this quotient cuts out a degree-$m$ subextension of the Hilbert class field, of absolute discriminant $D^m$. Apply item 6 with a generator as Frobenius and $g=m$. One prime outside $F$ has norm at most
$$
(1.075m\log D+\sqrt{2mk\log(mk)}+2m+15)^2.
$$
It also lies outside the current $S$, whose finite primes have trivial image. Quotienting by its class lowers every maximal dimension by one and cannot increase any other dimension. Recompute $m$ at each step. The two stopping points give the claimed minima. Items 7–8 identify the corresponding Euclidean properties. This argument also allows one to choose a prescribed prime representative for every original twist class by using the full class field with $g=h_K$ instead. It does not assume that a given generating list contains a generating sublist of minimum cardinality.
