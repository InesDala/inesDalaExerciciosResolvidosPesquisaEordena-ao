Algoritmo "Ordenacao_Insercao"

Var
   valores: vetor[1..10] de inteiro
   indice, posicao, auxiliar, quantidade, movimentos: inteiro

Inicio

   escreval("Quantos numeros deseja adicionar (maximo 10)? ")
   leia(quantidade)

   // ------------------------Verificacao------------------------------
   enquanto (quantidade < 1) ou (quantidade > 10) faca

      escreval("Quantidade invalida! Informe um valor entre 1 e 10.")
      leia(quantidade)

   fimenquanto

   // --------------------Entrada dos dados -------------------------------
   para indice de 1 ate quantidade faca

      escreval("Digite o ", indice, "o numero: ")
      leia(valores[indice])

   fimpara

   movimentos <- 0

   // ----------------------Insertion Sort-----------------------------------
   para indice de 2 ate quantidade faca

      auxiliar <- valores[indice]

      posicao <- indice - 1

      enquanto (posicao >= 1) e (valores[posicao] > auxiliar) faca

         valores[posicao + 1] <- valores[posicao]

         posicao <- posicao - 1

         movimentos <- movimentos + 1

      fimenquanto

      valores[posicao + 1] <- auxiliar

   fimpara

   escreval("")
   escreval("Valores organizados em ordem crescente:")

   para indice de 1 ate quantidade faca
      escreva(valores[indice], " ")
   fimpara

   escreval("")
   escreval("Quantidade total de movimentos: ", movimentos)

Fimalgoritmo