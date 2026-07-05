import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const LivroHistoriasApp());
}

// 1. Definição da História
class Historia {
  final String autora;
  final Map<String, String> titulos;
  final Map<String, String> conteudos;
  final String urlImagem; // Imagem puxada direto da internet
  final IconData iconeNativo; // Ícone nativo do Flutter para o Menu

  Historia({
    required this.autora,
    required this.titulos,
    required this.conteudos,
    required this.urlImagem,
    required this.iconeNativo,
  });

  String getTitulo(String lang) => titulos[lang] ?? titulos['pt']!;
  String getConteudo(String lang) => conteudos[lang] ?? conteudos['pt']!;
}

// 2. Banco de Dados com as histórias, imagens online e ícones nativos
class BancoDeHistorias {
  static List<Historia> todasAsHistorias = [
    // ==========================================
    // PARTE I - CONTADAS POR YARA
    // ==========================================
    Historia(
      autora: 'Yara',
      urlImagem: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.menu_book,
      titulos: {
        'pt': 'A Casinha de Livros do Papai Luiz',
        'en': 'Daddy Luiz\'s Little Book House',
        'de': 'Das kleine Bücherhaus von Papa Luiz',
      },
      conteudos: {
        'pt': 'Era uma vez, em Cachoeiro de Itapemirim, uma casinha pequeninha, linda... linda...\n\nEla não era casa de gente. Era casa de LIVROS!\n\nFoi o papai Luiz quem inventou essa casinha. Ele amava tanto livro, tanto livro... que resolveu fazer a primeira biblioteca da cidade pra todas as crianças, a Biblioteca Itamirim.\n\nE sabe quem viu a casinha nascer? A Yara e seus irmãos: Vera, Dora, Luizinho e Aninha, filhos do papai Luiz. Eles eram pequeninhos, mas olharam bem grandão e nunca esqueceram.\n\nTodos os dias, o papai Luiz abria a porta bem cedinho e falava:\n- Bom dia, livrinhos! Chegaram as crianças!\n\nE as crianças vinham correndo! Tinha a Vera, com trancinhas. Tinha a Dora com o joelho ralado. Tinha a Yara com cachinhos dourados. Tinha a Aninha que ia para se encantar com as gravuras dos livros. Tinha a Ângela do Bibiu, o Niltinho e outras crianças.\n\nTodos entravam na casinha para viajar no mundo da fantasia. O papai Luiz deixava os livros abertos nas estantes, nas páginas encantadoras, que fascinavam as crianças. Quando recebia as crianças apresenta um livrinho para cada uma delas:\n- Esse é de Joãozinho e Maria!\n- Esse é da Bela Adormecida!\n- Esse é do Peter Pan!\n- Esse é da Branca de Neve!\n\nAlgumas crianças sentavam em banquinhos que eram da altura delas, enquanto outras preferiam sentar nos tapetes estendidos pelo chão. Passavam horas por ali. Muitas ficavam até o sol ir embora, quando papai Luiz dizia:\n- Agora os livrinhos vão dormir. Amanhã tem mais!\n\nE as crianças voltavam pra casa com as cabecinhas cheinhas de histórias. Graças ao papai Luiz, a cidade de Cachoeiro de Itapemirim ganhou um presente: a primeira casinha de livros só para crianças. Yara e os irmãos viram tudo de pertinho, guardam essa história nos corações até hoje, para contar para vocês.',
        'en': 'Once upon a time, in Cachoeiro de Itapemirim, there was a beautiful, tiny little house...\n\nIt wasn\'t a house for people. It was a house for BOOKS!\n\nIt was Daddy Luiz who invented this little house. He loved books so much... that he decided to build the first library in town for all the children, the Itamirim Library.\n\nAnd do you know who saw the little house being born? Yara and her siblings: Vera, Dora, Luizinho, and Aninha, Daddy Luiz\'s children. They were little, but they looked with wide eyes and never forgot.\n\nEvery day, Daddy Luiz would open the door very early and say:\n- Good morning, little books! The children have arrived!\n\nAnd the children would come running! There was Vera, with little braids. There was Dora, with a scraped knee. There was Yara, with golden curls. There was Aninha, who went to be enchanted by the pictures in the books. There was Ângela do Bibiu, Niltinho, and other children.\n\nEveryone entered the little house to travel in the world of fantasy. Daddy Luiz left the books open on the shelves, on enchanting pages that fascinated the children. When he welcomed the children, he presented a little book to each of them:\n- This one is Hansel and Gretel!\n- This one is Sleeping Beauty!\n- This one is Peter Pan!\n- This one is Snow White!\n\nSome children sat on little stools that were their height, while others preferred to sit on the rugs spread across the floor. They spent hours there. Many stayed until the sun went down, when Daddy Luiz would say:\n- Now the little books are going to sleep. Tomorrow there\'s more!\n\nAnd the children returned home with their heads full of stories. Thanks to Daddy Luiz, the city of Cachoeiro de Itapemirim received a gift: the first little house of books just for children. Yara and her siblings saw everything up close, and they keep this story in their hearts to this day, to tell you.',
        'de': 'Es war einmal in Cachoeiro de Itapemirim ein wunderschönes, winziges kleines Haus...\n\nEs war kein Haus für Menschen. Es war ein Haus für BÜCHER!\n\nPapa Luiz hat dieses kleine Haus erfunden. Er liebte Bücher so sehr... dass er beschloss, die erste Bibliothek der Stadt für alle Kinder zu bauen, die Itamirim-Bibliothek.\n\nUnd wisst ihr, wer gesehen hat, wie das kleine Haus entstand? Yara und ihre Geschwister: Vera, Dora, Luizinho und Aninha, die Kinder von Papa Luiz. Sie waren klein, aber sie schauten mit großen Augen und vergaßen es nie.\n\nJeden Tag öffnete Papa Luiz sehr früh die Tür und sagte:\n- Guten Morgen, kleine Bücher! Die Kinder sind da!\n\nUnd die Kinder kamen angerannt! Da war Vera mit kleinen Zöpfen. Da war Dora mit einem aufgeschürften Knie. Da war Yara mit goldenen Locken. Da war Aninha, die hinging, um sich von den Bildern in den Büchern verzaubern zu lassen. Da war Ângela do Bibiu, Niltinho und andere Kinder.\n\nAlle betraten das kleine Haus, um in die Welt der Fantasie zu reisen. Papa Luiz ließ die Bücher auf den Regalen offen, auf bezaubernden Seiten, die die Kinder faszinierten. Wenn er die Kinder begrüßte, überreichte er jedem von ihnen ein kleines Buch:\n- Das hier ist Hänsel und Gretel!\n- Das hier ist Dornröschen!\n- Das hier ist Peter Pan!\n- Das hier ist Schneewittchen!\n\nEinige Kinder saßen auf kleinen Hockern, die ihrer Größe entsprachen, während andere es vorzogen, auf den Teppichen zu sitzen, die auf dem Boden ausgebreitet waren. Sie verbrachten dort Stunden. Viele blieben, bis die Sonne unterging, und dann sagte Papa Luiz:\n- Jetzt gehen die kleinen Bücher schlafen. Morgen gibt es mehr!\n\nUnd die Kinder kehrten mit Köpfen voller Geschichten nach Hause zurück. Dank Papa Luiz erhielt die Stadt Cachoeiro de Itapemirim ein Geschenk: das erste kleine Bücherhaus nur für Kinder. Yara und ihre Geschwister haben alles aus nächster Nähe gesehen und bewahren diese Geschichte bis heute in ihren Herzen, um sie euch zu erzählen.',
      },
    ),
    Historia(
      autora: 'Yara',
      urlImagem: 'https://images.unsplash.com/photo-1518014545938-4f703db2bd5c?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.bug_report,
      titulos: {
        'pt': 'A Briga das Formigas e a Perna que Balançava',
        'en': 'The Fight of the Ants and the Swinging Leg',
        'de': 'Der Kampf der Ameisen und das schwingende Bein',
      },
      conteudos: {
        'pt': 'Ju e meu irmão gostávamos de brincar de um monte de coisa. Mas a brincadeira preferida da gente era... A Briga das Formigas Cabeçudas!\n\nA gente juntava as formigas no chão, colocava uma perto da outra e ficava olhando: "Vai, luta, luta! Luta"\n\nSabe por quê? É embaixo da casa, escuro, fresquinho. A mamãe sempre falava:\n- Não desce aí, hein?\n\nMas a gente nem ligava e naquele dia não foi diferente. Eu e ele estávamos muito ocupados com as formigas. A gente estava lá quietinhos, olhando as cabeçudas...\n\nQuando de repente... A gente olhou pra cima com medo. Nós vimos uma PERNA! Uma perna de gente, balançando, bem em cima da nossa cabeça!\n\nO coração fez: TUM! O sangue ficou geladinho. A gente olhou um pro outro e lembrou da mamãe: "Não desçam ai!". A gente pensou: é FANTASMA!\n\nAí foi um CORRE-CORRE! Mais rápido que o vento. Deixamos as formigas pra trás. Esquecemos da brincadeira. Só queríamos sair dali. Subimos a escada na ponta dos pés, tremendo, tremendo.\n\nE sabe o que era? Não era fantasma, não. Era só... a perna da mamãe! Tinha uma tábua quebrada no chão lá de cima. E a mamãe estava andando pela casa e PLUF!!! Escorregou e a perna entrou no buraco da tábua quebrada e ficou balançando.\n\nQuando a gente contou pra mamãe, ela deu muita risada. E a gente também. Até hoje quando me lembro, solto grandes gargalhadas do susto grande que eu e Luizinho levamos.',
        'en': 'Ju and my brother liked to play many things. But our favorite game was... The Fight of the Big-Headed Ants!\n\nWe would gather the ants on the floor, put them close to each other and watch: "Go, fight, fight! Fight!"\n\nDo you know why? It\'s under the house, dark, cool. Mom always said:\n- Don\'t go down there, huh?\n\nBut we didn\'t even care, and that day was no different. He and I were very busy with the ants. We were there quietly, looking at the big-headed ones...\n\nWhen suddenly... We looked up in fear. We saw a LEG! A human leg, swinging, right above our heads!\n\nOur hearts went: THUMP! Our blood ran cold. We looked at each other and remembered Mom: "Don\'t go down there!". We thought: it\'s a GHOST!\n\nThen it was a RUSH! Faster than the wind. We left the ants behind. We forgot about the game. We just wanted to get out of there. We tiptoed up the stairs, trembling, trembling.\n\nAnd do you know what it was? It wasn\'t a ghost, no. It was just... Mom\'s leg! There was a broken board on the floor upstairs. And Mom was walking around the house and PLOP!!! She slipped and her leg went into the hole of the broken board and was swinging.\n\nWhen we told Mom, she laughed a lot. And we did too. To this day, when I remember, I burst into loud laughter at the big scare that Luizinho and I got.',
        'de': 'Ju und mein Bruder spielten gerne viele Dinge. Aber unser Lieblingsspiel war... Der Kampf der großköpfigen Ameisen!\n\nWir sammelten die Ameisen auf dem Boden, setzten sie nahe aneinander und schauten zu: "Los, kämpft, kämpft! Kämpft!"\n\nWisst ihr warum? Es ist unter dem Haus, dunkel, kühl. Mama sagte immer:\n- Geht da nicht runter, verstanden?\n\nAber wir kümmerten uns nicht darum, und an diesem Tag war es nicht anders. Er und ich waren sehr beschäftigt mit den Ameisen. Wir waren ganz still da und schauten uns die Großköpfigen an...\n\nAls plötzlich... Wir schauten ängstlich nach oben. Wir sahen ein BEIN! Ein Menschenbein, das genau über unseren Köpfen schwang!\n\nUnser Herz machte: BUMM! Das Blut gefror uns in den Adern. Wir sahen uns an und erinnerten uns an Mama: "Geht da nicht runter!". Wir dachten: Es ist ein GESPENST!\n\nDann gab es ein GERENNE! Schneller als der Wind. Wir ließen die Ameisen zurück. Wir vergaßen das Spiel. Wir wollten einfach nur weg von dort. Wir schlichen auf Zehenspitzen die Treppe hinauf, zitternd, zitternd.\n\nUnd wisst ihr, was es war? Es war kein Gespenst, nein. Es war nur... Mamas Bein! Es gab ein kaputtes Brett auf dem Boden oben. Und Mama lief durch das Haus und PLUMPS!!! Sie rutschte aus und ihr Bein geriet in das Loch des kaputten Bretts und schwang hin und her.\n\nAls wir es Mama erzählten, lachte sie viel. Und wir auch. Bis heute, wenn ich mich daran erinnere, breche ich in lautes Gelächter aus über den großen Schreck, den Luizinho und ich bekamen.',
      },
    ),
    Historia(
      autora: 'Yara',
      urlImagem: 'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.icecream,
      titulos: {
        'pt': 'O Picolé Premiado e o Coração Apertado',
        'en': 'The Winning Popsicle and the Heavy Heart',
        'de': 'Das Gewinner-Eis am Stiel und das schwere Herz',
      },
      conteudos: {
        'pt': 'Lá em casa, picolé era coisa de domingo. Só no domingo o papai comprava. Picolé, bombom, bala... era festa!\n\nMas de vez em quando... Passava um moço vendendo picolé na nossa porta. Tocava a sinetinha: blim..blim! E a gente corria. Aí o papai comprava para todos nós. Um picolé para cada um.\n\nSó que o picolé tinha um segredo: No palitinho, às vezes vinha escrito: VALE OUTRO PICOLÉ!\nEra prêmio! Era sorte grande!\n\nUm dia, eu e minha irmã tiramos palitinho premiado. Que alegria! Mas os outros irmãos... não tiraram. E eu fiquei olhando pra eles...\n\nAí eu tive uma ideia que não foi boa. Peguei os palitinhos dos meus irmãos. Fui na máquina de escrever do papai. Sabe aquela máquina? Eu via o papai mexendo nela todos os dias. E: ASDFG, espaço, ÇLKJ... Eu ficava olhando, achando lindo.\n\nAí eu escrevi nos palitinhos igualzinho: VALE OUTRO PICOLÉ. Falsifiquei.\n\nMas aí o coração fez assim: tum... tum... Apertado. Doendo. Uma agonia grande aqui dentro. Eu sabia que tinha feito errado. Saí correndo, chorando, chorando, e contei pro papai.\n\nO papai me olhou sério. Bem sério. E falou bravo demais:\n- Filha, isso não se faz.\n\nEu chorei mais ainda. De vergonha. De arrependimento. Aí o papai respirou fundo e falou:\n- Eu vou te dar o dinheiro. Mas você vai lá no moço do picolé. Vai contar o que fez. E vai pagar o picolé pra ele.\n\nFui correndo, com o dinheirinho na mão. Cheguei morrendo de vergonha. Contei tudo. Entreguei o dinheiro. E sabe o que aconteceu?\n\nAquela agonia foi passando... passando... Foi embora do meu coração. Porque eu fiz errado, sim. Mas tentei consertar. E papai me ajudou a consertar.\n\nEu aprendi: É melhor ter o coração leve do que ter dois picolés.',
        'en': 'At home, popsicles were a Sunday thing. Dad only bought them on Sundays. Popsicles, chocolates, candies... it was a party!\n\nBut once in a while... A young man would pass by our door selling popsicles. He would ring his little bell: ding.. ding! And we would run. Then Dad would buy one for all of us. One popsicle for each.\n\nBut the popsicle had a secret: On the wooden stick, sometimes it was written: GOOD FOR ANOTHER POPSICLE!\nIt was a prize! It was great luck!\n\nOne day, my sister and I got a winning stick. What joy! But the other siblings... didn\'t get one. And I kept looking at them...\n\nThen I had an idea that was not good. I took my siblings\' sticks. I went to Dad\'s typewriter. Do you know that machine? I saw Dad typing on it every day. And: ASDFG, space, ÇLKJ... I used to watch, thinking it was beautiful.\n\nSo I wrote on the sticks exactly the same: GOOD FOR ANOTHER POPSICLE. I forged it.\n\nBut then my heart went like this: thump... thump... Heavy. Aching. A great agony inside. I knew I had done wrong. I ran out, crying, crying, and told Dad.\n\nDad looked at me seriously. Very seriously. And said very angrily:\n- Daughter, you don\'t do that.\n\nI cried even more. Out of shame. Out of regret. Then Dad took a deep breath and said:\n- I will give you the money. But you will go to the popsicle man. You will tell him what you did. And you will pay him for the popsicle.\n\nI ran there, with the little money in my hand. I arrived dying of shame. I told him everything. I handed over the money. And do you know what happened?\n\nThat agony started to pass... passing... It left my heart. Because I did wrong, yes. But I tried to fix it. And Dad helped me fix it.\n\nI learned: It is better to have a light heart than to have two popsicles.',
        'de': 'Zuhause gab es Eis am Stiel nur sonntags. Papa kaufte es nur am Sonntag. Eis am Stiel, Pralinen, Süßigkeiten... es war ein Fest!\n\nAber ab und zu... kam ein junger Mann an unserer Tür vorbei und verkaufte Eis am Stiel. Er klingelte mit seinem Glöckchen: bimmel.. bimmel! Und wir rannten los. Dann kaufte Papa für uns alle ein. Ein Eis für jeden.\n\nAber das Eis am Stiel hatte ein Geheimnis: Auf dem Holzstiel stand manchmal geschrieben: GUTSCHEIN FÜR EIN WEITERES EIS!\nEs war ein Preis! Es war großes Glück!\n\nEines Tages zogen meine Schwester und ich einen Gewinner-Stiel. Was für eine Freude! Aber die anderen Geschwister... haben keinen gezogen. Und ich sah sie immer wieder an...\n\nDann hatte ich eine Idee, die nicht gut war. Ich nahm die Stiele meiner Geschwister. Ich ging zu Papas Schreibmaschine. Kennt ihr diese Maschine? Ich sah Papa jeden Tag darauf tippen. Und: ASDFG, Leertaste, ÇLKJ... Ich schaute immer zu und fand es wunderschön.\n\nAlso schrieb ich genau dasselbe auf die Stiele: GUTSCHEIN FÜR EIN WEITERES EIS. Ich habe es gefälscht.\n\nAber dann machte mein Herz so: bumm... bumm... Schwer. Schmerzend. Eine große Qual in mir. Ich wusste, dass ich etwas falsch gemacht hatte. Ich rannte weinend, weinend hinaus und erzählte es Papa.\n\nPapa sah mich ernst an. Sehr ernst. Und sagte sehr wütend:\n- Tochter, das tut man nicht.\n\nIch weinte noch mehr. Aus Scham. Aus Reue. Dann holte Papa tief Luft und sagte:\n- Ich werde dir das Geld geben. Aber du gehst zu dem Eisverkäufer. Du wirst ihm erzählen, was du getan hast. Und du wirst ihn für das Eis bezahlen.\n\nIch rannte hin, mit dem kleinen Geld in der Hand. Ich kam an und starb fast vor Scham. Ich erzählte ihm alles. Ich übergab das Geld. Und wisst ihr, was passiert ist?\n\nDiese Qual begann zu vergehen... verging... Sie verließ mein Herz. Denn ich hatte zwar etwas falsch gemacht. Aber ich habe versucht, es in Ordnung zu bringen. Und Papa hat mir geholfen, es in Ordnung zu bringen.\n\nIch habe gelernt: Es ist besser, ein leichtes Herz zu haben, als zwei Eis am Stiel zu haben.',
      },
    ),
    Historia(
      autora: 'Yara',
      urlImagem: 'https://images.unsplash.com/photo-1559825481-12a05cc00344?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.umbrella,
      titulos: {
        'pt': 'O Guarda-Chuva Amarelinho e o Sonho Realizado',
        'en': 'The Little Yellow Umbrella and the Dream Come True',
        'de': 'Der kleine gelbe Regenschirm und der wahr gewordene Traum',
      },
      conteudos: {
        'pt': 'Quando eu era pequenininha, eu tinha um sonho. Um sonho grandão. Eu queria um guarda-chuva de verdade!\n\nMas naquela época era difícil. Difícil de comprar, difícil de ganhar. Eu só tinha um guarda-chuvinha bem pequenininho. Sabe daqueles que vem dentro da bala e de docinhos? Era só daquele tamanho. Mas eu amava o guarda-chuvinha. Amava mesmo. Porque era meu.\n\nUm dia eu contei pra minha amiga Ângela:\n- Ângela, eu queria tanto um guarda-chuva grande!\n\nA Ângela sorriu. Sorriso de amiga boa. E falou:\n- Deixa comigo! Meu pai sabe consertar tudo! Vou levar seu guarda-chuvinha pra casa. Ele vai ficar grandão pra você!\n\nAí que alegria! Eu fiquei feliz que só! Entreguei meu guarda-chuvinha pra ela.\n\nMas quando cheguei em casa... O coração fez assim: tum, tum. Apertadinho. E eu pensei:\n"E se ele quebrar? E se eu perder o meu pouquinho?"\n\nEu contei pra mamãe, com o olhinho cheio d\'água. A mamãe me abraçou com carinho e falou:\n- Filha... acho que isso não vai dar certo, não.\n\nAí eu chorei. Chorei muito. Chorei com medo de perder o que eu mais amava.\n\nA mamãe me viu tão tristinha... Que mandou minha irmã correndo buscar meu guarda-chuvinha de volta. E quando ele voltou pra minha mão... Ai que alívio! Parecia que meu coração voltou pro peito.\n\nA mamãe secou meu choro, me olhou nos olhos e fez uma promessa:\n- No Natal, você vai ganhar um guarda-chuva de verdade. Grandão e bonito. Amarelinho igual sol.\n\nE o tempo passou... Passou devagarinho. Até que chegou o Natal! E TCHARAN!\nMeu sonho se realizou! Lá estava ele. Lindo. Grandão. AMARELINHO! Igual sol de manhã.\n\nEu abri ele na sala e parecia que a casa inteira ficou mais clara.\n\nPorque às vezes a gente tem medo de perder o pouquinho... Mas a mamãe guarda um sonhão pra gente. E quando ele chega... É TCHARAN no coração.',
        'en': 'When I was very little, I had a dream. A very big dream. I wanted a real umbrella!\n\nBut in those days it was difficult. Difficult to buy, difficult to receive as a gift. I only had a very tiny little umbrella. You know the ones that come inside candies and sweets? It was only that size. But I loved the little umbrella. I really loved it. Because it was mine.\n\nOne day I told my friend Ângela:\n- Ângela, I wanted a big umbrella so much!\n\nÂngela smiled. The smile of a good friend. And she said:\n- Leave it to me! My dad knows how to fix everything! I will take your little umbrella home. It will become huge for you!\n\nOh, what joy! I was so happy! I handed my little umbrella to her.\n\nBut when I got home... My heart went like this: thump, thump. Squeezed tight. And I thought:\n"What if it breaks? What if I lose my little bit?"\n\nI told Mom, with my eyes full of tears. Mom hugged me affectionately and said:\n- Daughter... I don\'t think this is going to work.\n\nThen I cried. I cried a lot. I cried afraid of losing what I loved the most.\n\nMom saw me so sad... That she sent my sister running to get my little umbrella back. And when it returned to my hand... Oh, what a relief! It felt like my heart had returned to my chest.\n\nMom dried my tears, looked me in the eyes and made a promise:\n- On Christmas, you will get a real umbrella. Huge and beautiful. Little yellow like the sun.\n\nAnd time passed... It passed slowly. Until Christmas arrived! And TA-DA!\nMy dream came true! There it was. Beautiful. Huge. LITTLE YELLOW! Like the morning sun.\n\nI opened it in the living room and it felt like the whole house became brighter.\n\nBecause sometimes we are afraid of losing the little bit we have... But Mom is saving a huge dream for us. And when it arrives... It\'s TA-DA in the heart.',
        'de': 'Als ich sehr klein war, hatte ich einen Traum. Einen sehr großen Traum. Ich wollte einen echten Regenschirm!\n\nAber damals war das schwierig. Schwierig zu kaufen, schwierig geschenkt zu bekommen. Ich hatte nur einen klitzekleinen Regenschirm. Kennt ihr die, die in Bonbons und Süßigkeiten stecken? Er war nur so groß. Aber ich liebte den kleinen Regenschirm. Ich liebte ihn wirklich. Weil er mir gehörte.\n\nEines Tages sagte ich zu meiner Freundin Ângela:\n- Ângela, ich wünsche mir so sehr einen großen Regenschirm!\n\nÂngela lächelte. Das Lächeln einer guten Freundin. Und sie sagte:\n- Überlass das mir! Mein Papa weiß, wie man alles repariert! Ich nehme deinen kleinen Regenschirm mit nach Hause. Er wird riesig für dich werden!\n\nOh, was für eine Freude! Ich war so glücklich! Ich übergab ihr meinen kleinen Regenschirm.\n\nAber als ich nach Hause kam... machte mein Herz so: bumm, bumm. Ganz eng. Und ich dachte:\n"Was ist, wenn er kaputt geht? Was ist, wenn ich mein kleines Bisschen verliere?"\n\nIch erzählte es Mama mit tränenerfüllten Augen. Mama umarmte mich liebevoll und sagte:\n- Tochter... Ich glaube nicht, dass das funktionieren wird.\n\nDann weinte ich. Ich weinte sehr viel. Ich weinte aus Angst, das zu verlieren, was ich am meisten liebte.\n\nMama sah mich so traurig... Dass sie meine Schwester losschickte, um meinen kleinen Regenschirm zurückzuholen. Und als er in meine Hand zurückkehrte... Oh, was für eine Erleichterung! Es fühlte sich an, als wäre mein Herz in meine Brust zurückgekehrt.\n\nMama trocknete meine Tränen, sah mir in die Augen und gab mir ein Versprechen:\n- Zu Weihnachten bekommst du einen echten Regenschirm. Riesig und wunderschön. Quietschgelb wie die Sonne.\n\nUnd die Zeit verging... Sie verging langsam. Bis Weihnachten kam! Und TADA!\nMein Traum wurde wahr! Da war er. Wunderschön. Riesig. QUIETSCHGELB! Wie die Morgensonne.\n\nIch öffnete ihn im Wohnzimmer und es schien, als würde das ganze Haus heller werden.\n\nDenn manchmal haben wir Angst, das kleine Bisschen zu verlieren, das wir haben... Aber Mama bewahrt einen riesigen Traum für uns auf. Und wenn er ankommt... Macht es TADA im Herzen.',
      },
    ),

    // ==========================================
    // PARTE II - CONTADAS POR ANA
    // ==========================================
    Historia(
      autora: 'Ana',
      urlImagem: 'https://images.unsplash.com/photo-1516467508483-a7212febe31a?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.savings,
      titulos: {
        'pt': 'O Porquinho',
        'en': 'The Little Pig',
        'de': 'Das kleine Schweinchen',
      },
      conteudos: {
        'pt': 'Todos os dias, quando eu chegava da escola, mamãe fazia eu tomar banho, almoçar e dormir depois do almoço. Em dia muito quente de verão, fiz tudo como sempre.\n\nMas, como eu gostava de dormir no chão, ela havia colocado um pano sobre o chão de cimento vermelho. Deitei e adormeci.\n\nNós tínhamos um porquinho rosinha. Ele vivia andando atrás de mim. Onde eu ia, ele também ia. Naquele dia, dormi no chão... e o porquinho deitou ao meu lado. Quando acordei, ele ainda estava ali.\n\nMamãe olhou e disse:\n- Olha quem está dormindo com a Aninha...\n\nO porquinho não cresceu como os outros. Ele era diferente, o que me agradava: podia brincar com ele. Fomos criados juntos, entre os animais. Ele acabou se tornando um animal de estimação.\n\nPorque na nossa casa, bicho também era família. E amigo de cochilo, a gente não esquece nunca.',
        'en': 'Every day, when I got home from school, Mom made me take a shower, eat lunch, and sleep after lunch. On a very hot summer day, I did everything as usual.\n\nBut, since I liked to sleep on the floor, she had placed a cloth on the red cement floor. I lay down and fell asleep.\n\nWe had a little pink pig. He was always walking behind me. Wherever I went, he went too. That day, I slept on the floor... and the little pig lay down next to me. When I woke up, he was still there.\n\nMom looked and said:\n- Look who is sleeping with Aninha...\n\nThe little pig didn\'t grow like the others. He was different, which pleased me: I could play with him. We were raised together, among the animals. He eventually became a pet.\n\nBecause in our house, animals were also family. And a nap friend, we never forget.',
        'de': 'Jeden Tag, wenn ich von der Schule nach Hause kam, ließ mich Mama duschen, zu Mittag essen und nach dem Mittagessen schlafen. An einem sehr heißen Sommertag tat ich alles wie immer.\n\nDa ich aber gerne auf dem Boden schlief, hatte sie ein Tuch auf den roten Zementboden gelegt. Ich legte mich hin und schlief ein.\n\nWir hatten ein kleines rosa Schweinchen. Es lief mir immer hinterher. Wohin ich auch ging, es ging auch dorthin. An diesem Tag schlief ich auf dem Boden... und das kleine Schweinchen legte sich neben mich. Als ich aufwachte, war es immer noch da.\n\nMama sah hin und sagte:\n- Sieh mal, wer mit Aninha schläft...\n\nDas kleine Schweinchen wuchs nicht wie die anderen. Es war anders, was mir gefiel: Ich konnte mit ihm spielen. Wir sind zusammen aufgewachsen, unter den Tieren. Es wurde schließlich zu einem Haustier.\n\nDenn in unserem Haus waren Tiere auch Familie. Und einen Nickerchen-Freund vergisst man nie.',
      },
    ),
    Historia(
      autora: 'Ana',
      urlImagem: 'https://images.unsplash.com/photo-1511895426328-dc8714191300?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.directions_run,
      titulos: {
        'pt': 'Luizinho e a Vovó Brava',
        'en': 'Luizinho and the Strict Grandma',
        'de': 'Luizinho und die strenge Oma',
      },
      conteudos: {
        'pt': 'Luizinho era um menino muito levado. Vivia aprontando. Vovó, que era muito brava, ficava sempre nervosa com ele.\n\nUm certo dia, ele aprontou mais uma... e vovó ficou furiosa. Na nossa casa, havia um corrimão que levava até a casa de baixo. Quando vovó pegou uma varinha para dar uma bronca nele, Luizinho saiu correndo! Desceu pelo corrimão, ligeiro, e vovó foi atrás, tentando alcançá-lo. Mas não conseguiu.\n\nQuando ele desceu, vovó começou a xingar.\n"Menino levado! Moleque sem futuro!"\n\nE o mais engraçado era que, a cada xingamento, Luizinho respondia, rindo:\n- Bença, vó!\n\nAquilo só deixava vovó mais brava ainda!\n"Sem-vergonha!"\n- Bença, vó!\n"Safadinho."\n- Bença vó!\n\nEla não conseguia bater nele... e ele não parava de repetir: - Bença, vó!\nNo fim, vovó não conseguiu pegá-lo. E Luizinho acabou fugindo pelo portão dos fundos da casa. Só que antes de sumir, ele gritou de lá, com aquela carinha sapeca:\n- Vó, se eu sou tudo isso, a senhora também é! Sou seu neto. Ué!\n\nE saiu correndo, dando risadas. A varinha caiu da mão. E, pela primeira vez na vida, em vez de xingar... Ela riu.\n\nEntendeu? Neto levado é espelho de avó brava. E o amor de família é assim: xinga, corre, pede a benção. E no fim todo mundo ri junto.',
        'en': 'Luizinho was a very naughty boy. He was always getting into trouble. Grandma, who was very strict, was always nervous with him.\n\nOne day, he did it again... and Grandma got furious. In our house, there was a handrail that led to the lower house. When Grandma grabbed a little stick to scold him, Luizinho ran away! He slid down the handrail, quick, and Grandma went after him, trying to catch him. But she couldn\'t.\n\nWhen he got down, Grandma started scolding.\n"Naughty boy! Kid with no future!"\n\nAnd the funniest thing was that, with every scolding, Luizinho replied, laughing:\n- Bless me, Grandma!\n\nThat only made Grandma even angrier!\n"Shameless!"\n- Bless me, Grandma!\n"Little rascal."\n- Bless me, Grandma!\n\nShe couldn\'t hit him... and he wouldn\'t stop repeating: - Bless me, Grandma!\nIn the end, Grandma couldn\'t catch him. And Luizinho ended up running away through the back gate of the house. But before disappearing, he shouted from there, with that cheeky little face:\n- Grandma, if I am all that, you are too! I\'m your grandson. Duh!\n\nAnd he ran off, laughing. The stick fell from her hand. And, for the first time in her life, instead of scolding... She laughed.\n\nGot it? A naughty grandson is a reflection of a strict grandma. And family love is like this: scold, run, ask for a blessing. And in the end, everyone laughs together.',
        'de': 'Luizinho war ein sehr frecher Junge. Er stellte immer etwas an. Oma, die sehr streng war, war immer nervös wegen ihm.\n\nEines Tages stellte er wieder etwas an... und Oma wurde wütend. In unserem Haus gab es ein Treppengeländer, das zum unteren Haus führte. Als Oma einen kleinen Stock nahm, um ihn zu schimpfen, rannte Luizinho weg! Er rutschte flink das Geländer hinunter, und Oma rannte hinterher und versuchte, ihn zu fangen. Aber sie schaffte es nicht.\n\nAls er unten ankam, fing Oma an zu schimpfen.\n"Frecher Junge! Bengel ohne Zukunft!"\n\nUnd das Lustigste war, dass Luizinho auf jedes Schimpfwort lachend antwortete:\n- Segne mich, Oma!\n\nDas machte Oma nur noch wütender!\n"Schamloser!"\n- Segne mich, Oma!\n"Kleiner Schlingel."\n- Segne mich, Oma!\n\nSie konnte ihn nicht schlagen... und er hörte nicht auf zu wiederholen: - Segne mich, Oma!\nAm Ende konnte Oma ihn nicht fangen. Und Luizinho rannte schließlich durch das hintere Tor des Hauses davon. Aber bevor er verschwand, rief er von dort mit seinem frechen Gesichtchen:\n- Oma, wenn ich all das bin, bist du es auch! Ich bin dein Enkel. Tja!\n\nUnd er rannte lachend davon. Der Stock fiel ihr aus der Hand. Und zum ersten Mal in ihrem Leben, anstatt zu schimpfen... lachte sie.\n\nVersteht ihr? Ein frecher Enkel ist das Spiegelbild einer strengen Oma. Und Familienliebe ist so: schimpfen, rennen, um den Segen bitten. Und am Ende lachen alle zusammen.',
      },
    ),
    Historia(
      autora: 'Ana',
      urlImagem: 'https://images.unsplash.com/photo-1519689680058-324335c77eba?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.child_care,
      titulos: {
        'pt': 'O Boneco que Virou Irmão',
        'en': 'The Doll that Became a Brother',
        'de': 'Die Puppe, die zum Bruder wurde',
      },
      conteudos: {
        'pt': 'Um dia, mamãe disse:\n- Vou sair... e volto com um boneco novo!\n\nNós acreditamos! Ficamos esperando... Com saudade... E até choramos. Papi tentou ajudar. Deu balas e pirulitos, tentando nos acalentar. Ficamos mais calmas, mas acabamos dormindo meladas de doce.\n\nA vovó levou um susto quando viu a gente assim:\n- Meu Deus! Vão tomar banho agora!!\n\nEu e Carminha nos juntamos, aguardando a chegada do boneco. Meus Deus!!! Quanta ansiedade!! Falamos uma para outra:\n- Será que já está na hora de mamãe chegar? Como será esse boneco novo?\n\nAté que vimos:\nOba! Mamãe chegou!\n- Será que trouxe nosso boneco?\n\nNossos coraçõezinhos batiam. No começo era só tum-tum, tum-tum... E de repente ficou tum...tum...tum...tum...tum...tum! Quanta alegria! Agora temos mais um boneco.\n\nMamãe trouxe um presente enroladinho. Abriu devagar... Era um boneco! Tomei o boneco das mãos da mamãe e sai correndo com ele no colo... Mas tropecei.\n\nTum!\nQue susto! Mas deu tudo certo. O boneco na verdade, era meu irmãozinho Lúcio. Graças ao Papi do Céu, não aconteceu nada com ele.\n\nE daquele dia em diante, a gente entendeu: Os melhores presentes não vêm da loja. Vêm enroladinhos, chorando... E vira irmão pra vida inteira.',
        'en': 'One day, Mom said:\n- I\'m going out... and I\'ll be back with a new doll!\n\nWe believed her! We waited... Missing her... And we even cried. Daddy tried to help. He gave us candies and lollipops, trying to comfort us. We calmed down, but ended up falling asleep sticky with sweets.\n\nGrandma got a scare when she saw us like that:\n- My God! Go take a bath right now!!\n\nCarminha and I got together, waiting for the doll to arrive. My God!!! So much anxiety!! We said to each other:\n- Is it time for Mom to arrive yet? What will this new doll be like?\n\nUntil we saw:\nYay! Mom arrived!\n- Did she bring our doll?\n\nOur little hearts were beating. At first it was just thump-thump, thump-thump... And suddenly it went thump...thump...thump...thump...thump...thump! So much joy! Now we have one more doll.\n\nMom brought a little bundled up gift. She opened it slowly... It was a doll! I took the doll from Mom\'s hands and ran with him in my arms... But I tripped.\n\nThump!\nWhat a scare! But everything was fine. The doll, actually, was my little brother Lúcio. Thank God, nothing happened to him.\n\nAnd from that day on, we understood: The best gifts don\'t come from the store. They come bundled up, crying... And become a brother for a lifetime.',
        'de': 'Eines Tages sagte Mama:\n- Ich gehe raus... und komme mit einer neuen Puppe zurück!\n\nWir haben es geglaubt! Wir warteten... Wir vermissten sie... Und wir weinten sogar. Papa versuchte zu helfen. Er gab uns Bonbons und Lutscher und versuchte, uns zu trösten. Wir beruhigten uns, schliefen aber klebrig von Süßigkeiten ein.\n\nOma bekam einen Schreck, als sie uns so sah:\n- Mein Gott! Geht sofort baden!!\n\nCarminha und ich setzten uns zusammen und warteten auf die Ankunft der Puppe. Mein Gott!!! So viel Aufregung!! Wir sagten zueinander:\n- Ist es schon Zeit für Mamas Ankunft? Wie wird diese neue Puppe sein?\n\nBis wir sahen:\nHurra! Mama ist da!\n- Hat sie unsere Puppe mitgebracht?\n\nUnsere kleinen Herzen schlugen. Zuerst machte es nur bumm-bumm, bumm-bumm... Und plötzlich machte es bumm...bumm...bumm...bumm...bumm...bumm! So viel Freude! Jetzt haben wir noch eine Puppe.\n\nMama brachte ein kleines eingewickeltes Geschenk mit. Sie öffnete es langsam... Es war eine Puppe! Ich nahm Mama die Puppe aus den Händen und rannte mit ihr auf dem Arm los... Aber ich stolperte.\n\nBumm!\nWas für ein Schreck! Aber alles ging gut. Die Puppe war eigentlich mein kleiner Bruder Lúcio. Gott sei Dank ist ihm nichts passiert.\n\nUnd von diesem Tag an haben wir verstanden: Die besten Geschenke kommen nicht aus dem Laden. Sie kommen eingewickelt, weinend... Und werden zu einem Bruder fürs Leben.',
      },
    ),
    Historia(
      autora: 'Ana',
      urlImagem: 'https://images.unsplash.com/photo-1627308595229-7830f5c92811?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.fastfood,
      titulos: {
        'pt': 'Salsicha Escondida da Semana Santa',
        'en': 'The Hidden Sausage of Holy Week',
        'de': 'Das versteckte Würstchen der Karwoche',
      },
      conteudos: {
        'pt': 'Na semana Santa, lá em casa, tinha regras. A mamãe falava bem séria:\n- Filhos, essa semana é de respeito. Não pode comer carne.\n\nEu era pequena, mas entendia: Semana Santa era tempo quentinho. Tempo de pensar. Tempo de obedecer.\n\nMas naquele ano... A mamãe foi ao Rio de Janeiro. Trouxe de lá uma coisa diferente e colocou na geladeira. Uma coisa compridinha, rosadinha... SALSICHA!\n\nMeu olhos ficaram grandão e dos meus irmãos também. A barriga fez: gruuu. E a cabeça começou a pensar...\n\nMinha irmã Yara também teve a mesma sensação. E comentou comigo, com Carminha e com o Luizinho:\n"Ué... salsicha é carne, né? Não tem osso. Não é bife. É só... salsicha."\n\nMas veio o medo: "E se for pecado? E se eu comer e a mamãe descobrir?"\n\nMinha irmã Yara falou com todos nós:\n"Vamos comer? Se eu pecar... não vou pecar sozinha".\n\nChamou eu, Luizinho e Carminha e falou baixinho:\n"Psiu! Fiquem quietinhos embaixo da mesa, tá? Eu vou pegar e vou dando pra vocês."\n\nNós fizemos que sim com a cabeça. E nos escondemos igual gatinhos. Aí ela foi na ponta do pé até a geladeira. Aquela geladeira barrigudinha, amarelinha, antiga... Abriu devagarinho... Creeec. Pegou as salsichas e voltou correndo.\n\nFoi dando um pedacinho para cada um, embaixo da mesa. Nhac pra um, nhac para outro e nhac pra ela. Ela falou de boca cheia:\n- Se eu pecar, vocês pecam também comigo, tá?\n\nQue delícia! Foi a melhor salsicha que comi até hoje! Sabor de infância.\n\nA gente achava que estávamos espertos. Achamos que a salsicha não contava. Achávamos que se dividisse, o pecado ficaria menor.\n\nHoje eu dou risada. Risada gostosa de quem já cresceu. Porque no fim... A mamãe descobriu, claro. Mas não brigou. Só olhou pra gente, balançou a cabeça... E riu também.\n\nEu e meus irmãos aprendemos duas coisas:\nPrimeira: salsicha é carne sim.\nSegundo: dividir com os irmãos deixa tudo mais gostoso. Até travessura. Até medo. Até perdão.',
        'en': 'Holy Week at our house had rules. Mom would say very seriously:\n- Children, this week is about respect. We cannot eat meat.\n\nI was little, but I understood: Holy Week was a cozy time. A time to reflect. A time to obey.\n\nBut that year... Mom went to Rio de Janeiro. She brought back something different and put it in the fridge. A long, pinkish thing... SAUSAGE!\n\nMy eyes got huge and my siblings\' did too. Our bellies went: grrr. And our heads started to think...\n\nMy sister Yara had the same feeling. And she commented to me, Carminha and Luizinho:\n"Well... sausage is meat, right? It has no bones. It\'s not steak. It\'s just... sausage."\n\nBut then came the fear: "What if it\'s a sin? What if I eat it and Mom finds out?"\n\nMy sister Yara said to all of us:\n"Let\'s eat it? If I sin... I won\'t sin alone".\n\nShe called me, Luizinho and Carminha and whispered:\n"Shh! Stay quiet under the table, okay? I\'ll get it and give it to you."\n\nWe nodded our heads. And hid like little cats. Then she tiptoed to the fridge. That chubby, yellowish, old fridge... She opened it slowly... Creeak. Grabbed the sausages and came running back.\n\nShe gave a little piece to each of us, under the table. Chomp for one, chomp for another, and chomp for her. She said with her mouth full:\n- If I sin, you sin with me too, okay?\n\nHow delicious! It was the best sausage I\'ve eaten to this day! The taste of childhood.\n\nWe thought we were smart. We thought the sausage didn\'t count. We thought that if we shared, the sin would be smaller.\n\nToday I laugh. A good laugh of someone who has grown up. Because in the end... Mom found out, of course. But she didn\'t scold us. She just looked at us, shook her head... And laughed too.\n\nMy siblings and I learned two things:\nFirst: sausage is indeed meat.\nSecond: sharing with siblings makes everything tastier. Even mischief. Even fear. Even forgiveness.',
        'de': 'Die Karwoche bei uns zu Hause hatte Regeln. Mama sagte sehr ernst:\n- Kinder, diese Woche ist eine Zeit des Respekts. Wir dürfen kein Fleisch essen.\n\nIch war klein, aber ich verstand: Die Karwoche war eine gemütliche Zeit. Eine Zeit zum Nachdenken. Eine Zeit zum Gehorchen.\n\nAber in jenem Jahr... fuhr Mama nach Rio de Janeiro. Sie brachte etwas anderes mit und legte es in den Kühlschrank. Ein langes, rosafarbenes Ding... WÜRSTCHEN!\n\nMeine Augen wurden riesig und die meiner Geschwister auch. Unsere Bäuche machten: grrr. Und unsere Köpfe begannen nachzudenken...\n\nMeine Schwester Yara hatte das gleiche Gefühl. Und sie sagte zu mir, Carminha und Luizinho:\n"Naja... Würstchen ist Fleisch, oder? Es hat keine Knochen. Es ist kein Steak. Es ist nur... Würstchen."\n\nAber dann kam die Angst: "Was ist, wenn es eine Sünde ist? Was ist, wenn ich es esse und Mama es herausfindet?"\n\nMeine Schwester Yara sagte zu uns allen:\n"Wollen wir es essen? Wenn ich sündige... werde ich nicht alleine sündigen."\n\nSie rief mich, Luizinho und Carminha und flüsterte:\n"Pst! Bleibt leise unter dem Tisch, okay? Ich hole es und gebe es euch."\n\nWir nickten mit den Köpfen. Und versteckten uns wie kleine Katzen. Dann schlich sie auf Zehenspitzen zum Kühlschrank. Dieser mollige, gelbliche, alte Kühlschrank... Sie öffnete ihn langsam... Knarr. Schnappte sich die Würstchen und kam zurückgerannt.\n\nSie gab jedem von uns ein kleines Stück, unter dem Tisch. Mampf für den einen, Mampf für den anderen und Mampf für sie. Sie sagte mit vollem Mund:\n- Wenn ich sündige, sündigt ihr auch mit mir, okay?\n\nWie lecker! Es war das beste Würstchen, das ich bis heute gegessen habe! Der Geschmack der Kindheit.\n\nWir dachten, wir wären schlau. Wir dachten, das Würstchen zählt nicht. Wir dachten, wenn wir es teilen, wäre die Sünde kleiner.\n\nHeute lache ich. Ein gutes Lachen von jemandem, der erwachsen ist. Denn am Ende... hat Mama es natürlich herausgefunden. Aber sie hat nicht mit uns geschimpft. Sie sah uns nur an, schüttelte den Kopf... Und lachte auch.\n\nMeine Geschwister und ich haben zwei Dinge gelernt:\nErstens: Würstchen ist tatsächlich Fleisch.\nZweitens: Das Teilen mit Geschwistern macht alles schmackhafter. Sogar Unfug. Sogar Angst. Sogar Vergebung.',
      },
    ),

    // ==========================================
    // PARTE III - CONTADAS POR CARMEM
    // ==========================================
    Historia(
      autora: 'Carmem',
      urlImagem: 'https://images.unsplash.com/photo-1507608616759-54f48f0af0ee?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.bathtub,
      titulos: {
        'pt': 'O Dia em que Todos Caíram na Bacia',
        'en': 'The Day Everyone Fell into the Basin',
        'de': 'Der Tag, an dem alle ins Becken fielen',
      },
      conteudos: {
        'pt': 'Eu era muito pequena ainda e tinha mania de ficar com os braços bem abertos, esticados de um lado a outro. De repente, começou uma gritaria danada!\n\nCORRE! CORRE!\n\nTodos os meus irmãos estavam com os olhos arregalados de desespero, correndo para todo lado e subindo em cima das camas, da mesa da copa... uma bagunça só! Sem entender nada, eu vi minha irmã Vera vir correndo, me pegar no colo e partir para o banheiro.\n\nLá dentro estava a Vovó dando banho no Luizinho numa bacia enorme de alumínio. Mas na correria e no desespero todos buscavam proteção, uns em cima da cama, outros em cima da mesa e Vera comigo no colo correu para o banheiro.\n\nNeste momento aconteceu o maior pau d\'água. A vovó, a Vera e eu... caímos na bacia onde estava o Luizinho e por acréscimo a carneirinha!\n\nT-C-H-B-U-M!!!\n\nQue cena mais engraçada! Todo mundo junto e molhado com a carneirinha que causou o desespero e a confusão. Até hoje, quando eu lembro disso dou muitas risadas! É um episódio hilário que marcou a minha infância.\n\nE quando conto para as pessoas, arranco risadas. Porque na nossa casa, até banho de bacia vira festa. E a carneirinha assustada... vira história para a vida inteira!',
        'en': 'I was still very little and had a habit of keeping my arms wide open, stretched from side to side. Suddenly, a huge yelling started!\n\nRUN! RUN!\n\nAll my siblings had their eyes wide open in despair, running everywhere and climbing on top of the beds, the dining room table... what a mess! Without understanding anything, I saw my sister Vera come running, pick me up in her arms, and head for the bathroom.\n\nInside was Grandma giving Luizinho a bath in a huge aluminum basin. But in the rush and despair, everyone was looking for protection, some on the bed, others on the table, and Vera, with me in her arms, ran to the bathroom.\n\nAt this moment, the biggest splash happened. Grandma, Vera, and I... fell into the basin where Luizinho was, and additionally, the little sheep!\n\nS-P-L-A-S-H!!!\n\nWhat a funny scene! Everyone together and wet with the little sheep that caused the despair and confusion. To this day, when I remember this, I laugh a lot! It\'s a hilarious episode that marked my childhood.\n\nAnd when I tell it to people, I get laughs. Because in our house, even a basin bath turns into a party. And the scared little sheep... becomes a story for a lifetime!',
        'de': 'Ich war noch sehr klein und hatte die Angewohnheit, meine Arme weit geöffnet zu halten, von einer Seite zur anderen gestreckt. Plötzlich begann ein riesiges Geschrei!\n\nLAUFT! LAUFT!\n\nAlle meine Geschwister rissen in Verzweiflung die Augen weit auf, rannten überall hin und kletterten auf die Betten, den Esstisch... was für ein Durcheinander! Ohne etwas zu verstehen, sah ich meine Schwester Vera angerannt kommen, mich auf den Arm nehmen und ins Badezimmer gehen.\n\nDrinnen war Oma und badete Luizinho in einer riesigen Aluminiumwanne. Aber in der Eile und Verzweiflung suchten alle Schutz, einige auf dem Bett, andere auf dem Tisch, und Vera rannte mit mir auf dem Arm ins Badezimmer.\n\nIn diesem Moment passierte der größte Platscher. Oma, Vera und ich... fielen in die Wanne, in der Luizinho war, und zusätzlich das kleine Schaf!\n\nP-L-A-T-S-C-H!!!\n\nWas für eine lustige Szene! Alle zusammen und nass mit dem kleinen Schaf, das die Verzweiflung und Verwirrung verursacht hatte. Bis heute, wenn ich mich daran erinnere, lache ich sehr! Es ist eine urkomische Episode, die meine Kindheit geprägt hat.\n\nUnd wenn ich sie den Leuten erzähle, bringe ich sie zum Lachen. Denn in unserem Haus wird sogar ein Wannenbad zu einer Party. Und das verängstigte kleine Schaf... wird zu einer Geschichte fürs Leben!',
      },
    ),
    Historia(
      autora: 'Carmem',
      urlImagem: 'https://images.unsplash.com/photo-1558981359-219d6364c9c8?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.face,
      titulos: {
        'pt': 'A Boneca Bláblá e a Menina dos Cabelos Longos',
        'en': 'The Bláblá Doll and the Girl with Long Hair',
        'de': 'Die Bláblá-Puppe und das Mädchen mit den langen Haaren',
      },
      conteudos: {
        'pt': 'Eu era uma menina loira com cabelos compridos que chegavam até a cintura. Vivia no meu mundinho particular, e as minhas bonecas eram tudo para mim. Com elas eu sonhava, brincava e era muito feliz.\n\nMas tinha uma coisa que eu odiava: A minha irmã Ana queria sempre pentear os meus cabelos, e eu não gostava nada disso.\n\nPara me irritar e me fazer raiva, ela batia nas minhas bonecas. Eu chorava muito, doía no meu coração! Parecia que estavam batendo em mim. E para piorar, o Luizinho ainda ajudava ela, batendo também só para me ver chorar!\n- Ai, como isso doía muito.\n\nQuando atingi os meus 6 anos, ganhei a boneca BláBlá!\nQue emoção!!! Chorei muito de tanta alegria e satisfação.\n\nQue hoje comparo à emoção que senti quando ganhei o meu filho Alan. É imensurável, inexplicável, de prazer, felicidade, gratidão e muita surpresa.',
        'en': 'I was a blonde girl with long hair that reached my waist. I lived in my own private little world, and my dolls were everything to me. With them, I dreamed, played, and was very happy.\n\nBut there was one thing I hated: My sister Ana always wanted to comb my hair, and I didn\'t like that at all.\n\nTo irritate me and make me angry, she would hit my dolls. I cried a lot, it hurt my heart! It felt like they were hitting me. And to make matters worse, Luizinho would even help her, hitting them too just to see me cry!\n- Oh, how that hurt a lot.\n\nWhen I turned 6, I got the BláBlá doll!\nWhat an emotion!!! I cried a lot from so much joy and satisfaction.\n\nWhich today I compare to the emotion I felt when I had my son Alan. It is immeasurable, inexplicable, of pleasure, happiness, gratitude, and much surprise.',
        'de': 'Ich war ein blondes Mädchen mit langen Haaren, die mir bis zur Taille reichten. Ich lebte in meiner eigenen kleinen Privatwelt, und meine Puppen waren alles für mich. Mit ihnen träumte ich, spielte ich und war sehr glücklich.\n\nAber es gab eine Sache, die ich hasste: Meine Schwester Ana wollte mir immer die Haare kämmen, und das mochte ich überhaupt nicht.\n\nUm mich zu ärgern und wütend zu machen, schlug sie meine Puppen. Ich weinte sehr, es tat meinem Herzen weh! Es fühlte sich an, als würden sie mich schlagen. Und zu allem Übel half Luizinho ihr auch noch und schlug sie ebenfalls, nur um mich weinen zu sehen!\n- Oh, wie sehr das weh tat.\n\nAls ich 6 Jahre alt wurde, bekam ich die BláBlá-Puppe!\nWas für eine Emotion!!! Ich weinte sehr vor lauter Freude und Zufriedenheit.\n\nWas ich heute mit der Emotion vergleiche, die ich fühlte, als ich meinen Sohn Alan bekam. Es ist unermesslich, unerklärlich, voller Freude, Glück, Dankbarkeit und großer Überraschung.',
      },
    ),
    Historia(
      autora: 'Carmem',
      urlImagem: 'https://images.unsplash.com/photo-1504280633854-5db951e70e30?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.soup_kitchen,
      titulos: {
        'pt': 'O Fogão a Lenha da Mamãe',
        'en': 'Mom\'s Wood-Burning Stove',
        'de': 'Mamas Holzofen',
      },
      conteudos: {
        'pt': 'Nós morávamos no Sítio São Luiz Gonzaga. E nesse sítio tinha um fogão a lenha.\n\nMamãe fazia umas comidas muito gostosas. Todo mundo adorava. Os filhos eram apaixonados pela comida da mamãe. Mamãe com um monte de filho, né? Os sete filhos.\n\nAí, quando estava chegando a hora do almoço, que estava todo mundo em casa, rodeavam o fogão, esperando a comida ficar pronta. E nisso, todo mundo, pegava tampas de panela, batia e cantava: BLÉM BLÉM BLÃO! TRÉIM! BLÉM BLÉM BLÃO! Era uma alegria, era uma festa. Ia chegar o almoço! Mas o melhor era que estava todo mundo junto, perto da mamãe.\n\nE mamãe ficava olhando aquilo tudo. E não brigava, não. Ela até gostava, porque estava todo mundo juntinho dela, esperando o almoço. Era um momento de muita alegria pra todos nós.\n\nTodo mundo cantando, festejando... e quando a mamãe colocava a comida sobre a mesa, nossa... era uma gritaria só:\n- A comida chegou, a comida chegou! Oba, chegou a comida.\n\nEra assim a nossa vida quando criança. A diversão estava ali. A gente se divertia perto da mamãe. Fazia as artes também né? Mas tínhamos aqueles momentos de ficar perto dela ali, no fogão. Momentos de reunião dos filhos junto a ela.\n\nNão posso deixar de citar que o tempero dela era muito gostoso. Quem sentia o cheiro ao passar perto da minha casa quando ela estava cozinhando, falava assim:\n- Eh, Dona Juju, me dá um pouquinho de farinha pra comer com esse cheiro.\n\nAté hoje, eu falo que parece que estou sentindo o cheiro e o sabor daquela comidinha simples e gostosa feita com tanto amor. Porque na casa, o fogão a lenha não era só para fazer comida. Era para reunir, para cantar, para esperar junto.\n\nOh!! Que saudades que tenho do tempo que só volta em nossa lembrança.',
        'en': 'We lived at the São Luiz Gonzaga Farm. And on this farm, there was a wood-burning stove.\n\nMom cooked very delicious food. Everyone loved it. The children were in love with Mom\'s food. Mom with a lot of kids, right? The seven children.\n\nSo, when lunchtime was approaching, and everyone was home, they gathered around the stove, waiting for the food to be ready. And in this, everyone would grab pot lids, bang them and sing: CLANG CLANG CLANG! CLING! CLANG CLANG CLANG! It was a joy, it was a party. Lunch was about to arrive! But the best part was that everyone was together, close to Mom.\n\nAnd Mom would watch it all. And she didn\'t scold us, no. She even liked it, because everyone was close to her, waiting for lunch. It was a moment of great joy for all of us.\n\nEveryone singing, celebrating... and when Mom put the food on the table, wow... it was just shouting:\n- The food is here, the food is here! Yay, the food is here.\n\nThat\'s how our life was as children. The fun was there. We had fun close to Mom. We did mischief too, right? But we had those moments of being close to her there, at the stove. Moments of gathering the children with her.\n\nI can\'t help but mention that her seasoning was very delicious. Whoever smelled it when passing near my house when she was cooking, would say:\n- Hey, Dona Juju, give me a little bit of flour to eat with this smell.\n\nTo this day, I say that it feels like I\'m smelling and tasting that simple and delicious food made with so much love. Because in the house, the wood-burning stove was not just for cooking food. It was to gather, to sing, to wait together.\n\nOh!! How I miss the time that only returns in our memories.',
        'de': 'Wir lebten auf der Farm São Luiz Gonzaga. Und auf dieser Farm gab es einen Holzofen.\n\nMama kochte sehr leckeres Essen. Jeder liebte es. Die Kinder waren verliebt in Mamas Essen. Mama mit einem Haufen Kinder, nicht wahr? Die sieben Kinder.\n\nAlso, wenn die Mittagszeit nahte und alle zu Hause waren, versammelten sie sich um den Ofen und warteten darauf, dass das Essen fertig wurde. Und dabei schnappte sich jeder Topfdeckel, schlug darauf und sang: KLANG KLANG KLANG! KLING! KLANG KLANG KLANG! Es war eine Freude, es war ein Fest. Das Mittagessen war gleich da! Aber das Beste war, dass alle zusammen waren, in der Nähe von Mama.\n\nUnd Mama schaute sich das alles an. Und sie schimpfte nicht mit uns, nein. Sie mochte es sogar, weil alle nah bei ihr waren und auf das Mittagessen warteten. Es war ein Moment großer Freude für uns alle.\n\nAlle sangen, feierten... und wenn Mama das Essen auf den Tisch stellte, wow... gab es nur noch Geschrei:\n- Das Essen ist da, das Essen ist da! Hurra, das Essen ist da.\n\nSo war unser Leben als Kinder. Der Spaß war da. Wir hatten Spaß in der Nähe von Mama. Wir haben auch Unfug gemacht, nicht wahr? Aber wir hatten diese Momente, in denen wir ihr nah waren, dort am Ofen. Momente, in denen die Kinder bei ihr versammelt waren.\n\nIch muss unbedingt erwähnen, dass ihre Würzung sehr lecker war. Wer es roch, wenn er an unserem Haus vorbeiging, während sie kochte, sagte:\n- Hey, Dona Juju, gib mir ein bisschen Mehl, um es mit diesem Geruch zu essen.\n\nBis heute sage ich, dass es sich anfühlt, als würde ich dieses einfache und leckere Essen, das mit so viel Liebe gemacht wurde, riechen und schmecken. Denn im Haus war der Holzofen nicht nur zum Kochen da. Er war dazu da, sich zu versammeln, zu singen, gemeinsam zu warten.\n\nOh!! Wie sehr vermisse ich die Zeit, die nur in unseren Erinnerungen zurückkehrt.',
      },
    ),
    Historia(
      autora: 'Carmem',
      urlImagem: 'https://images.unsplash.com/photo-1516594870020-f16ce616238b?auto=format&fit=crop&w=800&q=80',
      iconeNativo: Icons.construction,
      titulos: {
        'pt': 'As Latinhas de Pedrinhas',
        'en': 'The Little Cans of Stones',
        'de': 'Die kleinen Steindosen',
      },
      conteudos: {
        'pt': 'Lá em casa, doce e picolé não eram todo dia. A gente já sabia: só ganhava no final de semana. E isso deixaria tudo mais gostoso, mais esperado.\n\nAté que um dia, papai teve uma ideia diferente. Chamou todo mundo na varanda e anunciou:\n- Se vocês quiserem ganhar um dinheirinho... vamos trabalhar juntos!\n\nEle estava construindo a nossa casa. Precisava de brita, e brita se fazia de pedrinhas. Nos deu uma marretinha, cada um recebeu a sua.\n- Cada latinha cheia vale um dinheirinho.\n- Quero ver sua lata!\n- A minha tem mais!\n- Não tem nada!\n\nNa verdade, a gente mais brincava do que trabalhava. Luizinho era imbatível. Rápido, esperto, enchia a lata dele direitinho, sem fazer sujeira. Já nós, meninas... não tínhamos muita habilidade com a marretinha. Nossas latinhas viviam pela metade.\n\nTeve vez que a gente até ajudou a encher a latinha DELE. E no fim da tarde? Ele sempre tinha dinheiro pro picolé. E nós ficávamos só olhando, com água na boca e riso no rosto.\n\nMas o picolé nunca foi o mais importante. O importante era estar todo mundo junto, perto do papai. Era a risada solta no meio da poeira, era aprender que mãozinhas pequenas também constroem. Era descobrir que, com esforço e união, a gente levanta parede dentro e fora da gente.\n\nE no outro dia, antes do sol esquentar, lá estávamos nós.\n- Pai... quando a gente vai quebrar pedra outra vez?',
        'en': 'At home, sweets and popsicles weren\'t every day. We already knew: we only got them on the weekend. And that made everything tastier, more anticipated.\n\nUntil one day, Dad had a different idea. He called everyone to the porch and announced:\n- If you want to earn some little money... let\'s work together!\n\nHe was building our house. He needed crushed stone, and crushed stone was made from little stones. He gave us a little sledgehammer, each received their own.\n- Each full little can is worth a little money.\n- I want to see your can!\n- Mine has more!\n- It has nothing!\n\nActually, we played more than we worked. Luizinho was unbeatable. Fast, smart, he filled his can perfectly, without making a mess. But us girls... we didn\'t have much skill with the little sledgehammer. Our cans were always half full.\n\nThere was a time we even helped fill HIS can. And at the end of the afternoon? He always had money for the popsicle. And we just watched, mouths watering and smiles on our faces.\n\nBut the popsicle was never the most important thing. The important thing was being all together, close to Dad. It was the loose laughter in the middle of the dust, it was learning that small hands also build. It was discovering that, with effort and unity, we build walls inside and outside of us.\n\nAnd the next day, before the sun got hot, there we were.\n- Dad... when are we going to break stones again?',
        'de': 'Zuhause gab es Süßigkeiten und Eis am Stiel nicht jeden Tag. Wir wussten es bereits: Wir bekamen sie nur am Wochenende. Und das machte alles schmackhafter, erwartungsvoller.\n\nBis Papa eines Tages eine andere Idee hatte. Er rief alle auf die Veranda und verkündete:\n- Wenn ihr ein bisschen Geld verdienen wollt... lasst uns zusammen arbeiten!\n\nEr baute unser Haus. Er brauchte Schotter, und Schotter wurde aus kleinen Steinen hergestellt. Er gab uns einen kleinen Vorschlaghammer, jeder bekam seinen eigenen.\n- Jede volle kleine Dose ist ein bisschen Geld wert.\n- Ich will deine Dose sehen!\n- Meine hat mehr!\n- Die hat gar nichts!\n\nEigentlich haben wir mehr gespielt als gearbeitet. Luizinho war unschlagbar. Schnell, klug, füllte er seine Dose perfekt, ohne ein Chaos anzurichten. Aber wir Mädchen... wir hatten nicht viel Geschick mit dem kleinen Vorschlaghammer. Unsere Dosen waren immer nur halb voll.\n\nEs gab eine Zeit, da haben wir sogar geholfen, SEINE Dose zu füllen. Und am Ende des Nachmittags? Er hatte immer Geld für das Eis am Stiel. Und wir schauten nur zu, mit wässrigem Mund und einem Lächeln im Gesicht.\n\nAber das Eis am Stiel war nie das Wichtigste. Das Wichtigste war, alle zusammen zu sein, in der Nähe von Papa. Es war das unbeschwerte Lachen mitten im Staub, es war die Erkenntnis, dass auch kleine Hände bauen. Es war die Entdeckung, dass wir mit Anstrengung und Zusammenhalt Mauern in uns und außerhalb von uns errichten.\n\nUnd am nächsten Tag, bevor die Sonne heiß wurde, waren wir da.\n- Papa... wann werden wir wieder Steine klopfen?',
      },
    ),
  ];
}

// 3. Estrutura do App (Ponto de entrada)
class LivroHistoriasApp extends StatelessWidget {
  const LivroHistoriasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Livro de Histórias',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MenuPrincipal(),
    );
  }
}

// 4. Menu para escolher de qual autora é a história
class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    final historias = BancoDeHistorias.todasAsHistorias;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu de Histórias'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: historias.length,
        itemBuilder: (context, index) {
          final historia = historias[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(historia.iconeNativo, color: Colors.white),
              ),
              title: Text(historia.getTitulo('pt'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Text('Contada por: ${historia.autora}', style: const TextStyle(fontSize: 14)),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaHistoria(historia: historia),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Variável global de idioma
final ValueNotifier<String> idiomaAtual = ValueNotifier<String>('pt');

// 5. Tela Genérica da História com Botões de Idioma Integrados
class TelaHistoria extends StatefulWidget {
  final Historia historia;

  const TelaHistoria({super.key, required this.historia});

  @override
  State<TelaHistoria> createState() => _TelaHistoriaState();
}

class _TelaHistoriaState extends State<TelaHistoria> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isFalando = false;

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _falar(String texto, String idioma) async {
    String ttsLang = 'pt-BR';
    if (idioma == 'en') ttsLang = 'en-US';
    if (idioma == 'de') ttsLang = 'de-DE';

    await _flutterTts.setLanguage(ttsLang);
    await _flutterTts.setSpeechRate(0.45); // Um pouco mais lento para ser amigável às crianças

    if (mounted) {
      setState(() {
        _isFalando = true;
      });
    }

    await _flutterTts.speak(texto);

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _isFalando = false;
        });
      }
    });
  }

  Future<void> _parar() async {
    await _flutterTts.stop();
    if (mounted) {
      setState(() {
        _isFalando = false;
      });
    }
  }

  void _mudarIdioma(String novoIdioma) {
    if (idiomaAtual.value != novoIdioma) {
      _parar();
      idiomaAtual.value = novoIdioma;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: idiomaAtual,
      builder: (context, idioma, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Leitura'),
            backgroundColor: Colors.blueAccent,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Container da Imagem com fallback para Ícone Nativo
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      widget.historia.urlImagem,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                (loadingProgress.expectedTotalBytes ?? 1)
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(widget.historia.iconeNativo, size: 80, color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Título da História Dinâmico
                Text(
                  widget.historia.getTitulo(idioma),
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // Seletor de Idioma
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: ToggleButtons(
                    borderRadius: BorderRadius.circular(30),
                    borderColor: Colors.transparent,
                    selectedBorderColor: Colors.transparent,
                    fillColor: Colors.blueAccent,
                    selectedColor: Colors.white,
                    color: Colors.blueGrey,
                    constraints: const BoxConstraints(minHeight: 40, minWidth: 80),
                    isSelected: [
                      idioma == 'pt',
                      idioma == 'en',
                      idioma == 'de',
                    ],
                    onPressed: (int index) {
                      if (index == 0) _mudarIdioma('pt');
                      if (index == 1) _mudarIdioma('en');
                      if (index == 2) _mudarIdioma('de');
                    },
                    children: const [
                      Text('Português', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('English', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Deutsch', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Texto da História
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue[100]!),
                  ),
                  child: Text(
                    widget.historia.getConteudo(idioma),
                    style: const TextStyle(fontSize: 18, height: 1.6, color: Colors.black87),
                    textAlign: TextAlign.justify,
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),

          // Botão de Voz Flutuante
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              if (_isFalando) {
                _parar();
              } else {
                _falar(widget.historia.getConteudo(idioma), idioma);
              }
            },
            backgroundColor: _isFalando ? Colors.redAccent : Colors.blueAccent,
            icon: Icon(_isFalando ? Icons.stop : Icons.record_voice_over, color: Colors.white),
            label: Text(_isFalando ? 'Parar Leitura' : 'Ouvir História', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        );
      },
    );
  }
}