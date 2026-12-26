# Arithmetic truth in polynomial-time cardinalities

## 1. Results

We study the arithmetic question following Definition 6.2 of [Grochow, *Polynomial-Time Axioms of Choice and Polynomial-Time Cardinality*](https://arxiv.org/pdf/2301.07123#page=30). Our main result is an exact comparison of logical theories. It applies both before and after passing to mutual embeddability. The coding of sets of integers uses only Dedekind p-finite representatives.

Use finite binary words. A p-embedding $A\preceq B$ is an injection from $A$ into $B$ computed in polynomial time on $A$, with a polynomial-time inverse on its image. No behavior off the stated domains is required. A p-equipollence is a surjective p-embedding. Write $[A]$ for a p-equipollence class and $A\equiv B$ for mutual p-embeddability. Use the preordered semiring of classes $[A]$ with tagged union, Cartesian product, zero, one and $\preceq$, as in Grochow's Definition 4.1 and Remark 4.31. We also use its ordered quotient by $\equiv$. Products use any fixed polynomial-time pairing with polynomial-time projections. A language is Dedekind p-finite if every p-embedding into itself is onto.

**Theorem 1.** In either version, with all languages allowed, even omitting the order relation, the first-order theory is computably many-one equivalent to **true full second-order arithmetic**. In fact it interprets the standard two-sorted structure of the natural numbers and all their subsets without parameters, allowing definable quotients.

**Theorem 2.** With only polynomial-time languages allowed, both first-order theories are computably many-one equivalent to **true first-order arithmetic**. Here one may even drop the order relation in either structure.

More precisely, let $p_i$ be the $i$th prime, starting at $p_0=2$, and form the spectrum
$$
 \{i : \exists y\quad x=p_i\,y\}
$$
using the equality of the chosen structure. In each unrestricted structure the spectra are exactly all subsets of $\mathbb N$. In each polynomial-time structure they are exactly the $\Sigma^0_2$ sets, those given by $\exists u\,\forall v\,R(i,u,v)$ with $R$ computable. For both versions the same examples realize the same spectra. Moreover each example may be chosen infinite and Dedekind p-finite. Even in the polynomial-time structures one can therefore realize a noncomputable spectrum.


## 2. Recognizing the ordinary integers

In fact the finite cardinals can be recognized using just addition and the constant one, in all four structures. Use
$$
 \operatorname{Fin}(x)\quad\Longleftrightarrow\quad
 \forall y\ (y+1=y\ \Longrightarrow\ y+x=y).
$$
Finite cardinals have this property by induction. For the converse take the single P language
$$
 Y=\{0^{2^{2^i}}:i\ge0\}.
$$
Its class $y$ absorbs one by moving every word to the next length by squaring and filling the first slot. Both directions are polynomial-time on the required inputs. But if $Y\oplus X$ embeds in $Y$, choose a constant $b$ such that on inputs with underlying word length at most $n_i=2^{2^i}$ all output lengths are at most $n_i^{2^b}=n_{i+b}$ for all large $i$. This accounts for the tag as well. The $i+1$ words from $Y$ already use all but $b$ slots in that output prefix. Thus $X$ has at most $b$ words through every sufficiently large cutoff. This proves the formula, since equality even in the quotient supplies the required embedding. One itself is the unique nonzero element which is a summand of every nonzero element. Every nonempty language splits off a singleton, and an element embedding into one is finite of size at most one.

Here is a complementary order characterization that gives actual incomparable sublanguages. In the structures with order, the formula
$$
 \forall u,v\quad (u\preceq x\ \land\ v\preceq x)
   \ \Longrightarrow\ (u\preceq v\ \lor\ v\preceq u)
 \tag{1}
$$
defines precisely the finite cardinals. Finite cases are immediate. For any infinite language $A$, choose words whose lengths $n_j\ge2$ increase with $n_{j+1}>(n_j+2)^{j+2}$. The even and odd subsequences give incomparable subsets. Indeed lengths of corresponding inputs and outputs must each be polynomially bounded in the other. At a sufficiently late index neither an earlier nor a later word can be the partner. This works for both notions of equality.

Here is an effective strengthening for infinite $A$ in P. We partition $A$ into two incomparable P languages. Use a fixed machine whose signals mark successive cuts in the lengths. Starting with cut $t=1$, at stage $j\ge1$ search by enumeration for an $A$-word of length $n>(t+2)^{j+2}$. Wait until the total step count exceeds $(n+2)^{j+2}$, using extra dummy steps if necessary, and signal the new cut $t'$ at that step. Continue with $t=t'$. A machine can keep track of prior signal times by recording one mark per step on a separate tape, using a marked position at a signal. Equivalently one may start each search with an upper bound on the previous cut obtained by a full scan of this tape. Only a lower bound on the new cut is needed, so a dummy loop of the specified length suffices.

Every stage ends. Give lengths in $(t,t']$ the parity of the stage and assign the initial segment arbitrarily. At length $m$ simulate the machine for $m$ steps to compute the side, using the number of signals strictly before $m$. This costs polynomial time. The selected witness length at each stage is separated in both directions from every length of the other side by more than any fixed polynomial at all sufficiently late stages. Thus there is no p-embedding in either direction.

For the two P structures, replace $u\preceq x$ throughout (1) by $\exists z\ (u+z=x)$ and likewise for the other comparisons. In the p-equipollence structure this works because any p-embedding between P languages has a P-decidable image. Run clocked inverse and forward machines, checking membership in the source and checking the round trip. The remaining part of the target is in P. For the quotient no such identification is needed. The two parts of the constructed partition are summands even before taking the quotient, and any summand after taking the quotient still embeds in the whole. The incomparable parts remain incomparable for the summand relation.

On the finite domain both semiring operations and equality are ordinary arithmetic. The order of integers is also definable by addition. We use the usual first-order definability of computable predicates in arithmetic, by coding finite machine histories. In particular the graph of $i\mapsto p_i$ is definable.


## 3. Divisibility across gaps

Put $L_j=2^{2^{j^2+5}}$ for $j\ge0$. For every fixed polynomial $p$, eventually $p(L_j)<L_{j+1}$. These levels can be recognized in time polynomial in the input length by iterating capped powers. Consider languages $X$ supported at these levels, with $M_j$ words through level $j$ and $m_j=M_j-M_{j-1}$ words on it, taking $M_{-1}=0$. Any self-embedding must map every sufficiently late finite prefix into itself, hence onto itself, since its output lengths cannot cross the next gap. Thus $X$ is Dedekind p-finite. Moreover if $Y\equiv X$, composing the two injections yields such a self-embedding. The outer injection $Y\to X$ is therefore onto and is a p-equipollence.

Suppose that $X$ is p-equipollent to $d$ copies of a language $Y$, with $d\ge1$. Conjugating the cyclic permutation of the copies gives a polynomial-time permutation of $X$ whose cycles all have size $d$. This permutation preserves each sufficiently late finite prefix. Consequently
$$
 d\mid M_j\quad\text{for all sufficiently large }j.                 \tag{2}
$$

We give our words the following form. At length $L_j$ write the same self-delimiting binary header for $m_j$ on all $m_j$ words, then an index $0\le a<m_j$ in a common width given by the bit length of $m_j$, then zero padding. A header may use the bit length in unary followed by a separator and the bits. We use only counts for which this fits. Then (2) suffices for divisibility. Indeed split a sufficiently late prefix into groups of $d$ by a fixed table. All later $m_j$ are divisible by $d$, so group the indices in consecutive blocks of $d$, using the first word as representative. The representative language with a copy label is p-equipollent to $X$ by quotient and remainder, without computing $m_j$ from $j$. For $X$ in P this representative language is in P too. This proves (2) as a criterion for our examples in both structures.

## 4. Realizing spectra

For an arbitrary sequence $S_j\subseteq\{0,\ldots,j\}$ put
$$
 Q_j=\prod_{i=0}^j p_i,\qquad
 M_j=(1+Q_j^{j+1})\prod_{i\in S_j}p_i .
$$
These numbers strictly increase because $Q_{j+1}\ge 2Q_j$ and the final product is at most $Q_j$. By Bertrand's postulate $p_i\le 2^{i+1}$, so $\log_2 M_j\le 1+(j+2)^3$. Even the full header and index fit in $L_j$. For $i\le j$, divisibility by $p_i$ records exactly $i\in S_j$. By (2) the spectrum consists of the indices eventually present at every stage. Taking $S_j$ to be initial restrictions of an arbitrary set realizes that set.

For the P case fix a computable predicate $R$ as in Section 1. At stage $j$ and for $i\le j$ let $u_j(i)$ be the least $u\le j$ for which no $v\le j$ exhibits a negative answer to $R(i,u,v)$ within $j$ simulation steps. Use $j+1$ if there is no candidate. Put $i$ in $S_j$ just when $i<j$ and $u_j(i)=u_{j-1}(i)$. If a true witness exists, the least one eventually stabilizes since each smaller candidate is eventually refuted. Otherwise the least surviving candidate tends to infinity and changes infinitely often. Thus eventual presence has precisely the desired meaning. At a level $L_j$ we can compute both counts used in $m_j$ in polynomial time in $L_j$, including prime enumeration by trial division and the bounded simulations. Checking the header, index and padding shows $X\in\mathrm P$.

Conversely for a fixed P language and a given prime, guess a polynomially clocked decider for the proposed quotient and polynomially clocked maps witnessing the required equality. All the conditions on the maps are universal over finite words with a computable matrix. For an embedding test the forward map lands in the target on each source input and the backward map returns that same input. Test both directions with separate pairs for mutual embeddability, or with the same pair reversed for equipollence. This gives the $\Sigma^0_2$ upper bound.

## 5. Translating sentences

By Section 2 quantifiers over natural numbers can be relativized to the additive formula of Section 2. In the full structures use unrestricted variables for sets of integers, interpreting membership by prime divisibility. Identify two such variables if these predicates agree on every finite cardinal. Section 4 gives all subsets, so translating quantifiers this way has standard full semantics. This proves the lower bounds.

Conversely, for the unrestricted structures quantify over sets of word codes. Atomic comparisons and equalities use arithmetic quantification over clocked machine indices and individual inputs with the given membership predicates. Tagged union and product are computable on the codes, so membership in any term can be translated recursively. For P, quantify over indices of polynomially clocked deciders instead. Their evaluations are arithmetical, so this translation uses first-order arithmetic alone. No choice of a canonical index is needed because the formulas respect the equivalence relations. These translations are effective, proving the theorems.

