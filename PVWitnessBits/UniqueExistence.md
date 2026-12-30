# If the equivalence uses unique existence

Use the conventions of the [main theorem](README.md). There is a logical distinction between equivalence of existence for two unambiguous verifiers and the premise
$$
 T\vdash\forall x\,\big((\exists!u\,R(x,u))\leftrightarrow
                            (\exists!v\,S(x,v))\big). \tag{3}
$$
If $T$ proves both unambiguity statements, it proves the equivalence of these two formulations. With only semantic unambiguity, (3) still gives polynomial-time bit extraction from an accepting witness. One can state exactly which checks are certified inside the theory.

## 1. An exact term characterization

Write
$$
 C_R(x,u,u')\equiv R(x,u)\land R(x,u')\land u\ne u'
$$
for a pair of distinct accepting witnesses, and define $C_S$ analogously.

**Proposition.** The forward implication in (3) is provable if and only if there are PV terms $f,a,h$ for which $T$ proves both of the following formulas, universally closed.
$$
 R(x,u)\to
 \big(S(x,f(x,u))\lor C_R(x,u,a(x,u))\big). \tag{4}
$$
$$
 R(x,u)\land C_S(x,v,v')\to
 C_R(x,u,h(x,u,v,v')). \tag{5}
$$
The full equivalence is characterized by these terms in both directions.

**Proof.** Work in $T$ and suppose $R(x,u)$. Either a different $R$-witness exists, or $u$ is the unique witness. In the latter case the forward implication gives exactly one $S$-witness. This proves the existential version of (4), quantifying both outputs and using a dummy value for the unused one.

If $v,v'$ are distinct $S$-witnesses, the forward implication rules out exactly one $R$-witness. Given $u$, another must therefore exist. This proves the existential version of (5). The two matrices are quantifier-free once the inputs and outputs are named. The [finite term selection argument](README.md) yields the required terms.

Conversely, suppose $u$ is the unique $R$-witness. Formula (4) supplies an $S$-witness, and (5) precludes two distinct ones. This proves the forward implication. Interchanging the predicates gives the reverse direction.

In particular $T$ proves, with $R(x,u)$ and $U_R(x)$ as hypotheses, that $f(x,u)$ is the unique $S$-witness. This only needs uniqueness on the source side at that instance. On standard inputs with semantic unambiguity the exceptional output in (4) cannot occur. The same proof applies in reverse. Taking bits or using the involution of the main theorem now gives the desired external reduction.

## 2. Detecting a failed exchange

A stronger way to describe what the involution certifies is to exhibit two distinct accepting witnesses whenever an exchange fails. Let $g,b$ be the reverse counterparts of $f,a$ in (4). Use the same guarded involution $H$ as in the main theorem. Even without any unambiguity assumption, $T$ proves that whenever
$$
 R(x,z)\leftrightarrow S(x,H(x,z))
$$
is false, a fixed polynomial-time procedure returns a pair witnessing $C_R$ or $C_S$, with a tag saying which one.

Indeed, a swapped point satisfies the equivalence by the guard. A fixed point on which the equivalence fails belongs to exactly one accepting set. Suppose first $R(x,z)$ holds and $S(x,z)$ fails, and abbreviate $v=f(x,z)$.

* If $S(x,v)$ fails, (4) gives the $R$-pair $z,a(x,z)$.
* If $S(x,v)$ and $R(x,v)$ both hold, $z,v$ are distinct $R$-witnesses since $S(x,z)$ fails.
* Otherwise $S(x,v)$ holds and $R(x,v)$ fails. Put $u'=g(x,v)$. If $R(x,u')$ fails, the reverse of (4) gives the $S$-pair $v,b(x,v)$. If $R(x,u')$ holds and $u'\ne z$, use the $R$-pair $z,u'$. The remaining possibility $u'=z$ makes the guard $M(z,v)$ true, contrary to the point being fixed.

For $S(x,z)$ and $\neg R(x,z)$ interchange the predicates and their terms. These are finitely many open tests, so the entire choice and verification are available in $T$.

## 3. Why the source exception cannot always be removed internally

There is a polynomial-time predicate $D(x)$ false on all standard inputs for which $T$ does not prove $\forall x\,\neg D(x)$. Here is a short existence proof. For each deterministic machine take the polynomial-time check that $x$ is an explicitly written finite halting history on blank input. These predicates have effective PV presentations. If every nonhalting machine had a proof in $T$ excluding all histories, enumerating such proofs would semidecide nonhalting, by soundness in the standard model. Since halting can also be semidecided, this would decide halting. This contradicts the undecidability of the halting problem.

Choose such a $D$ and use the distinct witness codes $2,3$. Set
$$
 R(x,u)\equiv (u=2)\lor(u=3\land D(x)),\qquad
 S(x,v)\equiv(v=2\land\neg D(x)).
$$
On standard inputs both accepting sets are always $\{2\}$. Yet $T$ proves (3) simply because each unique-existence formula is equivalent to $\neg D(x)$. If $T$ proved $R(x,u)\to S(x,f(x,u))$ universally for any term $f$, substituting $u=2$ would prove $\forall x\,\neg D(x)$.

Thus (3) suffices for the external theorem on semantically unambiguous verifiers, while the stronger internal conclusion about an unconditional witness translation requires care. For the ordinary existential equivalence, the unconditional internal translation follows directly as shown in the main proof.
