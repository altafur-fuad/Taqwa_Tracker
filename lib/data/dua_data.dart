/// Morning and Evening Duas (সকাল-সন্ধ্যার দুআ)
/// Based on authentic Hadith collections and Hisnul Muslim references.
library;

class DuaItem {
  final String arabic;
  final String transliterationBn;
  final String meaningBn;
  final String meaningEn;
  final int repeatCount;
  final String reference;

  const DuaItem({
    required this.arabic,
    required this.transliterationBn,
    required this.meaningBn,
    required this.meaningEn,
    this.repeatCount = 1,
    required this.reference,
  });
}

class DuaData {
  static const List<DuaItem> morningDuas = [
    DuaItem(
      arabic:
          'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
      transliterationBn:
          'আসবাহনা ওয়া আসবাহাল মুলকু লিল্লাহ, ওয়াল হামদু লিল্লাহ, লা ইলাহা ইল্লাল্লাহু ওয়াহদাহু লা শারিকা লাহু, লাহুল মুলকু ওয়া লাহুল হামদু ওয়া হুয়া আলা কুল্লি শাইইন ক্বাদির',
      meaningBn:
          'আমরা সকালে উপনীত হয়েছি এবং সমগ্র রাজত্ব আল্লাহর জন্য। সকল প্রশংসা আল্লাহর। আল্লাহ ছাড়া কোনো ইলাহ নেই, তিনি একক, তাঁর কোনো শরীক নেই। রাজত্ব তাঁরই, প্রশংসা তাঁরই এবং তিনি সবকিছুর উপর ক্ষমতাবান।',
      meaningEn:
          'We have entered the morning and all sovereignty belongs to Allah. All praise is for Allah. There is no god but Allah alone, with no partner. To Him belongs the dominion and to Him is all praise, and He is over all things capable.',
      reference: 'Abu Dawud 5071',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ',
      transliterationBn:
          'আল্লাহুম্মা বিকা আসবাহনা, ওয়া বিকা আমসাইনা, ওয়া বিকা নাহইয়া, ওয়া বিকা নামুতু, ওয়া ইলাইকান নুশুর',
      meaningBn:
          'হে আল্লাহ, আপনার অনুগ্রহে আমরা সকালে উপনীত হয়েছি, আপনার অনুগ্রহে সন্ধ্যায় উপনীত হই, আপনার অনুগ্রহে জীবিত থাকি, আপনার ইচ্ছায় মৃত্যুবরণ করি এবং আপনার কাছেই আমাদের পুনরুত্থান।',
      meaningEn:
          'O Allah, by You we enter the morning, by You we enter the evening, by You we live, by You we die, and to You is the resurrection.',
      reference: 'Tirmidhi 3391',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَٰهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
      transliterationBn:
          'আল্লাহুম্মা আন্তা রাব্বি লা ইলাহা ইল্লা আন্তা, খালাক্বতানি ওয়া আনা আবদুকা, ওয়া আনা আলা আহদিকা ওয়া ওয়া\'দিকা মাসতাত্বা\'তু, আউযু বিকা মিন শাররি মা সানা\'তু, আবু\'উ লাকা বিনি\'মাতিকা আলাইয়্যা, ওয়া আবু\'উ বিযান্বি ফাগফির লি ফাইন্নাহু লা ইয়াগফিরুয যুনুবা ইল্লা আন্তা',
      meaningBn:
          'হে আল্লাহ, আপনি আমার রব, আপনি ছাড়া কোনো ইলাহ নেই। আপনি আমাকে সৃষ্টি করেছেন এবং আমি আপনার বান্দা। আমি আপনার সাথে কৃত অঙ্গীকারে যথাসাধ্য অটল আছি। আমি আমার কৃতকর্মের অনিষ্ট থেকে আপনার কাছে আশ্রয় চাই। আমার প্রতি আপনার নেয়ামতের স্বীকৃতি দিচ্ছি এবং আমার পাপের স্বীকৃতি দিচ্ছি। আমাকে ক্ষমা করুন, কেননা আপনি ছাড়া কেউ পাপ ক্ষমা করতে পারেন না।',
      meaningEn:
          'O Allah, You are my Lord, there is no god but You. You created me and I am Your servant. I abide by Your covenant and promise as best I can. I seek refuge in You from the evil of what I have done. I acknowledge Your favor upon me and I confess my sins. So forgive me, for none can forgive sins but You.',
      reference: 'Bukhari 6306 (Sayyidul Istighfar)',
    ),
    DuaItem(
      arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
      transliterationBn: 'সুবহানাল্লাহি ওয়া বিহামদিহি',
      meaningBn: 'আল্লাহ পবিত্র এবং তাঁর জন্য সকল প্রশংসা।',
      meaningEn: 'Glory is to Allah and praise is to Him.',
      repeatCount: 100,
      reference: 'Muslim 2692',
    ),
    DuaItem(
      arabic:
          'لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
      transliterationBn:
          'লা ইলাহা ইল্লাল্লাহু ওয়াহদাহু লা শারিকা লাহু, লাহুল মুলকু ওয়া লাহুল হামদু ওয়া হুয়া আলা কুল্লি শাইইন ক্বাদির',
      meaningBn:
          'আল্লাহ ছাড়া কোনো ইলাহ নেই, তিনি একক, তাঁর কোনো শরীক নেই। রাজত্ব তাঁরই, প্রশংসা তাঁরই এবং তিনি সবকিছুর উপর ক্ষমতাবান।',
      meaningEn:
          'There is no god but Allah alone, with no partner. To Him belongs the dominion and to Him is all praise and He is over all things capable.',
      repeatCount: 10,
      reference: 'Bukhari 6403',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعَافِيَةَ فِي الدُّنْيَا وَالْآخِرَةِ',
      transliterationBn:
          'আল্লাহুম্মা ইন্নি আসআলুকাল আফিয়াতা ফিদ দুনইয়া ওয়াল আখিরাহ',
      meaningBn: 'হে আল্লাহ, আমি আপনার কাছে দুনিয়া ও আখিরাতে নিরাপত্তা চাই।',
      meaningEn:
          'O Allah, I ask You for well-being in this world and the Hereafter.',
      reference: 'Ibn Majah 3871',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ عَافِنِي فِي بَدَنِي، اللَّهُمَّ عَافِنِي فِي سَمْعِي، اللَّهُمَّ عَافِنِي فِي بَصَرِي',
      transliterationBn:
          'আল্লাহুম্মা আফিনি ফি বাদানি, আল্লাহুম্মা আফিনি ফি সামঈ, আল্লাহুম্মা আফিনি ফি বাসারি',
      meaningBn:
          'হে আল্লাহ, আমার শরীরকে সুস্থ রাখুন। হে আল্লাহ, আমার শ্রবণশক্তি সুস্থ রাখুন। হে আল্লাহ, আমার দৃষ্টিশক্তি সুস্থ রাখুন।',
      meaningEn:
          'O Allah, grant my body health. O Allah, grant my hearing health. O Allah, grant my sight health.',
      repeatCount: 3,
      reference: 'Abu Dawud 5090',
    ),
    DuaItem(
      arabic:
          'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
      transliterationBn:
          'বিসমিল্লাহিল্লাযি লা ইয়াদ্বুররু মাআসমিহি শাইউন ফিল আরদ্বি ওয়ালা ফিস সামাই ওয়া হুয়াস সামিউল আলিম',
      meaningBn:
          'আল্লাহর নামে, যার নামের বরকতে আসমান ও যমীনের কোনো কিছুই ক্ষতি করতে পারে না। তিনি সর্বশ্রোতা, সর্বজ্ঞ।',
      meaningEn:
          'In the name of Allah, with whose name nothing on earth or in the heavens can cause harm. He is the All-Hearing, the All-Knowing.',
      repeatCount: 3,
      reference: 'Tirmidhi 3388',
    ),
    DuaItem(
      arabic:
          'رَضِيتُ بِاللَّهِ رَبًّا وَبِالْإِسْلَامِ دِينًا وَبِمُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ نَبِيًّا',
      transliterationBn:
          'রাদ্বিতু বিল্লাহি রাব্বান, ওয়া বিল ইসলামি দীনান, ওয়া বিমুহাম্মাদিন সাল্লাল্লাহু আলাইহি ওয়া সাল্লামা নাবিয়্যান',
      meaningBn:
          'আমি আল্লাহকে রব, ইসলামকে দ্বীন এবং মুহাম্মাদ সাল্লাল্লাহু আলাইহি ওয়াসাল্লামকে নবী হিসেবে সন্তুষ্টচিত্তে গ্রহণ করেছি।',
      meaningEn:
          'I am pleased with Allah as my Lord, with Islam as my religion, and with Muhammad (peace be upon him) as my Prophet.',
      repeatCount: 3,
      reference: 'Abu Dawud 5072',
    ),
    DuaItem(
      arabic: 'أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ',
      transliterationBn: 'আস্তাগফিরুল্লাহা ওয়া আতুবু ইলাইহি',
      meaningBn: 'আমি আল্লাহর কাছে ক্ষমা চাই এবং তাঁর কাছে তওবা করি।',
      meaningEn: 'I seek forgiveness from Allah and I repent to Him.',
      repeatCount: 100,
      reference: 'Bukhari 6307',
    ),
    DuaItem(
      arabic:
          'قُلْ هُوَ اللَّهُ أَحَدٌ ، اللَّهُ الصَّمَدُ ، لَمْ يَلِدْ وَلَمْ يُولَدْ ، وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ',
      transliterationBn:
          'কুল হুয়াল্লাহু আহাদ, আল্লাহুস সামাদ, লাম ইয়ালিদ ওয়া লাম ইউলাদ, ওয়া লাম ইয়াকুন লাহু কুফুওয়ান আহাদ',
      meaningBn:
          'বলুন, তিনি আল্লাহ, এক-অদ্বিতীয়। আল্লাহ অমুখাপেক্ষী। তিনি জন্ম দেননি এবং তাঁকে জন্ম দেওয়া হয়নি। তাঁর সমকক্ষ কেউ নেই।',
      meaningEn:
          'Say, He is Allah, the One. Allah, the Eternal. He begets not, nor was He begotten. And there is none comparable to Him.',
      repeatCount: 3,
      reference: 'Surah Al-Ikhlas (112)',
    ),
    DuaItem(
      arabic: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ',
      transliterationBn:
          'কুল আউযু বিরাব্বিল ফালাক্ব... (সূরা আল-ফালাক্ব সম্পূর্ণ)',
      meaningBn: 'বলুন, আমি ভোরের রবের আশ্রয় প্রার্থনা করি। (সূরা আল-ফালাক্ব)',
      meaningEn:
          'Say, I seek refuge in the Lord of daybreak. (Surah Al-Falaq complete)',
      repeatCount: 3,
      reference: 'Surah Al-Falaq (113)',
    ),
    DuaItem(
      arabic: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
      transliterationBn: 'কুল আউযু বিরাব্বিন নাস... (সূরা আন-নাস সম্পূর্ণ)',
      meaningBn: 'বলুন, আমি মানুষের রবের আশ্রয় প্রার্থনা করি। (সূরা আন-নাস)',
      meaningEn:
          'Say, I seek refuge in the Lord of mankind. (Surah An-Nas complete)',
      repeatCount: 3,
      reference: 'Surah An-Nas (114)',
    ),
    DuaItem(
      arabic: 'اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّدٍ',
      transliterationBn:
          'আল্লাহুম্মা সাল্লি ওয়া সাল্লিম আলা নাবিয়্যিনা মুহাম্মাদ',
      meaningBn:
          'হে আল্লাহ, আমাদের নবী মুহাম্মাদের উপর রহমত ও শান্তি বর্ষণ করুন।',
      meaningEn: 'O Allah, send blessings and peace upon our Prophet Muhammad.',
      repeatCount: 10,
      reference: 'Muslim 408',
    ),
  ];

  static const List<DuaItem> eveningDuas = [
    DuaItem(
      arabic:
          'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
      transliterationBn:
          'আমসাইনা ওয়া আমসাল মুলকু লিল্লাহ, ওয়াল হামদু লিল্লাহ, লা ইলাহা ইল্লাল্লাহু ওয়াহদাহু লা শারিকা লাহু, লাহুল মুলকু ওয়া লাহুল হামদু ওয়া হুয়া আলা কুল্লি শাইইন ক্বাদির',
      meaningBn:
          'আমরা সন্ধ্যায় উপনীত হয়েছি এবং সমগ্র রাজত্ব আল্লাহর। সকল প্রশংসা আল্লাহর। আল্লাহ ছাড়া কোনো ইলাহ নেই, তিনি একক, তাঁর কোনো শরীক নেই।',
      meaningEn:
          'We have entered the evening and all sovereignty belongs to Allah. All praise is for Allah. There is no god but Allah alone, with no partner.',
      reference: 'Abu Dawud 5071',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ الْمَصِيرُ',
      transliterationBn:
          'আল্লাহুম্মা বিকা আমসাইনা, ওয়া বিকা আসবাহনা, ওয়া বিকা নাহইয়া, ওয়া বিকা নামুতু, ওয়া ইলাইকাল মাসীর',
      meaningBn:
          'হে আল্লাহ, আপনার অনুগ্রহে আমরা সন্ধ্যায় উপনীত হয়েছি, আপনার অনুগ্রহে সকালে উপনীত হই, আপনার অনুগ্রহে জীবিত থাকি, আপনার ইচ্ছায় মৃত্যুবরণ করি এবং আপনার কাছেই আমাদের প্রত্যাবর্তন।',
      meaningEn:
          'O Allah, by You we enter the evening and by You we enter the morning. By You we live and by You we die, and to You is the final return.',
      reference: 'Tirmidhi 3391',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَٰهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ',
      transliterationBn:
          'আল্লাহুম্মা আন্তা রাব্বি লা ইলাহা ইল্লা আন্তা, খালাক্বতানি ওয়া আনা আবদুকা, ওয়া আনা আলা আহদিকা ওয়া ওয়া\'দিকা মাসতাত্বা\'তু',
      meaningBn:
          'হে আল্লাহ, আপনি আমার রব, আপনি ছাড়া কোনো ইলাহ নেই। আপনি আমাকে সৃষ্টি করেছেন এবং আমি আপনার বান্দা। আমি আপনার সাথে কৃত অঙ্গীকারে যথাসাধ্য অটল আছি। (সাইয়্যিদুল ইস্তিগফার)',
      meaningEn:
          'O Allah, You are my Lord, there is no god but You. You created me and I am Your servant. I abide by Your covenant and promise as best I can. (Sayyidul Istighfar)',
      reference: 'Bukhari 6306',
    ),
    DuaItem(
      arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
      transliterationBn: 'সুবহানাল্লাহি ওয়া বিহামদিহি',
      meaningBn: 'আল্লাহ পবিত্র এবং তাঁর জন্য সকল প্রশংসা।',
      meaningEn: 'Glory is to Allah and praise is to Him.',
      repeatCount: 100,
      reference: 'Muslim 2692',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَأَعُوذُ بِكَ مِنَ الْعَجْزِ وَالْكَسَلِ، وَأَعُوذُ بِكَ مِنَ الْجُبْنِ وَالْبُخْلِ، وَأَعُوذُ بِكَ مِنْ غَلَبَةِ الدَّيْنِ وَقَهْرِ الرِّجَالِ',
      transliterationBn:
          'আল্লাহুম্মা ইন্নি আউযু বিকা মিনাল হাম্মি ওয়াল হুয্ন, ওয়া আউযু বিকা মিনাল আজ্যি ওয়াল কাসাল, ওয়া আউযু বিকা মিনাল জুবনি ওয়াল বুখ্ল, ওয়া আউযু বিকা মিন গালাবাতিদ দাইনি ওয়া ক্বাহরির রিজাল',
      meaningBn:
          'হে আল্লাহ, আমি আপনার কাছে দুশ্চিন্তা ও দুঃখ থেকে আশ্রয় চাই, অক্ষমতা ও অলসতা থেকে আশ্রয় চাই, ভীরুতা ও কৃপণতা থেকে আশ্রয় চাই এবং ঋণের বোঝা ও মানুষের জুলুম থেকে আশ্রয় চাই।',
      meaningEn:
          'O Allah, I seek refuge in You from anxiety and grief, from weakness and laziness, from cowardice and miserliness, from being overcome by debt and overpowered by men.',
      reference: 'Bukhari 6369',
    ),
    DuaItem(
      arabic: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
      transliterationBn: 'আউযু বিকালিমাতিল্লাহিত তাম্মাতি মিন শাররি মা খালাক্ব',
      meaningBn:
          'আমি আল্লাহর পরিপূর্ণ বাণীসমূহের মাধ্যমে তাঁর সৃষ্টির অনিষ্ট থেকে আশ্রয় চাই।',
      meaningEn:
          'I seek refuge in the perfect words of Allah from the evil of what He has created.',
      repeatCount: 3,
      reference: 'Muslim 2708',
    ),
    DuaItem(
      arabic:
          'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
      transliterationBn:
          'বিসমিল্লাহিল্লাযি লা ইয়াদ্বুররু মাআসমিহি শাইউন ফিল আরদ্বি ওয়ালা ফিস সামাই ওয়া হুয়াস সামিউল আলিম',
      meaningBn:
          'আল্লাহর নামে, যার নামের বরকতে আসমান ও যমীনের কোনো কিছুই ক্ষতি করতে পারে না। তিনি সর্বশ্রোতা, সর্বজ্ঞ।',
      meaningEn:
          'In the name of Allah, with whose name nothing on earth or in the heavens can cause harm. He is the All-Hearing, the All-Knowing.',
      repeatCount: 3,
      reference: 'Tirmidhi 3388',
    ),
    DuaItem(
      arabic:
          'اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ فِي الدُّنْيَا وَالْآخِرَةِ',
      transliterationBn:
          'আল্লাহুম্মা ইন্নি আসআলুকাল আফওয়া ওয়াল আফিয়াতা ফিদ দুনইয়া ওয়াল আখিরাহ',
      meaningBn:
          'হে আল্লাহ, আমি আপনার কাছে দুনিয়া ও আখিরাতে ক্ষমা ও নিরাপত্তা চাই।',
      meaningEn:
          'O Allah, I ask You for pardon and well-being in this world and the Hereafter.',
      reference: 'Ibn Majah 3871',
    ),
    DuaItem(
      arabic:
          'يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ أَصْلِحْ لِي شَأْنِي كُلَّهُ وَلَا تَكِلْنِي إِلَى نَفْسِي طَرْفَةَ عَيْنٍ',
      transliterationBn:
          'ইয়া হাইয়্যু ইয়া ক্বাইয়্যুমু বিরাহমাতিকা আস্তাগিসু আসলিহ লি শা\'নি কুল্লাহু ওয়া লা তাকিলনি ইলা নাফসি ত্বারফাতা আইন',
      meaningBn:
          'হে চিরঞ্জীব, হে সর্বসত্তার ধারক! আপনার রহমতের মাধ্যমে আমি সাহায্য প্রার্থনা করি। আমার সমস্ত বিষয় সংশোধন করে দিন এবং এক মুহূর্তের জন্যও আমাকে আমার নিজের উপর ছেড়ে দেবেন না।',
      meaningEn:
          'O Ever-Living, O Sustainer! By Your mercy I seek assistance. Rectify all of my affairs and do not leave me to myself for even the blink of an eye.',
      reference: 'Hakim 1/545',
    ),
    DuaItem(
      arabic:
          'حَسْبِيَ اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ عَلَيْهِ تَوَكَّلْتُ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
      transliterationBn:
          'হাসবিয়াল্লাহু লা ইলাহা ইল্লা হুয়া আলাইহি তাওয়াক্কালতু ওয়া হুয়া রাব্বুল আরশিল আযীম',
      meaningBn:
          'আল্লাহই আমার জন্য যথেষ্ট, তিনি ছাড়া কোনো ইলাহ নেই। তাঁর উপর আমি ভরসা করি এবং তিনি মহান আরশের রব।',
      meaningEn:
          'Allah is sufficient for me, there is no god but Him. I place my trust in Him and He is the Lord of the Mighty Throne.',
      repeatCount: 7,
      reference: 'Abu Dawud 5081',
    ),
    DuaItem(
      arabic: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
      transliterationBn: 'কুল হুয়াল্লাহু আহাদ... (সূরা আল-ইখলাস সম্পূর্ণ)',
      meaningBn: 'সূরা আল-ইখলাস পাঠ করুন।',
      meaningEn: 'Recite Surah Al-Ikhlas.',
      repeatCount: 3,
      reference: 'Surah Al-Ikhlas (112)',
    ),
    DuaItem(
      arabic: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ',
      transliterationBn:
          'কুল আউযু বিরাব্বিল ফালাক্ব... (সূরা আল-ফালাক্ব সম্পূর্ণ)',
      meaningBn: 'সূরা আল-ফালাক্ব পাঠ করুন।',
      meaningEn: 'Recite Surah Al-Falaq.',
      repeatCount: 3,
      reference: 'Surah Al-Falaq (113)',
    ),
    DuaItem(
      arabic: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
      transliterationBn: 'কুল আউযু বিরাব্বিন নাস... (সূরা আন-নাস সম্পূর্ণ)',
      meaningBn: 'সূরা আন-নাস পাঠ করুন।',
      meaningEn: 'Recite Surah An-Nas.',
      repeatCount: 3,
      reference: 'Surah An-Nas (114)',
    ),
  ];
}
