//
//  PresetCatalog+Movement.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 12/11/26.
//

import Foundation

/// Desafios pré-prontos da categoria movimento.
extension PresetCatalog {
    static let movement: [PresetChallenge] = [
        PresetChallenge(
            title: String(localized: "solte o que a tela prendeu"),
            subTitle: String(localized: "Gire os ombros"),
            rationale: String(localized: "Faça 10 círculos lentos com os ombros para trás e 10 para frente. Perceba onde o corpo estava travado."),
            achievement: PresetAchievement(
                title: String(localized: "ombros soltos"),
                description: String(localized: "você passou {tempo} girando os ombros e notou o quanto estavam tensos")
            )
        ),
        PresetChallenge(
            title: String(localized: "equilíbrio em 30 segundos"),
            subTitle: String(localized: "Fique na ponta dos pés"),
            rationale: String(localized: "Fique na ponta dos pés por 30 segundos, apoiando-se numa parede ou móvel se precisar. Respire normalmente."),
            achievement: PresetAchievement(
                title: String(localized: "pés de bailarina"),
                description: String(localized: "você passou {tempo} na ponta dos pés e acordou as panturrilhas")
            )
        ),
        PresetChallenge(
            title: String(localized: "um lado de cada vez"),
            subTitle: String(localized: "Alongue o pescoço devagar"),
            rationale: String(localized: "Incline a cabeça devagar para um lado e segure por 20 segundos. Depois troque. Sem movimentos bruscos."),
            achievement: PresetAchievement(
                title: String(localized: "pescoço em paz"),
                description: String(localized: "você passou {tempo} alongando o pescoço sem pressa e sentiu o alívio")
            )
        ),
        PresetChallenge(
            title: String(localized: "o corpo também precisa de pausa"),
            subTitle: String(localized: "Fique em pé agora"),
            rationale: String(localized: "Levante-se agora e leia o resto do que quiser em pé. Mudar de posição já é movimento."),
            achievement: PresetAchievement(
                title: String(localized: "de pé no scroll"),
                description: String(localized: "você passou {tempo} em pé e deu uma pausa ao corpo no meio do scroll")
            )
        ),
        PresetChallenge(
            title: String(localized: "cuide de quem digita"),
            subTitle: String(localized: "Abra e feche as mãos"),
            rationale: String(localized: "Abra e feche as mãos 15 vezes, devagar, esticando bem os dedos. Depois balance os pulsos."),
            achievement: PresetAchievement(
                title: String(localized: "pausa do teclado"),
                description: String(localized: "você passou {tempo} alongando as mãos que passam o dia digitando")
            )
        ),
        PresetChallenge(
            title: String(localized: "flexibilidade sem meta"),
            subTitle: String(localized: "Toque os pés"),
            rationale: String(localized: "Em pé, incline o corpo para frente e vá até onde for confortável, sem forçar. Fique 20 segundos respirando."),
            achievement: PresetAchievement(
                title: String(localized: "limite aceito"),
                description: String(localized: "você passou {tempo} alongando sem forçar e aceitou seu limite de hoje")
            )
        ),
        PresetChallenge(
            title: String(localized: "articulações também precisam de atenção"),
            subTitle: String(localized: "Dez rotações de tornozelo"),
            rationale: String(localized: "Sentado ou em pé, gire cada tornozelo 10 vezes para cada lado. Perceba a diferença entre os dois lados."),
            achievement: PresetAchievement(
                title: String(localized: "tornozelo livre"),
                description: String(localized: "você passou {tempo} girando os tornozelos e achou o lado travado")
            )
        ),
        PresetChallenge(
            title: String(localized: "alinhe e respire"),
            subTitle: String(localized: "Postura de montanha"),
            rationale: String(localized: "Fique em pé com os pés paralelos, ombros relaxados e coluna alta. Respire fundo 5 vezes nessa posição."),
            achievement: PresetAchievement(
                title: String(localized: "modo montanha"),
                description: String(localized: "você passou {tempo} alinhando o corpo e respirando com calma")
            )
        ),
        PresetChallenge(
            title: String(localized: "um abraço em si mesmo"),
            subTitle: String(localized: "Abrace-se e alongue as costas"),
            rationale: String(localized: "Cruze os braços no peito como num abraço e gire o tronco devagar para um lado e para o outro, 5 vezes cada."),
            achievement: PresetAchievement(
                title: String(localized: "autoabraço"),
                description: String(localized: "você passou {tempo} se abraçando e alongando as costas ao mesmo tempo")
            )
        ),
        PresetChallenge(
            title: String(localized: "respiração que mexe o corpo"),
            subTitle: String(localized: "Respire expandindo as costelas"),
            rationale: String(localized: "Coloque as mãos nas laterais das costelas e inspire sentindo elas se abrirem. Repita 8 vezes, bem devagar."),
            achievement: PresetAchievement(
                title: String(localized: "respiro amplo"),
                description: String(localized: "você passou {tempo} respirando e sentindo as costelas se expandirem")
            )
        ),
        PresetChallenge(
            title: String(localized: "postura é treino"),
            subTitle: String(localized: "Sente sem encosto"),
            rationale: String(localized: "Sente sem apoiar as costas por 5 minutos, com a coluna alinhada. Perceba quando o corpo pede para desistir."),
            achievement: PresetAchievement(
                title: String(localized: "coluna de aço"),
                description: String(localized: "você passou {tempo} sem encostar na cadeira e sentiu o core trabalhar")
            )
        ),
        PresetChallenge(
            title: String(localized: "força que vem de você"),
            subTitle: String(localized: "Sente e levante sem as mãos"),
            rationale: String(localized: "Numa cadeira firme, levante e sente 10 vezes sem apoiar as mãos. Vá devagar e controle a descida."),
            achievement: PresetAchievement(
                title: String(localized: "sem as mãos"),
                description: String(localized: "você passou {tempo} sentando e levantando sem usar as mãos")
            )
        ),
        PresetChallenge(
            title: String(localized: "equilíbrio é treino"),
            subTitle: String(localized: "Um pé só por 30 segundos"),
            rationale: String(localized: "Fique num pé só por 30 segundos, com uma parede ou móvel por perto para se apoiar. Troque de pé e repita."),
            achievement: PresetAchievement(
                title: String(localized: "modo flamingo"),
                description: String(localized: "você passou {tempo} num pé só e descobriu seu lado mais fraco")
            )
        ),
        PresetChallenge(
            title: String(localized: "solte quem trabalha o dia todo"),
            subTitle: String(localized: "Gire os punhos"),
            rationale: String(localized: "Gire os punhos 10 vezes para cada lado, devagar. Depois sacuda as mãos soltas por alguns segundos."),
            achievement: PresetAchievement(
                title: String(localized: "punhos leves"),
                description: String(localized: "você passou {tempo} soltando os punhos depois de horas de tela")
            )
        ),
        PresetChallenge(
            title: String(localized: "ocupe todo o espaço"),
            subTitle: String(localized: "Alongue para o alto"),
            rationale: String(localized: "Entrelace os dedos, estique os braços para cima e alongue a coluna por 20 segundos, respirando fundo."),
            achievement: PresetAchievement(
                title: String(localized: "rumo ao céu"),
                description: String(localized: "você passou {tempo} esticando o corpo e sentiu a coluna agradecer")
            )
        ),
        PresetChallenge(
            title: String(localized: "movimento em qualquer lugar"),
            subTitle: String(localized: "Marche parado por 1 minuto"),
            rationale: String(localized: "Marche no lugar por 1 minuto, levantando bem os joelhos. Se estiver num espaço apertado, faça mais devagar."),
            achievement: PresetAchievement(
                title: String(localized: "marcha no lugar"),
                description: String(localized: "você passou {tempo} marchando no lugar e o corpo acordou")
            )
        ),
        PresetChallenge(
            title: String(localized: "abra o que a postura fechou"),
            subTitle: String(localized: "Alongue o peito"),
            rationale: String(localized: "Junte as mãos atrás das costas, estique os braços e abra o peito por 20 segundos, sem forçar."),
            achievement: PresetAchievement(
                title: String(localized: "peito aberto"),
                description: String(localized: "você passou {tempo} abrindo o peito que a postura tinha fechado")
            )
        ),
        PresetChallenge(
            title: String(localized: "coluna em movimento"),
            subTitle: String(localized: "Gato e vaca na cadeira"),
            rationale: String(localized: "Sentado, mãos nos joelhos: inspire arqueando as costas, expire arredondando a coluna. Repita 8 vezes."),
            achievement: PresetAchievement(
                title: String(localized: "gato e vaca"),
                description: String(localized: "você passou {tempo} mexendo a coluna inteira sem sair da cadeira")
            )
        ),
        PresetChallenge(
            title: String(localized: "energia em 20 segundos"),
            subTitle: String(localized: "Dez polichinelos"),
            rationale: String(localized: "Com espaço e piso seguro, faça 10 polichinelos. Se não puder pular, faça só o movimento dos braços."),
            achievement: PresetAchievement(
                title: String(localized: "polichinelo pro"),
                description: String(localized: "você passou {tempo} fazendo polichinelos e acordou na marra")
            )
        ),
        PresetChallenge(
            title: String(localized: "aguente mais um pouquinho"),
            subTitle: String(localized: "Meio agachamento parado"),
            rationale: String(localized: "Desça num meio agachamento, pés na largura dos ombros, e segure por 20 segundos. Se doer o joelho, pare."),
            achievement: PresetAchievement(
                title: String(localized: "aguentou firme"),
                description: String(localized: "você passou {tempo} num meio agachamento e as pernas tremeram")
            )
        ),
        PresetChallenge(
            title: String(localized: "o corpo também tem lados"),
            subTitle: String(localized: "Alongue as laterais"),
            rationale: String(localized: "Em pé ou sentado, levante um braço e incline o tronco para o lado oposto por 15 segundos. Troque de lado."),
            achievement: PresetAchievement(
                title: String(localized: "laterais em dia"),
                description: String(localized: "você passou {tempo} alongando as laterais e respirou mais fundo")
            )
        ),
        PresetChallenge(
            title: String(localized: "cuidado em pequena escala"),
            subTitle: String(localized: "Massageie as mãos"),
            rationale: String(localized: "Pressione a palma da mão com o polegar, fazendo pequenos círculos. Dedique 1 minuto a cada mão."),
            achievement: PresetAchievement(
                title: String(localized: "spa das mãos"),
                description: String(localized: "você passou {tempo} massageando as próprias mãos com carinho")
            )
        ),
        PresetChallenge(
            title: String(localized: "sinta o centro"),
            subTitle: String(localized: "Balance o peso"),
            rationale: String(localized: "Em pé, passe o peso de um pé para o outro, bem devagar, 10 vezes. Perceba como o corpo se ajusta sozinho."),
            achievement: PresetAchievement(
                title: String(localized: "no seu centro"),
                description: String(localized: "você passou {tempo} balançando o peso e sentiu o equilíbrio trabalhar")
            )
        ),
        PresetChallenge(
            title: String(localized: "tire o travamento do corpo"),
            subTitle: String(localized: "Sacuda tudo"),
            rationale: String(localized: "Sacuda braços, pernas e ombros por 20 segundos, como quem tira a água do corpo. Vale parecer ridículo."),
            achievement: PresetAchievement(
                title: String(localized: "sacudida geral"),
                description: String(localized: "você passou {tempo} sacudindo o corpo inteiro e se sentiu mais leve")
            )
        ),
        PresetChallenge(
            title: String(localized: "tensão que passa despercebida"),
            subTitle: String(localized: "Solte a mandíbula"),
            rationale: String(localized: "Deixe a boca entreaberta, dentes sem se tocar e língua solta. Mexa a mandíbula de leve por 30 segundos."),
            achievement: PresetAchievement(
                title: String(localized: "mandíbula solta"),
                description: String(localized: "você passou {tempo} soltando a mandíbula e notou que estava travada")
            )
        ),
        PresetChallenge(
            title: String(localized: "postura que se constrói"),
            subTitle: String(localized: "Aproxime as omoplatas"),
            rationale: String(localized: "Puxe os ombros para trás, aproximando as omoplatas, e segure por 5 segundos. Solte e repita 10 vezes."),
            achievement: PresetAchievement(
                title: String(localized: "postura em obra"),
                description: String(localized: "você passou {tempo} corrigindo a postura e aproximando as omoplatas")
            )
        ),
        PresetChallenge(
            title: String(localized: "pescoço sem pressa"),
            subTitle: String(localized: "Semicírculos com a cabeça"),
            rationale: String(localized: "Leve o queixo ao peito e faça meios círculos lentos de ombro a ombro, 5 vezes. Não incline para trás."),
            achievement: PresetAchievement(
                title: String(localized: "pêndulo calmo"),
                description: String(localized: "você passou {tempo} soltando o pescoço com semicírculos lentos")
            )
        ),
        PresetChallenge(
            title: String(localized: "força sem sair do lugar"),
            subTitle: String(localized: "Flexão na parede"),
            rationale: String(localized: "Apoie as mãos numa parede, na altura dos ombros, e faça 10 flexões devagar, levando o peito até ela."),
            achievement: PresetAchievement(
                title: String(localized: "empurra parede"),
                description: String(localized: "você passou {tempo} fazendo flexões na parede e os braços trabalharam")
            )
        ),
        PresetChallenge(
            title: String(localized: "abdômen em modo cadeira"),
            subTitle: String(localized: "Joelho ao peito sentado"),
            rationale: String(localized: "Sentado na beira da cadeira, leve um joelho de cada vez em direção ao peito, 10 vezes de cada lado."),
            achievement: PresetAchievement(
                title: String(localized: "core na cadeira"),
                description: String(localized: "você passou {tempo} levantando os joelhos sem sair da cadeira")
            )
        ),
        PresetChallenge(
            title: String(localized: "solte o peso que você carrega"),
            subTitle: String(localized: "Ombros até as orelhas"),
            rationale: String(localized: "Suba os ombros até as orelhas, segure 3 segundos e solte de uma vez. Repita 8 vezes."),
            achievement: PresetAchievement(
                title: String(localized: "largou o peso"),
                description: String(localized: "você passou {tempo} subindo e soltando os ombros e sentiu o peso sair")
            )
        ),
        PresetChallenge(
            title: String(localized: "pernas fortes, passo a passo"),
            subTitle: String(localized: "Afundo devagar"),
            rationale: String(localized: "Dê um passo à frente e flexione os dois joelhos devagar, com apoio se precisar. Faça 5 vezes cada perna."),
            achievement: PresetAchievement(
                title: String(localized: "passo a passo"),
                description: String(localized: "você passou {tempo} fazendo afundos e sentiu as pernas acordarem")
            )
        ),
        PresetChallenge(
            title: String(localized: "gire a coluna com calma"),
            subTitle: String(localized: "Torção na cadeira"),
            rationale: String(localized: "Sentado, segure o encosto com uma mão e gire o tronco devagar para esse lado. Segure 15 segundos e troque."),
            achievement: PresetAchievement(
                title: String(localized: "torção calma"),
                description: String(localized: "você passou {tempo} girando o tronco na cadeira e soltou as costas")
            )
        ),
        PresetChallenge(
            title: String(localized: "ombros aquecidos"),
            subTitle: String(localized: "Círculos com os braços"),
            rationale: String(localized: "Estique os braços para os lados e faça 10 círculos pequenos para frente e 10 para trás."),
            achievement: PresetAchievement(
                title: String(localized: "hélice humana"),
                description: String(localized: "você passou {tempo} girando os braços e aqueceu os ombros")
            )
        ),
        PresetChallenge(
            title: String(localized: "a frente das pernas agradece"),
            subTitle: String(localized: "Alongue a coxa em pé"),
            rationale: String(localized: "Em pé, com apoio, segure um pé atrás e leve o calcanhar em direção ao bumbum por 20 segundos. Troque."),
            achievement: PresetAchievement(
                title: String(localized: "coxa alongada"),
                description: String(localized: "você passou {tempo} alongando as coxas e sentiu as pernas mais leves")
            )
        ),
        PresetChallenge(
            title: String(localized: "passos também contam"),
            subTitle: String(localized: "Caminhe por 2 minutos"),
            rationale: String(localized: "Levante e caminhe pelo cômodo ou pela casa por 2 minutos, no ritmo que quiser. Só não pare."),
            achievement: PresetAchievement(
                title: String(localized: "andar é preciso"),
                description: String(localized: "você passou {tempo} caminhando e tirou o corpo do modo parado")
            )
        ),
        PresetChallenge(
            title: String(localized: "cabeça no lugar certo"),
            subTitle: String(localized: "Recolha o queixo"),
            rationale: String(localized: "Sem inclinar a cabeça, puxe o queixo para trás, como um queixo duplo. Segure 5 segundos e repita 8 vezes."),
            achievement: PresetAchievement(
                title: String(localized: "cabeça no lugar"),
                description: String(localized: "você passou {tempo} alinhando a cabeça e aliviou o pescoço")
            )
        ),
        PresetChallenge(
            title: String(localized: "pés em vaivém"),
            subTitle: String(localized: "Calcanhar e ponta"),
            rationale: String(localized: "Sentado, apoie o calcanhar e levante a ponta do pé, depois inverta. Faça 15 vezes com cada pé."),
            achievement: PresetAchievement(
                title: String(localized: "pés em vaivém"),
                description: String(localized: "você passou {tempo} alternando calcanhar e ponta e acordou os pés")
            )
        ),
        PresetChallenge(
            title: String(localized: "quadril também trava"),
            subTitle: String(localized: "Abra o quadril sentado"),
            rationale: String(localized: "Sentado, apoie um tornozelo sobre o joelho oposto e incline o tronco à frente por 20 segundos. Troque."),
            achievement: PresetAchievement(
                title: String(localized: "destrava quadril"),
                description: String(localized: "você passou {tempo} alongando o quadril sem sair da cadeira")
            )
        ),
        PresetChallenge(
            title: String(localized: "ombro alongado, tensão a menos"),
            subTitle: String(localized: "Braço cruzado no peito"),
            rationale: String(localized: "Puxe um braço esticado na frente do peito com a outra mão e segure por 20 segundos. Depois troque."),
            achievement: PresetAchievement(
                title: String(localized: "tensão a menos"),
                description: String(localized: "você passou {tempo} alongando os ombros, um de cada vez")
            )
        ),
        PresetChallenge(
            title: String(localized: "cuide do que pouco se mexe"),
            subTitle: String(localized: "Alongue atrás do braço"),
            rationale: String(localized: "Leve uma mão às costas por cima do ombro e, com a outra, puxe o cotovelo de leve por 15 segundos. Troque."),
            achievement: PresetAchievement(
                title: String(localized: "tríceps feliz"),
                description: String(localized: "você passou {tempo} alongando a parte de trás dos braços")
            )
        ),
        PresetChallenge(
            title: String(localized: "equilíbrio e quadril"),
            subTitle: String(localized: "Perna para o lado"),
            rationale: String(localized: "Em pé, com apoio, levante uma perna esticada para o lado e desça devagar, 10 vezes. Depois troque."),
            achievement: PresetAchievement(
                title: String(localized: "quadril em ação"),
                description: String(localized: "você passou {tempo} erguendo as pernas de lado e o quadril trabalhou")
            )
        ),
        PresetChallenge(
            title: String(localized: "energia em 30 segundos"),
            subTitle: String(localized: "Socos no ar"),
            rationale: String(localized: "Em pé, com os joelhos levemente dobrados, dê socos alternados no ar, para frente, por 30 segundos."),
            achievement: PresetAchievement(
                title: String(localized: "boxe imaginário"),
                description: String(localized: "você passou {tempo} dando socos no ar e liberou energia")
            )
        ),
        PresetChallenge(
            title: String(localized: "pescoço que gira com calma"),
            subTitle: String(localized: "Olhe por cima do ombro"),
            rationale: String(localized: "Gire a cabeça devagar para olhar por cima de um ombro e segure por 10 segundos. Depois troque de lado."),
            achievement: PresetAchievement(
                title: String(localized: "giro de coruja"),
                description: String(localized: "você passou {tempo} girando o pescoço devagar para os dois lados")
            )
        ),
        PresetChallenge(
            title: String(localized: "força que ninguém vê"),
            subTitle: String(localized: "Contraia o abdômen"),
            rationale: String(localized: "Puxe o umbigo para dentro e segure por 10 segundos, respirando normalmente. Repita 5 vezes."),
            achievement: PresetAchievement(
                title: String(localized: "força secreta"),
                description: String(localized: "você passou {tempo} ativando o abdômen sem ninguém perceber")
            )
        ),
        PresetChallenge(
            title: String(localized: "peito aberto, costas ativas"),
            subTitle: String(localized: "Abra os braços"),
            rationale: String(localized: "Estique os braços à frente e abra-os para os lados, juntando as omoplatas. Volte devagar. Repita 10 vezes."),
            achievement: PresetAchievement(
                title: String(localized: "costas ativas"),
                description: String(localized: "você passou {tempo} abrindo os braços e ativou as costas")
            )
        ),
        PresetChallenge(
            title: String(localized: "movimento em outra direção"),
            subTitle: String(localized: "Passos para o lado"),
            rationale: String(localized: "Dê 10 passos para um lado e 10 para o outro, com os joelhos levemente dobrados. Pouco espaço? Vá e volte."),
            achievement: PresetAchievement(
                title: String(localized: "modo caranguejo"),
                description: String(localized: "você passou {tempo} andando de lado e acordou as pernas")
            )
        ),
    ]
}
