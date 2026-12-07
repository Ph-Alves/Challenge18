//
//  PresetCatalog+Mind.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 12/11/26.
//

import Foundation

/// Desafios pré-prontos da categoria mente.
extension PresetCatalog {
    static let mind: [PresetChallenge] = [
        PresetChallenge(
            title: String(localized: "matemática sem pressa"),
            subTitle: String(localized: "Conte de 7 em 7"),
            rationale: String(localized: "Conte mentalmente de 7 em 7 a partir do zero, até passar de 100. Se errar, volte ao último número certo."),
            achievement: PresetAchievement(
                title: String(localized: "de 7 em 7"),
                description: String(localized: "você passou {tempo} contando de 7 em 7 até passar de 100")
            )
        ),
        PresetChallenge(
            title: String(localized: "palavras do avesso"),
            subTitle: String(localized: "Soletre de trás para frente"),
            rationale: String(localized: "Escolha seu nome completo e soletre de trás para frente, só de cabeça."),
            achievement: PresetAchievement(
                title: String(localized: "nome do avesso"),
                description: String(localized: "você passou {tempo} soletrando o próprio nome de trás para frente")
            )
        ),
        PresetChallenge(
            title: String(localized: "confie na sua cabeça"),
            subTitle: String(localized: "Quanto é 23 × 4?"),
            rationale: String(localized: "Resolva 23 × 4 mentalmente antes de pensar em calculadora. Decompor a conta vale."),
            achievement: PresetAchievement(
                title: String(localized: "cálculo raiz"),
                description: String(localized: "você passou {tempo} calculando 23 × 4 só de cabeça")
            )
        ),
        PresetChallenge(
            title: String(localized: "batize o momento"),
            subTitle: String(localized: "Invente um nome para o dia"),
            rationale: String(localized: "Dê ao seu dia um título criativo, como um episódio de série, e pense numa frase que o justifique."),
            achievement: PresetAchievement(
                title: String(localized: "episódio do dia"),
                description: String(localized: "você passou {tempo} criando um título de série para o seu dia")
            )
        ),
        PresetChallenge(
            title: String(localized: "pensamento em categorias"),
            subTitle: String(localized: "Liste 10 coisas redondas"),
            rationale: String(localized: "Sem pesquisar, pense em 10 coisas redondas. Depois tente com 10 coisas que começam com a mesma letra."),
            achievement: PresetAchievement(
                title: String(localized: "tudo redondo"),
                description: String(localized: "você passou {tempo} listando 10 coisas redondas de cabeça")
            )
        ),
        PresetChallenge(
            title: String(localized: "a memória escorrega"),
            subTitle: String(localized: "Lembre do seu último sonho"),
            rationale: String(localized: "Tente lembrar um sonho recente e reconstrua o máximo de detalhes. Se não vier nenhum, pense no último."),
            achievement: PresetAchievement(
                title: String(localized: "sonho resgatado"),
                description: String(localized: "você passou {tempo} reconstruindo um sonho com detalhes surpreendentes")
            )
        ),
        PresetChallenge(
            title: String(localized: "vocabulário em ação"),
            subTitle: String(localized: "Descreva sem usar a palavra"),
            rationale: String(localized: "Escolha um objeto perto de você e descreva-o em voz alta, sem usar o nome dele."),
            achievement: PresetAchievement(
                title: String(localized: "nome proibido"),
                description: String(localized: "você passou {tempo} descrevendo um objeto sem dizer o nome dele")
            )
        ),
        PresetChallenge(
            title: String(localized: "teste de memória rápida"),
            subTitle: String(localized: "Memorize uma sequência"),
            rationale: String(localized: "Memorize esta sequência: 4, 9, 2, 7, 1, 6. Feche os olhos e repita. Depois tente de trás para frente."),
            achievement: PresetAchievement(
                title: String(localized: "memória reversa"),
                description: String(localized: "você passou {tempo} memorizando uma sequência e repetiu ao contrário")
            )
        ),
        PresetChallenge(
            title: String(localized: "clareza se treina"),
            subTitle: String(localized: "Se você tivesse que explicar..."),
            rationale: String(localized: "Escolha o que você fez hoje de manhã e explique em uma frase só. Depois tente em cinco palavras."),
            achievement: PresetAchievement(
                title: String(localized: "clareza total"),
                description: String(localized: "você passou {tempo} resumindo a sua manhã em cinco palavras")
            )
        ),
        PresetChallenge(
            title: String(localized: "criatividade sob demanda"),
            subTitle: String(localized: "Pense em um final diferente"),
            rationale: String(localized: "Pense em um filme ou série que você conhece e invente um final diferente do original, em 3 frases."),
            achievement: PresetAchievement(
                title: String(localized: "roteirista"),
                description: String(localized: "você passou {tempo} inventando um final alternativo para uma história")
            )
        ),
        PresetChallenge(
            title: String(localized: "sua cabeça também calcula"),
            subTitle: String(localized: "Quanto é 37 × 7?"),
            rationale: String(localized: "Resolva 37 × 7 mentalmente antes de conferir na calculadora. Vale decompor a conta do seu jeito."),
            achievement: PresetAchievement(
                title: String(localized: "calculadora viva"),
                description: String(localized: "você passou {tempo} resolvendo 37 × 7 de cabeça, antes da calculadora")
            )
        ),
        PresetChallenge(
            title: String(localized: "confie no seu raciocínio"),
            subTitle: String(localized: "Quanto é 91 × 3?"),
            rationale: String(localized: "Tente calcular 91 × 3 de cabeça e só use a calculadora depois de chegar à sua resposta."),
            achievement: PresetAchievement(
                title: String(localized: "lógica afiada"),
                description: String(localized: "você passou {tempo} calculando 91 × 3 de cabeça e depois conferiu")
            )
        ),
        PresetChallenge(
            title: String(localized: "cálculo em partes"),
            subTitle: String(localized: "Quanto é 48 × 6?"),
            rationale: String(localized: "Resolva 48 × 6 de cabeça, quebrando em partes se ajudar, antes de usar a calculadora."),
            achievement: PresetAchievement(
                title: String(localized: "conta fatiada"),
                description: String(localized: "você passou {tempo} calculando 48 × 6 em partes, só de cabeça")
            )
        ),
        PresetChallenge(
            title: String(localized: "criatividade em modo manual"),
            subTitle: String(localized: "Três objetos, uma história"),
            rationale: String(localized: "Escolha três objetos da sua mesa e invente uma história curta que conecte os três. Só precisa existir."),
            achievement: PresetAchievement(
                title: String(localized: "história de mesa"),
                description: String(localized: "você passou {tempo} criando uma história com 3 objetos da sua mesa")
            )
        ),
        PresetChallenge(
            title: String(localized: "o cérebro adora desafio"),
            subTitle: String(localized: "Alfabeto de trás para frente"),
            rationale: String(localized: "Recite o alfabeto de Z até A, sem pressa. Se errar, recomece do ponto em que parou."),
            achievement: PresetAchievement(
                title: String(localized: "abc invertido"),
                description: String(localized: "você passou {tempo} recitando o alfabeto de trás para frente")
            )
        ),
        PresetChallenge(
            title: String(localized: "simples é difícil"),
            subTitle: String(localized: "Explique para uma criança"),
            rationale: String(localized: "Escolha algo que você sabe bem e explique para alguém de 10 anos, em voz alta ou por escrito."),
            achievement: PresetAchievement(
                title: String(localized: "simples assim"),
                description: String(localized: "você passou {tempo} explicando algo complexo de um jeito simples")
            )
        ),
        PresetChallenge(
            title: String(localized: "memória do cotidiano"),
            subTitle: String(localized: "O que você comeu?"),
            rationale: String(localized: "Tente lembrar tudo o que comeu nos últimos 3 dias, sem consultar fotos. Escreva e veja o quanto lembra."),
            achievement: PresetAchievement(
                title: String(localized: "diário do prato"),
                description: String(localized: "você passou {tempo} lembrando o que comeu nos últimos 3 dias")
            )
        ),
        PresetChallenge(
            title: String(localized: "contas que desaceleram"),
            subTitle: String(localized: "Subtraia de 9 em 9"),
            rationale: String(localized: "Comece em 100 e vá subtraindo 9, mentalmente: 91, 82, 73... Veja até onde consegue chegar sem errar."),
            achievement: PresetAchievement(
                title: String(localized: "nove a menos"),
                description: String(localized: "você passou {tempo} subtraindo de 9 em 9 a partir de 100")
            )
        ),
        PresetChallenge(
            title: String(localized: "além da tabuada de escola"),
            subTitle: String(localized: "Tabuada do 13"),
            rationale: String(localized: "Recite de cabeça a tabuada do 13, de 13 × 1 até 13 × 10. Se travar, decomponha em 10 + 3."),
            achievement: PresetAchievement(
                title: String(localized: "tabuada do 13"),
                description: String(localized: "você passou {tempo} recitando a tabuada do 13 de cabeça")
            )
        ),
        PresetChallenge(
            title: String(localized: "criatividade sem limites"),
            subTitle: String(localized: "Cinco usos para um clipe"),
            rationale: String(localized: "Pense em 5 usos criativos para um clipe de papel, além de prender folhas. Vale o improvável."),
            achievement: PresetAchievement(
                title: String(localized: "clipe criativo"),
                description: String(localized: "você passou {tempo} inventando usos diferentes para um clipe de papel")
            )
        ),
        PresetChallenge(
            title: String(localized: "sua memória em treino"),
            subTitle: String(localized: "Cinco palavras para memorizar"),
            rationale: String(localized: "Memorize: janela, tigre, ponte, limão, mochila. Feche os olhos e repita. Teste de novo em alguns minutos."),
            achievement: PresetAchievement(
                title: String(localized: "cinco de cinco"),
                description: String(localized: "você passou {tempo} memorizando 5 palavras e lembrou todas depois")
            )
        ),
        PresetChallenge(
            title: String(localized: "o óbvio ao contrário"),
            subTitle: String(localized: "Meses de trás pra frente"),
            rationale: String(localized: "Recite os meses do ano de dezembro a janeiro, sem pressa. Se errar, comece de novo do ponto em que parou."),
            achievement: PresetAchievement(
                title: String(localized: "ano ao contrário"),
                description: String(localized: "você passou {tempo} recitando os meses de dezembro a janeiro")
            )
        ),
        PresetChallenge(
            title: String(localized: "sua memória é um arquivo"),
            subTitle: String(localized: "Ontem, hora por hora"),
            rationale: String(localized: "Tente lembrar o que fez ontem, hora por hora, desde que acordou. Quantas partes consegue preencher?"),
            achievement: PresetAchievement(
                title: String(localized: "arquivo de ontem"),
                description: String(localized: "você passou {tempo} reconstruindo o seu dia de ontem, hora por hora")
            )
        ),
        PresetChallenge(
            title: String(localized: "memórias de escola"),
            subTitle: String(localized: "Nomes de professores"),
            rationale: String(localized: "Tente lembrar o nome de 5 professores que você teve na vida. Se vier o rosto antes do nome, tudo bem."),
            achievement: PresetAchievement(
                title: String(localized: "volta às aulas"),
                description: String(localized: "você passou {tempo} lembrando o nome de professores de antigamente")
            )
        ),
        PresetChallenge(
            title: String(localized: "linguagem é criação"),
            subTitle: String(localized: "Invente uma palavra"),
            rationale: String(localized: "Invente uma palavra para algo sem nome, como abrir o celular sem saber por quê. Defina em uma frase."),
            achievement: PresetAchievement(
                title: String(localized: "neologismo"),
                description: String(localized: "você passou {tempo} inventando uma palavra nova que já faz sentido")
            )
        ),
        PresetChallenge(
            title: String(localized: "a memória tem planta"),
            subTitle: String(localized: "Sua primeira casa de memória"),
            rationale: String(localized: "Feche os olhos e percorra a primeira casa de que você se lembra. Quantos cômodos e detalhes aparecem?"),
            achievement: PresetAchievement(
                title: String(localized: "casa da infância"),
                description: String(localized: "você passou {tempo} passeando pela primeira casa de que se lembra")
            )
        ),
        PresetChallenge(
            title: String(localized: "sintetizar é pensar"),
            subTitle: String(localized: "Resuma em 3 frases"),
            rationale: String(localized: "Pense no último filme, série ou vídeo longo que você viu e conte a história em 3 frases."),
            achievement: PresetAchievement(
                title: String(localized: "poder de síntese"),
                description: String(localized: "você passou {tempo} resumindo o último filme que viu em 3 frases")
            )
        ),
        PresetChallenge(
            title: String(localized: "perguntar também é criar"),
            subTitle: String(localized: "Faça uma pergunta “e se”"),
            rationale: String(localized: "Invente um “e se” sobre seu dia, como “e se ninguém tivesse celular hoje?”, e pense em 3 consequências."),
            achievement: PresetAchievement(
                title: String(localized: "imaginação solta"),
                description: String(localized: "você passou {tempo} imaginando as consequências de um “e se”")
            )
        ),
        PresetChallenge(
            title: String(localized: "conselho que atravessa o tempo"),
            subTitle: String(localized: "Três frases para você de 10 anos atrás"),
            rationale: String(localized: "Pense no que você diria para si mesmo há 10 anos. Escolha 3 frases curtas, só de cabeça ou por escrito."),
            achievement: PresetAchievement(
                title: String(localized: "carta ao passado"),
                description: String(localized: "você passou {tempo} aconselhando o você de 10 anos atrás")
            )
        ),
        PresetChallenge(
            title: String(localized: "cálculo em camadas"),
            subTitle: String(localized: "Quanto é 15 × 14?"),
            rationale: String(localized: "Resolva 15 × 14 mentalmente, antes de pensar em calculadora. Vale fazer 15 × 10 e depois 15 × 4."),
            achievement: PresetAchievement(
                title: String(localized: "camada a camada"),
                description: String(localized: "você passou {tempo} resolvendo 15 × 14 de cabeça, em duas etapas")
            )
        ),
        PresetChallenge(
            title: String(localized: "sua memória tem mapa"),
            subTitle: String(localized: "Dez países em 1 minuto"),
            rationale: String(localized: "Cite 10 países, sem pesquisar. Depois tente com 10 capitais."),
            achievement: PresetAchievement(
                title: String(localized: "atlas ambulante"),
                description: String(localized: "você passou {tempo} listando 10 países de cabeça, sem pesquisar")
            )
        ),
        PresetChallenge(
            title: String(localized: "menos é mais"),
            subTitle: String(localized: "História em 6 palavras"),
            rationale: String(localized: "Escreva ou pense em uma história completa com apenas 6 palavras. Ela precisa ter começo, meio e fim."),
            achievement: PresetAchievement(
                title: String(localized: "menos é mais"),
                description: String(localized: "você passou {tempo} contando uma história inteira em 6 palavras")
            )
        ),
        PresetChallenge(
            title: String(localized: "atalhos também valem"),
            subTitle: String(localized: "Quanto é 64 × 5?"),
            rationale: String(localized: "Resolva 64 × 5 de cabeça. Dica: multiplique por 10 e divida por 2. Só depois confira."),
            achievement: PresetAchievement(
                title: String(localized: "atalho esperto"),
                description: String(localized: "você passou {tempo} calculando 64 × 5 de cabeça com um atalho")
            )
        ),
        PresetChallenge(
            title: String(localized: "criatividade com regras"),
            subTitle: String(localized: "Uma letra, uma frase"),
            rationale: String(localized: "Crie uma frase em que todas as palavras comecem com a mesma letra, como “Paulo pintou paredes pretas”."),
            achievement: PresetAchievement(
                title: String(localized: "aliteração"),
                description: String(localized: "você passou {tempo} criando uma frase com palavras da mesma letra")
            )
        ),
        PresetChallenge(
            title: String(localized: "o cérebro brinca com sons"),
            subTitle: String(localized: "Rimas em 1 minuto"),
            rationale: String(localized: "Escolha uma palavra, como “mão”, e pense no máximo de rimas que conseguir em 1 minuto."),
            achievement: PresetAchievement(
                title: String(localized: "rima rica"),
                description: String(localized: "você passou {tempo} encontrando o máximo de rimas que conseguiu")
            )
        ),
        PresetChallenge(
            title: String(localized: "pense no oposto"),
            subTitle: String(localized: "Diga o contrário"),
            rationale: String(localized: "Pense em 10 palavras e diga o contrário de cada uma o mais rápido que conseguir."),
            achievement: PresetAchievement(
                title: String(localized: "do contra"),
                description: String(localized: "você passou {tempo} achando o oposto de 10 palavras de cabeça")
            )
        ),
        PresetChallenge(
            title: String(localized: "contas com o calendário"),
            subTitle: String(localized: "Some a data de hoje"),
            rationale: String(localized: "Some todos os algarismos da data de hoje: dia, mês e ano. Depois some os dígitos do resultado."),
            achievement: PresetAchievement(
                title: String(localized: "soma do dia"),
                description: String(localized: "você passou {tempo} somando os números da data de hoje de cabeça")
            )
        ),
        PresetChallenge(
            title: String(localized: "organização mental"),
            subTitle: String(localized: "Planeje o jantar de cabeça"),
            rationale: String(localized: "Pense no que dá para fazer no jantar com o que tem em casa. Liste os ingredientes sem abrir a geladeira."),
            achievement: PresetAchievement(
                title: String(localized: "chef de cabeça"),
                description: String(localized: "você passou {tempo} planejando o jantar só de memória")
            )
        ),
        PresetChallenge(
            title: String(localized: "aprender também é lembrar"),
            subTitle: String(localized: "O que aprendi esta semana"),
            rationale: String(localized: "Pense em 3 coisas novas que você aprendeu nesta semana, por menores que sejam."),
            achievement: PresetAchievement(
                title: String(localized: "lição da semana"),
                description: String(localized: "você passou {tempo} lembrando 3 coisas que aprendeu nesta semana")
            )
        ),
        PresetChallenge(
            title: String(localized: "um mapa na cabeça"),
            subTitle: String(localized: "Descreva um caminho"),
            rationale: String(localized: "Descreva mentalmente o caminho de casa até um lugar que você frequenta, com ruas e referências."),
            achievement: PresetAchievement(
                title: String(localized: "gps mental"),
                description: String(localized: "você passou {tempo} refazendo um caminho inteiro só de memória")
            )
        ),
        PresetChallenge(
            title: String(localized: "letras que viram outras"),
            subTitle: String(localized: "Palavras escondidas"),
            rationale: String(localized: "Forme o máximo de palavras menores usando as letras de “PARALELEPÍPEDO”."),
            achievement: PresetAchievement(
                title: String(localized: "caça-palavras"),
                description: String(localized: "você passou {tempo} caçando palavras dentro de “paralelepípedo”")
            )
        ),
        PresetChallenge(
            title: String(localized: "organize sem papel"),
            subTitle: String(localized: "Ordem alfabética de cabeça"),
            rationale: String(localized: "Pense em 6 frutas e coloque-as em ordem alfabética sem escrever. Depois tente com 6 animais."),
            achievement: PresetAchievement(
                title: String(localized: "tudo em ordem"),
                description: String(localized: "você passou {tempo} colocando 6 frutas em ordem alfabética de cabeça")
            )
        ),
        PresetChallenge(
            title: String(localized: "números redondos ajudam"),
            subTitle: String(localized: "Quanto é 125 × 8?"),
            rationale: String(localized: "Resolva 125 × 8 de cabeça. Dica: 125 × 4 é 500. Só depois confira na calculadora."),
            achievement: PresetAchievement(
                title: String(localized: "número redondo"),
                description: String(localized: "você passou {tempo} resolvendo 125 × 8 de cabeça, sem calculadora")
            )
        ),
        PresetChallenge(
            title: String(localized: "palavras que se transformam"),
            subTitle: String(localized: "Troque uma letra"),
            rationale: String(localized: "Comece com “gato” e mude uma letra por vez para criar novas palavras: rato, pato, pata... Até onde vai?"),
            achievement: PresetAchievement(
                title: String(localized: "gato, rato, pato"),
                description: String(localized: "você passou {tempo} trocando letras e transformando palavras")
            )
        ),
        PresetChallenge(
            title: String(localized: "alfabeto em categorias"),
            subTitle: String(localized: "Animais de A a J"),
            rationale: String(localized: "Pense em um animal para cada letra de A até J. Se travar numa letra, siga e volte nela depois."),
            achievement: PresetAchievement(
                title: String(localized: "zoológico mental"),
                description: String(localized: "você passou {tempo} achando um animal para cada letra de A até J")
            )
        ),
        PresetChallenge(
            title: String(localized: "explique o inexplicável"),
            subTitle: String(localized: "Descreva uma cor"),
            rationale: String(localized: "Explique a cor azul para alguém que nunca enxergou, usando sons, temperaturas ou sensações."),
            achievement: PresetAchievement(
                title: String(localized: "azul em palavras"),
                description: String(localized: "você passou {tempo} descrevendo o azul sem poder mostrá-lo")
            )
        ),
        PresetChallenge(
            title: String(localized: "imaginar também é planejar"),
            subTitle: String(localized: "Seu dia perfeito"),
            rationale: String(localized: "Imagine como seria um dia perfeito para você, do acordar ao dormir. Pense em 5 momentos."),
            achievement: PresetAchievement(
                title: String(localized: "dia dos sonhos"),
                description: String(localized: "você passou {tempo} imaginando o seu dia perfeito em 5 momentos")
            )
        ),
        PresetChallenge(
            title: String(localized: "contas do dia a dia"),
            subTitle: String(localized: "Quanto é 15% de 80?"),
            rationale: String(localized: "Calcule 15% de 80 de cabeça. Dica: 10% é 8, e 5% é a metade disso."),
            achievement: PresetAchievement(
                title: String(localized: "conta de padaria"),
                description: String(localized: "você passou {tempo} descobrindo 15% de 80 sem calculadora")
            )
        ),
        PresetChallenge(
            title: String(localized: "decidir com calma"),
            subTitle: String(localized: "Três prós, três contras"),
            rationale: String(localized: "Pense numa decisão pequena que precisa tomar e liste 3 prós e 3 contras, só de cabeça."),
            achievement: PresetAchievement(
                title: String(localized: "prós e contras"),
                description: String(localized: "você passou {tempo} pesando prós e contras de uma decisão")
            )
        ),
        PresetChallenge(
            title: String(localized: "volte no tempo"),
            subTitle: String(localized: "Sua lembrança mais antiga"),
            rationale: String(localized: "Tente encontrar sua memória mais antiga. Quantos anos você tinha? Que detalhes aparecem?"),
            achievement: PresetAchievement(
                title: String(localized: "máquina do tempo"),
                description: String(localized: "você passou {tempo} visitando a sua lembrança mais antiga")
            )
        ),
        PresetChallenge(
            title: String(localized: "venda o que está perto"),
            subTitle: String(localized: "Invente um slogan"),
            rationale: String(localized: "Escolha um objeto ao seu redor e crie um slogan publicitário para ele com até 6 palavras."),
            achievement: PresetAchievement(
                title: String(localized: "slogan de ouro"),
                description: String(localized: "você passou {tempo} criando um slogan para um objeto qualquer")
            )
        ),
        PresetChallenge(
            title: String(localized: "atenção que não pula"),
            subTitle: String(localized: "Pares de trás para frente"),
            rationale: String(localized: "Conte só os números pares de 60 até 0, de cabeça e sem pressa."),
            achievement: PresetAchievement(
                title: String(localized: "só os pares"),
                description: String(localized: "você passou {tempo} contando os pares de 60 até 0 sem errar")
            )
        ),
    ]
}
