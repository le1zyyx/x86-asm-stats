import sys

def clamp(value):
    return max(-32768, min(32767, value))

def to_binary(value):
    return (value + 65536) & 0xFFFF if value < 0 else value & 0xFFFF

def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        for j in range(n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
    return arr

def median(arr):
    n = len(arr)
    return arr[n // 2] if n % 2 else (arr[n // 2 - 1] + arr[n // 2]) // 2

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