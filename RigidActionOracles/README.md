# Ambiguity in black-box orbit exclusion

AI-assisted informal proof. This concerns oracle access to an action. It gives no lower bound for explicitly presented graphs.

Let $G$ be a known group of size $N\ge 2$. On $M\ge N^3$ labels there are two disjoint regular $G$-orbits and every other label is fixed. Two marked labels are promised to be moving. A query specifies an element and a label and returns the translated label. The yes case is that the marks lie in different orbits.

Consider a public random tape followed by one proof message, then deterministic verification with at most $q$ queries. Suppose on every yes instance and each tape at most $k$ different messages accept. No ambiguity bound is required on no instances. Then the worst-case completeness minus soundness is at most

$$
O(k(q+1)^3/N).
$$

In contrast, same-orbit membership has a unique translating element when true. A private random bit and a uniform random translate of the corresponding mark also give the usual private-coin test for different orbits. Send the translated label and ask which mark was used. The correct reply is unique in the different-orbit case and the bit is hidden in the same-orbit case.

## Exposing accepting transcripts

Write $d=2+2q$. Assume $k\ge1$ and $kd^3$ sufficiently small compared with $N$, since the other cases are immediate. Fix the tape. Use a random injection $F$ from two copies of $G$ into the labels, with left regular action and marks $F(0,1),F(1,1)$. Describe a possible accepting transcript by its message, the marks and its requests and replies. Annotate each mentioned label by its position in the injection or by a requirement that it be fixed. At most $d$ distinct labels occur. On a single injection, an accepting message has just one such annotated transcript.

The following exposure strategy is for analysis and has no efficiency requirement. Reveal the marks. Keep the revealed positions with their values, and a set of forbidden labels known to be outside the range. In each of $d+1$ rounds choose a maximal family of distinct accepting transcripts jointly realizable by one injection extending the information so far. Fix all choices deterministically. There are at most $k$ members. Reveal the actual values at all positions mentioned by the family. For every label it mentions outside the now exposed range, test whether it is in the remaining range. Stop with failure on a hit, and otherwise add these labels to the forbidden set.

The exposure uses $O(kd^2)$ positions and label tests. Conditioned on the information before each test the unseen injection is uniform on the available labels. Thus the probability of failure is $O(kd^2 N/M)$. Equivalently one can run the exposure without the tests, presuming all these labels absent, and charge the first incorrect presumption to this same bound.

On a successful exposure every actual accepting transcript has all its positive positions revealed. Indeed, fix such a transcript. In any round in which it was omitted, it must conflict with the selected family by maximality. Jointly consistent prescriptions would extend to a full injection since ample labels remain. A conflict of positions exposes a new position of the actual transcript. A collision on a positive label of the actual transcript also exposes its position, since an unexposed actual label mentioned by the family would cause failure. A proposed positive label that is fixed in the actual transcript is newly forbidden. Previously exposed or forbidden data could not cause these conflicts. Thus each omission accounts for a new one of at most $d$ items. In a round of inclusion all its positive positions are exposed.

## Coupling the two cases

Complete the adaptive position order arbitrarily, using the version presuming absence, with a fixed fallback on inconsistent data. Independently choose a uniform $s\in G$ and take two tables $A_g,B_g$ of jointly distinct uniform labels. Pair positions $(0,g)$ and $(1,gs^{-1})$. At the first exposure in each pair return $A_g$ and at the second return $B_g$. Conditional on any $s$ each new value is uniform among unused labels. Hence the whole yes injection and the order determined from it are independent of $s$.

Use $A,B$ as regular tables of a no instance with marks $A_1,A_s$. The label range is unchanged. Choose an actual accepting transcript by a fixed rule if one exists. Except on exposure failure, each of its at most $d$ positions is among the first $O(kd^2)$ exposures. The probability any has a mate earlier in this list is $O(kd^3/N)$ by independence of $s$. Otherwise every moving label used by the transcript is the first in its pair. Positions $(0,h)$ and $(1,h)$ then correspond respectively to $A_h$ and $A_{hs}$, which preserve left multiplication. All marks, queries and replies in the transcript therefore remain valid on the no instance. Fixed labels are unchanged as well.

The no distribution is independent of the tape, as is the yes distribution. Average over tapes and absorb the exposure failure probability using $M\ge N^3$. This gives the stated bound. Any extension to explicit graph inputs would have to account for the additional structure available to the verifier.
