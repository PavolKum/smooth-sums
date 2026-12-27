def allowed(n):
    s=[1]
    for p in (5,3,2):
        for u in s:
            if u*p<=n:s.append(u*p)
    return sorted(s)

