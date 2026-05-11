Algoritmo "Pesquisa_Binaria_Repetidos"

Var
   numeros: vetor[1..10] de inteiro
   contador, procurado, esquerda, direita, centro: inteiro
   achou, repetir: logico

Inicio

   // Vetor ordenado
   numeros[1] <- 2
   numeros[2] <- 4
   numeros[3] <- 4
   numeros[4] <- 5
   numeros[5] <- 7
   numeros[6] <- 7
   numeros[7] <- 7
   numeros[8] <- 9
   numeros[9] <- 10
   numeros[10] <- 12

   escreva("Digite o numero desejado: ")
   leia(procurado)

   esquerda <- 1
   direita <- 10
   achou <- falso

   // Busca binaria
   enquanto (esquerda <= direita) e (achou = falso) faca

      centro <- (esquerda + direita) div 2

      se numeros[centro] = procurado entao

         achou <- verdadeiro

         escreval("Numero encontrado nas seguintes posicoes:")

         // Procurar primeira ocorrencia
         contador <- centro
         repetir <- verdadeiro

         enquanto (contador >= 1) e repetir faca

            se numeros[contador] = procurado entao
               contador <- contador - 1
            senao
               repetir <- falso
            fimse

         fimenquanto

         contador <- contador + 1

         // Mostrar todas as ocorrencias
         repetir <- verdadeiro

         enquanto (contador <= 10) e repetir faca

            se numeros[contador] = procurado entao

               escreval("Posicao: ", contador)

               contador <- contador + 1

            senao

               repetir <- falso

            fimse

         fimenquanto

      senao

         se procurado < numeros[centro] entao
            direita <- centro - 1
         senao
            esquerda <- centro + 1
         fimse

      fimse

   fimenquanto

   se achou = falso entao
      escreval("Numero nao encontrado!")
   fimse

Fimalgoritmo