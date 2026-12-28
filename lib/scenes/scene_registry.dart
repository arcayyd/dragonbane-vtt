// scene_registry.dart
// THE SINGLE SOURCE OF TRUTH for all VTT scene content.
// To add a new location: add a SceneConfig entry to the registry map.
// To add a scene to an existing location: add a SceneData to its scenes list.
// Zero widget code needed for standard scenes.

import 'package:flutter/material.dart';
import 'scene_models.dart';

const Map<String, SceneConfig> sceneRegistry = {
  // -------------------------------------------------------------------------
  // SENTIERO INIZIALE — Passo di Drakmar
  // -------------------------------------------------------------------------
  'sentiero_iniziale': SceneConfig(
    mapId: 'sentiero_iniziale',
    defaultBackground: 'assets/images/passo_handout.jpg',
    defaultOverlay: SceneOverlay.sunlight,
    scenes: [
      // Scene 0: Cinematic opening + intro quote
      SceneData(
        introText: '"Tanto tempo fa, da qualche parte nel passo di Drakar..."',
        gmNotes: GmNotesData(
          sectionTitle: 'VERSO LA VALLE NEBBIOSA',
          narrative:
              "All'inizio dell'avventura, i personaggi sono in viaggio da "
              "giorni attraverso gli alti e aspri Monti Kummer, alla ricerca "
              "di una strada verso la Valle Nebbiosa. Inizia la sessione "
              "leggendo o recitando questo testo:",
          readAloud:
              "L'antico e stretto passaggio attraversa le montagne come "
              "il solco di un'ascia. Ripide pendenze coperte di muschio si "
              "estendono verso i picchi innevati che ogni tanto si intravedono "
              "tra gli strati di nuvole. Da qualche parte più avanti "
              "si trova la Valle Nebbiosa, il luogo leggendario dove gli "
              "imperi del passato conservavano tesori e artefatti magici.\n\n"
              "Sono state le voci di vaste ricchezze e segreti arcani "
              "nascosti tra rovine e i racconti di questi tesori che vi "
              "hanno portati qui. E non siete i primi ad essere stati sedotti "
              "da queste tentazioni. Sin da quando gli orchi hanno iniziato "
              "a lasciare l'area, circa un decennio fa, un flusso sempre "
              "maggiore di coloni ed avventurieri si è fatto strada fino alla "
              "Valle Nebbiosa.\n\n"
              "Voi sapete, però, che la via è pericolosa e piena di rischi. "
              "Le vecchie strade imperiali sono crollate e le montagne "
              "brulicano di insidie. Il Passo di Drakmar, dove ora vi "
              "trovate, ha una nomea particolarmente infame. I nani dei "
              "Monti Kummer hanno avvisato che il ritorno degli umani "
              "ha richiamato in questa zona briganti e bestie fameliche.\n\n"
              "Le vostre paure si avverano non appena udite un lamento "
              "sconcertante. Vedete una figura giacere in mezzo al sentiero "
              "roccioso, a solo una ventina di metri da voi, indossa una "
              "semplice tunica grigia e stringe un pacchetto scuro al petto. "
              "Mentre il lamento diventa un rantolo, vi accorgete che quella "
              "persona è gravemente ferita.",
        ),
      ),

      // Scene 1: (tactical map shown, no handout card)
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: 'VERSO LA VALLE NEBBIOSA',
          narrative:
              "All'inizio dell'avventura, i personaggi sono in viaggio da "
              "giorni attraverso gli alti e aspri Monti Kummer, alla ricerca "
              "di una strada verso la Valle Nebbiosa. Inizia la sessione "
              "leggendo o recitando questo testo:",
          readAloud:
              "L'antico e stretto passaggio attraversa le montagne come "
              "il solco di un'ascia. Ripide pendenze coperte di muschio si "
              "estendono verso i picchi innevati che ogni tanto si intravedono "
              "tra gli strati di nuvole. Da qualche parte più avanti "
              "si trova la Valle Nebbiosa, il luogo leggendario dove gli "
              "imperi del passato conservavano tesori e artefatti magici.\n\n"
              "Sono state le voci di vaste ricchezze e segreti arcani "
              "nascosti tra rovine e i racconti di questi tesori che vi "
              "hanno portati qui. E non siete i primi ad essere stati sedotti "
              "da queste tentazioni. Sin da quando gli orchi hanno iniziato "
              "a lasciare l'area, circa un decennio fa, un flusso sempre "
              "maggiore di coloni ed avventurieri si è fatto strada fino alla "
              "Valle Nebbiosa.\n\n"
              "Voi sapete, però, che la via è pericolosa e piena di rischi. "
              "Le vecchie strade imperiali sono crollate e le montagne "
              "brulicano di insidie. Il Passo di Drakmar, dove ora vi "
              "trovate, ha una nomea particolarmente infame. I nani dei "
              "Monti Kummer hanno avvisato che il ritorno degli umani "
              "ha richiamato in questa zona briganti e bestie fameliche.\n\n"
              "Le vostre paure si avverano non appena udite un lamento "
              "sconcertante. Vedete una figura giacere in mezzo al sentiero "
              "roccioso, a solo una ventina di metri da voi, indossa una "
              "semplice tunica grigia e stringe un pacchetto scuro al petto. "
              "Mentre il lamento diventa un rantolo, vi accorgete che quella "
              "persona è gravemente ferita.",
        ),
      ),

      // Scene 2: Uomo perduto handout
      SceneData(
        handout: HandoutData(
          title: 'UN UOMO PERDUTO',
          asset: 'assets/images/uomo_perduto.jpg',
          layout: HandoutLayout.leftSide,
          width: 420,
          height: 500,
        ),
        gmNotes: GmNotesData(
          sectionTitle: 'UNA FRECCIA NERA',
          narrative:
              "Drigel Meteorologo, uno dei servitori umani di Azrahel "
              "Koth, ha cercato per molto tempo la statuetta dell'imperatore drago "
              "e porta con sé una mappa della valle per semplificare la ricerca. "
              "Qualche giorno prima dell'inizio dell'avventura, ha fatto il suo "
              "primo ritrovamento: il piedistallo del leggendario artefatto, "
              "scoperto in una miniera abbandonata sotto i Monti Kummer.",
          readAloud:
              "Ma la sua felicità ha avuto vita breve poiché, nel suo "
              "tragitto verso il villaggio di Orlo e Leanara, è stato localizzato "
              "da una pattuglia di goblin. Questi non sanno nulla di Um-Durman, "
              "ma la capotribù Maladûk ha ordinato loro di cercare una preziosa "
              "reliquia divisa in quattro parti più piccole, cercate da molti, "
              "sia viventi che non-morti. Il pacchetto che Meteorologo stava "
              "trasportando ha quindi attirato la loro attenzione.\n\n"
              "Se i personaggi si avvicinano, notano il pallore e la paura sul "
              "suo volto e che una delle sue cosce è stata perforata da "
              "una spessa freccia nera. Se esaminano la ferita, non serve "
              "nessun tiro di abilità per capire che la freccia è avvelenata. "
              "Delle venature blu-purpuree si espandono dalla ferita e "
              "segnano anche il volto dell'uomo.\n\n"
              "Improvvisamente, si siede e porge il pacchetto al "
              "personaggio con CAR maggiore, fissandolo con gli occhi "
              "sbarrati e sussurrando con una voce sempre più fioca:\n"
              '"Presto, prendilo! Leanara capirà… messaggio da Mastro '
              "Meteorologo… bisogna trovare tutti e quattro i pezzi… il "
              'segreto dell\'imperatore drago!"',
        ),
      ),

      // Scene 3: Problemi in vista + Maladûk toggle
      SceneData(
        handout: HandoutData(
          title: 'PROBLEMI IN VISTA',
          asset: 'assets/images/problemi_in_vista.jpg',
          layout: HandoutLayout.centered,
        ),
        gmToggle: GmToggleData(
          handoutKey: 'show_maladuk_symbol',
          showLabel: 'MOSTRA SIMBOLO DI MALADÛK',
          hideLabel: 'NASCONDI SIMBOLO',
        ),
        gmNotes: GmNotesData(
          sectionTitle: 'UNA FRECCIA NERA',
          narrative:
              "Drigel Meteorologo, uno dei servitori umani di Azrahel "
              "Koth, ha cercato per molto tempo la statuetta dell'imperatore drago "
              "e porta con sé una mappa della valle per semplificare la ricerca. "
              "Qualche giorno prima dell'inizio dell'avventura, ha fatto il suo "
              "primo ritrovamento: il piedistallo del leggendario artefatto, "
              "scoperto in una miniera abbandonata sotto i Monti Kummer.",
          readAloud:
              "Ma la sua felicità ha avuto vita breve poiché, nel suo "
              "tragitto verso il villaggio di Orlo e Leanara, è stato localizzato "
              "da una pattuglia di goblin. Questi non sanno nulla di Um-Durman, "
              "ma la capotribù Maladûk ha ordinato loro di cercare una preziosa "
              "reliquia divisa in quattro parti più piccole, cercate da molti, "
              "sia viventi che non-morti. Il pacchetto che Meteorologo stava "
              "trasportando ha quindi attirato la loro attenzione.",
        ),
      ),

      // Scenes 4-6: tactical map mode (show interactive grid)
      SceneData(showCinematic: false),
      SceneData(showCinematic: false),
      SceneData(showCinematic: false),
    ],
  ),

  // -------------------------------------------------------------------------
  // ORLO — Villaggio di Orlo (two IDs map to same config)
  // -------------------------------------------------------------------------
  'outskirt_village': SceneConfig(
    mapId: 'outskirt_village',
    defaultBackground: 'assets/images/orlo_cinematic.jpg',
    defaultOverlay: SceneOverlay.smoke,
    scenes: [
      // Scene 0: Sfondo cinematico con fumo + note arrivo GM (nessun handout ai giocatori)
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: 'ARRIVO A ORLO',
          narrative:
              "Dopo la scena di apertura, i personaggi si dirigono "
              "direttamente a Orlo, impiegando circa un giorno di cammino.\n\n"
              "La vegetazione si infittisce diventando una densa foresta mentre "
              "i personaggi scendono verso la Valle Nebbiosa. Fortunatamente, "
              "possono seguire con facilità i resti della stessa vecchia strada "
              "che porta fino alle montagne e attraversa la foresta.\n\n"
              "Qua e là, spuntano dal terreno pietre miliari segnate "
              "dalle intemperie, alcune delle quali decorate con antiche "
              "corone stilizzate. A pochi chilometri da Orlo, la foresta si "
              "dirada, aprendosi su campi coltivati. Presto, i personaggi si "
              "trovano a sguazzare lungo i solchi fangosi dei carri.\n\n"
              "Leggi o recita il seguente testo ai giocatori appena "
              "giungono a Orlo:",
          readAloud:
              "Le tracce dei carri lasciano il posto a una strada lastricata "
              "che taglia in due gli alti campi di grano. Innumerevoli "
              "profumi pervadono i vostri sensi: letame, fumo e verdure "
              "marce, ma anche pane appena sfornato e carne grigliata. "
              "La strada conduce a un insediamento circondato da "
              "una palizzata, con tante piccole case dai camini fumanti, "
              "visibili da oltre i pali aguzzi.\n\n"
              "Il cancello del villaggio è chiuso e fiancheggiato da "
              "due basse e resistenti torri in pietra con merlature e tetti "
              "di legno appuntiti. Mentre vi avvicinate, sentite la voce "
              "severa di un uomo che vi urla da una delle torri:\n\n"
              '"Fermi, stranieri! Dite i vostri nomi e il motivo del '
              "vostro arrivo, o giratevi e tornate nella foresta. Questo è "
              'un luogo di pace e decoro."',
          bodyText:
              "La torre è il luogo #2A e l'uomo è Hardy (pag. 19). Vuole "
              "sapere i nomi dei personaggi e il motivo del loro arrivo "
              "a Orlo. Se il gruppo risponde alle domande e afferma di "
              "venire in pace, il cancello si apre scricchiolando. Se i "
              "personaggi provano a porgli delle domande, Hardy li manda "
              "fermamente a cercare Vagnhild alla locanda Tre Cervi.",
        ),
      ),

      // Scene 1: Handout Hardy (ritratto visibile ai giocatori) + statblock GM
      SceneData(
        handout: HandoutData(
          title: 'HARDY',
          asset: 'assets/images/hardy_portrait.jpg',
          layout: HandoutLayout.centered,
        ),
        gmStatBlock: StatBlockData(
          name: 'HARDY',
          description:
              "Hardy è un veterano di guerra temprato dalle battaglie. Ha una "
              "quarantina d'anni, capelli fino alle spalle e il naso rotto. "
              "È forte e taciturno, ma ha un lato emotivo che emerge dopo qualche "
              "boccale di idromele alla locanda.\n\n"
              "Qualche volta esce dal villaggio per scacciare goblin, banditi e "
              "altri potenziali attaccabrighe. Durante queste spedizioni è "
              "accompagnato spesso dal figlio di Mastro Ulvar del negozio di Orlo "
              "(#5), Jory, che Hardy considera come suo successore.",
          stats: [
            StatEntry('Movimento', '12'),
            StatEntry('Danno Bonus FOR', '+D4'),
            StatEntry('PF', '16'),
            StatEntry('PV', '14'),
            StatEntry('Armatura', 'Cuoio borchiato e celata (3)'),
          ],
          skills: [
            StatEntry('Consapevolezza', '14'),
            StatEntry('Guarire', '8'),
            StatEntry('Rissa', '14'),
            StatEntry('Sfuggire', '12'),
          ],
          abilities: ['Difensivo', 'Veterano'],
          weapons: [
            WeaponEntry('Spadone', '14', '2D6'),
            WeaponEntry('Balestra pesante', '12', '2D8'),
            WeaponEntry('Scudo grande', '—', '—'),
          ],
        ),
      ),

      // Scene 2: Mappa interattiva del villaggio di Orlo con pin cliccabili
      SceneData(
        subMapAsset: 'assets/images/orlo_village_map_v2.jpg',
        mapPins: [
          MapPinData(label: '1', name: 'Cancello Sud', description: 'Il cancello principale di Orlo.', xFraction: 0.50, yFraction: 0.84),
          MapPinData(label: '2A', name: 'Torre Guardia Sud-Est', description: 'La torre dove si trovava Hardy.', xFraction: 0.76, yFraction: 0.59),
          MapPinData(label: '2B', name: 'Torrione Nord', description: 'Il torrione del cancello nord.', xFraction: 0.56, yFraction: 0.18),
          MapPinData(label: '3', name: 'Piazza del Villaggio', description: 'La statua dell\'Imperatore Drago al centro del villaggio.', xFraction: 0.45, yFraction: 0.29),
          MapPinData(label: '4', name: 'Locanda Ai Tre Cervi', description: 'La locanda del villaggio.', xFraction: 0.41, yFraction: 0.36),
          MapPinData(label: '5', name: 'Negozio di Mastro Ulvar', description: 'Il negozio generale del villaggio.', xFraction: 0.38, yFraction: 0.23),
          MapPinData(label: '6', name: 'Fucina', description: 'La fucina di Okald e Badinor.', xFraction: 0.33, yFraction: 0.29),
          MapPinData(label: '7', name: 'Mulino e Panetteria Halfling', description: 'Il mulino a vento e la panetteria gestita dagli halfling del villaggio.', xFraction: 0.47, yFraction: 0.66),
          MapPinData(label: '8', name: 'Area del Tempio', description: 'Il tempio in rovine sulla collina vicino ad Orlo dove risiede il mistico Dranath.', xFraction: 0.60, yFraction: 0.41),
          MapPinData(label: '9', name: 'Capanno di Dranath', description: 'La dimora in pietra del mistico guaritore Dranath.', xFraction: 0.47, yFraction: 0.47),
          MapPinData(label: '10', name: 'Edificio Misterioso', description: 'Edificio evitato dagli abitanti.', xFraction: 0.54, yFraction: 0.53),
        ],
      ),
    ],
  ),

  // alias for orlo
  'villaggio_orlo': SceneConfig(
    mapId: 'villaggio_orlo',
    defaultBackground: 'assets/images/orlo_cinematic.jpg',
    defaultOverlay: SceneOverlay.smoke,
    scenes: [
      // Scene 0: Sfondo cinematico con fumo (nessun handout ai giocatori)
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: 'ARRIVO A ORLO',
          narrative:
              "Dopo la scena di apertura, i personaggi si dirigono "
              "direttamente a Orlo, impiegando circa un giorno di cammino.\n\n"
              "La vegetazione si infittisce diventando una densa foresta mentre "
              "i personaggi scendono verso la Valle Nebbiosa. Fortunatamente, "
              "possono seguire con facilità i resti della stessa vecchia strada "
              "che porta fino alle montagne e attraversa la foresta.\n\n"
              "Qua e là, spuntano dal terreno pietre miliari segnate "
              "dalle intemperie, alcune delle quali decorate con antiche "
              "corone stilizzate. A pochi chilometri da Orlo, la foresta si "
              "dirada, aprendosi su campi coltivati. Presto, i personaggi si "
              "trovano a sguazzare lungo i solchi fangosi dei carri.\n\n"
              "Leggi o recita il seguente testo ai giocatori appena "
              "giungono a Orlo:",
          readAloud:
              "Le tracce dei carri lasciano il posto a una strada lastricata "
              "che taglia in due gli alti campi di grano. Innumerevoli "
              "profumi pervadono i vostri sensi: letame, fumo e verdure "
              "marce, ma anche pane appena sfornato e carne grigliata. "
              "La strada conduce a un insediamento circondato da "
              "una palizzata, con tante piccole case dai camini fumanti, "
              "visibili da oltre i pali aguzzi.\n\n"
              "Il cancello del villaggio è chiuso e fiancheggiato da "
              "due basse e resistenti torri in pietra con merlature e tetti "
              "di legno appuntiti. Mentre vi avvicinate, sentite la voce "
              "severa di un uomo che vi urla da una delle torri:\n\n"
              '"Fermi, stranieri! Dite i vostri nomi e il motivo del '
              "vostro arrivo, o giratevi e tornate nella foresta. Questo è "
              'un luogo di pace e decoro."',
          bodyText:
              "La torre è il luogo #2A e l'uomo è Hardy (pag. 19). Vuole "
              "sapere i nomi dei personaggi e il motivo del loro arrivo "
              "a Orlo. Se il gruppo risponde alle domande e afferma di "
              "venire in pace, il cancello si apre scricchiolando. Se i "
              "personaggi provano a porgli delle domande, Hardy li manda "
              "fermamente a cercare Vagnhild alla locanda Tre Cervi.",
        ),
      ),
      // Scene 1: Handout Hardy + statblock GM
      SceneData(
        handout: HandoutData(
          title: 'HARDY',
          asset: 'assets/images/hardy_portrait.jpg',
          layout: HandoutLayout.centered,
        ),
        gmStatBlock: StatBlockData(
          name: 'HARDY',
          description:
              "Hardy è un veterano di guerra temprato dalle battaglie. Ha una "
              "quarantina d'anni, capelli fino alle spalle e il naso rotto. "
              "È forte e taciturno, ma ha un lato emotivo che emerge dopo qualche "
              "boccale di idromele alla locanda.\n\n"
              "Qualche volta esce dal villaggio per scacciare goblin, banditi e "
              "altri potenziali attaccabrighe. Durante queste spedizioni è "
              "accompagnato spesso dal figlio di Mastro Ulvar del negozio di Orlo "
              "(#5), Jory, che Hardy considera come suo successore.",
          stats: [
            StatEntry('Movimento', '12'),
            StatEntry('Danno Bonus FOR', '+D4'),
            StatEntry('PF', '16'),
            StatEntry('PV', '14'),
            StatEntry('Armatura', 'Cuoio borchiato e celata (3)'),
          ],
          skills: [
            StatEntry('Consapevolezza', '14'),
            StatEntry('Guarire', '8'),
            StatEntry('Rissa', '14'),
            StatEntry('Sfuggire', '12'),
          ],
          abilities: ['Difensivo', 'Veterano'],
          weapons: [
            WeaponEntry('Spadone', '14', '2D6'),
            WeaponEntry('Balestra pesante', '12', '2D8'),
            WeaponEntry('Scudo grande', '—', '—'),
          ],
        ),
      ),
      // Scene 2: Mappa interattiva del villaggio di Orlo con pin cliccabili
      SceneData(
        subMapAsset: 'assets/images/orlo_village_map_v2.jpg',
        mapPins: [
          MapPinData(label: '1', name: 'Cancello Sud', description: 'Il cancello principale di Orlo.', xFraction: 0.50, yFraction: 0.84),
          MapPinData(label: '2A', name: 'Torre Guardia Sud-Est', description: 'La torre dove si trovava Hardy.', xFraction: 0.76, yFraction: 0.59),
          MapPinData(label: '2B', name: 'Torrione Nord', description: 'Il torrione del cancello nord.', xFraction: 0.56, yFraction: 0.18),
          MapPinData(label: '3', name: 'Piazza del Villaggio', description: 'La statua dell\'Imperatore Drago al centro del villaggio.', xFraction: 0.45, yFraction: 0.29),
          MapPinData(label: '4', name: 'Locanda Ai Tre Cervi', description: 'La locanda del villaggio.', xFraction: 0.41, yFraction: 0.36),
          MapPinData(label: '5', name: 'Negozio di Mastro Ulvar', description: 'Il negozio generale del villaggio.', xFraction: 0.38, yFraction: 0.23),
          MapPinData(label: '6', name: 'Fucina', description: 'La fucina di Okald e Badinor.', xFraction: 0.33, yFraction: 0.29),
          MapPinData(label: '7', name: 'Mulino e Panetteria Halfling', description: 'Il mulino a vento e la panetteria gestita dagli halfling del villaggio.', xFraction: 0.47, yFraction: 0.66),
          MapPinData(label: '8', name: 'Area del Tempio', description: 'Il tempio in rovine sulla collina vicino ad Orlo dove risiede il mistico Dranath.', xFraction: 0.60, yFraction: 0.41),
          MapPinData(label: '9', name: 'Capanno di Dranath', description: 'La dimora in pietra del mistico guaritore Dranath.', xFraction: 0.47, yFraction: 0.47),
          MapPinData(label: '10', name: 'Edificio Misterioso', description: 'Edificio evitato dagli abitanti.', xFraction: 0.54, yFraction: 0.53),
        ],
      ),
    ],
  ),

  'locanda_tre_cervi': SceneConfig(
    mapId: 'locanda_tre_cervi',
    defaultBackground: 'assets/images/tre_cervi_inn.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: 'LOCANDA AI TRE CERVI',
          narrative:
              "Un imponente edificio a due piani con un enorme tetto in "
              "paglia e muri a graticcio. Fuori dalla porta è appeso un "
              "cartello rosso con scritto 'I Tre Cervi – Birra, letti e cibo "
              "a prezzi da sogno'. Voci allegre si sentono fino in strada, "
              "insieme al profumo di cinghiale arrosto.\n\n"
              "✦ Sala Comune: I Tre Cervi è la bettola del villaggio. "
              "Dalla mattina presto fino a ben dopo mezzanotte ci sono "
              "D12+1 abitanti e visitatori seduti nella sala comune, che "
              "mangiano, bevono, spettegolano e scaldano le giunture "
              "davanti al grande focolare. Deliziosi stufati di carne e "
              "birra artigianale o idromele sono serviti a prezzi normali "
              "da locanda (Manuale Base, pag. 80).\n\n"
              "✦ Vagnhild: Come entrano, i personaggi sono accolti "
              "da Vagnhild. Anche se brontola autorevolmente, è "
              "piuttosto allegra e amichevole e offre a ciascuno di loro "
              "un boccale di idromele della casa. Si offre di rispondere alle "
              "domande riguardanti la zona e può riferire pettegolezzi sui "
              "luoghi d'avventura nella Valle Nebbiosa (pag. 17). Racconta anche questo:\n"
              "– Recentemente, grandi pipistrelli sono stati avvistati "
              "sopra i tetti. Hardy ha cercato di abbatterne qualcuno, ma senza successo.\n"
              "– Nell'area del tempio si è insediato un mistico di "
              "nome Dranath, una fonte infinita di conoscenza sul "
              "passato e un abile guaritore.",
          readAloud:
              "Un imponente edificio a due piani con un enorme tetto in "
              "paglia e muri a graticcio. Fuori dalla porta è appeso un "
              "cartello rosso con scritto 'I Tre Cervi – Birra, letti e cibo "
              "a prezzi da sogno'. Voci allegre si sentono fino in strada, "
              "insieme al profumo di cinghiale arrosto.",
        ),
      ),
    ],
  ),

  'locanda_tre_cervi_interno': SceneConfig(
    mapId: 'locanda_tre_cervi_interno',
    defaultBackground: 'assets/images/tre_cervi_interno.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: 'SALA COMUNE',
          narrative:
              "La sala comune dei Tre Cervi è calda e caotica.\n\n"
              "✦ Sala Comune: I Tre Cervi è la bettola del villaggio. "
              "Dalla mattina presto fino a ben dopo mezzanotte ci sono "
              "D12+1 abitanti e visitatori seduti nella sala comune, che "
              "mangiano, bevono, spettegolano e scaldano le giunture "
              "davanti al grande focolare. Deliziosi stufati di carne e "
              "birra artigianale o idromele sono serviti a prezzi normali "
              "da locanda (Manuale Base, pag. 80).\n\n"
              "✦ Vagnhild: Come entrano, i personaggi sono accolti "
              "da Vagnhild. Anche se brontola autorevolmente, è "
              "piuttosto allegra e amichevole e offre a ciascuno di loro "
              "un boccale di idromele della casa. Si offre di rispondere alle "
              "domande riguardanti la zona e può riferire pettegolezzi sui "
              "luoghi d'avventura nella Valle Nebbiosa (pag. 17). Racconta anche questo:\n"
              "– Recentemente, grandi pipistrelli sono stati avvistati "
              "sopra i tetti. Hardy ha cercato di abbatterne qualcuno, ma senza successo.\n"
              "– Nell'area del tempio si è insediato un mistico di "
              "nome Dranath, una fonte infinita di conoscenza sul "
              "passato e un abile guaritore.",
          readAloud:
              "Un fuoco scoppietta nel grande camino in pietra, mentre un maialino "
              "gira sullo spiedo diffondendo un profumo invitante. Clienti allegri "
              "bevono ai tavoli di legno e parlano ad alta voce.",
        ),
      ),
    ],
  ),

  'locanda_tre_cervi_stanze': SceneConfig(
    mapId: 'locanda_tre_cervi_stanze',
    defaultBackground: 'assets/images/tre_cervi_stanze.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: 'LE STANZE DELLA LOCANDA',
          narrative:
              "Le camere da letto al piano superiore della locanda.\n\n"
              "✦ Riposo: Le stanze sono pulite ed economiche. Qui i personaggi "
              "possono trascorrere una notte sicura per recuperare Punti Ferita "
              "e Punti Volontà secondo le regole del riposo lungo (pag. 48).\n\n"
              "✦ Dettagli: Due comodi letti di legno con coperte di lana grezza, "
              "un baule per gli effetti personali e uno stemma intagliato "
              "con la testa di un cervo appeso alla parete.",
          readAloud:
              "Le camere al piano superiore sono silenziose e accoglienti, "
              "riscaldate dalla calda luce di una candela. Il profumo del legno "
              "e della lana vi accoglie per una notte di meritato riposo.",
        ),
      ),
    ],
  ),

  'orlo_piazza': SceneConfig(
    mapId: 'orlo_piazza',
    defaultBackground: 'assets/images/orlo_piazza.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: "3. PIAZZA DEL VILLAGGIO",
          narrative:
              "La locanda, la fucina e il negozio si affacciano su uno "
              "spazio aperto dove una statua rovinata si innalza dal terreno. È una strana reliquia di un'era passata, che sembra "
              "raffigurare un guerriero con un'antica armatura.\n\n"
              "✦ L'Imperatore Drago: Il tempo non è stato gentile con "
              "la statua. Ha perso entrambe le braccia, ma si riconosce "
              "ancora un elmo con una corona simile a delle corna. "
              "Superando un tiro di MITI E LEGGENDE, i personaggi "
              "riconoscono l'imperatore drago Eledain, che si dice "
              "abbia governato questa parte del mondo secoli prima. "
              "Notano anche una notevole somiglianza tra la statua e i "
              "quattro pezzi della statuetta sulla mappa di Meteorologo.",
        ),
      ),
    ],
  ),

  'orlo_fucina': SceneConfig(
    mapId: 'orlo_fucina',
    defaultBackground: 'assets/images/orlo_fucina.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: "6. FUCINA",
          narrative:
              "Un grande edificio di tronchi con una facciata aperta. "
              "Attraverso il fumo si può scorgere il bagliore di un focolare "
              "e, dagli uncini nel soffitto, si vede pendere qualsiasi tipo "
              "di arma e pezzo di armatura. Pesanti martelli sbattono, "
              "mentre un melodico brontolio nanico risuona fino alla "
              "piazza del villaggio.\n\n"
              "✦ I Gemelli: La fucina è gestita da Okald e Badinor, due "
              "nani gemelli dai Monti Kummer che hanno scelto di "
              "vivere tra gli avventurieri di Orlo dopo una difficile "
              "contesa per l'eredità. L'estroversa Okald si occupa dei "
              "clienti mentre Badinor preferisce faticare nella fucina "
              "con la sola compagnia del suo martello.\n\n"
              "✦ Armi: Tutte le armi, scudi e armature Comuni e Non "
              "comuni elencati nel capitolo 6 del Manuale Base "
              "possono essere acquistati qui. Gli oggetti Rari possono "
              "essere ordinati e sono pronti in una settimana. I gemelli "
              "possono anche riparare armi e armature danneggiate, "
              "solitamente per metà del loro prezzo d'acquisto.",
        ),
      ),
    ],
  ),
  'orlo_troll': SceneConfig(
    mapId: 'orlo_troll',
    defaultBackground: 'assets/images/orlo_troll.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: "Troll nel Fienile",
          narrative:
              "Il caos esplode nel villaggio e delle voci gridano: \"C'è un troll nel fienile del vecchio Mifaldor!\"\n\n"
              "Subito dopo, il troll è di fronte ai personaggi. È un'enorme creatura che annusa l'aria con le grosse narici. "
              "A meno che non agisca in fretta, il gruppo sarà coinvolto in un combattimento, ma il troll può anche essere calmato "
              "superando un tiro di PERSUADERE.",
        ),
      ),
    ],
  ),
  'orlo_torre': SceneConfig(
    mapId: 'orlo_torre',
    defaultBackground: 'assets/images/orlo_torre.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        gmNotes: GmNotesData(
          sectionTitle: "TORRE DI ZIRAZZIA",
          narrative:
              "Una torre antica e solitaria si erge tra le colline e i boschi attorno ad Orlo. "
              "Attorno ad essa alita un'aria misteriosa e inquietante.",
        ),
      ),
    ],
  ),
  'guglia_troll': SceneConfig(
    mapId: 'guglia_troll',
    defaultBackground: 'assets/images/guglia_troll_intro.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      // Scene 0: 1. CANCELLO ROSSO
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_intro.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "GUGLIA DEL TROLL - 1. CANCELLO ROSSO",
          narrative:
              "Durante il regno di Eledain, gli stregoni si recavano alla Guglia del Troll per osservare il cielo notturno e trovare stelle cadenti.\n\n"
              "Dalla pietra stellare ricavavano metalli resistenti e bellissimi gioielli luccicanti che venivano poi usati per diversi scopi magici.\n\n"
              "Quando l’impero draconico fu distrutto dai conflicts interni, sotto la torre fu costruita una camera blindata per proteggere degli artefatti preziosi. Con il crollo dell’impero, però, la torre cadde in rovina e fu infine dimenticata. Cespugli di rose magici erano l’unica cosa viva e prospera in quel luogo.\n\n"
              "Alcuni anni fa, una troll di nome Harga si è stabilita nella torre per studiare erbe medicinali, veleni e pozioni. Sfortunatamente, la torre era già abitata da qualcun altro, uno stormo di arpie furiose che avevano fatto il nido sul tetto. Da allora, la troll e le arpie sono nemiche giurate.\n\n"
              "Dopo diversi furti sfacciati, Harga si è barricata nella torre e ha preparato qualche trappola per spaventare gli intrusi.",
          readAloud:
              "1. CANCELLO ROSSO\n"
              "Davanti a voi si erge una torre fatiscente di un’epoca passata. Le rovine sono avvolte in un manto di rose rosse e nere con spine appuntite e un dolce profumo che annebbia i sensi. L’ingresso è bloccato da un imponente cancello in legno di quercia rossa. La torre ha qualche finestra, ma nessuna al piano terra.",
          bodyText:
              "✦ Le Rose: Le rose fioriscono tutto l’anno, nutrite dall’energia magica. I personaggi devono superare un tiro di COS a ogni round in cui sono entro un metro dalle rose o diventare Disorientati. L’effetto può essere evitato trattenendo il respiro (Manuale Base, pag. 53).\n\n"
              "✦ Occupanti: Se i personaggi guardano verso la cima della torre e superano un tiro di CONSAPEVOLEZZA, notano dei movimenti sul tetto e dietro le finestre del laboratorio (#5).\n\n"
              "✦ NORD: La porta verso il salone della torre (#2) è sbarrata dall’interno (40 PF, valore di armatura 12).\n\n"
              "✦ SUD: Superando un tiro di ACROBAZIA, un personaggio può arrampicarsi sui cespugli di rose fino alla Cucina (#4) al primo piano. Chi si arrampica è esposto al profumo delle rose e subisce D6 danni perforanti dalle spine. Non è possibile salire più in alto del primo piano.",
        ),
        directions: [
          DirectionButtonData(
            label: "NORD: Salone della Torre (#2)",
            targetSceneIndex: 1,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "SUD: Cucina (#4)",
            targetSceneIndex: 2,
            icon: Icons.arrow_downward,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Passa alla griglia",
            targetSceneIndex: 7,
            icon: Icons.grid_on,
          ),
          DirectionButtonData(
            label: "Vai alla cripta",
            targetSceneIndex: 12,
            icon: Icons.door_front_door,
          ),
        ],
      ),

      // Scene 1: 2. SALONE DELLA TORRE
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_salone.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "2. SALONE",
          readAloud:
              "2. SALONE\n"
              "Il salone è pieno di macerie e detriti dai muri e dai piani superiori crollati. Grosse mosche ronzano pigramente nell’aria umida e immobile.",
          bodyText:
              "✦ Ambrosius il Rospo: Il rospo da guardia di Harga, Ambrosius, si nasconde nella sua tana tra le pietre dell’angolo ovest e attacca i personaggi se esaminano le macerie.\n\n"
              "✦ Evento Casuale: Tira un D6 sulla tabella in alto per ogni intervallo completo passato qui.\n\n"
              "✦ NORD: Scale verso l’Abitazione Abbandonata (#3) al piano superiore.\n\n"
              "✦ SUD: La porta della torre (#1) è sbarrata, ma è facile da aprire dall’interno.\n\n"
              "✦ OVEST: Sotto la tana del rospo nell’angolo ovest c’è un portello che conduce nella cripta della torre. I personaggi possono trovarlo se cercano nel posto esatto oppure se ispezionano la stanza e superando un tiro di LOCALIZZARE. Sul portello ci sono un simbolo decorato (MITI E LEGGENDE: il simbolo del drago di Eledain) e un anello di ferro per aprirlo, che richiede un tiro di FOR con un castigo. Il portello può anche essere sfondato (20 PF, valore di armatura 10). Sotto di esso c’è una breve scala a chiocciola che scende fino alla Porta di Ferro (#7).",
        ),
        directions: [
          DirectionButtonData(
            label: "NORD: Abitazione Abbandonata (#3)",
            targetSceneIndex: 3,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "SUD: Cancello Rosso (#1)",
            targetSceneIndex: 0,
            icon: Icons.arrow_downward,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "mostra ambrosius",
            targetSceneIndex: 1,
            icon: Icons.bug_report,
          ),
          DirectionButtonData(
            label: "Passa alla griglia",
            targetSceneIndex: 7,
            icon: Icons.grid_on,
          ),
        ],
      ),

      // Scene 2: 4. CUCINA
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_cucina.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "4. CUCINA",
          readAloud:
              "4. CUCINA\n"
              "Quella che probabilmente un tempo era una cucina è stata ripulita da tutti gli utensili. Una finestra aperta è coperta di cespugli di rose rosse, e un dolce olezzo invade le vostre narici.",
          bodyText:
              "✦ Evento Casuale: Tira un D6 sulla tabella di pag. 68 per ogni intervallo completo passato qui.\n\n"
              "✦ NORD: Porta socchiusa verso l’Abitazione Abbandonata (#3). In cima alla porta c’è un secchio (a meno che la trappola nella stanza #3 non sia stata fatta scattare).\n\n"
              "✦ FINESTRA (SUD): Discesa lungo i cespugli di rose fino al Cancello Rosso (#1).",
        ),
        directions: [
          DirectionButtonData(
            label: "NORD: Abitazione Abbandonata (#3)",
            targetSceneIndex: 3,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "SUD: Discesa al Cancello Rosso (#1)",
            targetSceneIndex: 0,
            icon: Icons.arrow_downward,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Passa alla griglia",
            targetSceneIndex: 8,
            icon: Icons.grid_on,
          ),
        ],
      ),

      // Scene 3: 3. ABITAZIONE ABBANDONATA
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_abitazione.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "3. ABITAZIONE ABBANDONATA",
          readAloud:
              "3. ABITAZIONE ABBANDONATA\n"
              "La stanza è dominata da un enorme camino e da un antico tavolo in legno di quercia rossa, sopra il quale ci sono quattro brocche di argilla e due piatti di legno. Il pavimento è coperto di mobili rotti e altre macerie. Ci sono quattro porte, una per ogni direzione.",
          bodyText:
              "✦ Rastrello: Harga ha nascosto un rastrello tra i detriti, sperando che qualcuno ci cammini sopra. Il primo personaggio che entra nella stanza fa scattare la trappola e deve tirare su SFUGGIRE per non venire colpito e subire D6 danni contundenti. I personaggi notano il rastrello se si muovono con cautela e superano un tiro di LOCALIZZARE.\n\n"
              "✦ Scheletrappola: La tavola apparecchiata è una trappola. Un filo molto sottile è teso tra le brocche e i piatti e un sacco appeso al soffitto. Se i personaggi toccano questi oggetti, uno scheletro armato di scimitarra e scudo cade giù. Tutti nella stanza devono tirare su VOL per resistere alla paura. Lo scheletro è tenuto insieme da dei fili ed è completamente innocuo, ma fai pescare comunque l’iniziativa ai personaggi per vedere come reagiscono alla minaccia. Lo scheletro non fa nulla. La trappola può essere evitata se i personaggi esaminano il tavolo o il soffitto e superano un tiro di LOCALIZZARE.\n\n"
              "✦ Evento Casuale: Tira un D6 sulla tabella in alto per ogni intervallo completo passato qui.\n\n"
              "✦ NORD: Le scale salgono verso il Laboratorio di Harga (#5).\n\n"
              "✦ EST: Porta verso una latrina. Il fetore è palpabile, serve eseguire un tiro di COS per non diventare Disorientati.\n\n"
              "✦ SUD: Porta socchiusa verso la Cucina (#4). Un secchio si svuota addosso alla persona che la apre. È pieno di polvere pruriginosa creata da Harga, che rende la vittima Arrabbiata. La trappola può essere evitata solo se la prima persona che vuole entrare nella cucina esamina attivamente la porta e supera un tiro di LOCALIZZARE prima di aprirla.\n\n"
              "✦ OVEST: Porta verso una semplice camera da letto, ora vuota.",
        ),
        directions: [
          DirectionButtonData(
            label: "NORD: Laboratorio (#5)",
            targetSceneIndex: 4,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "SUD: Cucina (#4)",
            targetSceneIndex: 2,
            icon: Icons.arrow_downward,
          ),
          DirectionButtonData(
            label: "EST: Latrina",
            targetSceneIndex: 3,
            icon: Icons.arrow_forward,
          ),
          DirectionButtonData(
            label: "OVEST: Camera da Letto",
            targetSceneIndex: 3,
            icon: Icons.arrow_back,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Passa alla griglia",
            targetSceneIndex: 8,
            icon: Icons.grid_on,
          ),
        ],
      ),

      // Scene 4: 5. LABORATORIO DI HARGA
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_laboratorio.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "5. LABORATORIO DI HARGA",
          readAloud:
              "5. LABORATORIO DI HARGA\n"
              "La stanza è piena zeppa di bottiglie, ampolle, pentole, brocche, mortai e pestelli, mestoli, erbe essiccate e becher di vetro contenenti parti di vari mostri: tutto ciò che vi può servire per creare strane pozioni. Fumo da un fuoco al centro della stanza sale fino alle molte crepe nel soffitto. In alto si può vedere il cielo attraverso rose rosse e nere.",
          bodyText:
              "✦ Harga: Nel corso di molti anni, la troll si è appropriata dell’antico laboratorio, che ora riflette la sua personalità. Quando i personaggi arrivano, si spaventa e si nasconde tra le macerie. Se restano nella stanza per un po’ di tempo e toccano in giro, si fa vedere dicendo: “Cosa fate in casa mia? Andatevene o vi farò sparire per sempre!”\n\n"
              "✦ Pozioni e Altri Oggetti: Tra le bottiglie, i personaggi possono trovare cinque dosi di mistura di erbe (favore ai tiri per resistere alle malattie), tre dosi di ciascun veleno (paralizzante, letale e soporifero, tutti di potenza 12), quattro dosi di pozione di cura (guarisce 2D6 PF), due dosi di una pozione che ha lo stesso effetto dell’incantesimo LEVITARE (livello di potere 1) su chi la beve, una clessidra, alcune pergamene, un calamo, cinque razioni e il grimorio di Harga, con tutte le sue magie. I personaggi possono trovare tutto questo frugando nel laboratorio per un intervallo.\n\n"
              "✦ NORD / GIÙ: Le scale scendono fino all’Abitazione Abbandonata (#3).\n\n"
              "✦ SU: Buco nel soffitto verso il Tetto (#6).",
        ),
        directions: [
          DirectionButtonData(
            label: "GIÙ: Abitazione Abbandonata (#3)",
            targetSceneIndex: 3,
            icon: Icons.arrow_downward,
          ),
          DirectionButtonData(
            label: "SU: Tetto (#6)",
            targetSceneIndex: 5,
            icon: Icons.arrow_upward,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Mostra harga",
            targetSceneIndex: 4,
            icon: Icons.face,
          ),
          DirectionButtonData(
            label: "Passa alla griglia",
            targetSceneIndex: 9,
            icon: Icons.grid_on,
          ),
        ],
      ),

      // Scene 5: 6. TETTO DELLA TORRE
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_arpie.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "6. TETTO DELLA TORRE",
          readAloud:
              "6. TETTO DELLA TORRE\n"
              "La cima della torre è a cielo aperto. Il dolce odore delle rose è quasi travolgente. Enormi cespugli di rose rosse e nere sono aggrappati alle pareti. Al centro, vedete una bassa pozza di acqua piovana sporca con delle grandi piume scure che galleggiano in superficie.",
          bodyText:
              "✦ Rose: È impossibile evitare il profumo delle rose. I personaggi devono superare un tiro di COS a ogni round o diventare Disorientati. L’effetto può essere evitato trattenendo il respiro (Manuale Base, pag. 53).\n\n"
              "✦ Arpie: Le tre arpie Cardo, Aculeo e Spina sono nascoste tra i cespugli di rose, pronte ad assalire chiunque salga qui.\n\n"
              "✦ Nido: Le tre arpie hanno fatto il loro nido dentro i cespugli di rose. Per trovarlo serve superare un tiro di LOCALIZZARE. Ogni tiro impiega un round ed espone i personaggi al profumo dei fiori. Il nido contiene la chiave della Porta di Ferro (#7) e ricchezze pari a tre tesori.\n\n"
              "✦ GIÙ: Buco nel pavimento verso il Laboratorio di Harga (#5).",
        ),
        directions: [
          DirectionButtonData(
            label: "GIÙ: Laboratorio di Harga (#5)",
            targetSceneIndex: 4,
            icon: Icons.arrow_downward,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Mostra vista valle",
            targetSceneIndex: 6,
            icon: Icons.landscape,
          ),
          DirectionButtonData(
            label: "Mostra arpie",
            targetSceneIndex: 5,
            icon: Icons.groups,
          ),
          DirectionButtonData(
            label: "Passa alla griglia",
            targetSceneIndex: 10,
            icon: Icons.grid_on,
          ),
        ],
      ),

      // Scene 6: 6. VISTA VALLE (TETTO DELLA TORRE)
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_vista_valle.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "6. TETTO DELLA TORRE",
          readAloud:
              "6. TETTO DELLA TORRE\n"
              "La cima della torre è a cielo aperto. Il dolce odore delle rose è quasi travolgente. Enormi cespugli di rose rosse e nere sono aggrappati alle pareti. Al centro, vedete una bassa pozza di acqua piovana sporca con delle grandi piume scure che galleggiano in superficie.",
          bodyText:
              "✦ Rose: È impossibile evitare il profumo delle rose. I personaggi devono superare un tiro di COS a ogni round o diventare Disorientati. L’effetto può essere evitato trattenendo il respiro (Manuale Base, pag. 53).\n\n"
              "✦ Arpie: Le tre arpie Cardo, Aculeo e Spina sono nascoste tra i cespugli di rose, pronte ad assalire chiunque salga qui.\n\n"
              "✦ Nido: Le tre arpie hanno fatto il loro nido dentro i cespugli di rose. Per trovarlo serve superare un tiro di LOCALIZZARE. Ogni tiro impiega un round ed espone i personaggi al profumo dei fiori. Il nido contiene la chiave della Porta di Ferro (#7) e ricchezze pari a tre tesori.\n\n"
              "✦ GIÙ: Buco nel pavimento verso il Laboratorio di Harga (#5).",
        ),
        directions: [
          DirectionButtonData(
            label: "Torna al Tetto (#6)",
            targetSceneIndex: 5,
            icon: Icons.arrow_back,
          ),
          DirectionButtonData(
            label: "GIÙ: Laboratorio di Harga (#5)",
            targetSceneIndex: 4,
            icon: Icons.arrow_downward,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Mostra nido",
            targetSceneIndex: 5,
            icon: Icons.nest_cam_wired_stand,
          ),
          DirectionButtonData(
            label: "Mostra arpie",
            targetSceneIndex: 6,
            icon: Icons.groups,
          ),
        ],
      ),

      // Scene 7: GRIGLIA TATTICA — PRIMO PIANO
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_griglia_piano1.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "GRIGLIA TATTICA — PRIMO PIANO",
          readAloud:
              "GUGLIA DEL TROLL — MAPPA TATTICA PRIMO PIANO\n"
              "Visuale tattica su griglia del Primo Piano della torre.",
          narrative:
              "✦ Mappa Tattica Primo Piano: Griglia con quadrati di movimento per i personaggi e i nemici.\n\n"
              "✦ Controlli GM: Usa 'Sali di un piano' per mostrare il livello superiore o 'Torna indietro' per ripristinare l'illustrazione della scena.",
        ),
        directions: [],
        gmActions: [
          DirectionButtonData(
            label: "Sali di un piano",
            targetSceneIndex: 8,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "Torna indietro",
            targetSceneIndex: 1,
            icon: Icons.arrow_back,
          ),
        ],
      ),

      // Scene 8: GRIGLIA TATTICA — SECONDO PIANO
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_griglia_piano2.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "GRIGLIA TATTICA — SECONDO PIANO",
          readAloud:
              "GUGLIA DEL TROLL — MAPPA TATTICA SECONDO PIANO\n"
              "Visuale tattica su griglia del Secondo Piano della torre (Abitazione Abbandonata e Cucina).",
          narrative:
              "✦ Mappa Tattica Secondo Piano: Griglia con il grande tavolo di quercia (#3) e la cucina (#4).\n\n"
              "✦ Controlli GM: Usa 'Sali di un piano' per accedere al terzo piano, 'Scendi di un piano' per tornare al primo o 'Torna indietro' per ripristinare la vista illustrata.",
        ),
        directions: [],
        gmActions: [
          DirectionButtonData(
            label: "Scendi al primo piano",
            targetSceneIndex: 7,
            icon: Icons.arrow_downward,
          ),
          DirectionButtonData(
            label: "Sali al terzo piano",
            targetSceneIndex: 9,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "Torna indietro",
            targetSceneIndex: 3,
            icon: Icons.arrow_back,
          ),
        ],
      ),

      // Scene 9: GRIGLIA TATTICA — TERZO PIANO (Laboratorio di Harga)
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_griglia_piano3.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "GRIGLIA TATTICA — TERZO PIANO",
          readAloud:
              "GUGLIA DEL TROLL — MAPPA TATTICA TERZO PIANO\n"
              "Visuale tattica su griglia del Terzo Piano della torre (Laboratorio di Harga).",
          narrative:
              "✦ Mappa Tattica Terzo Piano: Griglia con il focolare centrale, alambicchi, banchi da lavoro e la scala verso il tetto.\n\n"
              "✦ Controlli GM: Usa 'Sali al tetto' per accedere al tetto della torre, 'Scendi al secondo piano' per tornare giù o 'Torna indietro' per ripristinare l'illustrazione del laboratorio.",
        ),
        directions: [],
        gmActions: [
          DirectionButtonData(
            label: "Scendi al secondo piano",
            targetSceneIndex: 8,
            icon: Icons.arrow_downward,
          ),
          DirectionButtonData(
            label: "Sali al tetto",
            targetSceneIndex: 10,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "Torna indietro",
            targetSceneIndex: 4,
            icon: Icons.arrow_back,
          ),
        ],
      ),

      // Scene 10: GRIGLIA TATTICA — TETTO DELLA TORRE
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_griglia_tetto.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "GRIGLIA TATTICA — TETTO DELLA TORRE",
          readAloud:
              "GUGLIA DEL TROLL — MAPPA TATTICA TETTO\n"
              "Visuale tattica del tetto a cielo aperto con la pozza d'acqua ed i cespugli di rose.",
          narrative:
              "✦ Mappa Tattica Tetto: Zona di scontro con le tre arpie Cardo, Aculeo e Spina.\n\n"
              "✦ Controlli GM: Usa 'Scendi al terzo piano' per rientrare nel laboratorio, 'Vai alla cripta' per scendere nei sotterranei o 'Torna indietro' per ripristinare la vista illustrata.",
        ),
        directions: [],
        gmActions: [
          DirectionButtonData(
            label: "Scendi al terzo piano",
            targetSceneIndex: 9,
            icon: Icons.arrow_downward,
          ),
          DirectionButtonData(
            label: "Vai alla cripta",
            targetSceneIndex: 11,
            icon: Icons.arrow_downward,
          ),
          DirectionButtonData(
            label: "Torna indietro",
            targetSceneIndex: 5,
            icon: Icons.arrow_back,
          ),
        ],
      ),

      // Scene 11: GRIGLIA TATTICA — CRIPTA SOTTO LA TORRE
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_griglia_cripta.jpg',
        musicTrackId: 'guglia_cripta',
        gmNotes: GmNotesData(
          sectionTitle: "GRIGLIA TATTICA — CRIPTA SOTTO LA TORRE",
          readAloud:
              "Una grande sala circolare si apre davanti a voi. Al centro si alza un piedistallo di pietra con uno scrigno in cima. "
              "A terra, sotto la polvere, scorgete un bellissimo mosaico diviso in quattro scene — due con magnifici draghi e due con orribili mostri — e tre nicchie buie a nord, sud ed est.",
          bodyText:
              "✦ Completa Oscurità: Serve una fonte di luce per vedere nella cripta.\n\n"
              "✦ Il Mosaico (Lastre a pressione): A e D (demoni) vs B e C (draghi). Se il peso totale tra i due tipi è diverso, dopo 2 round si sveglia 1 guardiano (nicchia nord); ulteriori squilibri svegliano gli altri. "
              "Metodo d'esempio: due PG di peso simile salgono insieme su lastre di tipo diverso (tiro di ACROBAZIA con un favore).\n\n"
              "✦ Guardiani Non-Morti: 3 Scheletri Campioni nelle nicchie (N, S, E). Si svegliano per squilibrio sul mosaico o tentativo di sfondare la porta e combattono finché non sono sconfitti o i PG lasciano la torre.\n\n"
              "✦ Il Piedistallo: Scrigno aperto con simboli draconici (MITI E LEGGENDE). Contiene 2 grandi zaffiri ottagonali (50 mo l'uno), altre ricchezze pari a 3 tesori e l'eventuale pezzo della statuetta.\n\n"
              "✦ OVEST — Porta di Ferro (#7): Si chiude all'ingresso, senza serratura interna (no BLOCCA/SBLOCCA). Sfondabile (100 PF, armatura 20), ma sveglia tutti e 3 i guardiani. "
              "Esaminando il rilievo (o LOCALIZZARE) si notano due cavità ottagonali sopra la luna e sotto Eledain: inserendo i 2 zaffiri la porta si apre (“Sopra la luna, sotto la terra, cadono le stelle”). Gli zaffiri si rimuovono solo a porta chiusa.\n\n"
              "✦ Harga: Se restano bloccati può aprire da fuori (DISPERDERE + BLOCCA/SBLOCCA) credendoli morti, o sorprenderli all'uscita (attacca se feriti gravi, altrimenti fugge giurando vendetta).\n\n"
              "✦ Controlli GM: Usa 'Sali al primo piano' per risalire il portello, 'Torna al tetto' per andare in cima o 'Torna indietro' per ripristinare la vista illustrata.",
        ),
        directions: [],
        gmActions: [
          DirectionButtonData(
            label: "Fight Guardiano",
            targetSceneIndex: 11,
            icon: Icons.warning_amber_rounded,
          ),
          DirectionButtonData(
            label: "Sali al primo piano",
            targetSceneIndex: 7,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "Torna alla Porta di Ferro (#7)",
            targetSceneIndex: 12,
            icon: Icons.door_front_door,
          ),
          DirectionButtonData(
            label: "Torna al tetto",
            targetSceneIndex: 10,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "Torna indietro",
            targetSceneIndex: 1,
            icon: Icons.arrow_back,
          ),
        ],
      ),

      // Scene 12: 7. PORTA DI FERRO
      SceneData(
        backgroundAsset: 'assets/images/guglia_troll_porta_ferro.jpg',
        musicTrackId: 'guglia_cripta',
        gmNotes: GmNotesData(
          sectionTitle: "GUGLIA DEL TROLL - 7. PORTA DI FERRO",
          readAloud:
              "7. PORTA DI FERRO\n"
              "Una porta di ferro nero blocca la via. La serratura è a forma di testa di drago stilizzata.",
          bodyText:
              "✦ La Porta di Ferro: Fatta con il ferro caduto dal cielo. Può essere aperta con la chiave nel Nido delle Arpie (#6). "
              "La serratura è magica e serve DISPERDERE di livello di potere 3 prima di scassinarla o di usare BLOCCA/SBLOCCA. "
              "Sfondarla è molto difficile (100 PF, valore di armatura 20).\n\n"
              "✦ Fuoco di Drago: Qualunque attacco alla porta o tentativo fallito di scassinarla attiva una PALLA DI FUOCO "
              "(livello di potere 2, danno 3D6) che viene sparata dalla bocca del drago.\n\n"
              "✦ EST: Porta verso la Cripta (#8). Dalla parte opposta è buio pesto.\n\n"
              "✦ SU: Scala a chiocciola verso il Salone (#2).",
        ),
        directions: [
          DirectionButtonData(
            label: "Apri",
            targetSceneIndex: 11,
            icon: Icons.lock_open,
          ),
          DirectionButtonData(
            label: "SU: Salone (#2)",
            targetSceneIndex: 1,
            icon: Icons.arrow_upward,
          ),
          DirectionButtonData(
            label: "Torna al Cancello Rosso (#1)",
            targetSceneIndex: 0,
            icon: Icons.arrow_back,
          ),
        ],
      ),
    ],
  ),
  'cultisti_impiccati': SceneConfig(
    mapId: 'cultisti_impiccati',
    defaultBackground: 'assets/images/cultisti_impiccati.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        backgroundAsset: 'assets/images/cultisti_impiccati.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CULTISTI IMPICCATI",
          readAloud:
              "EVENTO DI VIAGGIO — CULTISTI IMPICCATI\n"
              "Lungo la strada desolata che solca la regione, tre figure incappucciate vestite di scure tuniche da cultisti pendono esanimi dai rami contorti di un grande albero secco.",
          narrative:
              "Cultisti Morti. Tre umani morti dalle tuniche nere sono appesi a un albero lungo la strada. Guardandoli più da vicino, si notano ferite da spada sui loro corpi. Portano il marchio di Sathmog sui loro avambracci (i personaggi li notano solo se stanno cercando attivamente o se superano un tiro di LOCALIZZARE). Queste povere anime sono cultisti di Sathmog uccisi dal cavaliere di Eledain Tylos (pag. 30) come avvertimento.",
        ),
      ),
    ],
  ),
  'cavaliere_drago': SceneConfig(
    mapId: 'cavaliere_drago',
    defaultBackground: 'assets/images/cavaliere_drago.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        backgroundAsset: 'assets/images/cavaliere_drago.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "IL CAVALIERE DRAGO",
          readAloud:
              "EVENTO DI VIAGGIO — IL CAVALIERE DRAGO\n"
              "Un rumore di zoccoli in rapido avvicinamento risuona nella foresta. Tra gli alberi secolari sorge un maestoso cavaliere in armatura a cavallo.",
          narrative:
              "Il Cavaliere Drago. I personaggi sentono un suono di zoccoli in rapido avvicinamento. Chi supera un tiro di CONSAPEVOLEZZA può nascondersi se vuole; gli altri vengono fermati da un cavaliere in armatura. Il suo nome è Tylos ed è un membro dei Custodi della Fiamma Immacolata, il cui marchio è sull’armatura. Chiede ai personaggi dove siano diretti. A prescindere da quello che dicono, devono eseguire un tiro di PERSUADERE perché lui creda alla loro storia, dato che sospetta che siano cultisti di Sathmog in viaggio verso Forte Malus (pag. 79) per liberare il loro compagno imprigionato là. Se il tiro fallisce, Tylos attacca a meno che i personaggi non dicano di essere alleati di Alfilia Fogliombrosa (pag. 22). Se riescono a calmarlo, Tylos ordina loro di seguirlo e li conduce a Forte Malus (pag. 79) per “una missione importante” (risolvere l’enigma sulla porta del sotterraneo o sfondare il pavimento, ma questo non lo rivela ora). Se i personaggi sono già stati a Forte Malus, Tylos non ne è al corrente. Se si rifiutano di seguirlo, dovranno superare un altro tiro di PERSUADERE o venire attaccati. Tylos ha le stesse statistiche e lo stesso equipaggiamento di Isadelia (pag. 84) ed è su un cavallo da guerra.",
        ),
      ),
    ],
  ),
  'foresta': SceneConfig(
    mapId: 'foresta',
    defaultBackground: 'assets/images/foresta.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        backgroundAsset: 'assets/images/foresta.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "FORESTA",
          readAloud:
              "EVENTO DI VIAGGIO — FORESTA\n"
              "Un antico sentiero si snoda tra pini secolari, muschi e rocce coperte di nebbia. Corvi neri osservano il vostro passaggio dai rami ritorti.",
          narrative:
              "✦ Sentiero della Foresta: Una folta vegetazione avvolge il cammino. Tirare su CONSAPEVOLEZZA o SOPRAVVIVENZA per notare tracce di creature selvagge o trappole naturali.",
        ),
      ),
    ],
  ),
  'orlo_negozio': SceneConfig(
    mapId: 'orlo_negozio',
    defaultBackground: 'assets/images/orlo_negozio_esterno.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      // Scene 0: Esterno Negozio
      SceneData(
        backgroundAsset: 'assets/images/orlo_negozio_esterno.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "5. NEGOZIO DI MASTRO ULVAR (ESTERNO)",
          readAloud:
              "Un rustico emporio a graticcio con un'insegna in legno 'Da Mastro Ulvar - Emporio'. "
              "Fuori dall'ingresso, un recinto in legno ospita diverse caprette che brucano fieno tra le pietre del villaggio.",
          narrative:
              "✦ Emporio di Orlo: Questo è il negozio generale del villaggio dove gli avventurieri possono rifornirsi di provviste, attrezzi e attrezzatura da viaggio.\n\n"
              "✦ Mastro Ulvar e Jory: Il negozio è gestito da Mastro Ulvar, un uomo pratico ed onesto, insieme a suo figlio Jory (allievo di Hardy).",
        ),
      ),
      // Scene 1: Interno Negozio
      SceneData(
        backgroundAsset: 'assets/images/orlo_negozio_interno.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "5. NEGOZIO DI MASTRO ULVAR (INTERNO)",
          readAloud:
              "L'interno è caldo e stipato di ogni tipo di merce: scaffali carichi di barattoli, corde, lanterne, scorte di pane, formaggio, zaini e stivali da viaggio. "
              "Una capra vaga tranquillamente tra le ceste sgranocchiando erba fresche.",
          narrative:
              "✦ Merce Disponibile: Tutti gli oggetti Comuni da viaggio ed equipaggiamento da avventura del Manuale Base (pag. 80-82) sono disponibili qui a prezzi standard.\n\n"
              "✦ Pettegolezzi: Ulvar sa che molti avventurieri sono diretti verso la Guglia del Troll e raccomanda di non viaggiare senza corde, torce e razioni fresche.",
        ),
      ),
    ],
  ),
  'orlo_tempio': SceneConfig(
    mapId: 'orlo_tempio',
    defaultBackground: 'assets/images/orlo_tempio.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        backgroundAsset: 'assets/images/orlo_tempio.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "8. AREA DEL TEMPIO",
          readAloud:
              "In cima a una collina erbosa poco distante dalle palizzate di Orlo si erge una solenne struttura in pietra con archi gotici e antiche colonne spezzate.\n\n"
              "L'atmosfera qui è sacra e quieta, ed un sentiero in pietra conduce direttamente alla sommità del colle.",
          narrative:
              "✦ Il Tempio e Dranath: L'area del tempio è stata restaurata in parte ed è abitata da Dranath, un saggio ed enigmatico mistico.\n\n"
              "✦ Conoscenza e Guarigione: Dranath è una fonte inestimabile di informazioni sulla storia della Valle Nebbiosa e sull'Imperatore Drago. Può anche curare le ferite dei personaggi in cambio di aiuto o informazioni.",
        ),
      ),
    ],
  ),
  'orlo_capanno_dranath': SceneConfig(
    mapId: 'orlo_capanno_dranath',
    defaultBackground: 'assets/images/orlo_capanno_dranath.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        backgroundAsset: 'assets/images/orlo_capanno_dranath.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "9. CAPANNO DI DRANATH",
          readAloud:
              "Un accogliente capanno in pietra con un tetto di paglia ricoperto di muschio. Dal camino in pietra sale un fumo denso e profumato d'erbe essiccate.",
          narrative:
              "✦ La Dimora del Mistico: Qui vive Dranath, un guaritore e mistico rispettato dagli abitanti di Orlo.\n\n"
              "✦ Erbe e Rimedi: All'interno del capanno sono conservate spezie, unguenti e rimedi alchemici. Dranath può vendere pozioni curative o offrire rifugio agli avventurieri feriti.",
        ),
      ),
    ],
  ),
  'orlo_mulino_halfling': SceneConfig(
    mapId: 'orlo_mulino_halfling',
    defaultBackground: 'assets/images/orlo_mulino_halfling.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      // Scene 0: Mulino degli Halfling (Esterno)
      SceneData(
        backgroundAsset: 'assets/images/orlo_mulino_halfling.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "7. MULINO DEGLI HALFLING (ESTERNO)",
          readAloud:
              "Un caratteristico mulino a vento in pietra e legno con un grande tetto a tegole rosse ed una bandiera che garrisce al vento. "
              "Nel cortile, tra staccionate in legno, maialini razzolano liberamente e galline beccettano il grano caduto.",
          narrative:
              "✦ La Fattoria degli Halfling: Il mulino macina il grano coltivato nei campi attorno ad Orlo per produrre farina freschissima.\n\n"
              "✦ Passaggio alla Panetteria: Usa il tasto 'Avanza / Prossima Scena' del GM per entrare nella Panetteria al coperto.",
        ),
      ),
      // Scene 1: Panetteria degli Halfling (Interno)
      SceneData(
        backgroundAsset: 'assets/images/orlo_panetteria_halfling.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "7. PANETTERIA DEGLI HALFLING (INTERNO)",
          readAloud:
              "Un ambiente caldo ed avvolgente dominato da un grande forno in pietra dove sfrigola il fuoco. "
              "Su tavoli e scaffali in legno sono disposte trecce di pane dorato, focacce, tortine e forme di formaggio fresche.",
          narrative:
              "✦ Il Fornaio Halfling: Qui gli avventurieri possono acquistare razioni da viaggio di alta qualità (pane speciale e focacce) che mantengono l'energia più a lungo.\n\n"
              "✦ Ritorno al Mulino: Usa il tasto 'Indietro / Scena Precedente' del GM per ritornare al cortile esterno del Mulino.",
        ),
      ),
    ],
  ),
  'npc_quasimodo': SceneConfig(
    mapId: 'npc_quasimodo',
    defaultBackground: 'assets/images/quasimodo.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        handout: HandoutData(
          title: 'QUASIMODO',
          asset: 'assets/images/quasimodo.jpg',
          layout: HandoutLayout.centered,
        ),
        gmStatBlock: StatBlockData(
          name: 'QUASIMODO',
          description:
              "Misteriosa ed enigmatica anatra antropomorfa (Mallard) ricoperta da un manto scuro e da un cappuccio. "
              "È un furfante esperto ed infido che trama nell'ombra attorno al villaggio di Orlo, dirigendo la sua banda di sgherri.",
          stats: [
            StatEntry('Movimento', '12'),
            StatEntry('PF', '13'),
            StatEntry('PV', '14'),
            StatEntry('Armatura', 'Cuoio borchiato (2)'),
          ],
          skills: [
            StatEntry('Furtività', '16'),
            StatEntry('Combattimento', '14'),
            StatEntry('Slealtà / Raggirare', '15'),
            StatEntry('Consapevolezza', '13'),
          ],
          abilities: ['Mimetismo nell\'ombra', 'Attacco di Sorpresa'],
          weapons: [
            WeaponEntry('Pugnale avvelenato', '16', '1D8 + Veleno'),
            WeaponEntry('Balestra leggera', '14', '2D6'),
          ],
        ),
      ),
    ],
  ),
  'npc_sgherri_quasimodo': SceneConfig(
    mapId: 'npc_sgherri_quasimodo',
    defaultBackground: 'assets/images/sgherri_quasimodo.jpg',
    defaultOverlay: SceneOverlay.none,
    scenes: [
      SceneData(
        handout: HandoutData(
          title: 'SGHERRI DI QUASIMODO',
          asset: 'assets/images/sgherri_quasimodo.jpg',
          layout: HandoutLayout.centered,
        ),
        gmStatBlock: StatBlockData(
          name: 'SGHERRI DI QUASIMODO',
          description:
              "Una banda di tre spietati mercenari e tagliagole al soldo di Quasimodo: "
              "un subdolo assassino armato di pugnale insanguinato, un possente bruto armato di spadone "
              "ed una letale alchimista esperta in veleni paralizzanti.",
          stats: [
            StatEntry('Movimento', '10'),
            StatEntry('PF', '15 per sgherro'),
            StatEntry('PV', '10'),
            StatEntry('Armatura', 'Cuoio rinforzato (2)'),
          ],
          skills: [
            StatEntry('Combattimento', '14'),
            StatEntry('Rissa', '13'),
            StatEntry('Furtività', '12'),
          ],
          abilities: ['Tattiche di Gruppo', 'Accerchiamento'],
          weapons: [
            WeaponEntry('Spadone a due mani', '14', '2D6+2'),
            WeaponEntry('Pugnali doppi', '15', '1D8'),
            WeaponEntry('Veleno Alchemico', '—', 'Paralizzante'),
          ],
        ),
      ),
    ],
  ),
  'caverna_oracolo': SceneConfig(
    mapId: 'caverna_oracolo',
    defaultBackground: 'assets/images/caverna_oracolo_ingresso.jpg',
    defaultOverlay: SceneOverlay.none,
    defaultMusicTrackId: 'caverna_oracolo',
    scenes: [
      // Scene 0: 1. INGRESSO
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_ingresso.jpg',
        musicTrackId: 'tema_saakshal',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 1. INGRESSO",
          readAloud:
              "1. INGRESSO\n"
              "Un buco oscuro, abbastanza largo da far camminare più persone l’una accanto all’altra, "
              "si apre nel terreno lasciando fuoriuscire il freddo del sottosuolo.",
          bodyText:
              "✦ Altare Primitivo: Piccole ciotole di legno piene di frutta e di carne secca sono state allineate "
              "su una roccia appena oltre l’ingresso: piccole offerte degli abitanti della zona per soddisfare l’Oracolo. "
              "Di tanto in tanto, il ragno matriarca Saak’shal emerge dalla sua tana e in cambio risponde alle domande.\n\n"
              "✦ Tracce Insanguinate: Se i personaggi esaminano il terreno o tirano su LOCALIZZARE nella caverna, "
              "trovano diverse tracce di sangue nella galleria, appartenenti sia ad animali che a umanoidi.\n\n"
              "✦ NORD: Un’apertura naturale nella parete rocciosa conduce alla Galleria della Caverna (#2).",
        ),
        directions: [
          DirectionButtonData(
            label: "Vai a Nord: Galleria della Caverna (#2)",
            targetSceneIndex: 1,
            icon: Icons.arrow_upward,
          ),
        ],
      ),
      // Scene 1: 2. GALLERIA DELLA CAVERNA
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_galleria.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 2. GALLERIA DELLA CAVERNA",
          readAloud:
              "2. GALLERIA DELLA CAVERNA\n"
              "La galleria prosegue profonda nella roccia e si inclina ripidamente verso il basso. "
              "È fredda, umida e completamente buia. Le pareti gocciolano di umidità e c’è un odore stantio di alghe.",
          bodyText:
              "✦ Evento Casuale: Tira un D10 sulla tabella in alto per ogni intervallo completo passato in una galleria.\n\n"
              "✦ NORD, SUD: Strette aperture verso un Cunicolo Stretto (#3).",
        ),
        directions: [
          DirectionButtonData(
            label: "Vai a Sud: Ingresso (#1)",
            targetSceneIndex: 0,
            icon: Icons.arrow_downward,
          ),
          DirectionButtonData(
            label: "Vai avanti: Cunicolo Stretto (#3)",
            targetSceneIndex: 2,
            icon: Icons.arrow_forward,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Tira evento casuale",
            targetSceneIndex: 1,
            icon: Icons.casino,
          ),
        ],
      ),
      // Scene 2: 3. CUNICOLO STRETTO
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_cunicolo.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 3. CUNICOLO STRETTO",
          readAloud:
              "3. CUNICOLO STRETTO\n"
              "Questo passaggio è così stretto che dovrete arrampicarvi e strisciare per proseguire oltre. "
              "La galleria sembra continuare all’infinito nell’oscurità.",
          bodyText:
              "✦ Cunicolo Stretto: Passare nella galleria richiede un tiro di ACROBAZIA. Un personaggio che abbandona "
              "tutti i suoi oggetti (eccetto le armi che ha in mano) ottiene un favore al tiro. Se fallisce, rimane "
              "incastrato e subisce una condizione a sua scelta. È possibile eseguire un tiro di ACROBAZIA a ogni "
              "intervallo. Gli altri possono aiutare.\n\n"
              "✦ Evento Casuale: Tira un D10 sulla tabella in alto per ogni intervallo completo passato in una galleria angusta.",
        ),
        directions: [
          DirectionButtonData(
            label: "Vai indietro: Galleria della Caverna (#2)",
            targetSceneIndex: 1,
            icon: Icons.arrow_back,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Attraversa cunicolo",
            targetSceneIndex: 3,
            icon: Icons.arrow_forward,
          ),
          DirectionButtonData(
            label: "Tira evento casuale",
            targetSceneIndex: 2,
            icon: Icons.casino,
          ),
        ],
      ),
      // Scene 3: 4. DIRAMAZIONE
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_diramazione.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 4. DIRAMAZIONE",
          readAloud:
              "4. DIRAMAZIONE\n"
              "La galleria si apre in uno spazio più ampio da cui si dividono due sentieri. "
              "Una figura scura giace a terra. In direzione Nord/Est si sente forte rumore di acqua corrente.",
          bodyText:
              "✦ Orco Morto: La figura è il cadavere di un orco massacrato, che è stato divorato dalla progenie di Saak’shal. "
              "I suoi arti sono stati staccati e, in certi punti, le ossa sono state ripulite.\n\n"
              "✦ Il Marchio di Maladûk: Se i personaggi perquisiscono il corpo o tirano su LOCALIZZARE, trovano ricchezze "
              "pari a un tesoro e dei pezzi di armatura con il marchio di Maladûk (pag. 8).\n\n"
              "✦ Evento Casuale: Tira un D10 sulla tabella in alto per ogni intervallo completo passato qui.",
        ),
        directions: [
          DirectionButtonData(
            label: "Vai a Ovest: Galleria della Caverna (#2)",
            targetSceneIndex: 1,
            icon: Icons.west,
          ),
        ],
        gmActions: [
          DirectionButtonData(
            label: "Torna indietro",
            targetSceneIndex: 2,
            icon: Icons.arrow_back,
          ),
          DirectionButtonData(
            label: "Vai a Nord/Est: Fiume Sotterraneo (#5)",
            targetSceneIndex: 4,
            icon: Icons.north_east,
          ),
          DirectionButtonData(
            label: "Tira evento casuale",
            targetSceneIndex: 3,
            icon: Icons.casino,
          ),
        ],
      ),
      // Scene 4: 5. FIUME SOTTERRANEO
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_fiume.jpg',
        musicTrackId: 'acqua_sotterranea',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 5. FIUME SOTTERRANEO",
          readAloud:
              "5. FIUME SOTTERRANEO\n"
              "La galleria è attraversata da acque scure e impetuose che spariscono nel buio verso est. "
              "Il passaggio continua dall’altro lato del fiume, che è largo circa quattro metri.",
          bodyText:
              "✦ Traversata Pericolosa: La corrente del fiume è forte e l’acqua gelata (SOPRAVVIVENZA per resistere al freddo). "
              "Attraversarlo a nuoto richiede un tiro di NUOTARE con un castigo. Chi fallisce viene trascinato fino al "
              "Lago Sotterraneo (#6) e deve eseguire un altro tiro di NUOTARE per non annegare. I personaggi possono tentare "
              "di saltare oltre il fiume (Manuale Base, pag. 43), usare la magia o attraversarlo in altri modi. "
              "Fai in modo di premiare l’ingegno dei giocatori.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Vai indietro: Diramazione (#4)",
            targetSceneIndex: 3,
            icon: Icons.arrow_back,
          ),
          DirectionButtonData(
            label: "Trascinati dalla corrente",
            targetSceneIndex: 5,
            icon: Icons.water,
          ),
          DirectionButtonData(
            label: "A Nord del Fiume",
            targetSceneIndex: 13,
            icon: Icons.north,
          ),
        ],
      ),
      // Scene 5: 6. LAGO SOTTERRANEO
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_lago.jpg',
        musicTrackId: 'acqua_sotterranea',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 6. LAGO SOTTERRANEO",
          readAloud:
              "6. LAGO SOTTERRANEO\n"
              "Un lago sotterraneo si estende come un freddo specchio nero. "
              "L’oscurità rende difficile capire dove finisca la caverna e inizi il lago.",
          bodyText:
              "✦ L’Anguilla Bestiale: Qualcosa è in agguato sotto la superficie. Un serpente marino affamato abita in questo "
              "lago e attacca chiunque entri in acqua. Un personaggio che osserva il lago per un po’ può tirare su "
              "CONSAPEVOLEZZA per notare dei movimenti nell’acqua.\n\n"
              "✦ Rocce Scivolose: La riva del lago è buia e scivolosa. Se un personaggio vuole superare il lago senza bagnarsi, "
              "deve tirare su ACROBAZIA (non è un’azione) per evitare di caderci dentro. Lo stesso vale per chi prova a "
              "uscire dall’acqua. È possibile un solo tentativo per round.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Fight anguilla",
            targetSceneIndex: 5,
            icon: Icons.warning_amber_rounded,
          ),
          DirectionButtonData(
            label: "Vai indietro: Fiume Sotterraneo (#5)",
            targetSceneIndex: 4,
            icon: Icons.arrow_back,
          ),
          DirectionButtonData(
            label: "Riemergi",
            targetSceneIndex: 6,
            icon: Icons.arrow_upward,
          ),
        ],
      ),
      // Scene 6: 7. CAVERNA DELLE RELIQUIE
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_reliquie.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 7. CAVERNA DELLE RELIQUIE",
          readAloud:
              "7. CAVERNA DELLE RELIQUIE\n"
              "Lungo le pareti della caverna giacciono vecchie spade e armature ricoperte di polvere e sporco. "
              "Ossa ingiallite e teschi sono sparsi qua e là.",
          bodyText:
              "✦ Le Armi: Buona parte dell’attrezzatura non può essere riparata, ma i personaggi possono trovare una spada, "
              "un flagello, una cotta di maglia e una celata che sono ancora in condizioni decenti. Superare un tiro di "
              "MITI E LEGGENDE rivela che sono antiche reliquie, risalenti probabilmente all’impero draconico di Eledain.\n\n"
              "✦ Tesori: Se i personaggi frugano nella caverna e superano un tiro di LOCALIZZARE, trovano ricchezze pari "
              "a un tesoro tra lo sporco del terreno.\n\n"
              "✦ Nota GM (Perlustrare): Se il tiro di perlustrazione nella caverna è molto alto, scorgono tra i resti "
              "una maschera come quella dell’uomo mascherato incontrato nella foresta.\n\n"
              "✦ Evento Casuale: Tira un D10 sulla tabella di pag. 61 per ogni intervallo completo passato qui.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Vai indietro: Fiume Sotterraneo (#5)",
            targetSceneIndex: 4,
            icon: Icons.arrow_back,
          ),
          DirectionButtonData(
            label: "Vai a Sud: Lago Sotterraneo (#6)",
            targetSceneIndex: 5,
            icon: Icons.south,
          ),
          DirectionButtonData(
            label: "Vai a Ovest: Tana dei Ragnetti (#8)",
            targetSceneIndex: 9,
            icon: Icons.west,
          ),
          DirectionButtonData(
            label: "Vai a Est",
            targetSceneIndex: 7,
            icon: Icons.east,
          ),
          DirectionButtonData(
            label: "Tira evento casuale",
            targetSceneIndex: 6,
            icon: Icons.casino,
          ),
        ],
      ),
      // Scene 7: CUNICOLO STRETTO (EST -> FORTEZZA)
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_cunicolo.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - CUNICOLO STRETTO (EST)",
          readAloud:
              "3. CUNICOLO STRETTO\n"
              "Questo passaggio è così stretto che dovrete arrampicarvi e strisciare per proseguire oltre. "
              "La galleria sembra continuare all’infinito nell’oscurità.",
          bodyText:
              "✦ Cunicolo Stretto: Passare nella galleria richiede un tiro di ACROBAZIA. Un personaggio che abbandona "
              "tutti i suoi oggetti (eccetto le armi che ha in mano) ottiene un favore al tiro. Se fallisce, rimane "
              "incastrato e subisce una condizione a sua scelta. È possibile eseguire un tiro di ACROBAZIA a ogni "
              "intervallo. Gli altri possono aiutare.\n\n"
              "✦ Evento Casuale: Tira un D10 sulla tabella in alto per ogni intervallo completo passato in una galleria angusta.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Vai a Ovest: Caverna delle Reliquie (#7)",
            targetSceneIndex: 6,
            icon: Icons.west,
          ),
          DirectionButtonData(
            label: "Alla Fortezza",
            targetSceneIndex: 8,
            icon: Icons.fort,
          ),
        ],
      ),
      // Scene 8: 12. FORTEZZA
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_fortezza.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 12. FORTEZZA",
          readAloud:
              "12. FORTEZZA\n"
              "Il passaggio diventa una ripida scalinata scavata in una stretta galleria che sale velocemente. Dopo pochi minuti "
              "di faticosa salita, la galleria si apre rivelando una piccola fortezza con un’ampia vista sulla Foresta di Ferro. "
              "Dai posti di vedetta dall’altro lato di un muro, si sentono diversi grugniti orcheschi.",
          bodyText:
              "✦ La Fortezza: Superare un tiro di MITI E LEGGENDE rivela che l’avamposto risale all’antico impero draconico.\n\n"
              "✦ Agra e gli Orchi: La guerriera Agra e il suo gruppo di orchi (tanti quanti i personaggi) sono stati qualche "
              "giorno nella Foresta di Ferro a cercare i pezzi della statuetta per la loro capoguerra Maladûk. Sono poi "
              "giunti alla fortezza e hanno mandato qualche esploratore nella caverna, ma nessuno di loro ha fatto ritorno. "
              "Ora stanno decidendo la mossa successiva. Agra reagisce violentemente se individua i personaggi, ma ci si può "
              "ragionare (PERSUADERE o IMBROGLIARE). Se i personaggi sono alleati con Maladûk e riescono a convincere Agra "
              "di questo, sarà felice di collaborare.\n\n"
              "✦ Nessuna Campagna? Se state giocando La Caverna dell’Oracolo separatamente dalla campagna Il Segreto "
              "dell’Imperatore Drago, Agra è alla ricerca dei tesori nascosti della caverna.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Fight Agra",
            targetSceneIndex: 8,
            icon: Icons.warning_amber_rounded,
          ),
          DirectionButtonData(
            label: "Vai a Sud: Foresta di Ferro",
            targetSceneIndex: 8,
            icon: Icons.south,
          ),
          DirectionButtonData(
            label: "Vai a Ovest: Ponte Intrecciato (#11)",
            targetSceneIndex: 12,
            icon: Icons.west,
          ),
          DirectionButtonData(
            label: "Vai indietro: Cunicolo Stretto (Est)",
            targetSceneIndex: 7,
            icon: Icons.arrow_back,
          ),
        ],
      ),
      // Scene 9: 8. TANA DEI RAGNETTI
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_ragnetti.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 8. TANA DEI RAGNETTI",
          readAloud:
              "8. TANA DEI RAGNETTI\n"
              "La galleria si apre in una grotta angusta dove pareti, terreno e soffitto sono ricoperti da spesse ragnatele bianche. "
              "Improvvisamente, un ammasso di ragni fuoriesce da ogni angolo e fessura della stanza: i più piccoli sono della taglia "
              "di un pugno, mentre i più grandi di quella di un gatto ben nutrito.",
          bodyText:
              "✦ I Piccoli di Saak’shal: In questa tana abitano i figli più giovani della vecchia matriarca Saak’shal, uno sciame "
              "di ragnetti (per le statistiche, vedi pag. 64) che attacca immediatamente.\n\n"
              "✦ Reliquie: Se i personaggi rovistano nella caverna e superano un tiro di LOCALIZZARE, trovano ricchezze pari a "
              "un tesoro tra lo sporco del terreno.\n\n"
              "✦ Evento Casuale: Tira un D10 sulla tabella di pag. 61 per ogni intervallo completo passato qui.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Fight Ragnetti",
            targetSceneIndex: 9,
            icon: Icons.warning_amber_rounded,
          ),
          DirectionButtonData(
            label: "Vai a Nord: Nido della Progenie (#9)",
            targetSceneIndex: 10,
            icon: Icons.north,
          ),
          DirectionButtonData(
            label: "Vai a Est: Caverna delle Reliquie (#7)",
            targetSceneIndex: 6,
            icon: Icons.east,
          ),
          DirectionButtonData(
            label: "Vai a Sud: Fiume Sotterraneo (#5)",
            targetSceneIndex: 4,
            icon: Icons.south,
          ),
          DirectionButtonData(
            label: "Vai a Ovest: Cunicolo Stretto (#3)",
            targetSceneIndex: 2,
            icon: Icons.west,
          ),
          DirectionButtonData(
            label: "Tira evento casuale",
            targetSceneIndex: 9,
            icon: Icons.casino,
          ),
        ],
      ),
      // Scene 10: 9. NIDO DELLA PROGENIE
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_progenie.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 9. NIDO DELLA PROGENIE",
          readAloud:
              "9. NIDO DELLA PROGENIE\n"
              "Appesa all’umido soffitto della caverna, c’è una mezza dozzina di bozzoli di ragnatele "
              "della taglia di un umano adulto.",
          bodyText:
              "✦ La Progenie del Ragno Matriarca: In questo nido abitano dei ragni giganti (Manuale Base, pag. 96), "
              "i figli più anziani di Saak’shal. Sono la metà dei personaggi, arrotondata per eccesso. In agguato nelle "
              "buie fessure, attendono che i personaggi inizino a esplorare la stanza prima di tendere loro un’imboscata "
              "(Manuale Base, pag. 43). Il gruppo subisce un castigo ai tiri di CONSAPEVOLEZZA.\n\n"
              "✦ Bozzoli: La progenie di Saak’shal ha raccolto umani e orchi morti in spessi bozzoli di ragnatele per "
              "mangiarli più tardi. Superare un tiro di GUARIRE rivela che i corpi non hanno ferite visibili perché le "
              "vittime sono morte per il veleno delle bestie. I personaggi che esaminano i corpi possono trovare ricchezze "
              "pari a un tesoro.\n\n"
              "✦ Il Brigante Sopravvissuto: Improvvisamente, uno dei corpi nei bozzoli si sveglia e urla in preda al "
              "terrore. Tutti i personaggi devono tirare su VOL per resistere alla paura. Il “cadavere” è vivo ed è uno "
              "dei briganti che hanno rapito Roric. Implora il gruppo di liberarlo. “Vi prego, prima che tornino! Farò "
              "di tutto! Non lasciatemi qui!” Se il bandito viene liberato, infrangerà ogni promessa fatta e scapperà "
              "alla prima occasione. Se gli viene fatta pressione, ammetterà di aver partecipato al rapimento del bambino, "
              "ma dirà che non era una sua idea.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Fight ragni giganti",
            targetSceneIndex: 10,
            icon: Icons.warning_amber_rounded,
          ),
          DirectionButtonData(
            label: "Mostra brigante",
            targetSceneIndex: 10,
            icon: Icons.person_outline,
          ),
          DirectionButtonData(
            label: "Vai a Sud: Tana dei Ragnetti (#8)",
            targetSceneIndex: 9,
            icon: Icons.south,
          ),
          DirectionButtonData(
            label: "Vai a Ovest: Nido del Ragno Matriarca (#10)",
            targetSceneIndex: 11,
            icon: Icons.west,
          ),
        ],
      ),
      // Scene 11: 10. NIDO DEL RAGNO MATRIARCA
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_matriarca.jpg',
        musicTrackId: 'tema_saakshal',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 10. NIDO DEL RAGNO MATRIARCA",
          readAloud:
              "10. NIDO DEL RAGNO MATRIARCA\n"
              "Una luce fioca illumina appena quella che sembra essere un’ampia grotta. La parete più lontana è ricoperta di "
              "ragnatele dalle quali pende un piccolo bozzolo. Notate la sagoma di qualcosa di molto grande che si muove fra le "
              "ombre, quando una voce flebile parla nella vostra testa, come se vi stesse sussurrando in entrambe le orecchie. "
              "“Piccole creature... Perché avete invaso la nostra dimora?”\n"
              "Dall’abisso emerge un orribile ragno, grande quanto due cavalli grassi e con altrettante zampe. Il ragno "
              "si appoggia con le zampe alle pareti mentre incombe sopra di voi.",
          bodyText:
              "✦ Saak’shal: L’antica matriarca vive in queste grotte sotto la Foresta di Ferro da molto prima che gli umani "
              "arrivassero nella Valle Nebbiosa. Dopo aver realizzato che i personaggi devono essere abili per essere giunti "
              "fino a lei, vuole sapere chi siano e cosa ci facciano lì. Saak’shal può leggere i loro pensieri e ringhia se "
              "mentono. Non vuole combattere, ma si difenderà con ferocia se verrà attaccata.\n\n"
              "✦ Roric: Il bambino, terrorizzato, è appeso nel bozzolo dietro la matriarca, tenuto da parte come delizioso "
              "spuntino. È possibile SGATTAIOLARE fino a lui se Saak’shal viene distratta, ma il ragno reagisce violentemente "
              "se se ne accorge.\n\n"
              "✦ Negoziazione: Se i personaggi spiegano che stanno cercando il piccolo Roric e/o un pezzo della statuetta "
              "draconica, Saak’shal offre loro un accordo: otterranno ciò che vogliono se prima uccideranno un gruppo di "
              "orchi che si è insediato in un’altra parte della caverna (luogo #12, la Fortezza). Manterrà la promessa se la "
              "missione verrà portata a termine.\n\n"
              "✦ Leggende: Saak’shal conosce tutto ciò che c’è da sapere sulla Valle Nebbiosa. Può raccontare la leggenda "
              "di Um-Durman (pag. 9) e anche dei pettegolezzi sui luoghi d’avventura (pag. 17).\n\n"
              "✦ Il Tesoro di Saak’shal: In fondo alla caverna ci sono numerosi tesori che Saak’shal ha ammassato nel corso "
              "degli anni. L’intera ricchezza equivale a sei tesori, ma non può essere ottenuta senza prima uccidere l’antico ragno.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Fight matriarca",
            targetSceneIndex: 11,
            icon: Icons.warning_amber_rounded,
          ),
          DirectionButtonData(
            label: "Rivela Matriarca",
            targetSceneIndex: 11,
            icon: Icons.visibility,
          ),
          DirectionButtonData(
            label: "Mostra profezie",
            targetSceneIndex: 11,
            icon: Icons.auto_awesome,
          ),
          DirectionButtonData(
            label: "Vai a Est: Ponte Intrecciato (#11)",
            targetSceneIndex: 12,
            icon: Icons.east,
          ),
          DirectionButtonData(
            label: "Vai a Sud: Nido della Progenie (#9)",
            targetSceneIndex: 10,
            icon: Icons.south,
          ),
        ],
      ),
      // Scene 12: 11. PONTE INTRECCIATO
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_ponte.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 11. PONTE INTRECCIATO",
          readAloud:
              "11. PONTE INTRECCIATO\n"
              "La galleria cede il posto a un pozzo oscuro che sembra senza fondo. "
              "Spesse ragnatele formano un ponte verso l’altro lato, dove un cunicolo sparisce dentro la montagna.",
          bodyText:
              "✦ Il Ponte di Ragnatele: Il ponte di ragnatele dondola sotto il peso dei personaggi. Descrivi come le spesse "
              "reti appiccicose siano tutto ciò che li separa dal vuoto sottostante. Le ragnatele sono resistenti e non cedono, "
              "ma muoversi sopra di esse è difficile e richiede di superare un tiro di ACROBAZIA. Chi fallisce, scivola "
              "nell’abisso, ma può salvarsi superando un tiro di SFUGGIRE. Ogni personaggio sul ponte può tentare di afferrare "
              "una persona che sta cadendo con un tiro ACROBAZIA, ma solo una volta. Se tutti i tiri falliscono, la vittima "
              "cade per 12 metri fino a un lago sotterraneo e subisce 3D6 danni da caduta.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Vai a Est: La Fortezza (#12)",
            targetSceneIndex: 8,
            icon: Icons.east,
          ),
          DirectionButtonData(
            label: "Vai a Ovest: Nido del Ragno Matriarca (#10)",
            targetSceneIndex: 11,
            icon: Icons.west,
          ),
        ],
      ),
      // Scene 13: 2. GALLERIA DELLA CAVERNA (Sponda Nord del Fiume -> Caverna delle Reliquie)
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_galleria.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - 2. GALLERIA DELLA CAVERNA (SPONDA NORD)",
          readAloud:
              "2. GALLERIA DELLA CAVERNA\n"
              "La galleria prosegue profonda nella roccia e si inclina ripidamente verso il basso. "
              "È fredda, umida e completamente buia. Le pareti gocciolano di umidità e c’è un odore stantio di alghe.",
          bodyText:
              "✦ Evento Casuale: Tira un D10 sulla tabella in alto per ogni intervallo completo passato in una galleria.",
        ),
        gmActions: [
          DirectionButtonData(
            label: "Vai indietro: Fiume Sotterraneo (#5)",
            targetSceneIndex: 4,
            icon: Icons.arrow_back,
          ),
          DirectionButtonData(
            label: "Vai avanti: Caverna delle Reliquie (#7)",
            targetSceneIndex: 6,
            icon: Icons.arrow_forward,
          ),
        ],
      ),
      // Scene 14: MAPPA COMPLETA DELLA CAVERNA DELL'ORACOLO
      SceneData(
        backgroundAsset: 'assets/images/caverna_oracolo_mappa.jpg',
        gmNotes: GmNotesData(
          sectionTitle: "CAVERNA DELL'ORACOLO - MAPPA COMPLETA",
          readAloud: "Mappa completa della Caverna dell'Oracolo (zone 1–12).",
          bodyText:
              "Usa il pulsante in basso a sinistra 'TORNA ALLA SCENA' per tornare esattamente alla stanza in cui ti trovavi.",
        ),
      ),
    ],
  ),
};
