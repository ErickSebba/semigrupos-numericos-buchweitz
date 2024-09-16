#include <stdio.h>

// Função recursiva para calcular todas as somas possíveis de n elementos
void somarecursiva(int vetor[], int tamanho, int n, int soma_atual, int indice, int *resultado, int *contador) {

       if (n == 0) { // Caso base: n elementos foram somados
              resultado[(*contador)++] = soma_atual;
              return;

       }

       // Soma os elementos restantes do vetor
       for (int i = indice; i < tamanho; i++) {

              somarecursiva(vetor, tamanho, n - 1, soma_atual + vetor[i], i, resultado, contador);

       }
}

int main() {
  int vetorsemigrupo[] = {1, 2, 3, 4}; // Exemplo de vetor

  int tamanho = sizeof(vetorsemigrupo) / sizeof(vetorsemigrupo[0]);

  // Array para armazenar todas as somas possíveis

  int araysomasemigrupo[10000];

  int contador = 0;

  printf("Digite um número maior que 1: ");

  int n;

  scanf("%d", &n);

  if (n < 1) {

    printf("Erro: o valor de n deve ser maior que 1.\n");

    return 1;

  }

  printf("Calculando o conjunto de todas as somas de %d elementos do conjunto...\n", n);

       // Chama a função recursiva
       somarecursiva(vetorsemigrupo, tamanho, n, 0, 0, araysomasemigrupo, &contador);

   // Exibe os resultados
   printf("Todas as somas possíveis:\n");
   for (int i = 0; i < contador; i++) {

          printf("%d ", araysomasemigrupo[i]);
   }
   printf("\n");

       return 0;
}
