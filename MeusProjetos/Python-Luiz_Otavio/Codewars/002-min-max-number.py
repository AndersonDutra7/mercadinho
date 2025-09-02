# Your task is to make two functions ( max and min, or maximum and minimum, etc., depending on the language ) that receive a list of integers as input, and return the largest and lowest number in that list, respectively.

# Examples (Input -> Output)
# * [4,6,2,1,9,63,-134,566]         -> max = 566, min = -134
# * [-52, 56, 30, 29, -54, 0, -110] -> min = -110, max = 56
# * [42, 54, 65, 87, 0]             -> min = 0, max = 87
# * [5]                             -> min = 5, max = 5
# Notes
# You may consider that there will not be any empty arrays/vectors.

def minimum(numbers):
    if not numbers:
        return None
    
    return min(numbers)

def maximum(numbers):
    if not numbers:
        return None
    
    return max(numbers)

numbers1 = [4, 6, 2, 1, 9, 63, -134, 566]
print("max =", maximum(numbers1))
print("min =", minimum(numbers1))

numbers2 = [-52, 56, 30, 29, -54, 0, -110]
print("min =", maximum(numbers2))
print("max =", minimum(numbers2))

numbers3 = [42, 54, 65, 87, 0]
print("min =", maximum(numbers3))
print("max =", minimum(numbers3))

numbers4 = [5]
print("min =", maximum(numbers4))
print("max =", minimum(numbers4))
