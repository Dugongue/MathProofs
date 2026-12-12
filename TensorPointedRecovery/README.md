# Polynomial pointed recovery and exact marked tensor comparison

These research drafts concern ordinary three-tensor isomorphism over each fixed finite field.

[Exact search with a marked subspace](AnyMark.md) gives a deterministic polynomial-space algorithm of mean time $q^{n/2}\operatorname{poly}_q(n)$ listing all transporters that respect a given mark of dimension from one through $\lceil n/2\rceil$. Both marks can be chosen after the source is known. The same paper gives simultaneous polynomial-time recovery at invertible points whose normalized trace radical excludes the identity, outside a source exception of probability $q^{-n+O_q(\sqrt n)}$.

The main steps in handling large trace radicals are as follows.

1. [Joint traces](ShortTraces.md) describes the distribution of cyclic words through length four and constructs three intrinsic forms.
2. [Odd characteristic](QuarticOdd.md) extracts a bounded list of bivectors from these forms. [Characteristic two](QuarticEven.md) handles the additional linear relations using [a count for four-forms of small contraction rank](FourCount.md).
3. [Recovery from a bivector](Wedge.md) turns that list into verified pointed records.

The marked theorem includes the cost of exceptional inputs. It leaves open how to obtain corresponding marks or otherwise achieve the same uniform classical bound on unrestricted input pairs.
