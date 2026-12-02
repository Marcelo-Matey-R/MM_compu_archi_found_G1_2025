const char texto[] = "arquitectura de computadores segmentada";
int cuenta;

int es_vocal(char c) {
    return c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u';
}

int main() {
    cuenta = 0;
    for (int i = 0; texto[i] != '\0'; i++)
        if (es_vocal(texto[i]))
            cuenta++;
    return cuenta;
}
