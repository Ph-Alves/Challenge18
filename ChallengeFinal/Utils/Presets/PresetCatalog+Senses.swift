//
//  PresetCatalog+Senses.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 12/11/26.
//

import Foundation

/// Desafios pré-prontos da categoria sentidos.
extension PresetCatalog {
    static let senses: [PresetChallenge] = [
        PresetChallenge(
            title: String( localized: "olhe de verdade"),
            subTitle: String(localized: "Cinco coisas que você vê"),
            rationale: String(localized: "Sem sair do lugar, encontre cinco coisas ao redor que você nunca tinha reparado. Observe cada uma."),
            achievement: PresetAchievement(
                title: String(localized: "olho de lince"),
                description: String(localized: "você passou {tempo} achando 5 detalhes que passavam despercebidos")
            )
        ),
        PresetChallenge(
            title: String(localized: "o que sobra quando para tudo"),
            subTitle: String(localized: "Ouça o silêncio"),
            rationale: String(localized: "Feche os olhos por 1 minuto e escute o que está ao fundo: ventilador, rua, geladeira, sua respiração."),
            achievement: PresetAchievement(
                title: String(localized: "escuta profunda"),
                description: String(localized: "você passou {tempo} de olhos fechados ouvindo o que sempre esteve ali")
            )
        ),
        PresetChallenge(
            title: String(localized: "o corpo avisa"),
            subTitle: String(localized: "Sinta a temperatura"),
            rationale: String(localized: "Perceba a temperatura em mãos, pés, rosto e nuca. Onde está mais quente? E mais frio?"),
            achievement: PresetAchievement(
                title: String(localized: "termômetro vivo"),
                description: String(localized: "você passou {tempo} mapeando a temperatura do seu corpo")
            )
        ),
        PresetChallenge(
            title: String(localized: "tensão e alívio"),
            subTitle: String(localized: "Aperte e solte"),
            rationale: String(localized: "Aperte os punhos com força por 5 segundos e depois solte de uma vez. Repita 3 vezes e sinta a diferença."),
            achievement: PresetAchievement(
                title: String(localized: "aperta e solta"),
                description: String(localized: "você passou {tempo} apertando e soltando as mãos e a tensão saiu")
            )
        ),
        PresetChallenge(
            title: String(localized: "descanse os olhos"),
            subTitle: String(localized: "Olhe para longe"),
            rationale: String(localized: "Tire os olhos da tela e olhe para o ponto mais distante que conseguir ver por 20 segundos. Pisque devagar."),
            achievement: PresetAchievement(
                title: String(localized: "olhos de férias"),
                description: String(localized: "você passou {tempo} olhando para o horizonte e descansou os olhos")
            )
        ),
        PresetChallenge(
            title: String(localized: "ela está sempre aí"),
            subTitle: String(localized: "Escute sua respiração"),
            rationale: String(localized: "Por 1 minuto, apenas observe o som e o ritmo da sua respiração, sem tentar mudá-la."),
            achievement: PresetAchievement(
                title: String(localized: "som do fôlego"),
                description: String(localized: "você passou {tempo} só ouvindo a própria respiração")
            )
        ),
        PresetChallenge(
            title: String(localized: "onde você está apoiado"),
            subTitle: String(localized: "Sinta o peso do corpo"),
            rationale: String(localized: "Perceba o peso do seu corpo na cadeira, no sofá ou no chão. Onde ele pressiona mais? Onde está mais leve?"),
            achievement: PresetAchievement(
                title: String(localized: "ponto de apoio"),
                description: String(localized: "você passou {tempo} sentindo o peso do corpo e onde ele se apoia")
            )
        ),
        PresetChallenge(
            title: String(localized: "o ambiente tem uma paleta"),
            subTitle: String(localized: "Descubra a cor dominante"),
            rationale: String(localized: "Olhe ao redor e identifique a cor que mais aparece. Depois procure a que menos aparece."),
            achievement: PresetAchievement(
                title: String(localized: "olho de designer"),
                description: String(localized: "você passou {tempo} montando a paleta de cores do lugar onde está")
            )
        ),
        PresetChallenge(
            title: String(localized: "gosto que ficou"),
            subTitle: String(localized: "Sinta a língua e a boca"),
            rationale: String(localized: "Perceba agora o gosto que está na sua boca e a posição da língua. Engula devagar e observe a sensação."),
            achievement: PresetAchievement(
                title: String(localized: "paladar atento"),
                description: String(localized: "você passou {tempo} sentindo o gosto que estava na sua boca")
            )
        ),
        PresetChallenge(
            title: String(localized: "pequenos movimentos, grande atenção"),
            subTitle: String(localized: "Mexa só os dedos dos pés"),
            rationale: String(localized: "Mexa só os dedos dos pés, um de cada vez se conseguir. Notar quais obedecem faz parte do desafio."),
            achievement: PresetAchievement(
                title: String(localized: "dedos rebeldes"),
                description: String(localized: "você passou {tempo} descobrindo que mexer cada dedo do pé é difícil")
            )
        ),
        PresetChallenge(
            title: String(localized: "silêncio também é descanso"),
            subTitle: String(localized: "Cinco minutos de nada"),
            rationale: String(localized: "Reserve cinco minutos para não fazer absolutamente nada. Sem tela, sem tarefa, só você e o momento."),
            achievement: PresetAchievement(
                title: String(localized: "mestre do nada"),
                description: String(localized: "você passou {tempo} sem fazer absolutamente nada e sobreviveu")
            )
        ),
        PresetChallenge(
            title: String(localized: "o familiar ainda tem novidades"),
            subTitle: String(localized: "Descubra sua própria mão"),
            rationale: String(localized: "Observe sua mão: linhas, marcas, formatos e texturas. Você a vê o dia todo, mas já olhou de verdade?"),
            achievement: PresetAchievement(
                title: String(localized: "mão redescoberta"),
                description: String(localized: "você passou {tempo} observando a própria mão e achou detalhes novos")
            )
        ),
        PresetChallenge(
            title: String(localized: "tudo que você veste tem uma história"),
            subTitle: String(localized: "Visite sua memória"),
            rationale: String(localized: "Olhe as roupas que está usando e tente lembrar onde comprou cada peça. É memória disfarçada de moda."),
            achievement: PresetAchievement(
                title: String(localized: "memória fashion"),
                description: String(localized: "você passou {tempo} relembrando a história de cada roupa que veste")
            )
        ),
        PresetChallenge(
            title: String(localized: "o mundo também se lê com as mãos"),
            subTitle: String(localized: "Três texturas ao seu redor"),
            rationale: String(localized: "Escolha três objetos próximos e toque em cada um. Observe como as texturas são diferentes entre si."),
            achievement: PresetAchievement(
                title: String(localized: "tato apurado"),
                description: String(localized: "você passou {tempo} sentindo texturas diferentes ao seu redor")
            )
        ),
        PresetChallenge(
            title: String(localized: "paciência é um músculo"),
            subTitle: String(localized: "Conte até 137"),
            rationale: String(localized: "Conte mentalmente de 1 até 137, sem acelerar. O desafio é manter o ritmo e a atenção até o fim."),
            achievement: PresetAchievement(
                title: String(localized: "paciência 137"),
                description: String(localized: "você passou {tempo} contando até 137 sem pressa e sem se perder")
            )
        ),
        PresetChallenge(
            title: String(localized: "atenção em cada passo"),
            subTitle: String(localized: "Conte ao contrário"),
            rationale: String(localized: "Conte mentalmente de 50 até 0, atento a cada número. Contar para trás exige mais foco do que parece."),
            achievement: PresetAchievement(
                title: String(localized: "foco regressivo"),
                description: String(localized: "você passou {tempo} contando de 50 até 0 com atenção total")
            )
        ),
        PresetChallenge(
            title: String(localized: "ouvir de verdade"),
            subTitle: String(localized: "Três sons, três nomes"),
            rationale: String(localized: "Pare por um minuto e identifique três sons ao redor, do mais forte ao mais discreto. Tente nomear cada um."),
            achievement: PresetAchievement(
                title: String(localized: "ouvido de radar"),
                description: String(localized: "você passou {tempo} em silêncio e achou 3 sons que ignorava")
            )
        ),
        PresetChallenge(
            title: String(localized: "o olfato lembra tudo"),
            subTitle: String(localized: "Cheire cinco coisas"),
            rationale: String(localized: "Cheire cinco coisas seguras ao redor, como uma fruta, um livro ou um tempero. Que memórias aparecem?"),
            achievement: PresetAchievement(
                title: String(localized: "faro afiado"),
                description: String(localized: "você passou {tempo} cheirando coisas e uma delas trouxe uma lembrança")
            )
        ),
        PresetChallenge(
            title: String(localized: "aprenda a enxergar"),
            subTitle: String(localized: "Dez objetos da mesma cor"),
            rationale: String(localized: "Escolha uma cor e encontre 10 objetos dela ao seu redor. Você vai olhar o ambiente com outros olhos."),
            achievement: PresetAchievement(
                title: String(localized: "caça às cores"),
                description: String(localized: "você passou {tempo} caçando uma cor e viu o espaço de outro jeito")
            )
        ),
        PresetChallenge(
            title: String(localized: "atenção no corpo"),
            subTitle: String(localized: "Sinta seus pés"),
            rationale: String(localized: "Por um minuto, preste atenção só nos seus pés: o contato com o chão, a temperatura, a pressão."),
            achievement: PresetAchievement(
                title: String(localized: "atenção nos pés"),
                description: String(localized: "você passou {tempo} prestando atenção só nos seus pés")
            )
        ),
        PresetChallenge(
            title: String(localized: "ritmo que acalma"),
            subTitle: String(localized: "Respire 4-4"),
            rationale: String(localized: "Inspire contando até 4 e expire contando até 4, por 2 minutos. Se perder a conta, recomece sem pressa."),
            achievement: PresetAchievement(
                title: String(localized: "ritmo 4-4"),
                description: String(localized: "você passou {tempo} respirando no ritmo 4-4 e desacelerou")
            )
        ),
        PresetChallenge(
            title: String(localized: "seu relógio interno"),
            subTitle: String(localized: "Adivinhe um minuto"),
            rationale: String(localized: "Feche os olhos e abra quando achar que passou 1 minuto. Depois confira no relógio quanto tempo passou."),
            achievement: PresetAchievement(
                title: String(localized: "relógio interno"),
                description: String(localized: "você passou {tempo} tentando adivinhar quanto dura um minuto")
            )
        ),
        PresetChallenge(
            title: String(localized: "o corpo sente o tempo todo"),
            subTitle: String(localized: "Roupas na pele"),
            rationale: String(localized: "Perceba como as roupas encostam no corpo: costuras, textura, pressão. O que você só notou agora?"),
            achievement: PresetAchievement(
                title: String(localized: "pele atenta"),
                description: String(localized: "você passou {tempo} sentindo as roupas na pele e notou o que ignorava")
            )
        ),
        PresetChallenge(
            title: String(localized: "ouvir em camadas"),
            subTitle: String(localized: "Do som mais longe ao mais perto"),
            rationale: String(localized: "Feche os olhos e ache o som mais distante que conseguir. Depois traga a atenção até o mais próximo."),
            achievement: PresetAchievement(
                title: String(localized: "som em camadas"),
                description: String(localized: "você passou {tempo} escutando do som mais longe ao mais perto")
            )
        ),
        PresetChallenge(
            title: String(localized: "dê um respiro aos olhos"),
            subTitle: String(localized: "Pisque devagar"),
            rationale: String(localized: "Pisque lentamente 10 vezes, fechando os olhos por um segundo a cada vez. Perceba como os olhos relaxam."),
            achievement: PresetAchievement(
                title: String(localized: "piscada lenta"),
                description: String(localized: "você passou {tempo} piscando devagar e deu uma pausa aos olhos")
            )
        ),
        PresetChallenge(
            title: String(localized: "o corpo tem ritmo"),
            subTitle: String(localized: "Sinta o seu pulso"),
            rationale: String(localized: "Coloque dois dedos no pulso, na parte interna do punho, e sinta os batimentos por 30 segundos sem contar."),
            achievement: PresetAchievement(
                title: String(localized: "pulso firme"),
                description: String(localized: "você passou {tempo} sentindo o próprio pulso, sem contar")
            )
        ),
        PresetChallenge(
            title: String(localized: "calor que você produz"),
            subTitle: String(localized: "Esfregue as mãos"),
            rationale: String(localized: "Esfregue as palmas das mãos uma na outra por 15 segundos. Depois pare e sinta o calor e o formigamento."),
            achievement: PresetAchievement(
                title: String(localized: "usina de calor"),
                description: String(localized: "você passou {tempo} esfregando as mãos e sentiu o calor que produziu")
            )
        ),
        PresetChallenge(
            title: String(localized: "o ambiente é feito de luz"),
            subTitle: String(localized: "De onde vem a luz?"),
            rationale: String(localized: "Descubra de onde vem a luz do lugar e como ela cai nas coisas: brilhos, sombras e cantos escuros."),
            achievement: PresetAchievement(
                title: String(localized: "rastro da luz"),
                description: String(localized: "você passou {tempo} vendo como a luz entra no lugar onde está")
            )
        ),
        PresetChallenge(
            title: String(localized: "pequenos toques, grande atenção"),
            subTitle: String(localized: "Polegar nos dedos"),
            rationale: String(localized: "Encoste o polegar em cada dedo da mesma mão, um por vez, bem devagar. Sinta a ponta de cada dedo."),
            achievement: PresetAchievement(
                title: String(localized: "ponta dos dedos"),
                description: String(localized: "você passou {tempo} tocando cada dedo com o polegar, ponta por ponta")
            )
        ),
        PresetChallenge(
            title: String(localized: "da cabeça aos pés"),
            subTitle: String(localized: "Escaneie o corpo"),
            rationale: String(localized: "Em 2 minutos, leve a atenção da cabeça aos pés, parte por parte, só percebendo. Sem tentar mudar nada."),
            achievement: PresetAchievement(
                title: String(localized: "scanner humano"),
                description: String(localized: "você passou {tempo} escaneando o corpo inteiro, da cabeça aos pés")
            )
        ),
        PresetChallenge(
            title: String(localized: "olhar de verdade"),
            subTitle: String(localized: "Um objeto por um minuto"),
            rationale: String(localized: "Observe um objeto próximo por 1 minuto: forma, cor, riscos, brilho. Quanto mais olha, mais aparece."),
            achievement: PresetAchievement(
                title: String(localized: "olhar de verdade"),
                description: String(localized: "você passou {tempo} olhando um único objeto e viu detalhes que não via")
            )
        ),
        PresetChallenge(
            title: String(localized: "expressão em modo descanso"),
            subTitle: String(localized: "Relaxe o rosto"),
            rationale: String(localized: "Solte a testa, as sobrancelhas, os olhos e as bochechas, um por um. Perceba qual parte estava mais tensa."),
            achievement: PresetAchievement(
                title: String(localized: "cara de descanso"),
                description: String(localized: "você passou {tempo} relaxando o rosto e notou a tensão que carregava")
            )
        ),
        PresetChallenge(
            title: String(localized: "a respiração tem temperatura"),
            subTitle: String(localized: "Ar entrando, ar saindo"),
            rationale: String(localized: "Respire pelo nariz e perceba o ar entrando mais frio e saindo mais quente. Faça isso por 10 respirações."),
            achievement: PresetAchievement(
                title: String(localized: "vai e vem do ar"),
                description: String(localized: "você passou {tempo} sentindo a temperatura do ar a cada respiração")
            )
        ),
        PresetChallenge(
            title: String(localized: "deixe a gravidade trabalhar"),
            subTitle: String(localized: "Braços pesados"),
            rationale: String(localized: "Deixe os braços soltos ao lado do corpo e perceba quanto pesam quando você para de segurá-los."),
            achievement: PresetAchievement(
                title: String(localized: "braços de chumbo"),
                description: String(localized: "você passou {tempo} com os braços soltos sentindo o peso deles")
            )
        ),
        PresetChallenge(
            title: String(localized: "o que a luz desenha"),
            subTitle: String(localized: "Observe uma sombra"),
            rationale: String(localized: "Encontre uma sombra por perto e observe suas bordas, formato e tons. Veja se ela muda enquanto você olha."),
            achievement: PresetAchievement(
                title: String(localized: "sombra de perto"),
                description: String(localized: "você passou {tempo} observando uma sombra cheia de detalhes")
            )
        ),
        PresetChallenge(
            title: String(localized: "o toque também é um sentido"),
            subTitle: String(localized: "Deslize os dedos no braço"),
            rationale: String(localized: "Passe a ponta dos dedos de leve pelo antebraço e sinta a pele de quem toca e de quem é tocado."),
            achievement: PresetAchievement(
                title: String(localized: "toque leve"),
                description: String(localized: "você passou {tempo} sentindo a pele do braço de outro jeito")
            )
        ),
        PresetChallenge(
            title: String(localized: "temperatura na ponta dos dedos"),
            subTitle: String(localized: "Toque algo frio"),
            rationale: String(localized: "Encontre algo frio por perto, como um copo ou a mesa, e toque por alguns segundos. Sinta o frio na pele."),
            achievement: PresetAchievement(
                title: String(localized: "toque gelado"),
                description: String(localized: "você passou {tempo} sentindo na pele a temperatura de algo frio")
            )
        ),
        PresetChallenge(
            title: String(localized: "sabor em câmera lenta"),
            subTitle: String(localized: "Um gole com atenção"),
            rationale: String(localized: "Tome um gole de água ou do que tiver por perto e segure na boca por 5 segundos antes de engolir."),
            achievement: PresetAchievement(
                title: String(localized: "gole consciente"),
                description: String(localized: "você passou {tempo} saboreando um gole e sentiu cada detalhe")
            )
        ),
        PresetChallenge(
            title: String(localized: "reconheça pelo toque"),
            subTitle: String(localized: "Olhos fechados, mãos atentas"),
            rationale: String(localized: "Feche os olhos, pegue um objeto próximo e descreva forma, peso e temperatura só pelo toque."),
            achievement: PresetAchievement(
                title: String(localized: "mãos que veem"),
                description: String(localized: "você passou {tempo} reconhecendo um objeto só pelo toque")
            )
        ),
        PresetChallenge(
            title: String(localized: "o ambiente nunca está parado"),
            subTitle: String(localized: "Algo que se move"),
            rationale: String(localized: "Ache algo em movimento ao redor: uma cortina, uma folha, uma luz. Observe por 30 segundos."),
            achievement: PresetAchievement(
                title: String(localized: "nada está parado"),
                description: String(localized: "você passou {tempo} observando com calma algo em movimento")
            )
        ),
        PresetChallenge(
            title: String(localized: "o olho percebe nuances"),
            subTitle: String(localized: "Cinco tons de uma cor"),
            rationale: String(localized: "Escolha uma cor e encontre cinco tons diferentes dela ao seu redor, do mais claro ao mais escuro."),
            achievement: PresetAchievement(
                title: String(localized: "mestre dos tons"),
                description: String(localized: "você passou {tempo} encontrando 5 tons da mesma cor no ambiente")
            )
        ),
        PresetChallenge(
            title: String(localized: "o ar também toca você"),
            subTitle: String(localized: "Sinta o ar na pele"),
            rationale: String(localized: "Fique parado por 1 minuto e perceba o ar na pele: vento, ventilador ou ar parado. Onde ele toca mais?"),
            achievement: PresetAchievement(
                title: String(localized: "ar na pele"),
                description: String(localized: "você passou {tempo} percebendo o ar tocando a sua pele")
            )
        ),
        PresetChallenge(
            title: String(localized: "acompanhe até o fim"),
            subTitle: String(localized: "Ouça um som até sumir"),
            rationale: String(localized: "Bata de leve num copo ou na mesa e ouça o som até ele desaparecer por completo. Repita 3 vezes."),
            achievement: PresetAchievement(
                title: String(localized: "até o último eco"),
                description: String(localized: "você passou {tempo} ouvindo um som até ele sumir por completo")
            )
        ),
        PresetChallenge(
            title: String(localized: "o chão também conversa"),
            subTitle: String(localized: "Pés descalços no chão"),
            rationale: String(localized: "Tire os sapatos e apoie os pés no chão por 1 minuto. Perceba a temperatura, a textura e a firmeza."),
            achievement: PresetAchievement(
                title: String(localized: "pé no chão"),
                description: String(localized: "você passou {tempo} sentindo o chão com os pés descalços")
            )
        ),
        PresetChallenge(
            title: String(localized: "dois olhos, duas visões"),
            subTitle: String(localized: "Um olho de cada vez"),
            rationale: String(localized: "Olhe para um objeto e feche um olho, depois o outro. Perceba como a imagem muda de lugar."),
            achievement: PresetAchievement(
                title: String(localized: "dois olhares"),
                description: String(localized: "você passou {tempo} descobrindo que cada olho vê de um jeito")
            )
        ),
        PresetChallenge(
            title: String(localized: "todo lugar tem um cheiro"),
            subTitle: String(localized: "Qual é o cheiro daqui?"),
            rationale: String(localized: "Respire fundo pelo nariz e tente descrever o cheiro do lugar onde você está, mesmo que seja sutil."),
            achievement: PresetAchievement(
                title: String(localized: "nariz curioso"),
                description: String(localized: "você passou {tempo} sentindo o cheiro do lugar onde está")
            )
        ),
        PresetChallenge(
            title: String(localized: "sinta a água de verdade"),
            subTitle: String(localized: "Lave as mãos com atenção"),
            rationale: String(localized: "Lave as mãos devagar e preste atenção na temperatura da água, no sabão e na textura da toalha."),
            achievement: PresetAchievement(
                title: String(localized: "lavagem zen"),
                description: String(localized: "você passou {tempo} lavando as mãos com atenção em cada sensação")
            )
        ),
        PresetChallenge(
            title: String(localized: "cada mordida tem sabor"),
            subTitle: String(localized: "Uma mordida bem devagar"),
            rationale: String(localized: "Se tiver algo para comer, mastigue a próxima mordida bem devagar, sentindo a textura e o sabor mudarem."),
            achievement: PresetAchievement(
                title: String(localized: "sabor sem pressa"),
                description: String(localized: "você passou {tempo} mastigando devagar e sentiu o sabor mudar")
            )
        ),
        PresetChallenge(
            title: String(localized: "sua voz mora no corpo"),
            subTitle: String(localized: "Sinta sua voz vibrar"),
            rationale: String(localized: "Murmure um “hum” longo de boca fechada e sinta onde a vibração aparece: lábios, nariz, peito."),
            achievement: PresetAchievement(
                title: String(localized: "voz que vibra"),
                description: String(localized: "você passou {tempo} murmurando e sentiu a própria voz vibrar no corpo")
            )
        ),
        PresetChallenge(
            title: String(localized: "o que fica acima de você"),
            subTitle: String(localized: "Olhe para o teto"),
            rationale: String(localized: "Olhe para o teto por 30 segundos e repare em detalhes que costuma ignorar: manchas, cantos, luminárias."),
            achievement: PresetAchievement(
                title: String(localized: "lá em cima"),
                description: String(localized: "você passou {tempo} olhando para o teto e notou coisas novas")
            )
        ),
        PresetChallenge(
            title: String(localized: "balança na palma da mão"),
            subTitle: String(localized: "Qual pesa mais?"),
            rationale: String(localized: "Pegue um objeto em cada mão e tente descobrir qual é mais pesado só pela sensação."),
            achievement: PresetAchievement(
                title: String(localized: "balança de mão"),
                description: String(localized: "você passou {tempo} comparando o peso de dois objetos com as mãos")
            )
        ),
        PresetChallenge(
            title: String(localized: "desenhe com os olhos"),
            subTitle: String(localized: "Contorne com o olhar"),
            rationale: String(localized: "Escolha um objeto e percorra todo o contorno dele com os olhos, devagar, como se fosse desenhá-lo."),
            achievement: PresetAchievement(
                title: String(localized: "contorno fino"),
                description: String(localized: "você passou {tempo} contornando um objeto só com o olhar")
            )
        ),
        PresetChallenge(
            title: String(localized: "o corpo também faz barulho"),
            subTitle: String(localized: "Sons do seu corpo"),
            rationale: String(localized: "Em silêncio, tente perceber os sons do seu corpo: respiração, estômago, o ato de engolir, batimentos."),
            achievement: PresetAchievement(
                title: String(localized: "corpo sonoro"),
                description: String(localized: "você passou {tempo} ouvindo os sons do próprio corpo")
            )
        ),
        PresetChallenge(
            title: String(localized: "escuro que descansa"),
            subTitle: String(localized: "Palmas sobre os olhos"),
            rationale: String(localized: "Esfregue as mãos e cubra os olhos fechados com as palmas por 30 segundos. Sinta o calor e o escuro."),
            achievement: PresetAchievement(
                title: String(localized: "escurinho bom"),
                description: String(localized: "você passou {tempo} com as mãos nos olhos e deixou eles descansarem")
            )
        ),
        PresetChallenge(
            title: String(localized: "o que aparece no escuro"),
            subTitle: String(localized: "Cores de olhos fechados"),
            rationale: String(localized: "Feche os olhos por 30 segundos e observe as cores, manchas e formas que surgem no escuro."),
            achievement: PresetAchievement(
                title: String(localized: "cinema interno"),
                description: String(localized: "você passou {tempo} vendo cores e formas de olhos fechados")
            )
        ),
        PresetChallenge(
            title: String(localized: "descubra onde você respira"),
            subTitle: String(localized: "Peito ou barriga?"),
            rationale: String(localized: "Coloque uma mão no peito e outra na barriga. Respire normalmente e perceba qual delas se move mais."),
            achievement: PresetAchievement(
                title: String(localized: "mapa do fôlego"),
                description: String(localized: "você passou {tempo} sentindo onde a sua respiração acontece")
            )
        ),
    ]
}
