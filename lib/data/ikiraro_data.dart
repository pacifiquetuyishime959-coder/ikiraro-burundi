class IntergenTopic {
  final String id;
  final String titleFr;
  final String titleRn;
  final String questionFr;
  final String questionRn;
  final int reactions;

  const IntergenTopic({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.questionFr,
    required this.questionRn,
    required this.reactions,
  });
}

class KnowledgeExchange {
  final String id;
  final String direction; // ELDER_TO_YOUTH ou YOUTH_TO_ELDER
  final String titleFr;
  final String titleRn;
  final String descriptionFr;
  final String descriptionRn;

  const KnowledgeExchange({
    required this.id,
    required this.direction,
    required this.titleFr,
    required this.titleRn,
    required this.descriptionFr,
    required this.descriptionRn,
  });
}

class ElderStory {
  final String id;
  final String categoryFr;
  final String categoryRn;
  final String titleFr;
  final String titleRn;
  final String contentFr;
  final String contentRn;
  final String authorLabel;

  const ElderStory({
    required this.id,
    required this.categoryFr,
    required this.categoryRn,
    required this.titleFr,
    required this.titleRn,
    required this.contentFr,
    required this.contentRn,
    required this.authorLabel,
  });
}

class IntergenEvent {
  final String id;
  final String titleFr;
  final String titleRn;
  final String location;
  final String date;
  final String org;
  final String descriptionFr;
  final String descriptionRn;

  const IntergenEvent({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.location,
    required this.date,
    required this.org,
    required this.descriptionFr,
    required this.descriptionRn,
  });
}

const List<IntergenTopic> intergenTopicsList = [
  IntergenTopic(
    id: 'T1',
    titleFr: 'Le respect dans la famille',
    titleRn: 'Icubahiro mu muryango',
    questionFr: 'Comment les jeunes peuvent-ils montrer leur respect tout en exprimant leurs idées ?',
    questionRn: 'Urwaruka rwerekana gute icubahiro rufise n’umwanya wo kuvuga ivyiyumviro ?',
    reactions: 24,
  ),
  IntergenTopic(
    id: 'T2',
    titleFr: 'Téléphones et relations humaines',
    titleRn: 'Amaterefone n’imigenderanire',
    questionFr: 'Comment utiliser les smartphones sans négliger les visites et conversations en famille ?',
    questionRn: 'Twokoresha gute amaterefone tutibagiwe kugenderana no kuganira mu muryango ?',
    reactions: 38,
  ),
  IntergenTopic(
    id: 'T3',
    titleFr: 'L’éducation autrefois et aujourd’hui',
    titleRn: 'Indero ya kera n’iy’ubu',
    questionFr: 'Quelles valeurs d’autrefois méritent d’être préservées par la nouvelle génération ?',
    questionRn: 'Ni izihe migenzo myiza ya kera ikwiye kubungabungwa n’urwaruka rw’ubu ?',
    reactions: 19,
  ),
  IntergenTopic(
    id: 'T4',
    titleFr: 'Lutter contre la solitude des aînés',
    titleRn: 'Kurwanya irungu ry’abakuze',
    questionFr: 'Comment les jeunes peuvent-ils rendre régulièrement visite aux personnes âgées ?',
    questionRn: 'Urwaruka rwotegura gute ingendo zo kugendera abakuze bafise irungu ?',
    reactions: 31,
  ),
];

const List<KnowledgeExchange> knowledgeExchangesList = [
  KnowledgeExchange(
    id: 'K1',
    direction: 'ELDER_TO_YOUTH',
    titleFr: 'Proverbes et expressions en kirundi',
    titleRn: 'Imigani n’amajambo y’ubwenge mu kirundi',
    descriptionFr: 'Comprendre la sagesse traditionnelle et la signification des proverbes burundais.',
    descriptionRn: 'Kumenya ubwenge n’insiguro y’imigani y’ikirundi.',
  ),
  KnowledgeExchange(
    id: 'K2',
    direction: 'ELDER_TO_YOUTH',
    titleFr: 'Méthodes traditionnelles de solidarité',
    titleRn: 'Imigenzo yo gufashanya no gukorera hamwe',
    descriptionFr: 'Apprendre comment les voisins et familles résolvaient autrefois leurs difficultés ensemble.',
    descriptionRn: 'Kumenya uko ababanyi bafashanya mu ngorane.',
  ),
  KnowledgeExchange(
    id: 'K3',
    direction: 'YOUTH_TO_ELDER',
    titleFr: 'Utiliser WhatsApp et les messages vocaux',
    titleRn: 'Gukoresha WhatsApp n’amajwi',
    descriptionFr: 'Apprendre pas à pas à écouter et envoyer un message vocal à sa famille.',
    descriptionRn: 'Kwiga buhorobuhoro kwumviriza no kurungika ijwi kuri terefone.',
  ),
  KnowledgeExchange(
    id: 'K4',
    direction: 'YOUTH_TO_ELDER',
    titleFr: 'Reconnaître les arnaques numériques',
    titleRn: 'Kwirinda uburiganya kuri terefone',
    descriptionFr: 'Protéger ses informations personnelles et repérer les faux messages.',
    descriptionRn: 'Kumenya amakuru y’ibinyoma no gukingira amabanga.',
  ),
];

const List<ElderStory> elderStoriesList = [
  ElderStory(
    id: 'H1',
    categoryFr: 'Proverbe burundais',
    categoryRn: 'Umugani w’ikirundi',
    titleFr: '« Ubumwe ni bwo mbaraga »',
    titleRn: '« Ubumwe ni bwo mbaraga »',
    contentFr: 'L’union fait la force : aucune génération ne peut avancer seule sans l’expérience des aînés et l’énergie des jeunes.',
    contentRn: 'Ubumwe burakomeza : ata muntu ashobora gutera imbere wenyene atafashijwe n’abandi.',
    authorLabel: 'Aîné de Bujumbura (avec consentement)',
  ),
  ElderStory(
    id: 'H2',
    categoryFr: 'Souvenir communautaire',
    categoryRn: 'Igihe ca kera',
    titleFr: 'Les visites entre voisins',
    titleRn: 'Kugenderana hagati y’ababanyi',
    contentFr: 'Autrefois, les familles se visitaient sans attendre un événement spécial. Un simple salut renforçait la paix dans le quartier.',
    contentRn: 'Kera ababanyi bagenderana batazi ko hari icihutirwa. Kuramutsanya vyakomeza amahoro.',
    authorLabel: 'Témoignage recueilli par un facilitateur',
  ),
];

const List<IntergenEvent> intergenEventsList = [
  IntergenEvent(
    id: 'E1',
    titleFr: 'Défi : Apprendre un proverbe & WhatsApp',
    titleRn: 'Igikorwa : Kwiga umugani na WhatsApp',
    location: 'Bujumbura — Centre communautaire',
    date: 'Samedi 20 déc. 2026',
    org: 'Facilitateurs Ikiraro',
    descriptionFr: 'Séance d’échange en binôme : un aîné partage un proverbe, un jeune montre comment envoyer un message vocal.',
    descriptionRn: 'Umuhura w’urwaruka n’abakuze kugira bigishanye.',
  ),
  IntergenEvent(
    id: 'E2',
    titleFr: 'Journée contes, mémoire et arbre planté',
    titleRn: 'Umunsi w’imigani no gutera ibiti',
    location: 'Bujumbura — Espace vert partenaire',
    date: 'Samedi 27 déc. 2026',
    org: 'Association Intergénérationnelle',
    descriptionFr: 'Rencontre conviviale ouverte aux jeunes, aux personnes âgées et aux facilitateurs (participation assistée disponible).',
    descriptionRn: 'Igihe c’ikiyago no gutera ibiti turi hamwe.',
  ),
];
