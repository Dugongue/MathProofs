# Recovering hidden fields on successive quotients by counting failed translations

**Theorem.** Fix a finite field $k=\mathbb F_q$ and a constant $C$. A label flag on a pencil $A(v):X\to Y$ is a chain of subspaces of the label space $V$. Take corresponding flags matched by every comparison to $B$, with positive dimensions on the successive quotients. The flag with just one quotient needs no extra data. On a quotient $U$ take the image $H$ of the source automorphisms acting trivially on all earlier **quotients**. Allow the following alternatives independently on each quotient, writing $N$ for the input length.

* $\dim_k U=O(\log N)$.
* There is a hidden field $E\subseteq\operatorname{End}_k U$ containing the base scalars, with $Q=|E|\le (N+2)^C$, $m=\dim_E U\ge4$, and
$$
 \mathrm{SL}_m(E)\le H\le\Gamma\mathrm L_m(E).
$$
* The same field and dimension conditions hold, and for some nondegenerate alternating $E$-form $b$,
$$
 \mathrm{Sp}(b)\le H\le\Gamma\mathrm L_m(E).
$$

Here semilinearity is relative to automorphisms fixing $k$. Under these conditions one can compute all triples $(\det f,\det g,\det h)$ with $hA(v)=B(fv)g$, with witnesses, by a deterministic polynomial-time Turing reduction to ordinary tensor isomorphism over $k$. Given a flag, the two group conditions on an individual source quotient can also be recognized with this oracle. Neither fields nor forms nor generators need be given. There is no inequality relating $m$ to the extension degree $d=[E:k]$. The restriction on $Q$ enters both sampling and the final enumeration of quotient maps.

## 1. Allowed tests and a deterministic sample

One can require a flag matching by inclusion maps, expose quotient actions by projections, and prescribe vectors, covectors and whole maps on these quotients. Use evaluation into a pinned line for duality. Keep all earlier quotient conditions in every query. These constraints are ordinary TI tests by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). To keep the number of tensors constant, use a direct sum of all spaces with a separate copy for every map occurrence. A coordinate space pinned by a first vector and forward shift acts by the slot projections. A single linear map links occurrence copies to their originals by identity blocks. Bundle the unary and binary maps by arity on the occurrence slots, using zero mixed products, and combine vectors on their own copies. Thus the number of maps before packing can be polynomial.

First test ordinary feasibility and return the empty set if it fails. Try every possible degree $d$ dividing $\dim_k U$ within the bounds. When $Q=2$ and $m=4$, simply enumerate all invertible maps on this four-dimensional quotient, test membership by whole pins and check the inclusions by enumeration, trying every alternating form. Use all feasible maps as the list in Section 4. For every other trial use a deterministic multiset of vectors of $U$ whose frequency on **every affine $k$-subspace** differs from its density by at most $\epsilon=1/(16Q)$. Here is a construction. Write $n=\dim_k U$ and take an extension $K/k$ of size at least $n/\epsilon$ and less than $qn/\epsilon$ (or equal to the lower bound). Enumerate $a,c\in K$ and output
$$
  (\operatorname{Tr}_{K/k}(c a^i))_{0\le i<n}.
$$
For any nonzero linear form, all but at most $n-1$ choices of $a$ give a uniform value as $c$ varies, by the polynomial root bound and trace surjectivity. Every nontrivial additive character of $k^n$ factors through such a form and a fixed nontrivial character of $k$, by the trace pairing. Average characters of the quotient to express an affine subspace indicator, with absolute coefficients summing to one. This gives the asserted error. The extension can be constructed by exhaustive monic polynomial trials and trial division since its size is polynomial. The sample is unchanged throughout a trial.

## 2. A translation test recovers the field

Take a nonzero $k$-covector $\lambda$. For the proof write $\lambda=\operatorname{Tr}_{E/k}L$ with $L$ an $E$-linear covector, unique by trace duality. For any $s\in U$ and sampled $x$, test whether some $F\in H$ satisfies
$$
                \lambda F=\lambda,\qquad F x=x+s .
$$
Declare $s$ in the kernel if the failure frequency is below $1/(2Q)$. We claim this detects $\ker L$ exactly.

Indeed for a semilinear $F$ with field part $\sigma$, the covector condition implies $LF=\sigma L$ by uniqueness applied to $\sigma^{-1}LF$. If $L(s)\ne0$, every $x$ of $\ker L$ fails. This gives failure at least $1/Q-\epsilon$.

If $L(s)=0$, only a small exceptional set can fail. In the symplectic case write $L=b(v,-)$ with $v\ne0$. The symplectic stabilizer of $v$ is transitive on vectors outside $Ev$ having any one specified value of $L$. For a nonzero value, match the two nondegenerate planes and extend by symplectic bases of their complements. At value zero both pairs are independent totally isotropic pairs. Complete each pair by dual vectors with prescribed pairings, adjusting one dual by a multiple of a first vector to kill their mutual pairing, then complete by symplectic bases. Hence failure requires $x$ or $x+s$ in $Ev$. In the special-linear case the stabilizer of $L$ acts transitively on the nonzero vectors of each level. At value zero use determinant-one changes on the kernel by basis completion, and at nonzero value use translations by kernel vectors. Thus only $0,-s$ can fail. In either case failure is at most
$$
                2Q^{1-m}+2\epsilon < 1/(2Q).
$$
This proves the claim, including arbitrary semilinear components.

To recover a basis of the kernel, take the span of the sample points passing the test as $s$. If a proper subspace of the kernel contained all of these points, then the frequency on that subspace would be at most $1/(qQ)+\epsilon$, whereas the kernel has frequency at least $1/Q-\epsilon$. This is impossible.

Compute these kernels for each element of a $k$-basis of the dual and every sum of two distinct basis elements. Solve the linear system for operators preserving them all. Its solution is exactly $E$. In fact the annihilator of each kernel is the $E$-line on $\lambda$ in the dual, with scalars acting by precomposition. Thus the dual operator acts by some scalar on each designated basis vector. These scalars coincide on $E$-independent pairs by the sum test. Dependent pairs can be joined through a third basis element independent of both. This forces a common scalar everywhere by $k$-linearity, and conversely every scalar works.

The field is intrinsic under transport. For any actual comparison, its conjugate field on the target satisfies the same hypotheses for the target group with earlier quotient maps fixed to identity. Recovery there yields exactly that conjugate field, regardless of basis. Check on any trial that the recovered algebra is a field of the trial size containing the scalars by enumeration and linear algebra. Construct an $E$-basis by extending spans.

## 3. Detecting the form and certifying the trial

First try the special-linear lower inclusion by full pins on the elementary additions between distinct $E$-coordinates, with all coefficients in $E$. These generate by elimination. In a symplectic trial suppose some $F\in H$ fails to be a semilinear similitude of $b$. Conjugating the symplectic transvections by $F$ then gives a shear
$$
             1+u\phi,\qquad \phi(u)=0,
$$
where the $E$-linear covector $\phi$ is independent of $b(u,-)$. Indeed otherwise $F$ preserves the orthogonality relation, forcing $\sigma^{-1}b(F- , F-)$ proportional to $b$ by comparison of rows and their sums. All multiples of the shear coefficient occur by conjugating the whole original transvection subgroup. Write $\phi=b(w,-)$. The stabilizer of $u$ in the symplectic group is transitive on $u^\perp\setminus Eu$ as proved above. Thus all $E$-linear shears with that image direction occur, including the missing proportional covectors from the symplectic group itself. By transitivity on nonzero $u$, all elementary additions occur. Consequently failure of the special-linear test in a true symplectic trial ensures the upper semilinear similitude inclusion.

In that case repeat Section 2 with the test
$$
              Fv=v,\qquad Fx=x+s
$$
for fixed $v\ne0$. The same proof detects $b(v,s)=0$. A semilinear similitude fixing $v$ preserves the zero level, and the symplectic subgroup gives exactly the previous transitivity off $Ev$. Recover the orthogonal hyperplanes on an $E$-basis and its pair sums. Solve the linear equations on an alternating $E$-form requiring these orthogonalities. The genuine form is determined up to scalar by the row and sum argument. Require a one-dimensional solution space with nonsingular generator.

Here are explicit certification details, also valid on unsuccessful trials. To check the symplectic lower inclusion take transvections $x\mapsto x+c b(x,u)u$ for $c\in E$ and every $u$ supported on at most two symplectic basis planes. Test each by full pins. These generate all symplectic operations on any chosen two planes. Indeed in any nondegenerate alternating space the transvections send a nonzero $x$ to $y$ using direction $y-x$ if $b(x,y)\ne0$, and otherwise via an intermediate vector avoiding two hyperplanes. After fixing a first vector, match its partners by the same argument in their affine hyperplane of pairing one. Each excluded condition there is proper since a partner pairs nontrivially with the first vector. For field size two the two exclusions could cover the affine hyperplane, so for that size simply test **all** symplectic maps on each chosen pair of planes, a constant list. For $Q>2$ the partner argument and induction on the complement give generation. For any $Q$ the available two-plane operations can move an arbitrary nonzero vector into the first plane by successively merging nonzero components, and then send it to the first basis vector. They can also match a partner while fixing that first vector, clearing its components one plane at a time by matching symplectic pairs in the two-plane space. Induction proves the lower inclusion.

For the upper test, in the special-linear case ask if a dependent pair $(e_1,a e_1)$ for $a\in E$ can map to $(e_1,e_2)$. In the symplectic case take a symplectic basis and try as target representatives all independent pairs of specified pairing, one per value in $E$, including zero. Require all answers negative. The lower group is transitive on nonzero first vectors and on the indicated target classes, so all $E$-lines are preserved as a family. Every conjugated scalar then preserves each $E$-line individually, forcing it to be scalar by testing independent vectors and their sums. This proves semilinearity. In the symplectic case also exclude an independent orthogonal pair mapping to a pair of any nonzero pairing, again testing just representatives. This certifies the similitude assertion by the row argument. All individual tests use polynomially many pins.

## 4. Completing a flag

In a feasible comparison try every isomorphism of the two recovered fields over $k$, obtained by enumerating possible images of a field generator and checking the multiplication table. For each identification in the special-linear case try the coordinatewise identification followed by a diagonal with one arbitrary nonzero entry and the others one. These represent all possible quotient maps modulo right multiplication by the special-linear group. In the symplectic case use symplectic bases at both ends and scale one half of the target basis by an arbitrary common nonzero scalar. These represent all possibilities modulo the symplectic group. Indeed the transported form on the target is recovered up to scalar by Section 3, since the special-linear inclusion test is preserved under transport. Each tried whole map is checked for genuine feasibility.

Every element of the lower group has a lift with all three determinants one. Its elementary generators have characteristic-prime order, so raise arbitrary lifts to an exponent one modulo the characteristic and zero modulo $q-1$, then multiply lifts. For $Q=2$ the same conclusion follows directly from $q=2$. Thus the polynomial lists preserve every simultaneous determinant value. Small quotients are handled one basis vector at a time by trying all images, with the exact point stabilizer at the next step.

Once all quotient maps are fixed, prescribe each column successively modulo smaller subspaces of the preceding flag step, using a complete refinement on each graded piece. Every such intermediate subspace is matched since its graded map is fixed. Each new coordinate has at most $q$ possibilities. When the label map is fully fixed the remaining comparisons are module isomorphisms. For completeness, for identity labels the endomorphism algebra $R$ consists of pairs $(g,h)$ satisfying $hA(v)=A(v)g$. For any feasible label map the linear space of solutions is $PR$ for an unknown invertible pair $P$. Use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495) for the radical $J$ and matrix factors of $R/J$. Modulo the product of the solution space with $J$ the right module is regular. In each matrix factor take a basis $u_i$ of the first column part over its center and form $\sum_i u_i e_{1i}$ with matrix units. The sum over factors generates, and any lift generates by radical nilpotence, giving an invertible pair. Each matrix factor contributes $ (1,z^a,z^b)$ to the kernel determinants, where $a,b$ are the column multiplicities on $X,Y$ computed on radical layers, and $z$ ranges over $k^\times$ by surjectivity of the norm. This follows by multiplying determinants along those layers. To realize a norm, for each prime dividing $q-1$ start with a primitive root of that prime order in $k$ and take successive roots of that prime degree in the center up to its full primary order. Polynomial factoring in fixed characteristic suffices, or use the same finite-algebra decomposition on the squarefree polynomial quotient. By cyclicity the final norm generates that primary part in $k^\times$. Use these elements on a single diagonal entry and lift units modulo $J$.

Only one completed base comparison is needed. Along the identity chain of source restrictions complete each feasible listed next value once, always using the later source steps with the chosen target values. Two lifts with the same next value differ by the next stabilizer. At each stage the lists meet every determinant fiber or include all next values. Hence by induction from the final kernel the completed self triples generate the whole determinant subgroup. Translate by the completed base and retain products of witnesses while traversing this constant-size group. This gives polynomially many completions even for a long flag.
