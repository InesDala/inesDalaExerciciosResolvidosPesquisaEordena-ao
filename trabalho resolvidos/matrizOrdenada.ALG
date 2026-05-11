Algoritmo "classificar_tabela"

Var
   tabela: vetor[1..5,1..5] de inteiro
   linha, coluna, posicao, auxiliar: inteiro

Inicio

   // ______________Entrada dos valores da matriz_______________________
   Para linha <- 1 Ate 5 faca

      Escreval("Preenchendo a linha ", linha)

      Para coluna <- 1 Ate 5 faca

         Escreva("Digite o valor [", linha, ",", coluna, "]: ")
         Leia(tabela[linha,coluna])

      FimPara

   FimPara


   // _______________Organizar cada linha separadamente___________________
   Para linha <- 1 Ate 5 faca

      //_________________ Ordenacao Bubble Sort ________________________
      Para coluna <- 1 Ate 4 faca

         Para posicao <- coluna + 1 Ate 5 faca

            Se tabela[linha,coluna] > tabela[linha,posicao] Entao

               auxiliar <- tabela[linha,coluna]

               tabela[linha,coluna] <- tabela[linha,posicao]

               tabela[linha,posicao] <- auxiliar

            FimSe

         FimPara

      FimPara

   FimPara


   // ___________________Exibicao da matriz organizada________________________
   Escreval("")
   Escreval("Matriz organizada por linhas:")

   Para linha <- 1 Ate 5 faca

      Para coluna <- 1 Ate 5 faca

         Escreva(tabela[linha,coluna], " ")

      FimPara

      Escreval("")

   FimPara

Fimalgoritmo