def fib_recursive(n):
    if n==0:
        return 0
    if n==1:
        return 1
    else:
        return fib_recursive(n-1) + fib_recursive(n-2)
    pass

def fib_iterative(n):
    a = 0
    b = 1
    for _ in range(n):
        a, b = b, a+b
    return a

print(fib_recursive(0), fib_iterative(0))    
print(fib_recursive(1), fib_iterative(1))    
print(fib_recursive(6), fib_iterative(6))    
print(fib_recursive(10), fib_iterative(10))