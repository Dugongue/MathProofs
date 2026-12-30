# Coherent transport, canonical forms and the cost of finding a first witness

A verifier family $R(x,a,u)$ has a binary instance $x$, a tag $a$ of length $m(|x|)$, and a witness $u$ of polynomially bounded length. Use a fixed-length padded field with a unique legal encoding for each string. Let $W_a(x)$ be the set of accepting codes. All bounds and verification algorithms are uniform in the tag. We allow exponentially many tags.

## 1. An action obtained from a single proof

Suppose the fibers have a common polynomial upper bound $K$ on their sizes and first-order PV proves uniformly in $x,a,j$ that
$$
 |W_a(x)|\ge j \quad\longleftrightarrow\quad |W_0(x)|\ge j
 \qquad (1\le j\le K).
$$
Here $0$ denotes the all-zero tag. A threshold is expressed by the existence of an explicit list of distinct accepting codes. Assume that the tag length is polynomially bounded and polynomial-time computable from the instance. For a statement internal to PV, use PV terms for the bounds and the internal hypotheses in the [matching theorem](Matching.md).

**Theorem.** There are polynomial-time maps $T_{ab}$ between accepting fibers, uniform in the two tags, satisfying
$$
 T_{aa}=1,\qquad T_{bc}T_{ab}=T_{ac},\qquad T_{ab}^{-1}=T_{ba}.
$$
These equalities hold on the indicated fibers. They can be proved in PV under the internal hypotheses. No enumeration of tags is required.

**Proof.** Use the matching theorem once with $(x,a)$ as the instance. This yields bijections $p_a:W_a\to W_0$ with inverses $q_a$. Take $p_0=q_0=1$ by a separate case. Put $T_{ab}=q_b p_a$. In a composite the middle pair cancels. This choice avoids the possibility that separate matchings around a triangle of tags induce a nonidentity permutation.

For every permutation $\sigma$ of the tag set, send
$$
 (a,u)\longmapsto(\sigma(a),T_{a,\sigma(a)}(u))
$$
on accepting pairs and fix all other pairs. This is a group action by the composition identity. Each application costs polynomial time plus the cost of evaluating $\sigma$ on one tag. In particular the bitwise translations $a\mapsto a\oplus h$ give a free action of $(\mathbb Z/2)^m$ on the accepting pairs. Its orbits are indexed exactly by the accepting codes at tag zero.

For two presentations take $m=1$. With a common ambient witness space one may also ask for a permutation without tags that interchanges the accepting sets. The following construction handles overlap.

**Untagged involution.** Let $p:A\to B$ be a polynomial-time bijection with polynomial-time inverse, with the same polynomial bound on the two set sizes and polynomial-time membership tests. Draw the edges $u\to p(u)$. Each point has indegree and outdegree at most one. The nontrivial components are cycles inside $A\cap B$ and paths from $A\setminus B$ to $B\setminus A$. Swap just the two endpoints of each path and fix every other point. From either endpoint one can follow the path in the appropriate direction in at most $|A|$ steps. This is one polynomial-time involution exchanging membership in $A$ and $B$. It need not agree with the original matching on the intersection. In the unambiguous case it is the unique exchange fixing every point outside the two fibers.

## 2. Canonization has two different inputs

For a tagged member $(a,u)$, an orbit representative is $(0,p_a(u))$ on valid inputs and the original point on invalid inputs. This is even the lexicographically least member with the tag first, since each valid orbit has precisely one point with tag zero. Given two valid points of the same orbit the unique translating group element is the XOR of their tags. In the untagged two-point setting an explicit involution $H$ likewise gives the ordinary member-input canonical form $\min(z,H(z))$ in any efficient total order.

When the input is only $x$, finding any member of the accepting set is a different task. For a fixed family it is polynomial-time equivalent to finding an element of $W_0(x)$, since an answer with any tag transports there. Require a total polynomial-time algorithm that succeeds whenever a solution exists. Failure can be detected by verification.

**Exact thresholds.** For all families as in Section 1 with semantic ambiguity bounds, the following equivalences hold.

| Task for every such family | Equivalent statement |
|---|---|
| Find a first member when the fibers have size at most one | $\mathsf P=\mathsf{UP}$ |
| Find a first member when the fibers have polynomial size | $\mathsf P=\mathsf{FewP}$ |
| List all orbit representatives in the polynomial-size case | $\mathsf P=\mathsf{FewP}$ |
| Find a member when every fiber has exactly one witness semantically | $\mathsf P=\mathsf{UP}\cap\mathsf{coUP}$ |

For the first three lower bounds, repeat one verifier unchanged at every tag. All threshold equivalences have proofs by identity. A search procedure followed by verification decides its language. For the upper bounds, the question whether there exists an accepting code extending a given prefix has the same ambiguity bound as the verifier. A decision procedure for these questions enumerates all accepting codes at tag zero by visiting only prefixes that can be extended and their immediate children. There are at most a polynomial number of these, since there are at most $K$ leaves and polynomial depth. For the last row, the bit languages of a total unique verifier and their complements are unambiguous. Conversely combine an unambiguous verifier for a language with one for its complement, marking which side accepts. Every instance has one marked witness, whose mark decides the language.

The semantic qualification matters. A PV proof of totality of a verifier with an open matrix already supplies a polynomial-time witness by the PV witnessing theorem.

## 3. A canonical representative supplied in advance

Compare David Ganz, [*Invariants versus Canonical Forms*, Part I, Theorem 3.1 and Remark 3.3](https://hexagonmath.org/pdf/2612.00981v2#page=22). A complete invariant may have no known efficient way to return a member of its fiber. Here we go in the other direction and give the canonical representative explicitly.

Take a verifier $R(x,u)$ of ambiguity at most $K$. Use same-length records consisting of one anchor $a_x$ and candidates $c_{x,u}$ with the padded witness field. Use a type bit followed by a fixed-length field, zero-filled for the anchor. Keep $x$ in the record using a uniquely decodable encoding. Define a retraction $r$ sending every accepting candidate to $a_x$ and fixing everything else. Set $z\sim z'$ if $r(z)=r(z')$. Malformed records are singletons. The map $r$ is an idempotent complete invariant and a canonical form. With the anchor type ordered first it is also shortlex canonization.

For this very relation the following tasks are polynomial-time equivalent for the fixed verifier.

* Given $x$, enumerate all accepting witnesses.
* Given a member, enumerate its entire class.
* Compute a permutation and its inverse on members in the sense of evaluating, at a given member, one forward or backward step of a permutation whose cycles are exactly the classes.

Indeed, enumeration gives a cyclic order by sorting. Conversely walk from $a_x$ until the first return, which takes at most $K+1$ steps. The forward step alone suffices. Thus even for relations supplied with their shortlex retraction, a universal polynomial-time cyclic ordering for these classes is equivalent to $\mathsf P=\mathsf{FewP}$. For pairs the analogous mate operation, fixing singletons, is equivalent to $\mathsf P=\mathsf{UP}$. If the candidate type instead sorts first, shortlex canonization at the anchor already finds a witness on yes-instances, while the original retraction still canonizes.

This explains why the explicit exchange is useful. A proof producing a mate is stronger information than a retraction onto the anchor. In all these comparisons the data specifying the family are fixed, while the instances vary.
