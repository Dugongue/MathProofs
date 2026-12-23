# The spectrum for contiguous factors of words

Let $L$ be a regular language over a finite alphabet closed under taking contiguous factors, including the empty word when nonempty. Consider polynomial-time recognizable factor-closed sublanguages $K$. Ask whether an input finite automaton accepts some word of $K$. Equivalently ask MSO satisfiability on labelled finite orders in $K$, by the [finite-word theorem](https://www.cmi.ac.in/~madhavan/courses/logic2008/thomas-mso-finite-words.pdf).

**Theorem.** The degree spectrum is trivial if $L$ is well-quasi-ordered by factors and contains every c.e. degree otherwise. The alternative is decidable from an automaton. In the latter case each degree is attained with decidable first-order satisfiability on the same sublanguage.

If $L$ is wqo, the complement of any such $K$ inside $L$ is generated upward by finitely many words. Forbidding finitely many factors in a regular language gives a regular language, which proves the first case even without the time bound.

## Extracting an antichain

The following direct automaton argument makes the form needed for the degree construction explicit. Fix a deterministic automaton with $N$ states. Consider an accepted word $xyz$ with a loop $y$ of length between 1 and $N$ at the state reached after $x$. Test whether

* $x$ is a suffix of some power of $y$, or
* $z$ is a prefix of some power of $y$.

Existence of a loop occurrence failing both tests is decidable. Enumerate the finitely many states and loop labels. For a fixed state and label the two failures are independent regular conditions on the word reaching the state and the accepting continuation. Test both by automaton emptiness.

Suppose first that every such occurrence passes at least one test. Partition each accepted word into blocks of length $N$ and a short remainder. Select one nonempty loop in each complete block by repeated states. At the first selected loop failing the left test, the suffix starting with that loop is a prefix of a power of its label. If there was a preceding block, its prefix through the preceding loop is a suffix of a power of the preceding label. The intervening gap has length at most $2N$. If there was no preceding block use an empty left part. If no loop fails the left test, take the prefix through the last loop and leave a gap of at most $2N$ with empty right part. Words shorter than $N$ need only the gap.

There are finitely many choices of labels and gap words. For each choice, the left parts form a chain under suffix ordered by length and the right parts a chain under prefix. An infinite sequence with a fixed choice has an increasing pair of length pairs by Dickson's lemma, giving factor containment. Thus $L$ is wqo.

Otherwise fix $x,y,z$ failing both tests. Pumping gives $xy^n z\in L$ for every positive $n$. If this word occurs in $xy^m z$ for $m>n$, its inner $y^n$ lies entirely inside the longer periodic run because the two fixed ends have equal respective lengths. The coincident run of at least one full period aligns the two bi-infinite periodic extensions, even when $y$ is imprimitive. If the occurrence starts at offset at least $|x|$, its whole initial $x$ lies in the outer periodic run and is a suffix of a power of $y$. If the unused final length is at least $|z|$, the matching statement holds for $z$ as a prefix. Both are impossible. Thus the total difference in lengths must be less than $|x|+|z|$.

Taking $h=1+|x|+|z|$ gives a regular antichain $A_t=xy^{1+ht}z$ for $t\geq0$.

## Transferring degrees

Use as background all proper factors of the antichain. This is regular by taking left and right quotients with at least one nonempty deleted side. It is disjoint from the antichain and contained in $L$. Membership and recovery of $t$ are elementary by checking the fixed ends and repeated block. Automaton truth on $A_t$ is effectively ultimately periodic by iteration of one finite transition map. Every residue test on $t$ is regular and can be restricted to the antichain. The [coding lemma](README.md) applies.

First-order truth is effectively eventually constant. Regard the middle as an order of identical copies of $y$. Play the finite-order game on copy indices, copying positions within each block and matching the fixed ends identically. The rank bound in the graph proof therefore suffices on copy counts. This gives the claimed logic separation. ∎

The witnesses also satisfy the logarithmic-space membership bound of the graph construction. The fixed background and candidate shape tests are regular, and only the length and bounded simulation require additional memory.

**Prior work.** The wqo decision question and periodic structure have substantial precedents. See [WQO is decidable for factorial languages](https://www.sciencedirect.com/science/article/pii/S0890540117301396) and [Well-Quasi-Orderings on Word Languages](https://arxiv.org/abs/2501.07428). The issue here is the degree spectrum of intersection tests after passing to efficiently recognizable downward closed sublanguages.
