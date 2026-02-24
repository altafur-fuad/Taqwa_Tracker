/// Hisnul Muslim — Fortress of the Muslim
/// Categorized dua collection with Arabic text, BN/EN translations.
library;

class HisnulCategory {
  final String id;
  final String nameEn;
  final String nameBn;
  final String icon;
  final List<HisnulDua> duas;

  const HisnulCategory({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    required this.icon,
    required this.duas,
  });
}

class HisnulDua {
  final String arabic;
  final String meaningBn;
  final String meaningEn;
  final String reference;

  const HisnulDua({
    required this.arabic,
    required this.meaningBn,
    required this.meaningEn,
    required this.reference,
  });
}

class HisnulMuslimData {
  static const List<HisnulCategory> categories = [
    // 1. Waking Up
    HisnulCategory(
      id: 'waking',
      nameEn: 'Upon Waking Up',
      nameBn: 'ঘুম থেকে জাগার দুআ',
      icon: '🌅',
      duas: [
        HisnulDua(
          arabic:
              'الحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
          meaningBn:
              'সকল প্রশংসা আল্লাহর, যিনি আমাদের মৃত্যুর পর (ঘুম) জীবিত করেছেন এবং তাঁরই কাছে পুনরুত্থান।',
          meaningEn:
              'All praise is for Allah who gave us life after death (sleep) and unto Him is the resurrection.',
          reference: 'Bukhari 6324',
        ),
        HisnulDua(
          arabic:
              'لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
          meaningBn:
              'আল্লাহ ছাড়া কোনো ইলাহ নেই, তিনি একক, তাঁর কোনো শরীক নেই। রাজত্ব তাঁরই, প্রশংসা তাঁরই এবং তিনি সবকিছুর উপর ক্ষমতাবান।',
          meaningEn:
              'There is no god but Allah alone, with no partner. To Him belongs the dominion and praise, and He is over all things capable.',
          reference: 'Bukhari 6312',
        ),
      ],
    ),

    // 2. Before Sleeping
    HisnulCategory(
      id: 'sleeping',
      nameEn: 'Before Sleeping',
      nameBn: 'ঘুমানোর আগের দুআ',
      icon: '🌙',
      duas: [
        HisnulDua(
          arabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
          meaningBn:
              'হে আল্লাহ, আপনার নামে আমি মৃত্যুবরণ করি (ঘুমাই) এবং জীবিত হই (জেগে উঠি)।',
          meaningEn: 'In Your name, O Allah, I die and I live.',
          reference: 'Bukhari 6324',
        ),
        HisnulDua(
          arabic: 'اللَّهُمَّ قِنِي عَذَابَكَ يَوْمَ تَبْعَثُ عِبَادَكَ',
          meaningBn:
              'হে আল্লাহ, আমাকে আপনার শাস্তি থেকে রক্ষা করুন সেই দিন যেদিন আপনি আপনার বান্দাদের পুনরুত্থিত করবেন।',
          meaningEn:
              'O Allah, protect me from Your punishment on the Day You resurrect Your servants.',
          reference: 'Abu Dawud 5045',
        ),
        HisnulDua(
          arabic: 'اللَّهُمَّ بِاسْمِكَ أَمُوتُ وَأَحْيَا',
          meaningBn: 'হে আল্লাহ, আপনার নামে আমি মরি (ঘুমাই) এবং বাঁচি (জাগি)।',
          meaningEn: 'O Allah, in Your name I die and I live.',
          reference: 'Bukhari 6325',
        ),
      ],
    ),

    // 3. Entering Toilet
    HisnulCategory(
      id: 'toilet',
      nameEn: 'Entering & Leaving Toilet',
      nameBn: 'টয়লেটে প্রবেশ ও বের হওয়ার দুআ',
      icon: '🚻',
      duas: [
        HisnulDua(
          arabic:
              'بِسْمِ اللَّهِ اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ',
          meaningBn:
              'আল্লাহর নামে। হে আল্লাহ, আমি পুরুষ ও মহিলা জিনদের অনিষ্ট থেকে আপনার আশ্রয় চাই।',
          meaningEn:
              'In the name of Allah. O Allah, I seek refuge in You from evil male and female jinn.',
          reference: 'Bukhari 6322',
        ),
        HisnulDua(
          arabic: 'غُفْرَانَكَ',
          meaningBn:
              'হে আল্লাহ, আমি আপনার ক্ষমা প্রার্থনা করি। (টয়লেট থেকে বের হয়ে)',
          meaningEn: 'I seek Your forgiveness. (upon leaving)',
          reference: 'Abu Dawud 30',
        ),
      ],
    ),

    // 4. Before Wudu
    HisnulCategory(
      id: 'wudu',
      nameEn: 'Wudu (Ablution)',
      nameBn: 'ওযুর দুআ',
      icon: '💧',
      duas: [
        HisnulDua(
          arabic: 'بِسْمِ اللَّهِ',
          meaningBn: 'আল্লাহর নামে। (ওযু শুরুতে)',
          meaningEn: 'In the name of Allah. (before starting wudu)',
          reference: 'Abu Dawud 101',
        ),
        HisnulDua(
          arabic:
              'أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ',
          meaningBn:
              'আমি সাক্ষ্য দিচ্ছি যে, আল্লাহ ছাড়া কোনো ইলাহ নেই, তিনি একক, তাঁর কোনো শরীক নেই। আমি আরও সাক্ষ্য দিচ্ছি যে, মুহাম্মাদ তাঁর বান্দা ও রাসূল। (ওযু শেষে)',
          meaningEn:
              'I bear witness that none has the right to be worshipped but Allah alone, with no partner, and I bear witness that Muhammad is His servant and messenger. (after wudu)',
          reference: 'Muslim 234',
        ),
      ],
    ),

    // 5. Entering Masjid
    HisnulCategory(
      id: 'masjid',
      nameEn: 'Entering & Leaving Masjid',
      nameBn: 'মসজিদে প্রবেশ ও বের হওয়ার দুআ',
      icon: '🕌',
      duas: [
        HisnulDua(
          arabic: 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ',
          meaningBn:
              'হে আল্লাহ, আমার জন্য আপনার রহমতের দরজা খুলে দিন। (প্রবেশকালে)',
          meaningEn:
              'O Allah, open the gates of Your mercy for me. (upon entering)',
          reference: 'Muslim 713',
        ),
        HisnulDua(
          arabic: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ',
          meaningBn:
              'হে আল্লাহ, আমি আপনার অনুগ্রহ প্রার্থনা করি। (বের হওয়ার সময়)',
          meaningEn: 'O Allah, I ask You of Your bounty. (upon leaving)',
          reference: 'Muslim 713',
        ),
      ],
    ),

    // 6. Before & After Eating
    HisnulCategory(
      id: 'eating',
      nameEn: 'Before & After Eating',
      nameBn: 'খাওয়ার আগে ও পরে দুআ',
      icon: '🍽️',
      duas: [
        HisnulDua(
          arabic: 'بِسْمِ اللَّهِ',
          meaningBn: 'আল্লাহর নামে। (খাওয়ার আগে)',
          meaningEn: 'In the name of Allah. (before eating)',
          reference: 'Abu Dawud 3767',
        ),
        HisnulDua(
          arabic: 'بِسْمِ اللَّهِ فِي أَوَّلِهِ وَآخِرِهِ',
          meaningBn: 'শুরুতে ও শেষে আল্লাহর নামে। (ভুলে গেলে)',
          meaningEn:
              'In the name of Allah at its beginning and end. (if forgotten)',
          reference: 'Abu Dawud 3767',
        ),
        HisnulDua(
          arabic:
              'الحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنِي هَذَا وَرَزَقَنِيهِ مِنْ غَيْرِ حَوْلٍ مِنِّي وَلَا قُوَّةٍ',
          meaningBn:
              'সকল প্রশংসা আল্লাহর যিনি আমাকে এই খাবার খাইয়েছেন এবং আমার কোনো শক্তি বা ক্ষমতা ছাড়াই এটি আমাকে রিজিক দিয়েছেন।',
          meaningEn:
              'All praise is for Allah who fed me this and provided me with it, without any power or might from me.',
          reference: 'Abu Dawud 4023',
        ),
      ],
    ),

    // 7. Travelling
    HisnulCategory(
      id: 'travel',
      nameEn: 'Travel',
      nameBn: 'সফরের দুআ',
      icon: '✈️',
      duas: [
        HisnulDua(
          arabic:
              'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُونَ',
          meaningBn:
              'পবিত্র সেই সত্তা যিনি এটিকে আমাদের বশীভূত করেছেন, অন্যথায় আমরা এটিকে বশীভূত করতে সক্ষম ছিলাম না। আমরা অবশ্যই আমাদের রবের কাছে ফিরে যাবো।',
          meaningEn:
              'Glory to the One who has placed this at our service, and we could never have accomplished this by ourselves. Indeed, to our Lord we will surely return.',
          reference: 'Az-Zukhruf 43:13-14',
        ),
        HisnulDua(
          arabic:
              'اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى',
          meaningBn:
              'হে আল্লাহ, আমরা এই সফরে আপনার কাছে পুণ্য ও তাকওয়া চাচ্ছি।',
          meaningEn:
              'O Allah, we ask You in this journey for righteousness and piety.',
          reference: 'Muslim 1342',
        ),
      ],
    ),

    // 8. When it Rains
    HisnulCategory(
      id: 'rain',
      nameEn: 'When it Rains',
      nameBn: 'বৃষ্টির সময় দুআ',
      icon: '🌧️',
      duas: [
        HisnulDua(
          arabic: 'اللَّهُمَّ صَيِّبًا نَافِعًا',
          meaningBn: 'হে আল্লাহ, বরকতময় বৃষ্টি বর্ষণ করুন।',
          meaningEn: 'O Allah, let it be a beneficial rain.',
          reference: 'Bukhari 1032',
        ),
        HisnulDua(
          arabic: 'مُطِرْنَا بِفَضْلِ اللَّهِ وَرَحْمَتِهِ',
          meaningBn: 'আল্লাহর অনুগ্রহে ও রহমতে আমাদের উপর বৃষ্টি হয়েছে।',
          meaningEn: 'We have been given rain by the grace and mercy of Allah.',
          reference: 'Bukhari 846',
        ),
      ],
    ),

    // 9. When Sick / Visiting Sick
    HisnulCategory(
      id: 'illness',
      nameEn: 'Illness & Pain',
      nameBn: 'অসুস্থতার দুআ',
      icon: '🏥',
      duas: [
        HisnulDua(
          arabic:
              'أَذْهِبِ الْبَاسَ رَبَّ النَّاسِ وَاشْفِ أَنْتَ الشَّافِي لَا شِفَاءَ إِلَّا شِفَاؤُكَ شِفَاءً لَا يُغَادِرُ سَقَمًا',
          meaningBn:
              'হে মানুষের রব, কষ্ট দূর করুন। আরোগ্য দান করুন, আপনিই আরোগ্যদাতা। আপনার আরোগ্য ছাড়া কোনো আরোগ্য নেই। এমন আরোগ্য দিন যা কোনো রোগ অবশিষ্ট না রাখে।',
          meaningEn:
              'Remove the affliction, O Lord of mankind. Cure, for You are the Curer. There is no cure except Your cure - a cure which does not leave any sickness.',
          reference: 'Bukhari 5675',
        ),
        HisnulDua(
          arabic: 'لَا بَأْسَ طَهُورٌ إِنْ شَاءَ اللَّهُ',
          meaningBn: 'কোনো চিন্তা নেই, ইনশাআল্লাহ এটি পবিত্রতা (গুনাহ মোচন)।',
          meaningEn: 'No worry, it is a purification, if Allah wills.',
          reference: 'Bukhari 5656',
        ),
      ],
    ),

    // 10. Istikhara
    HisnulCategory(
      id: 'istikhara',
      nameEn: 'Istikhara (Guidance)',
      nameBn: 'ইস্তিখারার দুআ',
      icon: '🤲',
      duas: [
        HisnulDua(
          arabic:
              'اللَّهُمَّ إِنِّي أَسْتَخِيرُكَ بِعِلْمِكَ، وَأَسْتَقْدِرُكَ بِقُدْرَتِكَ، وَأَسْأَلُكَ مِنْ فَضْلِكَ الْعَظِيمِ، فَإِنَّكَ تَقْدِرُ وَلَا أَقْدِرُ، وَتَعْلَمُ وَلَا أَعْلَمُ، وَأَنْتَ عَلَّامُ الْغُيُوبِ',
          meaningBn:
              'হে আল্লাহ, আমি আপনার জ্ঞানের মাধ্যমে আপনার কাছে কল্যাণ চাচ্ছি, আপনার কুদরতের মাধ্যমে শক্তি চাচ্ছি এবং আপনার মহান অনুগ্রহ প্রার্থনা করছি। আপনি সক্ষম আর আমি অক্ষম, আপনি জানেন আর আমি জানি না, আপনি গায়েবের জ্ঞানী।',
          meaningEn:
              'O Allah, I seek Your guidance through Your knowledge, I seek ability through Your power, and I ask You of Your great bounty. You are capable and I am not, You know and I do not, and You are the Knower of the unseen.',
          reference: 'Bukhari 1162',
        ),
      ],
    ),

    // 11. Entering & Leaving Home
    HisnulCategory(
      id: 'home',
      nameEn: 'Entering & Leaving Home',
      nameBn: 'ঘরে প্রবেশ ও বের হওয়ার দুআ',
      icon: '🏠',
      duas: [
        HisnulDua(
          arabic:
              'بِسْمِ اللَّهِ وَلَجْنَا، وَبِسْمِ اللَّهِ خَرَجْنَا، وَعَلَى اللَّهِ رَبِّنَا تَوَكَّلْنَا',
          meaningBn:
              'আল্লাহর নামে আমরা প্রবেশ করলাম, আল্লাহর নামে বের হলাম এবং আমাদের রব আল্লাহর উপর ভরসা করলাম।',
          meaningEn:
              'In the name of Allah we enter, in the name of Allah we leave, and upon Allah our Lord we rely.',
          reference: 'Abu Dawud 5096',
        ),
        HisnulDua(
          arabic:
              'بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
          meaningBn:
              'আল্লাহর নামে, আমি আল্লাহর উপর ভরসা করলাম। আল্লাহর সাহায্য ছাড়া কোনো উপায় ও শক্তি নেই। (বের হওয়ার সময়)',
          meaningEn:
              'In the name of Allah, I rely on Allah. There is no power or ability except with Allah. (upon leaving)',
          reference: 'Abu Dawud 5095',
        ),
      ],
    ),

    // 12. Anxiety & Distress
    HisnulCategory(
      id: 'anxiety',
      nameEn: 'Anxiety & Distress',
      nameBn: 'দুশ্চিন্তা ও কষ্টের দুআ',
      icon: '😰',
      duas: [
        HisnulDua(
          arabic:
              'لَا إِلَٰهَ إِلَّا اللَّهُ الْعَظِيمُ الْحَلِيمُ، لَا إِلَٰهَ إِلَّا اللَّهُ رَبُّ الْعَرْشِ الْعَظِيمِ، لَا إِلَٰهَ إِلَّا اللَّهُ رَبُّ السَّمَاوَاتِ وَرَبُّ الْأَرْضِ وَرَبُّ الْعَرْشِ الْكَرِيمِ',
          meaningBn:
              'আল্লাহ ছাড়া কোনো ইলাহ নেই, যিনি মহান ও সহনশীল। আল্লাহ ছাড়া কোনো ইলাহ নেই, যিনি মহান আরশের রব। আল্লাহ ছাড়া কোনো ইলাহ নেই, যিনি আসমান-যমীন ও সম্মানিত আরশের রব।',
          meaningEn:
              'There is no god but Allah, the Great, the Forbearing. There is no god but Allah, Lord of the Mighty Throne. There is no god but Allah, Lord of the heavens, earth, and Noble Throne.',
          reference: 'Bukhari 6346',
        ),
        HisnulDua(
          arabic:
              'اللَّهُمَّ رَحْمَتَكَ أَرْجُو فَلَا تَكِلْنِي إِلَى نَفْسِي طَرْفَةَ عَيْنٍ وَأَصْلِحْ لِي شَأْنِي كُلَّهُ لَا إِلَٰهَ إِلَّا أَنْتَ',
          meaningBn:
              'হে আল্লাহ, আমি আপনার রহমতের প্রত্যাশী। এক মুহূর্তের জন্যও আমাকে আমার নিজের উপর ছেড়ে দেবেন না। আমার সকল বিষয় সংশোধন করে দিন। আপনি ছাড়া কোনো ইলাহ নেই।',
          meaningEn:
              'O Allah, I hope for Your mercy. Do not leave me to myself even for the blink of an eye. Rectify all of my affairs. There is no god but You.',
          reference: 'Abu Dawud 5090',
        ),
      ],
    ),

    // 13. After Azan
    HisnulCategory(
      id: 'azan',
      nameEn: 'After Adhan',
      nameBn: 'আযানের পরের দুআ',
      icon: '📢',
      duas: [
        HisnulDua(
          arabic:
              'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
          meaningBn:
              'হে আল্লাহ, এই পরিপূর্ণ আহ্বান ও প্রতিষ্ঠিত নামাযের রব! মুহাম্মাদকে ওয়াসীলা ও শ্রেষ্ঠত্ব দান করুন এবং তাঁকে সেই প্রশংসিত মাকামে পৌঁছান যার প্রতিশ্রুতি আপনি দিয়েছেন।',
          meaningEn:
              'O Allah, Lord of this perfect call and established prayer, grant Muhammad the intercession and favor, and raise him to the praised station You have promised him.',
          reference: 'Bukhari 614',
        ),
      ],
    ),

    // 14. Before & After Salah
    HisnulCategory(
      id: 'salah',
      nameEn: 'Before & After Salah',
      nameBn: 'নামাযের আগে ও পরে দুআ',
      icon: '🙏',
      duas: [
        HisnulDua(
          arabic:
              'سُبْحَانَ اللَّهِ (٣٣) وَالحَمْدُ لِلَّهِ (٣٣) وَاللَّهُ أَكْبَرُ (٣٣)',
          meaningBn:
              'সুবহানাল্লাহ (৩৩ বার), আলহামদুলিল্লাহ (৩৩ বার), আল্লাহু আকবার (৩৩ বার) — নামাযের পরে।',
          meaningEn:
              'SubhanAllah (33), Alhamdulillah (33), Allahu Akbar (33) — after prayer.',
          reference: 'Muslim 596',
        ),
        HisnulDua(
          arabic: 'أَسْتَغْفِرُ اللَّهَ (٣)',
          meaningBn: 'আস্তাগফিরুল্লাহ (৩ বার) — নামায শেষে।',
          meaningEn: 'I seek forgiveness from Allah (3 times) — after prayer.',
          reference: 'Muslim 591',
        ),
      ],
    ),

    // 15. For Parents
    HisnulCategory(
      id: 'parents',
      nameEn: 'For Parents',
      nameBn: 'পিতামাতার জন্য দুআ',
      icon: '👨‍👩‍👧',
      duas: [
        HisnulDua(
          arabic: 'رَبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا',
          meaningBn:
              'হে আমার রব! তাদের প্রতি দয়া করুন যেমন তারা আমাকে শৈশবে লালন-পালন করেছেন।',
          meaningEn:
              'My Lord, have mercy upon them as they brought me up when I was small.',
          reference: 'Al-Isra 17:24',
        ),
        HisnulDua(
          arabic:
              'رَبِّ اغْفِرْ لِي وَلِوَالِدَيَّ وَلِلْمُؤْمِنِينَ يَوْمَ يَقُومُ الْحِسَابُ',
          meaningBn:
              'হে আমার রব! আমাকে, আমার পিতামাতাকে এবং সকল মুমিনকে ক্ষমা করুন সেই দিন যেদিন হিসাব কায়েম হবে।',
          meaningEn:
              'My Lord, forgive me and my parents and the believers on the Day when the account is established.',
          reference: 'Ibrahim 14:41',
        ),
      ],
    ),

    // 16. Forgiveness
    HisnulCategory(
      id: 'forgiveness',
      nameEn: 'Seeking Forgiveness',
      nameBn: 'ক্ষমা প্রার্থনার দুআ',
      icon: '🤲',
      duas: [
        HisnulDua(
          arabic:
              'رَبِّ اغْفِرْ لِي وَتُبْ عَلَيَّ إِنَّكَ أَنْتَ التَّوَّابُ الْغَفُورُ',
          meaningBn:
              'হে আমার রব, আমাকে ক্ষমা করুন এবং আমার তওবা কবুল করুন। নিশ্চয়ই আপনি অত্যন্ত তওবা কবুলকারী, ক্ষমাশীল।',
          meaningEn:
              'My Lord, forgive me and accept my repentance. Indeed, You are the Accepting of repentance, the Forgiving.',
          reference: 'Tirmidhi 3434',
        ),
        HisnulDua(
          arabic:
              'أَسْتَغْفِرُ اللَّهَ الَّذِي لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ وَأَتُوبُ إِلَيْهِ',
          meaningBn:
              'আমি আল্লাহর কাছে ক্ষমা চাই, যিনি ছাড়া কোনো ইলাহ নেই, যিনি চিরঞ্জীব, সর্বসত্তার ধারক, এবং আমি তাঁর কাছে তওবা করি।',
          meaningEn:
              'I seek forgiveness from Allah, there is no god but He, the Ever-Living, the Sustainer, and I repent to Him.',
          reference: 'Abu Dawud 1517',
        ),
      ],
    ),
  ];
}
