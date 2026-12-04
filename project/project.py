import sys

# Clamp a signed integer to the 16-bit signed range used by the assembly program.
def clamp(value):
    return max(-32768, min(32767, value))


# Convert a signed 16-bit value to its 16-bit two's complement bit pattern.
def to_binary(value):
    return (value + 65536) & 0xFFFF if value < 0 else value & 0xFFFF


# Sort values in ascending order using Bubble Sort (matches the capstone algorithm).
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        for j in range(n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
    return arr


# Return the median value. For an even count, use the integer average of the middle pair.
def median(arr):
    n = len(arr)
    return arr[n // 2] if n % 2 else (arr[n // 2 - 1] + arr[n // 2]) // 2


# Return the integer average of all values.
def average(arr):
    return sum(arr) // len(arr)


def main():
    numbers = list(map(int, sys.stdin.read().split()))
    numbers = [to_binary(clamp(n)) for n in numbers]
    numbers = bubble_sort(numbers)
    print(median(numbers))
    print(average(numbers))


if __name__ == "__main__":
    main()
