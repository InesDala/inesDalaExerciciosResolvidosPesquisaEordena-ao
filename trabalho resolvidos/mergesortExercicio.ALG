Algoritmo "Ordenacao_Divisao"

Var
   numeros: vetor[1..10] de inteiro
   apoio: vetor[1..10] de inteiro
   contador: inteiro


Procedimento juntar(esquerda, centro, direita: inteiro)

Var
   a, b, c: inteiro

Inicio

   a <- esquerda
   b <- centro + 1
   c <- esquerda

   // Unindo as partes ordenadas
   enquanto (a <= centro) e (b <= direita) faca

      se numeros[a] < numeros[b] entao

         apoio[c] <- numeros[a]
         a <- a + 1

      senao

         apoio[c] <- numeros[b]
         b <- b + 1

      fimse

      c <- c + 1

   fimenquanto


   // ........Copiando elementos restantes da esquerda..............
   enquanto a <= centro faca

      apoio[c] <- numeros[a]

      a <- a + 1
      c <- c + 1

   fimenquanto


   //............. Copiando elementos restantes da direita ...........
   enquanto b <= direita faca

      apoio[c] <- numeros[b]

      b <- b + 1
      c <- c + 1

   fimenquanto


   // .............Retornando para o vetor principal  ......
   para a <- esquerda ate direita faca
      numeros[a] <- apoio[a]
   fimpara

FimProcedimento


Procedimento dividir(inic, final: inteiro)

Var
   metade: inteiro

Inicio

   se inic < final entao

      metade <- (inic + final) div 2

      dividir(inic, metade)

      dividir(metade + 1, final)

      juntar(inic, metade, final)

   fimse

FimProcedimento


Inicio

   escreval("Informe 10 numeros:")

   para contador <- 1 ate 10 faca
      leia(numeros[contador])
   fimpara


   dividir(1, 10)


   escreval("")
   escreval("Elementos em ordem crescente:")

   para contador <- 1 ate 10 faca
      escreva(numeros[contador], " ")
   fimpara

Fimalgoritmo