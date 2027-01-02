# Checking graph counts and tensor comparisons

The distinction between a decision program and a program returning a map matters for program checking. We use the Complexity Zoo definitions of [Check](https://complexityzoo.net/Complexity_Zoo%3AC#check) and [frIP](https://complexityzoo.net/Complexity_Zoo%3AF#frip) and the competitive model of [Bellare and Goldwasser](https://cseweb.ucsd.edu/~mihir/papers/compip.pdf). The program is a fixed oracle. All reductions and verifiers below have polynomial running time including their query lengths.

* A checker accepts with probability at least $2/3$ for a globally correct program and at most $1/3$ when the program errs on the tested input. These conditions leave a program correct only locally unconstrained. This is the [Blum–Kannan model](https://projects.csail.mit.edu/jacm/References/blumk1995%3A269.html).
* In $\mathsf{frIP}$ a randomized oracle machine accepts members with probability at least $2/3$ using the true language oracle, and accepts nonmembers with probability at most $1/3$ using **any** oracle. A competitive interactive proof, $\mathsf{compIP}$, allows a polynomial-time honest prover with the language oracle, with soundness against arbitrary provers. Running the honest prover with a proposed oracle shows $\mathsf{compIP}\subseteq\mathsf{frIP}$.
* $\mathsf{Check}=\mathsf{frIP}\cap\mathsf{cofrIP}$. Given both tests, check the proposed answer by running the corresponding test, complementing oracle answers for the negative test. Conversely require the proposed answer on the input to have the designated value and then run the checker.

## 1. The two directions of comparison

Take graph isomorphism (GI), ordinary tensor isomorphism (TI) or special-linear tensor isomorphism ($\mathrm{TI}_{\mathrm{SL}}$) over the explicit finite fields and dense arrays of [Protocols](Protocols.md). Denote the acting group by $G$. For the special-linear case here use the actual product of special-linear groups. One can obtain a uniform special-linear matrix from a uniform general linear matrix by multiplying the first column by the inverse determinant. Every output has $q-1$ preimages over $\mathbb F_q$.

All three **complements** are in $\mathsf{compIP}$. On endpoints $X_0,X_1$ the verifier chooses a fair hidden bit $b$ and challenges the prover with $gX_b$ for uniform $g\in G$. The prover identifies the orbit using one comparison, available by negating its complement oracle. Use capped exact sampling as in [Protocols, §1](Protocols.md), passing on sampling failure of probability at most $1/100$. Completeness is perfect. For equal orbits the hidden bit is independent of the challenge, so two fresh trials give soundness below $1/3$. In the function-restricted version both challenges can be issued nonadaptively. This gives $\mathsf{cofrIP}$ for the three positive comparisons.

In fact the expected-time perfect simulation proof of [Protocols, §4](Protocols.md) for the negative side can use a competitive honest prover on these individual problems. Use the samplers for the actual acting groups specified above, so that the support of valid samples is precisely the orbit. On a successful opening test the origin rule, including its default on a string in neither orbit, needs just the test for membership in the second orbit. The prover's remaining work is verifying openings and choosing fair challenges. This gives efficient honest proving with the comparison oracle even though the exact simulator for deviating verifiers has an expected time bound.

For the positive side a map suffices. In GI one can produce it with the decision oracle. In order, try all still available images for the next vertex, testing extendibility by giving each already prescribed pair its own shared color. Keep the first successful image. Colored comparison reduces to uncolored GI by attaching to each vertex of color $j\ge1$ three pendant paths of lengths $1,2,j+2$, with the same color numbering in both graphs. The original vertices are exactly those of degree at least three and extensions are unique. Check the final permutation explicitly. Thus GI has a deterministic competitive NP proof and belongs to $\mathsf{Check}$.

There is also a competitive version of the strict perfect simulation proof on the positive graph side. Use a uniform binary integer $r$ from a range $[0,2^m)$ with $2^m\ge4n!$, declaring only the first $\lfloor2^m/n!\rfloor n!$ integers valid. Decode the remainder modulo $n!$ as permutation $h$ in factorial order. For a map $aX_0=X_1$, open $hX_0$ on challenge one by replacing $h$ with $ha^{-1}$ and retaining the quotient of $r$ by $n!$. This bijects valid coins on the two sides preserving the message. Challenge zero retains the coins. Hence the conditional openings in [Protocols, §3](Protocols.md) require no preimage search once $a$ is known.

## 2. Adaptive graph computations and exact counts

Let $f$ be any polynomial-output function computed deterministically in polynomial time with GI queries. Using a proposed GI oracle, simulate the computation and check each answer. For a positive answer recover and check a permutation. For a negative answer use the hidden-bit trials above with fresh randomness, answering the challenges by the proposed oracle. With the true oracle the computation passes and returns $f(x)$ for every random tape. For any oracle the probability of passing and returning a wrong value is at most $1/3$. Condition on the history up to the first false answer. A false positive is impossible to certify and a false negative must pass a fresh test. Repetition decreases this bound arbitrarily.

If GI also reduces in deterministic polynomial time to $f$, substitute the reduction to the proposed $f$ program for each GI oracle call. Require that the simulated output equal the proposed value $f(x)$ on the tested input. This proves checkability for the entire Turing degree, with perfect completeness. For a language in this degree both polarities even have competitive interactive proofs. Have the prover supply each answer, with a permutation or fresh responses to private challenges, committing to the answer before seeing the challenges. The honest prover can reconstruct the GI oracle. The first-error argument gives soundness against unrestricted provers. Thus these languages belong to

$$
\mathsf{Check}\ \cap\ \mathsf{compIP}\ \cap\ \mathsf{co\text{-}compIP}.
$$

The [Zoo class GI](https://complexityzoo.net/Complexity_Zoo%3AG#gi) is $\mathsf P^{\mathrm{GI}}$. For a language merely reducible to GI the first simulation uses a proposed **GI** oracle. A checker using only a program for that language does not follow from this direction alone.

In particular consider the exact isomorphism count and the automorphism order. With GI queries one obtains the latter by multiplying the orbit sizes of successive vertices under the group fixing the preceding vertices. Test attainable images by the colored comparisons above. The former count is zero for a negative comparison and otherwise the source automorphism order.

Conversely positivity of the isomorphism count gives GI. For the automorphism order oracle first replace $X,Y$ by connected graphs $A,B$ preserving their isomorphism question. One can add a new apex of a fresh color adjacent to every vertex and then remove colors by the rigid paths above. In the disjoint union of $A,B$ the subgroup preserving both components has order $|\operatorname{Aut}(A)||\operatorname{Aut}(B)|$, with index two precisely when they are isomorphic. These three orders therefore decide GI. Both exact functions, their bit languages and their binary threshold languages are checkable. Indeed their bit lengths are polynomial by the factorial bound, so bits reconstruct the functions and threshold access permits binary search. Both polarities of the bit and threshold languages have the competitive proofs above.

## 3. Tensor programs that return maps

For TI and $\mathrm{TI}_{\mathrm{SL}}$, suppose the program must return a valid comparison map or report that none exists. Validate every returned map directly, including the determinant constraints. On a negative report run the orbit challenges using the program's induced decision bit. This gives a checker for the search task and the same checked simulation for polynomially adaptive deterministic decision computations with these programs. It imposes no tie-breaking rule on correct search outputs. If one has a deterministic polynomial-time search-to-decision reduction for a given comparison language, composing it with the checker gives decision checkability there. We make no such general reduction assumption for tensors.

There is a stronger sampling guarantee. Suppose $X,Y$ are comparable and a fixed proposed program may fail on any subset of its inputs. Let $H$ be the stabilizer of $X$. Draw uniform $g\in G$, send only $(gX,Y)$ to the program, and validate its reply $h$. On success return $hg$. Given $Z=gX$, the hidden $g$ is uniform on a coset $g_0H$. The valid reply depends only on $Z,Y$. Thus $hg$ is uniform on the full transporter from $X$ to $Y$, even after conditioning on which query received a valid reply. This conclusion holds for any fixed program with nonzero success probability. Capped sampling is taken to give a failed trial upon exhaustion.

For a precise consequence let $d=\max(1,\lceil\log_2 |G|\rceil)$ and $s\ge1$. Use

$$
1+d\big(s+\lceil\log_2 d\rceil\big)
$$

independent trials. Report failure if any trial fails. Conditional on all successes the returned transporters are independent uniform elements of a single coset. Keep the first $a$ and left multiply every remaining one by $a^{-1}$. Conditional on $a$ these are independent uniform elements of $H$. Divide them into $d$ successive batches of size $s+\lceil\log_2 d\rceil$. Whenever the previously generated subgroup is proper, it contains at most half of $H$. Hence the probability of any batch failing to enlarge a still proper subgroup is at most $2^{-s}$ by a union bound. Each enlargement doubles the order at least, so outside this event the resulting generators and $a$ describe the **whole** transporter. The identity group requires no enlargements. A correct program can have the total sampling failure probability made at most $2^{-s}$ as well. An incorrect program can force failure, but the probability of returning a proper subcoset is at most $2^{-s}$. No matrix-group order calculation from generators is used.

## 4. Advice and shared witnesses

For the adaptive predicates of [Protocols, §5](Protocols.md), both polarities have AM protocols. Amplify each so that the probability of an incorrect existential verdict over Arthur's coins is less than $2^{-n-2}$ for each length-$n$ input. A union bound fixes public tapes working simultaneously for every input of length $n$ and both polarities. With those tapes as advice, Merlin's replies are NP witnesses. Thus the predicates lie in

$$
(\mathsf{NP}/\mathrm{poly})\cap(\mathsf{coNP}/\mathrm{poly}).
$$

This argument allows arbitrary behavior on bad advice. In $(\mathsf{NP}\cap\mathsf{coNP})/\mathrm{poly}$ the underlying language of input-advice pairs must have complementary verifiers on **all** pairs. The union bound does not show this stronger placement. See the [Zoo distinction between the two advice conventions](https://complexityzoo.net/Complexity_Zoo%3AN#npiconppoly).

For graph comparison there is a sharper equivalence involving a different type of advice. Use the [input-oblivious NP and MA definitions](https://www.wisdom.weizmann.ac.il/~oded/PDF/opps.pdf), with a single polynomial-size proof working for every positive input of a length, and soundness on every negative input against every proof. For $\mathsf{O}_2\mathsf P$ use the [simultaneous two-player definition](https://complexityzoo.net/Complexity_Zoo%3AO#o2p). At each length the positive player must have one move winning on every positive input against all opposite moves, and the negative player must have one move with the dual property.

The following conditions are equivalent.

1. Graph isomorphism has polynomial-size circuits.
2. Graph isomorphism belongs to $\mathsf{ONP}$.
3. Every language in $\mathsf P^{\mathrm{GI}}$ belongs to $\mathsf{OMA}\cap\mathsf{coOMA}\cap\mathsf{O}_2\mathsf P$.

For $1\Rightarrow2$ take as the universal proof circuits for all lengths needed in graph search from §1. The verifier uses them to construct a map and checks it explicitly. No false instance has a map. For $2\Rightarrow1$ hardwire the universal proof.

For $1\Rightarrow3$ take a deterministic oracle computation and supply a circuit list for all GI query lengths used by the checked simulation in §2, including its own auxiliary calls. On a correct list the simulation always passes and gives the correct output. Any fixed list that causes a wrong output passes with probability at most $1/3$. This gives input-oblivious MA proofs with perfect completeness for either polarity.

For the simultaneous game let $\ell$ bound the bit length of a padded circuit list. Repeat the simulation on one fixed list with independent tapes, requiring agreement and success in every run. Reduce the probability of passing with an incorrect result below $2^{-n-\ell-1}$. There exists a single block of tapes that prevents this for every length-$n$ input and every proposed list by the union bound. Each player sends a circuit list and a tape block. Run each list against the **other** player's tapes. Award a player victory if its simulation passes with its designated result and the other does not pass with the opposite result. Break other ties deterministically. A correct list paired with the simultaneous good block always wins on that player's side, proving the claim.

Finally $3\Rightarrow1$ follows already from the oblivious MA assertion for graph isomorphism. Hardwire the shared proof and amplify the verifier to error below $2^{-n-1}$. Fix tapes by the union bound over all inputs of that length. These equivalences do not assume a circuit upper bound for GI. For tensors the same verification argument yields $\mathsf{ONP}$ from polynomial-size **search** circuits and both oblivious MA proofs and the simultaneous game for adaptive decision computations from such circuits.
