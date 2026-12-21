# Undecidable interior and boundary dimension for ordinary planar affine iterated function systems

**Theorem.** Fix $0<\epsilon<1/2$. Given a finite list of rational affine contractions of the square, it is undecidable which of the following holds for the attractor $K$, even promised one of them.

* $K$ contains $[0,1-\epsilon]\times[0,1]$ and $\dim_H\partial K\le 2-1/18$.
* $K$ is nowhere dense and $\dim_H\partial K=2$.

In **both** cases $K$ has area greater than $1-\epsilon$. The linear parts are diagonal with entries negative powers of two, the horizontal contraction strictly stronger than the vertical one. Every map may be composed with every other map. Thus it is undecidable whether an ordinary planar affine iterated function system has nonempty interior. It is also impossible to compute the Hausdorff dimension of the boundary even to additive accuracy $1/50$, or the area of the boundary to additive accuracy below $(1-2\epsilon)/2$.

The first conclusion answers the one-state question in [Jolivet and Kari, §5](https://arxiv.org/abs/1401.0705). Their Theorems 2.6 and 4.2 use three states. We first detail the input from their proof, including how to deal with a terminator at a padding boundary. We then encode states by the position of a moving head within a periodic word. A second mechanism, independent random sequence embeddings, supplies large measure without repairing any missing interior. In particular nonzero measure and nonempty interior differ even for one-state two-tape automata.

## 1. The two-tape input

A transition consumes a nonempty finite word from each of two tapes and goes from one state to another. A pair of one-sided infinite words is accepted from a state if some infinite path starting there reads the pair. Accepted sets are compact in the product of the two word spaces since the path spaces are compact and both read heads move at least once at every step. A cylinder specifies finite prefixes on both tapes. Membership of a cylinder in the accepted set is the universal-prefix property. One may extend the shorter prefix to equalize the lengths when asking whether any such cylinder exists.

We need the following promise problem from the construction in [Jolivet and Kari, Lemma 2.3, Theorem 2.6 and Remark 2.7](https://arxiv.org/pdf/1401.0705). With three states numbered $0,1,2$ and one symbol consumed on the first tape per transition, distinguish

1. state $0$ accepts everything,
2. the accepted sets of **all three** states are nowhere dense.

Here is a verification using prefix Post correspondence. In that undecidable problem one asks for two nonempty prefix-comparable index strings whose respective top and bottom concatenations agree. Use nonempty word pairs, and insert a fresh star after every letter on both sides. This preserves solutions by injective coding.

The first tape uses indices and a padding symbol $P$. The second uses the original letters, the star, a terminator $\#$ and padding $P$. States $1,2$ stand for top and bottom. Use the following disjoint cases.

* If the second tape starts with a star, consume it and one further second symbol, and reset to $0$.
* Otherwise if either head sees padding, consume one symbol on each tape and reset to $0$.
* Otherwise at a terminator on the second tape, state $0$ consumes one symbol on each tape and stays at $0$. The other states have no move.
* In the remaining case the first symbol is an index and the second head sees an original letter. State $0$ chooses either side. A side state must use its own side. If the corresponding coded word is a prefix of the second tape, consume that word and enter or remain in the side state. If it mismatches, consume up to and including the first difference and return to $0$.

Every move consumes one first symbol. These tests give finitely many transitions by listing the matching and first-mismatch words. If there is no solution, every pair is accepted from $0$. Indeed from a choice in state $0$ the only way a side can fail before resetting is to read a nonempty concatenation perfectly and encounter a terminator with a genuine index still at the first head. If both sides could fail, the first terminator would mark the same concatenation and the two strings of indices would be prefixes of the same tape. This is excluded. Choose a nonfailing side at every reset.

Conversely suppose there is a solution. Let $s$ be the longer index string, followed by **one extra genuine index**, and let $t$ be the common coded word. When $s$ and $t\#$ start together from state zero, either choice fails. The extra index prevents the padding rule from overriding the terminating failure on the longer side.

Fix any pair of prefixes and any starting state. Complete both tapes with infinite padding. There are only finitely many runs since once both heads are in the padding tails the continuation is deterministic. After sufficiently many first symbols every run is at state zero in those tails. Extend the prefixes far enough into padding that the possible histories to that common time are fixed, allowing for the maximum second-word length. If there is no run we are done. Otherwise choose the smallest offset (second head position minus first) at that time. Insert $s$ and $t\#$ far out in the padding tails so that their start positions differ by that offset, and follow them by padding. Runs with the smallest offset fail. Every other run first encounters $t$ while the first tape is still in padding. It consumes the first letter of $t$ singly, then the stars each together with the following symbol, including the last star together with the terminator. It subsequently has padding on the second tape. This continuation is unique, regardless of the contents then under the first head. Thus the number of runs on the new eventually padded pair strictly decreases. Repeating yields a rejected pair in the initial cylinder. Compactness proves the promise in case 2.

## 2. Removing the states without adding a tape

Extend every letter of the first tape by a clock in $\{0,1,2\}$. A word of clock symbols is correct if every adjacent pair advances by one modulo three. A pair violating this rule is a defect. Write $a$ for a first data letter, $v$ for a second word.

Construct a single finite dictionary of word pairs. Any infinite concatenation is now allowed.

* For a transition $q\to r$ reading $(a,v)$ use all first words of length $3+r-q$ with correct clock starting at $q$, with data $a$ at the unique clock position $2$ and arbitrary other data. Pair these words with $v$.
* Allow every first word of length two through nine containing a defect, paired with any single second symbol.

The lengths in the first rule lie in $[1,5]$. In a correct infinite clock tail the first rule leaves the next clock equal to $r$, and the data at successive positions marked $2$ are exactly the old first tape.

**Case 1.** Every pair beginning with first clock zero is accepted. If the clock remains correct, just simulate from state zero. Otherwise let the first defect be between positions $j$ and $j+1$. Complete the correct segment through $j$ artificially to an infinite correct clock and extend its data arbitrarily. Simulate a successful path for this completion with the given second tape. Stop just before the simulated word containing position $j$. All previous words are valid. From the current boundary the offending pair is contained in at most six symbols. Consume through $j+1$ using a defect word, extending it as follows. If one of the next three positions has clock zero, stop immediately before the first such position and start anew. If none does, stop just after $j+1$. Those next three positions themselves contain a defect, so another defect word is available within the first three symbols. Apply the same rule to that defect, continuing until a restart or forever. Every such word has length at most eight and consumes one second symbol. Each restart at zero allows any remaining data by the hypothesis of case 1. This produces an infinite reading even with endlessly recurring defects.

**Case 2.** No cylinder is accepted. Indeed fix any cylinder and prescribe the remaining first clocks to be correct and periodic. After a finite number of words every reading must be wholly in that tail, hence simulating the old machine. For each possible finite initial reading the suffix data on the clock-$2$ positions and the second suffix must belong to an old nowhere dense set. To make the topology explicit, take initial readings long enough to pass both fixed prefixes. The remaining first data and second symbols are free. Projection onto the indicated subsequence and the second suffix is a continuous open surjection on these free coordinates, so the inverse image is nowhere dense. Fixing the finite initial words imposes a clopen cylinder condition. There are only countably many initial readings. Baire's theorem gives an unaccepted completion.

This already proves undecidability of prefix universality for a one-state two-tape automaton.

## 3. Large area without an interior certificate

Fix $M$ such that for two independent fair binary sequences $(x_i),(y_j)$ the event
$$
  \exists\ 0=j_0<j_1<\cdots,\qquad j_i-j_{i-1}\le M,\qquad x_i=y_{j_i}\ \ (i\ge1)
$$
has probability $\theta>0$. This is the [Basu–Sly Lipschitz embedding theorem](https://arxiv.org/abs/1204.2931). Even a formulation without the first gap bound suffices by a countable union over the first position and then increasing $M$. Choose a fixed integer $h$ with $(1-\theta)^h<\epsilon$.

Attach $h$ independent bit positions to each letter on each tape, allowing every assignment in the two old rules. Add the following rule.

* Read one first letter and between one and $M$ second letters whenever the vector of bits of the first letter and that of the **last** second letter agree in at least one position.

Under independent fair bits on the two tapes and at all positions, at least one of the $h$ independent embedding events occurs with probability greater than $1-\epsilon$. Following that single position forever gives an accepted pair regardless of all data and clocks.

In case 1 every pair starting with clock zero is still accepted. In case 2, in addition to prescribing a correct clock tail, prescribe the first bit vectors to be all zero and the second bit vectors all one beyond the fixed prefixes. Once both heads have passed the fixed prefixes the new rule is impossible, and the same Baire argument applies on the remaining free data. The conclusion of Section 2 is unchanged.

## 4. Dyadic rectangles and the boundary

Use alphabets of respective sizes $B=2^b$, $D=2^d$. Identify the low $h$ bits in each digit with the auxiliary bit vector. Map the remaining high bits surjectively to the first data-clock pairs and the second data symbols, respectively. Use every lift of each dictionary word pair. This permits arbitrary choices of the high-bit representatives and preserves the conclusions by projection and lifting. In particular on the restricted tails in case 2 the projection of free high bits onto data is open and onto.

Choose $d$ large enough for the second alphabet. Then choose $b$ large enough that $b>d\max(M,L)$, where $L$ is the longest original second word. Let $a$ be the number of original first data symbols. Use only the last $2a$ first high-bit values for clocks one and two, one per pair, assigning all other values to clock zero and representing every data symbol there. By increasing $b$ impose
$$
       \rho=2a\,2^h/B<\epsilon,\qquad 9\rho\le B^{-1/2}.
$$
The bit positions are independent fair bits under uniform digit choice. All requirements are effective for fixed constants. The existence of fixed $M,h$ suffices for undecidability, since for any such fixed choice the dictionary conversion is a finite algorithm on the correspondence instances.

For each word pair $(u,v)$ in the lifted dictionary, put
$$
    f_{u,v}(x,y)=\left([u]_B+B^{-|u|}x,\ [v]_D+D^{-|v|}y\right),
$$
where brackets denote the fractional digit expansion. These are the promised contractions. Their attractor consists exactly of the digit projections of accepted pairs by concatenation, and product Lebesgue measure corresponds to independent uniform digits. The exceptional duplicate expansions are null. Thus the area bound holds in both cases.

If the symbolic set contains a cylinder its image contains the corresponding closed rectangle. Conversely an open rectangle contains a full grid rectangle at sufficiently fine depths, so all uniquely coded pairs in that cylinder must be accepted if the open rectangle is in the attractor. Such pairs are dense there and acceptance is closed. This proves empty interior in case 2. Its boundary is then the entire positive-area attractor. In case 1 all initial clock-zero digits are consecutive starting at zero, giving the strip $[0,1-\rho]\times[0,1]$.

Finally in case 1 any accepted pair with a run of nine consecutive clock zeros in the first tape has an accepted cylinder neighborhood. Indeed every dictionary first word has length at most nine, so some word begins in those positions. Keep the earlier word pairs and force only the next first digit. From this zero clock every continuation works. The projected point is interior unless on a grid line. All grid lines together have Hausdorff dimension at most one. For the other boundary points each disjoint block of nine first digits has at least one nonzero clock. At most $9\rho B^9\le B^{9-1/2}$ blocks are possible. For $n$ blocks the surviving vertical strips can therefore be covered by at most
$$
                  B^{(9-1/2)n}B^{9n}
$$
squares of side $B^{-9n}$. This proves the stated dimension bound. The boundary area in case 1 is at most $\rho$ by the strip, completing the two approximation claims.

The problem here concerns planar self-affine contractions. The reduction does not decide the one-dimensional question or the case of similarities.

## 5. Boundary dimension even with a guaranteed large interior

A second reduction promises $[0,1-\epsilon]\times[0,1]\subset K$ in **both** cases and distinguishes
$$
 \dim_H\partial K\le 2-1/36\quad\text{from}\quad
 \dim_H\partial K\ge2-1/144.
$$
This addresses the boundary question of [Jolivet and Kari, §5](https://arxiv.org/abs/1401.0705) under the interior promise. It does not use random sequence embeddings.

Use Section 2. Extend each first digit with a marker $A$ or $H$. Replace each dictionary first word of length $l$ by all words of length $2l$ whose odd positions, numbered starting at one, read the old word after forgetting the markers. The even positions and all markers are arbitrary. Keep the second word. Finally allow first marker strings
$$
                        H,\qquad HA,\qquad AA
$$
with arbitrary first data and arbitrary single second letter.

Every sequence beginning with $H$ can be parsed using those three strings. Each $H$ followed by a finite run of $A$'s absorbs the first $A$ when the run is odd and otherwise stands alone. An infinite run of $A$'s is read in pairs. Every all-$A$ sequence is accepted too.

In case 1 every first digit with clock zero allows every continuation by the doubled old words. All first words have length at most eighteen. As before, eighteen consecutive clock zeros force an interior point away from grid lines. Arrange that the fraction $\rho$ of first digits with nonzero clock satisfies $18\rho\le B^{-1/2}$. Then the calculation in Section 4 using blocks of eighteen gives the upper bound.

In case 2 no point coded by an all-$A$ sequence and arbitrary second tape is interior, except possibly on grid lines. Fix any all-$A$ prefix of even length and any second prefix. Continue the first markers by
$$
                        AH\,AH\,AH\cdots .
$$
Until reaching this tail every available word beginning on an odd position has even length. Inside the tail no extra marker word can start on an odd position. Even when the last doubled word of the prefix extends into the tail, all further boundaries therefore still begin at odd positions. Prescribe a correct periodic clock on the odd positions in the tail. All readings must eventually simulate the old three-state machine. The free-data Baire argument in Section 2 gives an unaccepted completion. Thus no cylinder along the all-$A$ sequence is contained in the accepted set. If a coded point off grid lines were interior, sufficiently small cylinders around that code would project inside the attractor and would be accepted by the dense unique-expansion argument, a contradiction.

Choose $B=2^b$ arbitrarily large with $144\mid b$ and assign the first $B-B^{1-1/144}$ digits to $H$, the rest to $A$. In each marker class assign one representative per nonzero-clock data pair and assign the rest to clock zero, surjectively. For large $B$ this meets the required bound on $\rho$, and the first marker class occupies more than $1-\epsilon$ of the digits. Use a power-of-two second alphabet surjecting onto the old second symbols and lift all words as before. Increase $b$ if needed for strict horizontal domination.

The all-$A$ set times the entire second interval has dimension $2-1/144$. Indeed the uniform independent first-digit measure of any length-$B^{-j}$ interval is at most $3(B^{1-1/144})^{-j}$, giving the lower bound after taking product with length on the second coordinate. The cylinder count gives the matching upper bound. Removing countably many grid lines does not change this dimension. The remaining set lies in the boundary in case 2, proving the gap.
