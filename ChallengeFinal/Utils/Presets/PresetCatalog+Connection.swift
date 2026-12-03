//
//  PresetCatalog+Connection.swift
//  ChallengeFinal
//
//  Created by Paulo Henrique Costa Alves on 12/11/26.
//

import Foundation

/// Desafios pré-prontos da categoria conexão.
extension PresetCatalog {
    static let connection: [PresetChallenge] = [
        PresetChallenge(
            title: String(localized: "o gesto é pequeno, o efeito não"),
            subTitle: String(localized: "Mande um “pensei em você”"),
            rationale: String(localized: "Escolha alguém e mande uma mensagem dizendo que pensou nela hoje, sem pedir nada e sem esperar nada."),
            achievement: PresetAchievement(
                title: String(localized: "pensei em você"),
                description: String(localized: "você passou {tempo} alegrando o dia de alguém com um “pensei em você”")
            )
        ),
        PresetChallenge(
            title: String(localized: "gratidão não tem prazo"),
            subTitle: String(localized: "Agradeça por algo antigo"),
            rationale: String(localized: "Pense em alguém que te ajudou um dia e mande uma mensagem de agradecimento, citando o que a pessoa fez."),
            achievement: PresetAchievement(
                title: String(localized: "gratidão vintage"),
                description: String(localized: "você passou {tempo} agradecendo a alguém por algo que nunca agradeceu")
            )
        ),
        PresetChallenge(
            title: String(localized: "pendências também pesam"),
            subTitle: String(localized: "Responda aquela mensagem"),
            rationale: String(localized: "Abra a conversa que você está adiando responder e responda agora, mesmo que seja uma resposta simples."),
            achievement: PresetAchievement(
                title: String(localized: "pendência zerada"),
                description: String(localized: "você passou {tempo} respondendo aquela mensagem que estava adiando")
            )
        ),
        PresetChallenge(
            title: String(localized: "reconhecer em voz alta"),
            subTitle: String(localized: "Elogie por escrito"),
            rationale: String(localized: "Pense em alguém que você admira e mande uma mensagem dizendo uma qualidade específica dela."),
            achievement: PresetAchievement(
                title: String(localized: "admiração dita"),
                description: String(localized: "você passou {tempo} escrevendo a alguém o que admira nela")
            )
        ),
        PresetChallenge(
            title: String(localized: "histórias compartilhadas"),
            subTitle: String(localized: "Lembre de uma boa memória a dois"),
            rationale: String(localized: "Escolha uma pessoa e mande a ela uma lembrança boa que vocês viveram juntos, com um “lembra quando...?”."),
            achievement: PresetAchievement(
                title: String(localized: "lembra quando?"),
                description: String(localized: "você passou {tempo} revivendo um momento bom com alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "voz vale mais que texto"),
            subTitle: String(localized: "Ligue para alguém querido"),
            rationale: String(localized: "Ligue agora para alguém de quem você gosta, nem que seja por 3 minutos. Pergunte como a pessoa está."),
            achievement: PresetAchievement(
                title: String(localized: "voz que aproxima"),
                description: String(localized: "você passou {tempo} ao telefone e fez a diferença para alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "curiosidade pelo outro"),
            subTitle: String(localized: "Pergunte uma coisa que nunca perguntou"),
            rationale: String(localized: "Escolha alguém próximo e mande uma pergunta que nunca fez a ela, como “qual foi seu primeiro emprego?”."),
            achievement: PresetAchievement(
                title: String(localized: "pergunta inédita"),
                description: String(localized: "você passou {tempo} conhecendo melhor alguém que achava que conhecia")
            )
        ),
        PresetChallenge(
            title: String(localized: "leveza depois da conversa"),
            subTitle: String(localized: "Peça desculpas pendentes"),
            rationale: String(localized: "Se existe alguém a quem você deve um pedido de desculpas simples, mande agora uma mensagem honesta e curta."),
            achievement: PresetAchievement(
                title: String(localized: "alma mais leve"),
                description: String(localized: "você passou {tempo} tomando coragem e pediu desculpas")
            )
        ),
        PresetChallenge(
            title: String(localized: "boa coisa se divide"),
            subTitle: String(localized: "Compartilhe algo que te fez bem"),
            rationale: String(localized: "Mande a alguém uma música, texto ou foto que te fez bem e diga por que lembrou da pessoa."),
            achievement: PresetAchievement(
                title: String(localized: "bem dividido"),
                description: String(localized: "você passou {tempo} dividindo algo que te fez bem com alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "quem está no seu time"),
            subTitle: String(localized: "Pense em três pessoas importantes"),
            rationale: String(localized: "Pense em três pessoas que fazem diferença na sua vida. Quando foi a última vez que disse isso a elas?"),
            achievement: PresetAchievement(
                title: String(localized: "time do coração"),
                description: String(localized: "você passou {tempo} lembrando de quem faz diferença na sua vida")
            )
        ),
        PresetChallenge(
            title: String(localized: "algumas conexões só estão em pausa"),
            subTitle: String(localized: "Retome uma amizade antiga"),
            rationale: String(localized: "Mande uma mensagem genuína a um colega de escola com quem perdeu contato, perguntando como ele está."),
            achievement: PresetAchievement(
                title: String(localized: "amizade de volta"),
                description: String(localized: "você passou {tempo} reativando uma amizade que estava em pausa")
            )
        ),
        PresetChallenge(
            title: String(localized: "voz em tempo real"),
            subTitle: String(localized: "Ligue em vez de mandar áudio"),
            rationale: String(localized: "Em vez de mandar áudio ou texto, ligue para alguém que você gosta e converse por uns minutos."),
            achievement: PresetAchievement(
                title: String(localized: "tempo real"),
                description: String(localized: "você passou {tempo} numa ligação em vez de mandar áudio")
            )
        ),
        PresetChallenge(
            title: String(localized: "histórias passadas de mão em mão"),
            subTitle: String(localized: "Peça uma recomendação"),
            rationale: String(localized: "Peça a alguém uma recomendação de livro, filme ou música e depois conte o que achou."),
            achievement: PresetAchievement(
                title: String(localized: "de mão em mão"),
                description: String(localized: "você passou {tempo} pedindo uma recomendação e ganhou um presente")
            )
        ),
        PresetChallenge(
            title: String(localized: "pedir também aproxima"),
            subTitle: String(localized: "Peça uma ajudinha"),
            rationale: String(localized: "Peça a alguém uma ajuda pequena, como uma dica ou uma opinião. Pedir ajuda cria vínculo."),
            achievement: PresetAchievement(
                title: String(localized: "vínculo criado"),
                description: String(localized: "você passou {tempo} pedindo uma ajudinha e se aproximou de alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "humor também conecta"),
            subTitle: String(localized: "Mande um meme exclusivo"),
            rationale: String(localized: "Escolha um meme que só uma pessoa específica entenderia e envie a ela, sem explicar nada."),
            achievement: PresetAchievement(
                title: String(localized: "meme exclusivo"),
                description: String(localized: "você passou {tempo} escolhendo um meme que só uma pessoa entenderia")
            )
        ),
        PresetChallenge(
            title: String(localized: "reagir é mais que curtir"),
            subTitle: String(localized: "Responda um story de verdade"),
            rationale: String(localized: "Escolha o story de alguém e responda com uma mensagem de verdade, em vez de um emoji."),
            achievement: PresetAchievement(
                title: String(localized: "mais que emoji"),
                description: String(localized: "você passou {tempo} respondendo um story com uma mensagem de verdade")
            )
        ),
        PresetChallenge(
            title: String(localized: "interesse genuíno"),
            subTitle: String(localized: "Pergunte do dia a um familiar"),
            rationale: String(localized: "Mande uma mensagem para alguém da sua família perguntando como foi o dia dela e o que deixou mais feliz."),
            achievement: PresetAchievement(
                title: String(localized: "laço de família"),
                description: String(localized: "você passou {tempo} perguntando como foi o dia de alguém da família")
            )
        ),
        PresetChallenge(
            title: String(localized: "voz traz presença"),
            subTitle: String(localized: "Mande um áudio de 30 segundos"),
            rationale: String(localized: "Grave um áudio curto contando algo bom que aconteceu com você e envie a alguém que gosta de ouvir você."),
            achievement: PresetAchievement(
                title: String(localized: "áudio do bem"),
                description: String(localized: "você passou {tempo} gravando um áudio sobre uma coisa boa que viveu")
            )
        ),
        PresetChallenge(
            title: String(localized: "confiar também conecta"),
            subTitle: String(localized: "Peça um conselho"),
            rationale: String(localized: "Pense em algo que você está decidindo e peça a opinião de alguém em quem você confia, por mensagem."),
            achievement: PresetAchievement(
                title: String(localized: "conselho pedido"),
                description: String(localized: "você passou {tempo} pedindo um conselho e se sentiu mais leve")
            )
        ),
        PresetChallenge(
            title: String(localized: "vibrar pelo outro"),
            subTitle: String(localized: "Celebre uma conquista"),
            rationale: String(localized: "Lembre de algo bom que aconteceu com alguém e mande uma mensagem celebrando, mesmo que atrasada."),
            achievement: PresetAchievement(
                title: String(localized: "vibra junto"),
                description: String(localized: "você passou {tempo} celebrando a conquista de alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "futuro compartilhado"),
            subTitle: String(localized: "O que você está esperando?"),
            rationale: String(localized: "Pergunte a um amigo qual é a coisa que ele mais espera para as próximas semanas. Responda também."),
            achievement: PresetAchievement(
                title: String(localized: "futuro em comum"),
                description: String(localized: "você passou {tempo} descobrindo o que um amigo mais espera")
            )
        ),
        PresetChallenge(
            title: String(localized: "reconhecer influência"),
            subTitle: String(localized: "Diga o que aprendeu com ela"),
            rationale: String(localized: "Pense em alguém de quem você aprendeu algo importante e mande uma mensagem contando o que foi."),
            achievement: PresetAchievement(
                title: String(localized: "boa influência"),
                description: String(localized: "você passou {tempo} contando a alguém o que aprendeu com ela")
            )
        ),
        PresetChallenge(
            title: String(localized: "planejar aproxima"),
            subTitle: String(localized: "Proponha um plano"),
            rationale: String(localized: "Proponha a alguém um plano simples para os próximos dias, como um café, uma caminhada ou uma videochamada."),
            achievement: PresetAchievement(
                title: String(localized: "plano marcado"),
                description: String(localized: "você passou {tempo} marcando um plano e saiu do “a gente se vê”")
            )
        ),
        PresetChallenge(
            title: String(localized: "nostalgia compartilhada"),
            subTitle: String(localized: "Mande uma foto antiga"),
            rationale: String(localized: "Escolha uma foto antiga em que você e alguém estão juntos e envie com uma legenda curta e carinhosa."),
            achievement: PresetAchievement(
                title: String(localized: "nostalgia pura"),
                description: String(localized: "você passou {tempo} revendo uma foto antiga e puxou uma boa lembrança")
            )
        ),
        PresetChallenge(
            title: String(localized: "lembrar é cuidar"),
            subTitle: String(localized: "Retome o assunto"),
            rationale: String(localized: "Pense em algo que alguém te contou recentemente e mande uma mensagem perguntando como ficou."),
            achievement: PresetAchievement(
                title: String(localized: "escuta ativa"),
                description: String(localized: "você passou {tempo} retomando um assunto que alguém tinha contado")
            )
        ),
        PresetChallenge(
            title: String(localized: "atenção em vez de curtida"),
            subTitle: String(localized: "Comente de verdade"),
            rationale: String(localized: "Escolha a publicação de alguém e deixe um comentário sincero e específico sobre o que gostou."),
            achievement: PresetAchievement(
                title: String(localized: "além da curtida"),
                description: String(localized: "você passou {tempo} comentando de verdade em vez de só curtir")
            )
        ),
        PresetChallenge(
            title: String(localized: "trilha sonora do outro"),
            subTitle: String(localized: "Qual música você está ouvindo?"),
            rationale: String(localized: "Pergunte a alguém qual música está marcando a semana dela e peça o link."),
            achievement: PresetAchievement(
                title: String(localized: "trilha sonora"),
                description: String(localized: "você passou {tempo} descobrindo a música da semana de alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "família além da rotina"),
            subTitle: String(localized: "Mande mensagem a um parente distante"),
            rationale: String(localized: "Escolha um parente com quem fala pouco, como um primo, tio ou avó, e pergunte por mensagem como ele está."),
            achievement: PresetAchievement(
                title: String(localized: "família ampliada"),
                description: String(localized: "você passou {tempo} conversando com um parente com quem falava pouco")
            )
        ),
        PresetChallenge(
            title: String(localized: "presença sem cobrança"),
            subTitle: String(localized: "Diga “estou aqui”"),
            rationale: String(localized: "Pense em alguém numa fase difícil e mande uma mensagem dizendo que está por perto, sem esperar resposta."),
            achievement: PresetAchievement(
                title: String(localized: "estou aqui"),
                description: String(localized: "você passou {tempo} dizendo “estou aqui” a quem talvez precisasse")
            )
        ),
        PresetChallenge(
            title: String(localized: "carinho com motivo"),
            subTitle: String(localized: "Diga por que gosta dela"),
            rationale: String(localized: "Mande a alguém uma mensagem dizendo um motivo específico pelo qual você gosta da companhia dela."),
            achievement: PresetAchievement(
                title: String(localized: "boa companhia"),
                description: String(localized: "você passou {tempo} contando a alguém por que gosta da companhia dela")
            )
        ),
        PresetChallenge(
            title: String(localized: "datas que aproximam"),
            subTitle: String(localized: "Adiante um parabéns"),
            rationale: String(localized: "Veja quem faz aniversário nesta semana e mande uma mensagem agora ou anote para não esquecer."),
            achievement: PresetAchievement(
                title: String(localized: "parabéns em dia"),
                description: String(localized: "você passou {tempo} se adiantando para o aniversário de alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "quem deixa sua rotina leve"),
            subTitle: String(localized: "Agradeça a quem facilita"),
            rationale: String(localized: "Mande um agradecimento a alguém que facilita sua rotina, como um colega, vizinho ou porteiro."),
            achievement: PresetAchievement(
                title: String(localized: "gentileza diária"),
                description: String(localized: "você passou {tempo} agradecendo a alguém que facilita o seu dia")
            )
        ),
        PresetChallenge(
            title: String(localized: "perguntar e escutar"),
            subTitle: String(localized: "Como você está, de verdade?"),
            rationale: String(localized: "Pergunte a alguém próximo “como você está, de verdade?” e dê espaço para a resposta, sem pressa."),
            achievement: PresetAchievement(
                title: String(localized: "ouvido amigo"),
                description: String(localized: "você passou {tempo} escutando de verdade como alguém está")
            )
        ),
        PresetChallenge(
            title: String(localized: "compartilhe o seu momento"),
            subTitle: String(localized: "Mande uma foto do agora"),
            rationale: String(localized: "Tire uma foto de algo bonito ou curioso ao seu redor e envie a alguém dizendo que lembrou dela."),
            achievement: PresetAchievement(
                title: String(localized: "foto do agora"),
                description: String(localized: "você passou {tempo} capturando o seu momento e mandou para alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "conexões que você cria"),
            subTitle: String(localized: "Apresente duas pessoas"),
            rationale: String(localized: "Pense em duas pessoas que se dariam bem e apresente uma à outra por mensagem, explicando por quê."),
            achievement: PresetAchievement(
                title: String(localized: "elo perfeito"),
                description: String(localized: "você passou {tempo} apresentando duas pessoas que tinham tudo a ver")
            )
        ),
        PresetChallenge(
            title: String(localized: "reconhecer faz diferença"),
            subTitle: String(localized: "Elogie o trabalho de alguém"),
            rationale: String(localized: "Mande a um colega uma mensagem elogiando algo específico que ele fez bem recentemente."),
            achievement: PresetAchievement(
                title: String(localized: "elogio de peso"),
                description: String(localized: "você passou {tempo} elogiando o trabalho de um colega")
            )
        ),
        PresetChallenge(
            title: String(localized: "deixe que te conheçam"),
            subTitle: String(localized: "Conte uma novidade sua"),
            rationale: String(localized: "Mande a um amigo uma novidade sua, mesmo pequena. Compartilhar também aproxima."),
            achievement: PresetAchievement(
                title: String(localized: "livro aberto"),
                description: String(localized: "você passou {tempo} contando uma novidade sua para um amigo")
            )
        ),
        PresetChallenge(
            title: String(localized: "risadas que só vocês têm"),
            subTitle: String(localized: "Relembre uma piada interna"),
            rationale: String(localized: "Mande a alguém uma piada interna antiga de vocês, sem contexto, e veja se a pessoa lembra."),
            achievement: PresetAchievement(
                title: String(localized: "piada interna"),
                description: String(localized: "você passou {tempo} relembrando uma piada interna e arrancou risadas")
            )
        ),
        PresetChallenge(
            title: String(localized: "saudade dita aproxima"),
            subTitle: String(localized: "Diga que sente saudade"),
            rationale: String(localized: "Mande uma mensagem a alguém de quem sente falta dizendo apenas isso: que está com saudade."),
            achievement: PresetAchievement(
                title: String(localized: "saudade dita"),
                description: String(localized: "você passou {tempo} dizendo a alguém que estava com saudade")
            )
        ),
        PresetChallenge(
            title: String(localized: "histórias de quem você ama"),
            subTitle: String(localized: "Peça uma lembrança de infância"),
            rationale: String(localized: "Pergunte a um familiar mais velho qual é a lembrança favorita da infância dele."),
            achievement: PresetAchievement(
                title: String(localized: "baú de histórias"),
                description: String(localized: "você passou {tempo} ouvindo uma lembrança de infância de um familiar")
            )
        ),
        PresetChallenge(
            title: String(localized: "estar disponível é um presente"),
            subTitle: String(localized: "Ofereça ajuda"),
            rationale: String(localized: "Mande a alguém uma mensagem perguntando se precisa de ajuda com algo nesta semana."),
            achievement: PresetAchievement(
                title: String(localized: "mão estendida"),
                description: String(localized: "você passou {tempo} oferecendo ajuda a alguém sem esperar pedido")
            )
        ),
        PresetChallenge(
            title: String(localized: "carinho em papel"),
            subTitle: String(localized: "Deixe um bilhete"),
            rationale: String(localized: "Escreva um bilhete curto e carinhoso e deixe onde alguém da sua casa vai encontrar."),
            achievement: PresetAchievement(
                title: String(localized: "carinho em papel"),
                description: String(localized: "você passou {tempo} escrevendo um bilhete carinhoso a alguém da casa")
            )
        ),
        PresetChallenge(
            title: String(localized: "o outro também tem paixões"),
            subTitle: String(localized: "Pergunte sobre um hobby"),
            rationale: String(localized: "Pergunte a alguém sobre um hobby ou interesse dela e peça para contar como tudo começou."),
            achievement: PresetAchievement(
                title: String(localized: "hobby em pauta"),
                description: String(localized: "você passou {tempo} ouvindo alguém falar sobre o que ama fazer")
            )
        ),
        PresetChallenge(
            title: String(localized: "sua dica pode fazer o dia"),
            subTitle: String(localized: "Indique algo para alguém"),
            rationale: String(localized: "Mande a alguém uma indicação de livro, série, receita ou lugar, dizendo por que ela vai gostar."),
            achievement: PresetAchievement(
                title: String(localized: "dica certeira"),
                description: String(localized: "você passou {tempo} indicando algo que tinha tudo a ver com alguém")
            )
        ),
        PresetChallenge(
            title: String(localized: "torcida também conecta"),
            subTitle: String(localized: "Mande um “boa sorte”"),
            rationale: String(localized: "Pense em alguém que tem algo importante pela frente e mande uma mensagem de boa sorte."),
            achievement: PresetAchievement(
                title: String(localized: "torcida oficial"),
                description: String(localized: "você passou {tempo} torcendo por alguém e mandou boa sorte")
            )
        ),
        PresetChallenge(
            title: String(localized: "ver o rosto aproxima"),
            subTitle: String(localized: "Faça uma videochamada"),
            rationale: String(localized: "Ligue por vídeo para alguém que mora longe, nem que seja por 5 minutos."),
            achievement: PresetAchievement(
                title: String(localized: "perto de longe"),
                description: String(localized: "você passou {tempo} em videochamada com alguém que mora longe")
            )
        ),
        PresetChallenge(
            title: String(localized: "lugares guardam histórias"),
            subTitle: String(localized: "Lembre de um lugar juntos"),
            rationale: String(localized: "Mande a alguém o nome de um lugar onde vocês estiveram juntos e pergunte do que ela lembra."),
            achievement: PresetAchievement(
                title: String(localized: "mapa afetivo"),
                description: String(localized: "você passou {tempo} relembrando com alguém um lugar especial")
            )
        ),
        PresetChallenge(
            title: String(localized: "conexão ao vivo"),
            subTitle: String(localized: "Converse com quem está perto"),
            rationale: String(localized: "Puxe uma conversa rápida com alguém que está perto de você agora, em casa ou no trabalho."),
            achievement: PresetAchievement(
                title: String(localized: "papo ao vivo"),
                description: String(localized: "você passou {tempo} conversando com quem estava por perto")
            )
        ),
        PresetChallenge(
            title: String(localized: "orgulho dito chega mais longe"),
            subTitle: String(localized: "Diga “tenho orgulho de você”"),
            rationale: String(localized: "Mande a alguém uma mensagem dizendo que tem orgulho de algo que ela fez ou está fazendo."),
            achievement: PresetAchievement(
                title: String(localized: "fã número 1"),
                description: String(localized: "você passou {tempo} mostrando a alguém o orgulho que sente dela")
            )
        ),
    ]
}
