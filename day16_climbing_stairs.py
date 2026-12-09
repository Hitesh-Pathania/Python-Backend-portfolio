def climb_stairs(n):
    if n==1:
        return 1
    if n==2:
        return 2
    return climb_stairs(n-1)+climb_stairs(n-2)

for n in range(1,6):
    print(n, climb_stairs(n))