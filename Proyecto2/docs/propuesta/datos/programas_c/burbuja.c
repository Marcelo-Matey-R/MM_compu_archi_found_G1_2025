int v[16];

int main() {
    for (int i = 0; i < 16; i++)
        v[i] = (i * 7 + 3) % 16;        // desordenado
    for (int i = 0; i < 15; i++)
        for (int j = 0; j < 15 - i; j++)
            if (v[j] > v[j + 1]) {
                int t = v[j];
                v[j] = v[j + 1];
                v[j + 1] = t;
            }
    return v[0] * 100 + v[15];          // 15
}
