# Adding one layer with trivial negative tangents

Let $k$ be any field, $S$ a polynomial ring over $k$ with the standard grading and $I\subset S$ any proper homogeneous ideal. Write $T=S[x_1,\ldots,x_n]$ and fix $r\ge2$.

**Theorem.** For all sufficiently large $n$ there is a linear subspace $L\subset T_r$ containing $(IT)_r$ such that
$$
 J=IT+(L)+T_{\ge r+1},\qquad A=T/J
$$
has only translations as negative tangents. Explicitly the negative-degree part of $\operatorname{Hom}_T(J,A)$ consists of the maps $g\mapsto\partial_v g\bmod J$ with $v$ a constant vector. The translations are independent. Also $T_1 L=T_{r+1}$.

This gives a proposed solution of [J. Jelisiejew, *Elementary components of Hilbert schemes of points*, Conjecture 1.6](https://arxiv.org/abs/1710.06124) for homogeneous ideals. The argument does not require the stated regularity margin for this tangent assertion. For applications comparing deformation spaces one must retain the hypotheses of the corresponding comparison theorem. We do not prescribe the codimension of $L$.

The random decisions concern finite sets of indices, so they work over finite fields too. The old ring $B=S/I$ enters through ordinary vector space bases. We never require a monomial basis compatible with its multiplication.

## 1. Labels in degree $r$

Call the variables in $S$ old and the $x_i$ new. Words are commutative monomials in **new** variables alone, including $1$. Letters may repeat. Fix a basis of each $B_j$ for $0\le j\le r$, using $1$ at degree zero. In
$$
 (T/IT)_r=\bigoplus_{|U|\le r} U B_{r-|U|}
$$
mark certain nonempty words $U$ as heads. For each head and each index $i$ of the basis of $B_{r-|U|}$, give the basis element $U b_i$ a separate label $(U,i)$. To each label attach $m$ distinct squarefree words of length $r$, called copies. The copies are neither heads nor reused by other labels. For each label the supports of its copies are pairwise disjoint and avoid the support of the corresponding head.

Define a linear projection in degree $r$ by sending each labeled basis element and each of its copies to the corresponding coordinate vector, and everything else to zero. Let $L$ be the kernel in $T_r$ of the composite through $(T/IT)_r$. Thus $A_r$ has the labels as a basis. A word is called inactive if it is neither a head nor a copy. In particular $1$ is inactive. For inactive $U$, all $U S_{r-|U|}$ lie in $L$.

We use three properties of the labels. The new part of a monomial means its factor consisting of all its new variables.

* **Availability.** Given a variable $b$ (old or new) and one forbidden new letter, there is a length $r-1$ word $P$ avoiding the forbidden letter and also $b$ if new, such that $bP$ has inactive new part.
* **Replacement.** Given one or two distinct words of length at most $r-1$ (the requests), at most $10r$ other such words (the exclusions), and a set $D$ of at most $10r$ new letters containing all their supports, there is a new letter $x$ outside $D$ with the following properties. Prefixing $x$ to the requests gives heads. Prefixing it to the exclusions gives inactive words. All copies of all labels of these heads have mutually disjoint supports avoiding $D\cup\{x\}$.
* **Generation.** For each label and each variable $b$ there is a copy $M$ of that label and a letter $z$ in $M$ such that the new part of $bM/z$ is inactive.

Exclusions are always distinct from requests. The empty word can be a request or exclusion. Generation gives $T_1 L=T_{r+1}$. Indeed modulo $T_1 L$ replace a degree $r$ factor by a linear combination of copies of its labels, using any chosen copy for each. For the remaining variable $b$, choose the copies in generation. Then every $bM$ belongs to $T_1 L$ by factoring out $z$.

We use one refinement of replacement. For a specified $b$ which is old or belongs to $D$, require that **each** copy of the requested heads admits a letter $z$ as in generation for this $b$. We prove the strengthened property in §5.

## 2. Normalization on inactive monomials

Take a homogeneous $T$-module map $\delta:J\to A$ of degree $-1$. Its values on $L$ lie in $A_{r-1}=(T/IT)_{r-1}$. For $g\in L$ write $[P]\delta(g)$ for the coefficient in $B_{r-1-|P|}$ at a new word $P$. When $|P|=r-1$ this is a scalar.

Fix any variable $b$. For each length $r-1$ word $P$ avoiding $b$ with $bP$ of inactive new part, put
$$
                    c_b(P)=[P]\delta(bP).
$$
We claim this is independent of $P$. Compare two such words $P,Q$ by replacing their letters one at a time by the same fresh letters in both words. At each step choose a remaining original letter $y$ of $P$ and $y'$ of $Q$. Request $P,Q$ (once if equal), excluding the new parts of $bP/y,bQ/y'$. The exclusions are shorter if $b$ is old and contain $b$ if new. Include all relevant new letters in $D$. Use the resulting $x$. The updated words $xP/y,xQ/y'$ are again eligible.

Indeed
$$
            x\delta(bP)=\delta(xbP)=y\delta(bxP/y).
$$
Read the coordinate in $A_r$ indexed by the pure head $xP$. On the left it is $c_b(P)$ since none of the copies contains $x$. On the right it is $c_b(xP/y)$ since none contains $y$. The same holds for $Q$. The words coincide after $r-1$ steps, proving the claim.

By availability each constant occurs. Subtract the translation taking each variable $b$ to this constant. Such differentiation gives a $T$-linear map on $J$ modulo $J$ by the product rule. Since $P$ avoids $b$, this normalizes all $c_b(P)$ to zero and proves independence of translations.

## 3. Elimination of all coefficients

Continue with the normalized map. We prove
$$
                 [P]\delta(g)=0\quad(g\in L)
                 \tag{1}
$$
by induction on $j=r-1-|P|$ starting at zero. At a fixed $j$ we use a second induction on the multiplicity of a particular new letter, specified below.

It suffices to consider $g$ a sum of at most two degree $r$ terms, allowing arbitrary homogeneous old factors. More precisely, write each term as $U h$ with $U$ a new word and $h\in S_{r-|U|}$ homogeneous. Generators as a vector space are inactive terms, terms with $h\in I$, and differences between two representatives of one label, using fixed homogeneous lifts of basis elements. Old factors may be expanded linearly whenever convenient.

Fix $P$ and request it in replacement. Include the supports of $P$ and the new parts of both terms in $D$. Exclude all new words $U/y$ for new letters $y$ dividing these $U$, and $U$ itself when $|U|<r$, **omitting $P$** from this exclusion list. Use $x$ given by replacement. The list and support bounds are less than $10r$. Denote by $\pi$ the projection in degree $r$ onto the labels of the head $xP$, read as a vector in $B_j$ via its basis. Then
$$
                   [P]\delta(g)=\pi\delta(xg)
$$
since the copies avoid $x$. Each $xUh$ is in $J$ whether or not $Uh$ lies in $L$.

We first dispose of a term with $U\ne P$ and $U$ not of the form $bP$ for a new $b$. If $U$ has a letter $y$ with higher multiplicity than in $P$, write
$$
             \pi\delta(xUh)=\pi\big(y\delta(x(U/y)h)\big).
$$
The argument of $\delta$ on the right is inactive. No copy uses $y$. If $P$ omits $y$, this is zero. Otherwise the right side is $[xP/y]\delta(x(U/y)h)$. This is again an inactive single term, with target and input both having one fewer $y$, the same excess, and the same old degrees. Repeat with a fresh choice of auxiliary letter each time, now for the new target and inactive input. The condition that the input word does not equal the target times a single new letter persists by cancellation of the common replacement. This ends with the target omitting $y$.

If no such surplus letter exists, $U$ properly divides $P$. Then $h$ has positive degree. Write $h$ as a sum of products $a h'$ with $a$ an old variable. Now $xU$ is inactive. For each product,
$$
          \pi\delta(xU a h')=\pi\big(a\delta(xU h')\big).
$$
If $j=0$ this vanishes since all representatives of the label are pure new words. Otherwise it is $a$ times the coefficient at $xP$, zero by (1) at $j-1$. This argument works for any $U\ne P$ of length less than $r$ whenever needed.

**The case $U=P$.** Write $h$ as a sum of $a h'$ as above. The class of $xP h'$ in $A_r$ has a representation by a linear combination $M$ of copies of this head. Thus $xP h'-M$ lies in $L$. For the moment take $h$ to be one such product and use the strengthened replacement for $a$. Then
$$
 \pi\delta(xP a h')=\pi\big(a\delta(xP h'-M)\big)+\pi\delta(aM).
$$
The first term vanishes as in the preceding paragraph. For each copy $M_i$ used in $M$, choose $z$ in it with $aM_i/z$ of inactive new part. Among all representatives of the requested labels only $M_i$ contains $z$. Hence $\pi\delta(aM_i)$ has only one possible nonzero coordinate, given by $[M_i/z]\delta(aM_i/z)=0$ by normalization. The condition on $z$ for old $a$ depends only on the new word $M_i/z$, so the very same auxiliary choice works for all old factors.

**The case $U=bP$ for a new variable $b$.** For $j>0$ use the old-factor argument for $U\ne P$ above. For $j=0$ we may take $h=1$. Since $P$ is nonempty, the disjoint supports within a label ensure that at most one term of a generator has new word divisible by $P$. Thus all other terms are covered by the earlier reductions. Use strengthened replacement with this $b$. Induct on the number of copies of $b$ in $P$ for generators having this exceptional term.

If $b$ does not occur in $P$, choose $y$ in $P$. Then $xbP/y$ is inactive, and
$$
              \pi\delta(xbP)=[xP/y]\delta(xbP/y)=0
$$
by normalization. If $b$ occurs in $P$, choose one copy $M$ for the pure head $xP$. Then
$$
 \pi\delta(xbP)=[xP/b]\delta(xP-M)+\pi\delta(bM).
$$
The equality uses that no copy contains $b$. The second term vanishes by the same normalization argument with $z$ as above. The first term has exceptional word $xP=b(xP/b)$ with one less $b$ in the target. Its other word $M$ omits $x$. The secondary induction applies. This proves (1) in every case. In particular the normalized tangent vanishes on $L$.

## 4. The remaining degrees

A degree $-1$ map zero on $L$ vanishes above degree $r$ by generation. On $g\in J_i$ with $i<r$, multiply by a new variable to power $r-i$ before applying the map. In the output this multiplication is injective up through degree $r-1$ since those pieces are those of a polynomial ring over $B$. Thus such a map is zero.

For a map $\delta$ of degree $-h$ with $h>1$, multiply the output by $x_1^{h-1}$ to get a translation. It must be zero. Indeed test on $bP$ from availability with forbidden letter $x_1$. The coefficient at $P$ in the product vanishes since $P$ omits $x_1$, while for the translation it is the value on $b$. This holds also for $b=x_1$. Injectivity up through degree $r-1$ now kills $\delta$ in degrees at most $r$, and generation kills the rest.

## 5. Existence of the labels

Here $S,I,r$ are fixed and $n$ increases. Use $m=64(r+2)$ copies per label. Independently for each nonempty word of length at most $r$ declare it a head with probability $p=n^{-1/4}$. For squarefree words of length $r$ use an additional mutually exclusive outcome, membership of a reserve, of probability $q=n^{-1/8}$. Words with neither mark are certainly inactive. We will assign copies only from the reserve.

We record some simultaneous events of probability tending to one.

1. The reserve has size comparable to $n^{r-1/8}$, the number of heads is $O(n^{r-1/4})$, and the reserve has at most $O(n^{r-1-1/8})$ members containing any one given new letter. For each squarefree $V$ of length $r-1$, at most $O(n^{1-1/8})$ members contain $V$.
2. For any variable $b$, at most $O(n^{r-1-1/8})$ squarefree words $V$ of length $r-1$ have the new part of $bV$ marked as a head or reserve word. In particular availability holds.
3. For each request and exclusion specification in replacement, including $D$, at least $c n^{1/2}$ letters $x$ outside $D$ give heads for the requested words and no marks for the exclusions, with $c>0$ fixed.

Indeed the first two assertions follow from the binomial tail bounds, since the counts are sums of independent indicators with the indicated upper bounds on their means. For assertion 2 the inputs $V$ give distinct tested words even when $b$ is old. For assertion 3 the tested marks for different $x$ are disjoint, since $x$ is outside $D$ and every other letter of every test lies in $D$. Each trial succeeds with probability at least $p^2(1-p-q)^{10r}$. The binomial lower tail bound gives failure probability $\exp(-\Omega(n^{1/2}))$. There are only polynomially many specifications since $r$ is fixed. The union bound proves the assertions.

Fix such marks. The total number of required copies is $O_{S,I,r}(n^{r-1/4})$, a vanishing fraction of the reserve. For any variable $b$, the proportion of reserve words $M$ for which **no** $z$ has the new part of $bM/z$ unmarked is $O(n^{-1/8})$. Indeed such $M$ contain one of the exceptional $V$ in assertion 2 and each $V$ has at most $O(n^{1-1/8})$ reserve extensions by assertion 1. Divide the product by the reserve size.

Assign copies successively in a fixed order, choosing uniformly among unused reserve members avoiding the head and earlier copies of that label in support. By assertion 1 only a vanishing fraction is unavailable at each step. For fixed $b$ the conditional probability a choice fails the preceding test for $b$ is $O(n^{-1/8})$ at every step. The chance all $m$ choices fail for some label and some $b$ is $O(n^{r+1})(O(n^{-1/8}))^m=o(1)$. This proves generation with probability tending to one.

For each specification in strengthened replacement take the candidate letters in assertion 3. Their sets of requested heads are disjoint. In the fixed assignment order monitor the choices belonging to these heads. At each such choice require avoidance of $D$, the candidate letter and the supports of all earlier copies for this same candidate, as well as success in the test for the specified $b$. Only a bounded number of letters are to be avoided at one step, because $r,m$ and the old basis sizes are fixed. The conditional failure probability is $O(n^{-1/8})$. If every candidate fails, at least one choice per candidate fails. For $l$ candidates with at most $C$ choices each, this has probability at most $2^{Cl}(O(n^{-1/8}))^l$ by taking a union over subsets of failed steps and conditioning in their actual order. A candidate with no choices already succeeds. Since $l\ge c n^{1/2}$ this beats every inverse polynomial. A final union bound gives all specifications simultaneously. This proves the theorem. $\square$


## 6. Size of the top layer and an extension to filtered ideals

In this construction $\dim A_r\asymp n^{r-1/4}$. The upper bound was used in §5. For the lower bound count just the heads of length $r$. Their expected number is $n^{-1/4}\binom{n+r-1}r$, and at least half this count occurs with probability tending to one. We may include that event above. With $I$ fixed and $L$ varying among subspaces of this codimension containing $(IT)_r$, the conclusions hold on a nonempty open set. Indeed all graded pieces of the quotient are vector bundles in this family. Tangent maps of fixed degree are kernels of linear equations locally, obtained by imposing the module identities on maps in the finitely many relevant degrees. So the upper bounds on tangent dimensions are open. Independence of translations and generation are open by minors as well.

For a possibly nonhomogeneous ideal $I$ vanishing at the origin, take the homogeneous ideal of lowest-degree initial forms, and use the construction above for it. Use the resulting homogeneous $L$ with the original ideal in $J$. For the order filtration at the origin the associated graded ideal is precisely the one constructed above. In degrees below $r$ only $IT$ contributes, in degree $r$ one adds $L$, and every higher degree is already full. Passage to initial forms commutes here with polynomial extension, as can be seen by collecting coefficients of new monomials.

Filter $\operatorname{Hom}_T(J,A)$ by requiring maps of filtration degree at least $j$ to carry $J\cap\mathfrak m^i$ into $\mathfrak m^{i+j}A$ for every $i$, with nonpositive powers interpreted as the full module. This filtration is exhaustive since $J$ contains $\mathfrak m^{r+1}$ and $\mathfrak m^{r+1}A=0$. The symbols of degree $j$ inject into the graded module maps of that degree on associated graded objects, by definition of the next filtration step. Hence the degrees below $-1$ vanish and the degree $-1$ symbols are translations, which lift by ordinary differentiation. This proves triviality of negative tangents in the filtered sense too.
