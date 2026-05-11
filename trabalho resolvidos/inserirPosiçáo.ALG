Algoritmo "LocalInsercao"

Var
   numeros: vetor[1..5] de Inteiro
   elemento, lugar, indice: Inteiro

Inicio

   numeros[1] <- 3
   numeros[2] <- 5
   numeros[3] <- 7
   numeros[4] <- 9
   numeros[5] <- 11

   Escreval("Informe um numero: ")
   Leia(elemento)

   lugar <- 6

   Para indice <- 1 Ate 5 faca

      Se (elemento < numeros[indice]) e (lugar = 6) Entao

         lugar <- indice

      FimSe

   FimPara

   Escreval("O numero deve ser colocado na posicao ", lugar)

Fimalgoritmo