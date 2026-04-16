i# Safe Code

Projeto feito em haskell para resolver o desafio do dia 1 do advent of code 2025.

## Desafio
O desafio consistia em simular um dial circular numerado de 0 a 99, começando na posição 50.
Era fornecida uma sequência de comandos, cada um contendo uma direção (L para esquerda ou R para direita) e um valor numérico de rotação.

Cada comando fazia o dial girar no sentido indicado pelo valor dado, respeitando a natureza circular do sistema (ou seja, após 99 volta para 0, e antes de 0 volta para 99).

O objetivo final não era apenas calcular a posição final do dial, mas sim contar quantas vezes ele passava pela posição 0 após a execução de cada rotação na sequência.

## O que foi feito
Foi criado duas funções para que pudesse chegar ao resultado desse problema. 
O programa pega o sequence.txt que contem todas sequencias do desafio, com filter not null e lines armazena cada linha do arquivo em um vetor.

O Software chama um print passando a função calcDial e formatList. Format list passa por cada elemento do vetor criando a partir deles uma list comprehension separando com head e tail a direção do valor alem de converte valor de String para Int com read :: Int.

o resultado de formatList é passado para calcDial que verifica qual direção e usa mod 100 para manter o valor entre 0 e 99 - juntamente disso, cada vez que o valor de dial chega a 0, ele adiciona 1 ao contador para que possamos assim receber tanto o valor final de dial quanto o valor de quantas vezes ele chegou a zero.
