# What information does the extractor receive?

Let $R,S$ satisfy the [main theorem](README.md). Use the same positive witness codes, with common length bound $q(|x|)$, and write $H(x,-)$ for the involution exchanging the two accepting sets. This note concerns ordinary polynomial-time reductions on standard inputs.

## 1. Access to individual source bits

Write $a_R(x)$ for the unique accepting code, or zero if none exists. The reserved zero is important when the underlying witness is empty or contains only zero bits. Define
$$
 B_R=\{(x,i):i<q(|x|),\ \operatorname{bit}(a_R(x),i)=1\}.
$$
Define $a_S,B_S$ similarly. Both bit languages belong to $\mathsf{UP}$ since one may guess an accepting code and check the indicated bit, and there is at most one possible code.

**Nonadaptive reduction.** The identities
$$
 a_S(x)=H(x,a_R(x)),\qquad a_R(x)=H(x,a_S(x))
$$
hold also for no-instances, because $H$ fixes zero. Thus
$$
 B_S\le_{\mathrm{tt}}^{\mathrm p} B_R,\qquad
 B_R\le_{\mathrm{tt}}^{\mathrm p} B_S .
$$
For the first direction ask all $q(|x|)$ questions $(x,j)$ with $0\le j<q(|x|)$ of $B_R$ in parallel. The replies give the binary code $a_R(x)$ padded with high zeros. Apply $H$ and read the requested bit, returning zero for an out-of-range index. The same batch determines every target bit. Interchanging the predicates proves the other direction.

**One query for a Boolean test.** Let $D_R$ consist of pairs $(x,C)$ where $C$ is a Boolean circuit on the $q(|x|)$ bits of a code and some accepting $R$-code satisfies $C$. Define $D_S$ likewise. Reject malformed circuits. These languages also belong to $\mathsf{UP}$.

Given $x$, construct a polynomial-size Boolean circuit $H_x$ for $z\mapsto H(x,z)$ on the common code space. This is uniform in $x$ for the fixed pair of verifiers and the fixed proof. For example, unroll a fixed polynomial-time machine one configuration at a time, hardwiring $x$ and leaving the code as input. There are polynomially many configurations along a run, each represented by polynomially many bits, and one transition has a polynomial-size circuit. The reduction
$$
 (x,C)\longmapsto (x,C\circ H_x)
$$
reduces $D_S$ to $D_R$ by a single many-one query and works in the opposite direction as well. A malformed input can be mapped to a constant-false test. Taking $C$ to be a coordinate projection gives a single test query for an individual bit.

The test language is different from the plain decision language $L_R=\{x\mid \exists u\,R(x,u)\}$. A many-one reduction of $B_S$ to $L_R$ need not exist. For example, if both verifiers accept exactly code $2$ for every string, $L_R$ is the full language and $B_S$ has both yes- and no-instances.

## 2. Extraction using only the instance and index

**Proposition.** For verifiers with semantic unambiguity, the following are equivalent.

1. For every pair as in the main theorem there is a deterministic polynomial-time function of $(x,i)$ giving the bit of the unique target witness on every yes-instance. No source code or oracle is provided, and no condition is imposed on the output on no-instances.
2. $\mathsf P=\mathsf{UP}$.

**Proof.** For any $\mathsf{UP}$ language take a polynomially balanced verifier $R$ for it, written in the PV language. The equivalence of $\exists u\,R(x,u)$ with itself has a logical proof. Apply condition 1 to that proof. Recover a candidate by requesting all its polynomially many bits, and then run $R$ on the candidate. On yes-instances the bits reconstruct the accepting code. On no-instances no string can pass verification. This gives $\mathsf{UP}\subseteq\mathsf P$, and the other inclusion is immediate.

Conversely $B_S\in\mathsf{UP}$, so equality gives a polynomial-time algorithm for its bits, even with zero output on no-instances.

If unambiguity must itself be provable in PV, the same reasoning replaces $\mathsf{UP}$ in condition 2 by the class of languages admitting a verifier with PV-provable unambiguity. Indeed, testing a bit preserves the proof of unambiguity, and deterministic languages have such presentations using a fixed witness. These are statements about the existence of algorithms, with no requirement that PV prove those algorithms correct.

## 3. Totality changes the question

If PV proves that the source accepts some witness for every $x$, the witnessing theorem provides a source term depending only on $x$. Composing it with the forward translation gives a PV-certified target witness from $x$ alone. The same reasoning works on any domain defined by an open predicate $D(x)$ when PV proves $D(x)\to\exists u\,R(x,u)$ universally.

If PV proves instead that the two existential statements are complementary, it proves that a tagged witness for one side always exists. Apply witnessing to the open disjunction
$$
 (b=0\land R(x,z))\lor (b=1\land S(x,z)).
$$
The resulting bit $b$ decides which side holds and $z$ witnesses that side.

For pairs in the main theorem that are only **semantically** total and unambiguous, the general instance-only bit assertion is equivalent to
$$
 \mathsf P=\mathsf{UP}\cap\mathsf{coUP}.
$$
Indeed, a total verifier with exactly one witness gives both a $\mathsf{UP}$ test for a one bit and a $\mathsf{UP}$ test for a zero bit, with the out-of-range convention handled deterministically. Conversely, take unambiguous verifiers for a language and its complement. Tagging the two kinds of witnesses gives one semantically total unambiguous verifier. Apply instance-only extraction to its self-equivalence and read the tag. This decides the original language.

## 4. Dependence on the proof

The polynomial running time in the main theorem is for each fixed proof. Even with a source witness there is no single polynomial-time evaluator on ordinary unpadded inputs $(p,x,u,i)$ that returns the correct target bit for **all** proof codes $p$ with their verifier descriptions.

Use the same encoding of binary strings for proof descriptions and instances, so that a description can itself serve as an instance. Suppose there were such a Boolean evaluator $E$. The function
$$
 d(x)=1-E(x,x,2,0)
$$
is polynomial-time. Use a PV term for it with a Boolean output test, so that its range is provably contained in $\{0,1\}$. Here the first $x$ is read as an arbitrary proof description. Consider
$$
 R(x,u)\equiv (u=2),\qquad S(x,v)\equiv(v=2+d(x)).
$$
Both predicates are provably total and unambiguous, and their existential equivalence has a proof with some code $p$. At $x=p$ the low bit of the target code is $d(p)$. Correctness would give
$$
 E(p,p,2,0)=d(p)=1-E(p,p,2,0),
$$
a contradiction. If a polynomial clock is promised only on valid inputs, use that clock to make the evaluator total before defining $d$.

This diagonal argument concerns evaluation over all descriptions. It leaves intact effective generation of an individual translator from each proof.
