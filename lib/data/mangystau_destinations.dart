import '../models/destination.dart';

class MangystauDestinations {
  static List<Destination> getDestinations() {
    return [
      Destination(
        id: '1',
        name: 'Бозжыра',
        description: 'Ерекше табиғи құбылыс - ақ түсті шыңдар мен каньондар',
        imageUrl: 'https://nationalgeographic.kz/wp-content/uploads/2023/11/sha0125.jpg',
        rating: 4.9,
        latitude: 43.5167,
        longitude: 52.0833,
        detailedDescription:
            'Бозжыра - бұл Маңғыстау облысындағы ең танымал туристік нысандардың бірі. Мұнда сіз керемет табиғи пейзаждарды көре аласыз: ақ түсті шыңдар, терең каньондар және керемет көріністер. Бұл жер фотографтар мен табиғат сүйгіштер үшін шынайы жұмақ.',
        bestTimeToVisit: 'Сәуір-мамыр және қыркүйек-қазан айлары',
        attractions: [
          'Ақ шыңдар',
          'Терең каньондар',
          'Фотосессия',
          'Табиғатты зерттеу',
        ],
      ),
      Destination(
        id: '2',
        name: 'Шерқала',
        description: 'Тау-қамал - тарихи және табиғи ескерткіш',
        imageUrl: 'https://nationalgeographic.kz/wp-content/uploads/2023/07/ysh_8434-1-2.jpg',
        rating: 4.8,
        latitude: 43.5833,
        longitude: 52.1167,
        detailedDescription:
            'Шерқала - бұл Маңғыстау облысындағы ең танымал таулардың бірі. Оның пішіні қамалға ұқсайды, сондықтан ол "Шерқала" (қамал тауы) деп аталады. Бұл жерде сіз керемет көріністерді көре аласыз және тарихи орындарды зерттей аласыз.',
        bestTimeToVisit: 'Наурыз-мамыр және қыркүйек-қазан',
        attractions: [
          'Тауға көтерілу',
          'Тарихи орындар',
          'Көріністер',
          'Фотосуреттер',
        ],
      ),
      Destination(
        id: '3',
        name: 'Тамшалы каньоны',
        description: 'Терең каньон су көзімен - табиғаттың кереметі',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSFlmGRVNjg2JuQrje499UiW0kze5UQX2ThtQ&s',
        rating: 4.7,
        latitude: 43.4500,
        longitude: 52.2000,
        detailedDescription:
            'Тамшалы каньоны - бұл Маңғыстау облысындағы ең әдемі каньондардың бірі. Мұнда су көзі бар, ол шөлде нағыз құбылыс. Каньонның биіктігі 100 метрге жетеді, ал оның ішінде су көзі бар.',
        bestTimeToVisit: 'Сәуір-маусым және қыркүйек-қазан',
        attractions: [
          'Су көзі',
          'Каньонға түсу',
          'Табиғатты зерттеу',
          'Суретке түсіру',
        ],
      ),
      Destination(
        id: '4',
        name: 'Бекет-Ата мешіті',
        description: 'Жер асты мешіті - тарихи және діни орын',
        imageUrl: 'https://kazislam.kz/wp-content/uploads/2014/06/beket-ata.jpg',
        rating: 4.6,
        latitude: 43.6000,
        longitude: 52.1500,
        detailedDescription:
            'Бекет-Ата мешіті - бұл Маңғыстау облысындағы ең танымал діни орындардың бірі. Бұл жер асты мешіті, ол тау ішінде қашалған. Бекет-Ата - бұл қазақ халқының құрметті ұстазы, оның қабірі осы жерде орналасқан.',
        bestTimeToVisit: 'Жыл бойы',
        attractions: [
          'Мешітке бару',
          'Діни сапар',
          'Тарихты зерттеу',
          'Дұға оқу',
        ],
      ),
      Destination(
        id: '5',
        name: 'Актау',
        description: 'Каспий теңізінің жағасындағы қала',
        imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/5/58/Aktau_Light_house_Caspian_Sea.jpg',
        rating: 4.5,
        latitude: 43.6500,
        longitude: 51.2000,
        detailedDescription:
            'Актау - бұл Маңғыстау облысының орталығы және Каспий теңізінің жағасындағы үлкен қала. Мұнда сіз теңіз пляждарын, қаланың тарихи орындарын және заманауи инфрақұрылымды көре аласыз.',
        bestTimeToVisit: 'Маусым-тамыз (теңіз маусымы)',
        attractions: [
          'Теңіз пляждары',
          'Қала көріністері',
          'Ресторандар',
          'Мұражайлар',
        ],
      ),
      Destination(
        id: '6',
        name: 'Түпқараған',
        description: 'Тарихи қала - Каспий теңізінің жағасында',
        imageUrl: 'https://rutraveller.ru/icache/place/1/999/071/199971_608x608.jpg',
        rating: 4.4,
        latitude: 44.5167,
        longitude: 50.2667,
        detailedDescription:
            'Түпқараған - бұл Маңғыстау облысындағы тарихи қала. Бұл жерде сіз ежелгі қала қалдықтарын, тарихи ескерткіштерді және Каспий теңізінің керемет көріністерін көре аласыз.',
        bestTimeToVisit: 'Сәуір-қазан',
        attractions: [
          'Тарихи орындар',
          'Теңіз көріністері',
          'Археологиялық орындар',
          'Фотосуреттер',
        ],
      ),
      Destination(
        id: '7',
        name: 'Қарақия каньоны',
        description: 'Терең каньон - табиғаттың кереметі',
        imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/d/df/View_of_Karagiye_Depression.JPG',
        rating: 4.7,
        latitude: 43.4000,
        longitude: 52.3000,
        detailedDescription:
            'Қарақия каньоны - бұл Маңғыстау облысындағы ең терең каньондардың бірі. Оның тереңдігі 150 метрге жетеді. Мұнда сіз керемет табиғи пейзаждарды көре аласыз және каньонға түсіп, оның ішінде жүруге болады.',
        bestTimeToVisit: 'Сәуір-маусым және қыркүйек-қазан',
        attractions: [
          'Каньонға түсу',
          'Табиғатты зерттеу',
          'Фотосуреттер',
          'Жаяу саяхат',
        ],
      ),
      Destination(
        id: '8',
        name: 'Ақтау пляжтары',
        description: 'Каспий теңізінің әдемі пляжтары',
        imageUrl: 'https://turistas.me/uploads/touristic_materials/big_webp/eJUVdYt7i5HyZSBNml45.webp',
        rating: 4.6,
        latitude: 43.6500,
        longitude: 51.2000,
        detailedDescription:
            'Актау пляжтары - бұл Каспий теңізінің жағасындағы ең әдемі пляжтар. Мұнда сіз күнге жатуға, теңізде жүзуге және демалуға болады. Пляжтар таза және әдемі.',
        bestTimeToVisit: 'Маусым-тамыз',
        attractions: [
          'Теңізде жүзу',
          'Күнге жату',
          'Су спорттары',
          'Демалу',
        ],
      ),
    ];
  }
}

