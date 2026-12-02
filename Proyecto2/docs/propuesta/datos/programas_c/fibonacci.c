int fib[25];

int main() {
    fib[0] = 0;
    fib[1] = 1;
    for (int i = 2; i < 25; i++)
        fib[i] = fib[i - 1] + fib[i - 2];
    return fib[24];         // 46368
}
