# Exact finite certificate

```python
MOD=11
MASK=(1<<MOD)-1
for n,omitted in ((4,0),(6,0),(7,2),(8,3),(10,0)):
    parity=1
    for i in range(n):
        if i!=omitted:
            shift=pow(2,i,MOD)
            parity^=((parity<<shift)|(parity>>(MOD-shift)))&MASK
    assert parity&1==1,(n,omitted)
print('PASS: five exact codimension-one coefficients')
```
