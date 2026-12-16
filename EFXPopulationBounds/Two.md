# Leaving two agents out of a matching of favorite goods

**Theorem.** Let $n\ge 2$ and $m\le 2n$. Suppose there is a set $A$ of $n-2$ goods such that **after omitting any two agents**, the remaining agents can be matched bijectively to $A$, each to a weak favorite among all single goods. There is a complete EFX allocation. When $n=2$ the assumption is empty.

This holds for arbitrary nonnegative monotone bundle valuations with empty-set value zero. In particular it suffices to have $n-2$ copies of a common favorite, equal only in singleton value. Even a single common favorite need not exist. For example, take $n\ge4$, give each of the first $n-2$ agents a different unique favorite in $A$, and let the last two rank every good in $A$ first. Whichever two agents are omitted, assign remaining unique favorites first, then fill the vacancies.

Write $R$ for the goods outside $A$. We will select two different agents to receive bundles from $R$. Only then do we match everyone else to $A$, possibly adding one extra good to some of those bundles.

## Normalization

It suffices to prove the theorem for strictly monotone values. Add $\epsilon |B|$ to the value of each bundle $B$. The favorite assumption is preserved. Along a sequence of positive $\epsilon$ tending to zero, some complete allocation occurs infinitely often. Its EFX inequalities persist in the limit.

When $m\le n$ give singletons. Otherwise normalize each row so its highest singleton value is one. For $S\subseteq R$ put
$$
 F(S)=\max_i v_i(S).
$$
Call $S$ winning if $F(S)>1$. A minimal winning set is winning but has no winning proper subset. These sets have at least two goods. Strict monotonicity of the individual rows implies strict monotonicity of $F$ under strict inclusion.

## No two disjoint winning sets

Partition $R$ into two parts maximizing the lesser of their $F$ values. That lesser value is at most one. It covers the $F$ value of every one-good deletion from either part. Otherwise transferring the deleted good from the larger part to the smaller would strictly increase the minimum.

If two distinct agents attain the respective maxima, give them those parts. Otherwise the same agent attains both maxima. Let another agent choose her preferred part and give the rest to the common maximizer. Either way, the two recipients meet all EFX comparisons to each other. The remaining agents each get a favorite alone and can afford all the one-good remainders.

## Two disjoint winning sets

Choose two disjoint minimal winning sets. If they have distinct agents valuing their respective sets above one, give them these sets. All one-good remainders have value at most one to every observer.

Otherwise both sets exceed one for the same single agent $i$ and for nobody else. Say a set is low if every agent other than $i$ values it at most one. There is a partition of $R$ into parts $S,T$ with both worth more than one to $i$ and **at least one part low**. Indeed keep one of the two chosen sets intact and put the unused goods on the other side.

Among these partitions maximize $\min(v_i(S),v_i(T))$. Label the parts so $S$ is low. Any proper low subset $D$ of either part is worth at most this minimum to $i$. Indeed if it were worth more, it would have to lie in the larger part. Keeping $D$ and moving all the other goods of the larger part to the smaller part gives an admissible partition with strictly larger minimum, a contradiction.

If $T$ is low as well, let another agent choose first and give $i$ the other part. Agent $i$ accepts either part by the proper-subset conclusion, and the other agents accept single favorites.

If $T$ is not low, choose an inclusion-minimal subset $U\subseteq T$ that is not low. Give $U$ to an agent $j\ne i$ who values it above one. Give $S$ to $i$. All one-good remainders of $U$ are low, so every other observer except possibly $i$ values them at most one. They are proper low subsets of $T$, so $i$ also accepts $S$ against them. Every observer other than $i$ values even the whole of $S$ at most one.

In both cases where some goods remain unassigned, the two chosen agents each have value above one, and each has taken at least two goods. Since $|R|=m-n+2\le n+2$, at most $n-2$ goods remain. Give these to different favorite holders. Deletion from such a pair leaves a singleton worth at most one, and every agent has at least one unit of utility. This proves the theorem.

The maximizing partitions can be found by exhaustive search on $R$. For excess $k=m-n$ this uses $2^{k+2}$ subsets, independently of the number of agents. Testing for a pair of disjoint winning sets can be done by testing complementary pairs since the winning condition is monotone.

## Larger supplies when small ordinary bundles are cheap

For an integer $t\ge2$, suppose every subset of $R$ of size from two through $t-1$ is worth **strictly less** to every agent than her best singleton. The same conclusion holds through $m\le2n+2t-4$. Indeed all finitely many strict inequalities persist in the normalization for small enough perturbations. Every winning set then contains at least $t$ goods. Whenever there are spare goods in the proof, both selected bundles are winning. Thus the number of spares is at most $m-n+2-2t\le n-2$, as required.

## A construction with integer value queries

Use goods numbered from zero with the first $n-2$ forming the designated set $A$. The implementation covers the main theorem for $m\le 2n$ and checks the matching it actually uses. Each value function accepts a mask of goods. The scaling in the code makes monotonicity strict and preserves every strict violation of an original EFX test, because each integer gap is at least one in magnitude. Use integer values throughout, scaling rational inputs by a common denominator in each row if needed.

```python
from fractions import Fraction
from random import Random

def allocate(values,m):
    n=len(values)
    assert 2<=n and n-2<=m<=2*n
    if m<=n:
        return [1<<j if j<m else 0 for j in range(n)]
    def w(i,s):
        return (m+1)*values[i](s)+s.bit_count()
    maxima=[max(w(i,1<<j) for j in range(m)) for i in range(n)]

    R=((1<<m)-1)^((1<<(n-2))-1)
    def winning(s):
        return [i for i in range(n) if w(i,s)>maxima[i]]
    def F(s):
        return max(Fraction(w(i,s),maxima[i]) for i in range(n))
    def minimal(s,predicate):
        for g in range(n-2,m):
            t=s & ~(1<<g)
            if predicate(t):
                s=t
        return s
    def choices():
        return range(0,1<<m,1<<(n-2))
    def choose(i,j,s,t):
        if w(j,s)>w(j,t):
            s,t=t,s
        return i,j,s,t
    def divide():
        s=max(choices(),key=lambda a:min(F(a),F(R^a)))
        t=R^s
        if min(F(s),F(t))<=1:
            i=max(range(n),key=lambda a:Fraction(w(a,s),maxima[a]))
            j=max(range(n),key=lambda a:Fraction(w(a,t),maxima[a]))
            if i!=j:
                return i,j,s,t
            return choose(i,(i+1)%n,s,t)
        s,t=minimal(s,winning),minimal(t,winning)
        for i in winning(s):
            for j in winning(t):
                if i!=j:
                    return i,j,s,t
        i=winning(s)[0]
        def other(a):
            return [j for j in winning(a) if j!=i]
        s=max((a for a in choices() if not other(a)),
              key=lambda a:min(w(i,a),w(i,R^a)))
        t=R^s
        assert min(w(i,s),w(i,t))>maxima[i]
        if not other(t):
            return choose(i,(i+1)%n,s,t)
        u=minimal(t,other)
        return i,other(u)[0],s,u

    i,j,s,t=divide()
    out=[0]*n
    out[i],out[j]=s,t
    spare=[1<<g for g in range(n-2,m) if (R^s^t)&(1<<g)]
    holder={}
    def augment(a,seen):
        for g in range(n-2):
            if g in seen or w(a,1<<g)!=maxima[a]:
                continue
            seen.add(g)
            if g not in holder or augment(holder[g],seen):
                holder[g]=a
                return True
        return False
    for a in range(n):
        if a!=i and a!=j and not augment(a,set()):
            raise ValueError("No favorite matching for this pair")
    for g,a in holder.items():
        out[a]=(1<<g) | (spare.pop() if spare else 0)
    assert not spare
    return out

def check(values,m):
    out=allocate(values,m)
    used=0
    for b in out:
        assert not (b & used)
        used|=b
    assert used==(1<<m)-1
    for i,v in enumerate(values):
        for b in out:
            for g in range(m):
                if b & (1<<g):
                    assert v(out[i])>=v(b^(1<<g))

if __name__=="__main__":
    rng=Random(31)
    for n in range(2,8):
        for trial in range(80):
            m=rng.randint(n+1,2*n)
            vals=[]
            for i in range(n):
                cap=rng.randrange(1,11)
                base=[cap]*(n-2)+[rng.randint(0,cap) for _ in range(m-n+2)]
                if trial>=40 and i<n-2:
                    base=[cap if g==i else rng.randrange(cap) for g in range(m)]
                bonus=rng.randrange(6) if trial%2 else 0
                def v(s,x=base,c=bonus):
                    return sum(t for g,t in enumerate(x) if s&(1<<g))+c*(s.bit_count()>=3)
                vals.append(v)
            check(vals,m)
    print("480 instances passed")
```
