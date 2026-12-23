# Exact transport of tests and a universal unary representation

## 1. What has to be translated

Let $X,Y$ be infinite computable subsets of the natural numbers, each in increasing computable order. A field of tests $\mathcal A=(A_i)$ on $X$ has total computable membership in $(i,x)$ and computable codes for constants, Boolean operations and singletons. Repeated names are allowed. Use $\mathcal B=(B_j)$ on $Y$ with the same conventions. Write

$$
H_{\mathcal A}(S)=\{i:A_i\cap S\ne\varnothing\}.
$$

An **exact representation** from $\mathcal A$ to $\mathcal B$ consists of a computable injection $f:X\to Y$ with decidable range and total computable maps $p,r$ on test names satisfying

$$
f^{-1}B_j=A_{p(j)},\qquad f^{-1} B_{r(i)}=A_i.
$$

Thus one fixed pair of many-one reductions identifies $H_{\mathcal A}(S)$ and $H_{\mathcal B}(f[S])$ for **every** $S\subseteq X$, even noncomputable $S$. Conversely the two hit equivalences just on singleton selections imply these identities. No claim about selections outside the range is needed. Representations compose by composing the injections, pulling back in reverse order and translating forward in direct order. The composite range is decidable by checking the outer range and recovering its unique preimage by search.

## 2. Lifting a quotient map with finite errors

For a finite tuple $J$ of target names and a binary string $b$ of the same length, put

$$
B(J,b)=\bigcap_{\ell<|J|} B_{J_\ell}^{b_\ell},
\quad A(hJ,b)=\bigcap_{\ell<|J|} A_{h(J_\ell)}^{b_\ell},
$$

where exponent zero denotes complement and one denotes the set itself.

**Theorem 1.** Suppose finiteness of target tests is decidable and one can list the entire contents of any finite target test. No finiteness assumption is imposed on the source. An exact representation exists if and only if there are computable maps $h,r$ on names with the following two effective properties.

1. Whenever $B(J,b)$ is finite, a procedure returns a complete finite list of $A(hJ,b)$.
2. On input $i$ a procedure returns a complete finite list of $A_{h(r(i))}\mathbin{\triangle}A_i$.

For given data the resulting $p$ agrees with $h$ modulo finite sets, with computable finite differences. If the source also has decidable finiteness and complete finite lists, the condition is exactly existence of a surjective Boolean homomorphism on quotients

$$
 \mathcal B/\mathrm{Fin}\longrightarrow\mathcal A/\mathrm{Fin}
$$

computable on names. Any specified such homomorphism is realized.

**Proof.** From an exact representation take $h=p$. For a finite pattern list the target points and invert those belonging to the range. The second lists are empty.

Conversely enumerate $X$ as $x_0,x_1,\ldots$. At $x_n$ form the first $n$ bits of the sequence $[x_n\in A_{h(j)}]$, starting with $j=0$. Use the longest prefix whose corresponding target cell is infinite. The empty prefix always qualifies. Choose a point $f(x_n)$ in that cell exceeding all earlier choices. These effective instructions give an increasing injection with decidable range.

For a fixed $j$, first take all $x_n$ with $n<j+1$. Adjoin the finite source lists in condition 1 for every finite target cell on $J=(0,\ldots,j)$. Outside this computable finite list the prefix through $j$ was eligible, so $f^{-1}B_j$ agrees there with $A_{h(j)}$. Direct tests on the list give the exact difference. Toggle the exceptional singletons on the source to obtain $p(j)$. For $j=r(i)$ combine that difference with condition 2 by symmetric difference to find all exceptions against $A_i$. Toggle their images on the target to obtain the required forward name. Injectivity makes this correction exact.

Any such pullback is a Boolean homomorphism taking finite sets to finite sets, onto also after passing to the quotient. Conversely a given computable quotient surjection has a name map $h$. The class of every finite cell is zero, so its corresponding source cell is finite. Extraction gives condition 1. Find an inverse name for each source class by search, since equality modulo finite sets is decidable on the source and the map is onto. Extraction on the symmetric differences gives condition 2. This proves all assertions. $\square$

The direction of the quotient map matters. For example consider the finite-cofinite field with explicit finite lists on $\mathbb N$ and the ultimately periodic field on $\mathbb N$. Both have finite extraction. Restriction of periodic tests along $n\mapsto(n+2)!$ gives the former, since every period eventually divides the factorials. Conversely the two-element finite-cofinite quotient cannot surject onto the periodic quotient, where arbitrarily many disjoint infinite residue classes survive. Consequently there is no reverse exact representation.

### A resource refinement

Suppose $Y$ is a set of unary lengths decidable in deterministic logarithmic space, and each target test can effectively be compiled to a finite periodic table with initial exceptions, correct on $Y$. In Theorem 1 one can require the range and the images of any given uniformly computable sequence $S_0,S_1,\ldots$ of subsets of $X$ to be unary logspace languages, with an effective procedure producing the machine for each column. There is no time bound on producing a test translation or a column machine.

Here and below use the following implementation. A fixed ordinary tape program computes the request for $x_n$, including the compiled target cell, the index $n$ and the bits $[x_n\in S_i]$ for $i<n$. Use a virtual clock with ticks $u=1,2,\ldots$. At each ordinary tick allow one program transition, pausing if the space needed exceeds $\lfloor\log_2(u+2)\rfloor$ cells on its work tapes. A blocked move eventually fits. Any prescribed finite computation thus finishes. Once the request is ready, freeze the tapes and at each successive tick test $u$ for membership in the requested infinite cell. At the first success emit $u$ with the recorded bits and resume ordinary operation for the next request. Every wait terminates and emissions increase strictly. The lifting argument allowed arbitrary increasing choices in the cells.

On input $1^t$ replay the first $t$ ticks and accept the range precisely on emission at tick $t$. Reject length zero. The ordinary tapes and counters fit in $O(\log(t+2))$ space. A waiting test uses a virtual unary input head for $Y$ and evaluates the stored table using threshold comparison and a residue counter. Temporary space is reused at the next tick. The virtual tick counts the whole waiting test regardless of its running time. The replay therefore gives exactly the same initial emissions for every longer input.

For fixed $i$, read the emitted bit when $n>i$. The first $i+1$ answers for $n\le i$ can be computed ahead of time and included in the finite control of the machine. Equivalently supply $i$ in binary together with this explicit prefix table. Then a single logarithmic-space procedure works for all correctly augmented column names and unary inputs, by indexing the supplied table when necessary. Joint logarithmic space with the original index alone need not hold. Indeed take $S_i=X$ or $\varnothing$ according as the binary notation of $i$ belongs to a computable language outside logspace or not. A single fixed range point would decide this language in logspace. For completeness such a language is obtained by enumerating machines with proposed integer multiples of the logarithmic space bound. On the binary notation of index $i$ simulate the corresponding machine under its cap until it halts, exceeds the cap or repeats a configuration, and accept exactly when this simulation does not accept. This is computable and disagrees with every total logspace decider at a capped index for it.

## 3. One unary space for all fields of tests

Call a test on $t\ge3$ ultimately periodic if it is given by an initial table and a table of residues modulo a positive period beyond a threshold. These are exactly the unary regular tests on this domain. A deterministic automaton has an eventually repeating sequence of states under iteration of its one letter, and tables conversely give an initial counter followed by a cyclic counter. Both translations are effective.

**Theorem 2.** For every field $\mathcal A$ as in Section 1 and every uniformly computable sequence of selections there is one increasing computable injection $x_k\mapsto t_k$ into lengths at least three, with range and selected images unary logspace as above. Every ultimately periodic test pulls back computably to an actual source test. Every source test pushes forward, on the range, to a Boolean combination of divisibility predicates $d\mid t$ alone. Both translations hold on all objects at once. This needs no test for finiteness, nonemptiness, or equality of source tests.

**Proof.** Reindex the objects from $k=1$ and keep the tests indexed from zero. Let $p_0=2,p_1=3,\ldots$ list the primes. At the request for $x_k$, require

$$
\begin{aligned}
t_k &\equiv 2^k \pmod{2^{k+1}},\\
t_k &\equiv
\begin{cases}
0 & x_k\in A_i,\\
1 & x_k\notin A_i
\end{cases}
\pmod{p_{i+1}^{k}}\qquad (i+1<k).
\end{aligned}
$$

These pairwise coprime moduli admit a common residue modulo their product. Indeed a residue already satisfying the first constraints can be varied by multiples of their product to attain every residue modulo the next coprime modulus. Thus each request gives an infinite progression, effectively tabulated by finite search. Apply the delayed clock above with $Y=\{3,4,\ldots\}$, storing also the selection bits for $i<k$. This gives all claimed resource properties.

To express $A_i$, start with $p_{i+1}\mid t$ and correct the first $i+1$ objects. On the range the test

$$
D_j(t)=(2^j\mid t)\ \land\ (2^{j+1}\nmid t)
$$

selects exactly $t_j$. Toggle $D_j$ for each disagreement among those initial objects. This is a finite Boolean expression in divisibility tests.

Conversely let a periodic query have threshold $a$ and period $m$. Factor $m$ and choose a computable $K\ge\max(2,a)$ exceeding every prime index and exponent occurring in the factorization. For $k\ge K$ we have $t_k\ge2^k\ge a$. The residue modulo the power of two in $m$ is zero. Each odd prime power in $m$ gives residue zero or one according to the relevant source bit. For each assignment of these finitely many bits, compute the resulting residue modulo $m$ and take the union of the Boolean cells yielding acceptance. For $m=1$ this just means the constant tail answer. Correct the resulting source test on $x_1,\ldots,x_{K-1}$ using their individual singleton codes and the computed values $t_k$. This is an exact pullback. $\square$

**Consequences.** On the same fixed range, the two target families have identical traces with effective translations. A third observer with a compiler into periodic tests and a compiler from Boolean divisibility expressions on the range therefore gives exactly the original hit problem under many-one reductions in both directions. The latter compiler must handle entire Boolean expressions on objects. Merely answering hit questions one divisor at a time would not justify this conclusion, since the witnesses to different conjuncts may differ.

The range itself can have undecidable hits. The theorem preserves that information too by taking $S=X$. One injection is chosen for the given uniformly computable sequence. No single such injection makes every computable selection logspace. For any computable injection enumerate space-capped candidate machines as above and diagonalize on the image of the object of the corresponding index. This gives a computable selection whose image disagrees with every candidate on a range point.

## 4. Relation to earlier results

[Geschke, Theorem 4.1](https://wwwp2.math.uni-hamburg.de/forschung/bereiche/dm/personen/geschke-stefan/pdf/papers/shiftvsinversequotientsofsymgroup.pdf) lifts an isomorphism of countable subalgebras modulo finite sets to a permutation. Theorem 1 concerns a directional surjection with effective finite corrections and only asks for an injection. The proof deliberately permits discarding arbitrarily many target points. For background on computable Boolean algebras and their Stone spaces see [Bazhenov, Harrison-Trainor and Melnikov](https://arxiv.org/abs/2107.01536) and on effective duality see [Bazhenov, Kalimullin and Schwidefsky](https://arxiv.org/abs/2604.04492).

[Rubtsov and Vyalyi](https://arxiv.org/abs/2311.15381) study universality for regular realizability with filters encoding finite relations and resource-bounded reductions. Theorem 2 uses a one-letter input alphabet and preserves the entire test field on a fixed range, simultaneously for arbitrary subtractions and intersections of tests and arbitrary selections. The reductions on query codes here are computable with no polynomial bound. The logarithmic space bound concerns membership of the range and the specified selected images.
