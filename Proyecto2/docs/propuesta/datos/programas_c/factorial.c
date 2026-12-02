int resultado;

int factorial(int n) {
    if (n <= 1)
        return 1;
    return n * factorial(n - 1);
}

int main() {
    resultado = factorial(10);
    return resultado;       // 3628800
}
