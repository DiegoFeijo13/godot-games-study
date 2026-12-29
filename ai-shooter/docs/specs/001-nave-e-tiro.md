# Spec 001: Nave e tiro simples

Status: rascunho, aguardando aprovação

## Objetivo
O jogador move a nave e atira para a direita.

## Decisões (definidas pelo desenvolvedor)
- Movimento sem inércia (reavaliar depois de jogar)
- Segurar o botão dispara automaticamente

## Fora do escopo
Inimigos, HP e dano (spec 002), tiro carregado, pontuação, rolagem.

## Critérios de aceite
- [x] A nave se move em 8 direções, e a diagonal não é mais rápida
- [x] Ao soltar a direção, a nave para imediatamente
- [x] A nave fica inteira dentro da área visível
- [x] O primeiro disparo sai assim que o botão é pressionado
- [x] Segurar o botão repete o disparo em intervalo fixo
- [x] Apertar repetidamente não atira mais rápido que o intervalo
- [x] Projéteis que saem da tela são liberados da memória
- [x] Funciona com teclado e gamepad

## Suposições do agente (confirmar ou corrigir)
- Resolução base: 640x360
- Intervalo entre disparos: 0,25 s
- Velocidade da nave e do projétil: ajustar jogando
- Velocidades e intervalo expostos com @export
- Arte provisória com formas simples
