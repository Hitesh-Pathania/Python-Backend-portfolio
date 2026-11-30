def binary_search(num, target):
    left = 0
    right = len(num)-1
    while left <= right:
        mid = (left+right)//2
        if num[mid] == target:
            return mid
        elif num[mid] < target:
            left = mid+1
        else:
            right = mid-1
    return -1

print(binary_search([1, 3, 5, 7, 9], 7))
print(binary_search([1, 3, 5, 7, 9], 4))
print(binary_search([], 5))