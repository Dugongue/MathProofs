# Unambiguous lattice parity and functions of witness counts

Let $A$ ask whether bounded rational H-polytopes having an odd number of integer points form a language in $\mathsf{UP}$, with arbitrary dimension and binary data. These AI-assisted informal proofs establish equivalences, a classification theorem and a prediction theorem. **The truth of $A$ remains open here.** No formal verification or priority claim is made.

## Exact criteria for the lattice question

[Halving and Boolean differences](Halving.md) proves

$$
A\quad\Longleftrightarrow\quad
\mathsf{UP}=\oplus\mathsf P
\quad\Longleftrightarrow\quad
\left(\mathsf{SPP}=\mathsf{UP}\right)
\ \land\
\left(\#\mathsf P\text{ is closed under }t\mapsto\lfloor t/2\rfloor\right).
$$

The floor-division condition by itself gives the Boolean difference representation of parity. The equality with $\mathsf{UP}$ is what makes that representation into a unique accepting witness.

[First-order tests of the digits](Digits.md) shows that $A$ holds precisely when **some** first-order sentence on binary digit words, true and false for infinitely many integers each, has a $\mathsf{UP}$ test on lattice counts. Only the order of positions and the bit predicate are available to the sentence.

[Removing advice and errors](Advice.md) gives a different sufficient and necessary condition. On the tree of partial assignments of each circuit, allow a linear predictor with polynomially many uniquely certified features. The weights may depend arbitrarily on that entire circuit and the predictor may err on polynomially many nodes. Neither the weights nor the errors have to be supplied. A proof first removes the errors by disjoint bases and then determines the root parity by descending between disagreeing predictions.

## Classification of functions of counts

[The classification theorem](Classification.md) determines exactly when a fixed finite automaton reading synchronized base-$b$ digits of several counts gives another $\#\mathsf P$ function. The answer depends on the uniform eventual periods, their prime divisors and the behavior before periodicity. Here are examples for a single count $t$.

| Output rule | Equivalent condition for closure |
| --- | --- |
| The penultimate binary bit, zero if absent | $A$ |
| The repeating values $7,4,7,6$ starting at zero | $A$ |
| Whether $t$ is positive | $\mathsf{NP}=\mathsf{UP}$ |
| Whether $t$ is a power of two | $\mathsf{PP}=\mathsf{UP}$ |
| The parity of the number of ones in $t$ | $\mathsf{PP}=\mathsf{UP}$ |
| The number of ones in $t$ | $\mathsf{PP}=\mathsf{UP}$ |

[Detecting a zero shift](Shifts.md) supplies the main reduction. If the automaton lacks a uniform eventual period in an argument, a list of $O(n)$ translated tests detects every nonzero signed shift of magnitude below $2^n$. The list is constructible in polynomial time even if each section separately becomes constant.

[Matrix representations](Matrices.md) extends the classification to rational matrix products on digits with nonnegative integer output growing at most polynomially in the number of digits. The last example uses this extension since the pair consisting of the running digit sum and the constant one updates linearly. For the preceding example a putative tail period $p>0$ would make the digit sums of $2^j-p$ and $2^j$ agree modulo two for every large $j$. The former is $j$ minus the digit sum of $p-1$, which alternates in parity as $j$ increases.

## Weak prediction and randomness

[The prediction theorem](Agreement.md) specifies a distribution of lattice parity bits. Predicting one bit with inverse-polynomial advantage using a verifier with a unique signed reply on each random tape is equivalent to a randomized worst-case simulation of all $\oplus\mathsf P$ languages by such verifiers. The proof uses a polynomial over a binary extension field and interpolation on lines.

The proof of the randomized assertion leaves the removal of randomness open. With an additional exponential SAT-oracle circuit lower bound in two-sided unambiguous exponential time, the prediction condition and that lower bound together are equivalent to $\mathsf{NP}=\mathsf{UP}=\oplus\mathsf P$.
