def two_sum(nums, target):
    seen_num = {}
    for i, x in enumerate(nums):
        need = target - x
        if need in seen_num:
            return [seen_num[need], i]
        seen_num[x] = i

def is_palindrome(x):
    if isinstance(x,int) and x < 0:
        return False

    check = [ch.lower() for ch in str(x) if ch.isalnum()]
    return check == check[::-1]

def contains_duplicate(nums):
    store = set()
    
    for num in nums:
        if num in store:
            return True
        store.add(num)
        
    return False

print(two_sum([2, 7, 11, 15], 9))
print(is_palindrome("A man, a plan, a canal: Panama"))
print(contains_duplicate([1, 2, 3, 1]))
print(contains_duplicate([1, 2, 3, 4]))