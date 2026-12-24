# Independent checker: python3 verify.py n "f1 f2 ..."
import sys
n=int(sys.argv[1]); w=[int(t) for t in sys.argv[2].split()]
s=[-(i+1) for i in range(n)]
for k in w:
    assert 1<=k<=n
    s=[-v for v in reversed(s[:k])]+s[k:]
print(n,len(w),"OK" if s==list(range(1,n+1)) else "BAD",s if s!=list(range(1,n+1)) else "")
