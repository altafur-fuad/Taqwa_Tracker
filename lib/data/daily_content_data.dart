/// Daily rotating Hadith and Quran Ayat content.
/// 30+ entries each, selected by day-of-year for daily rotation.
library;

class DailyHadith {
  final String arabic;
  final String textBn;
  final String textEn;
  final String source;
  final String sourceBn;

  const DailyHadith({
    required this.arabic,
    required this.textBn,
    required this.textEn,
    required this.source,
    required this.sourceBn,
  });
}

class DailyAyat {
  final String arabic;
  final String meaningBn;
  final String meaningEn;
  final String surahEn;
  final String surahBn;
  final String reference; // e.g. "2:255"

  const DailyAyat({
    required this.arabic,
    required this.meaningBn,
    required this.meaningEn,
    required this.surahEn,
    required this.surahBn,
    required this.reference,
  });
}

class DailyContentData {
  /// Get today's hadith (rotates daily)
  static DailyHadith getTodayHadith() {
    final index =
        DateTime.now().difference(DateTime(2025, 1, 1)).inDays % hadiths.length;
    return hadiths[index];
  }

  /// Get today's Quran ayat (rotates daily)
  static DailyAyat getTodayAyat() {
    final index =
        DateTime.now().difference(DateTime(2025, 1, 1)).inDays % ayats.length;
    return ayats[index];
  }

  static const List<DailyHadith> hadiths = [
    DailyHadith(
      arabic:
          'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى',
      textBn:
          'নিশ্চয়ই প্রতিটি কাজ নিয়তের উপর নির্ভরশীল। আর প্রত্যেক ব্যক্তি তাই পাবে যা সে নিয়ত করেছে।',
      textEn:
          'Actions are judged by intentions, and every person will get what they intended.',
      source: 'Sahih Bukhari 1',
      sourceBn: 'সহীহ বুখারী ১',
    ),
    DailyHadith(
      arabic: 'خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ',
      textBn:
          'তোমাদের মধ্যে সর্বশ্রেষ্ঠ সেই ব্যক্তি যে কুরআন শিখে এবং অন্যকে শেখায়।',
      textEn: 'The best among you are those who learn the Quran and teach it.',
      source: 'Sahih Bukhari 5027',
      sourceBn: 'সহীহ বুখারী ৫০২৭',
    ),
    DailyHadith(
      arabic:
          'مَنْ كَانَ يُؤْمِنُ بِاللَّهِ وَالْيَوْمِ الْآخِرِ فَلْيَقُلْ خَيْرًا أَوْ لِيَصْمُتْ',
      textBn:
          'যে ব্যক্তি আল্লাহ ও পরকালে বিশ্বাস করে, সে যেন ভালো কথা বলে অথবা চুপ থাকে।',
      textEn:
          'Whoever believes in Allah and the Last Day, let him speak good or remain silent.',
      source: 'Sahih Bukhari 6018',
      sourceBn: 'সহীহ বুখারী ৬০১৮',
    ),
    DailyHadith(
      arabic:
          'لَا يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لِأَخِيهِ مَا يُحِبُّ لِنَفْسِهِ',
      textBn:
          'তোমাদের কেউ প্রকৃত মুমিন হতে পারবে না যতক্ষণ না সে তার ভাইয়ের জন্য তাই পছন্দ করবে যা নিজের জন্য পছন্দ করে।',
      textEn:
          'None of you truly believes until he loves for his brother what he loves for himself.',
      source: 'Sahih Bukhari 13',
      sourceBn: 'সহীহ বুখারী ১৩',
    ),
    DailyHadith(
      arabic: 'الطُّهُورُ شَطْرُ الْإِيمَانِ',
      textBn: 'পবিত্রতা ঈমানের অর্ধেক।',
      textEn: 'Cleanliness is half of faith.',
      source: 'Sahih Muslim 223',
      sourceBn: 'সহীহ মুসলিম ২২৩',
    ),
    DailyHadith(
      arabic: 'الْمُسْلِمُ مَنْ سَلِمَ الْمُسْلِمُونَ مِنْ لِسَانِهِ وَيَدِهِ',
      textBn: 'মুসলিম সেই ব্যক্তি যার জিহ্বা ও হাত থেকে অন্য মুসলিমরা নিরাপদ।',
      textEn:
          'A Muslim is the one from whose tongue and hands other Muslims are safe.',
      source: 'Sahih Bukhari 10',
      sourceBn: 'সহীহ বুখারী ১০',
    ),
    DailyHadith(
      arabic: 'مَنْ صَلَّى الْبَرْدَيْنِ دَخَلَ الْجَنَّةَ',
      textBn:
          'যে ব্যক্তি দুই ঠাণ্ডার (ফজর ও আসর) নামায আদায় করে, সে জান্নাতে প্রবেশ করবে।',
      textEn:
          'Whoever prays the two cool prayers (Fajr and Asr) will enter Paradise.',
      source: 'Sahih Bukhari 574',
      sourceBn: 'সহীহ বুখারী ৫৭৪',
    ),
    DailyHadith(
      arabic: 'الدُّعَاءُ هُوَ الْعِبَادَةُ',
      textBn: 'দুআই হলো ইবাদত।',
      textEn: 'Dua (supplication) is worship itself.',
      source: 'Tirmidhi 3372',
      sourceBn: 'তিরমিযী ৩৩৭২',
    ),
    DailyHadith(
      arabic:
          'إِنَّ اللَّهَ يُحِبُّ إِذَا عَمِلَ أَحَدُكُمْ عَمَلًا أَنْ يُتْقِنَهُ',
      textBn:
          'নিশ্চয়ই আল্লাহ পছন্দ করেন যে, তোমাদের কেউ যখন কোনো কাজ করে তখন সে তা সুন্দরভাবে করে।',
      textEn:
          'Indeed, Allah loves that when any of you does a job, he does it perfectly.',
      source: 'Al-Bayhaqi',
      sourceBn: 'বায়হাকী',
    ),
    DailyHadith(
      arabic: 'تَبَسُّمُكَ فِي وَجْهِ أَخِيكَ صَدَقَةٌ',
      textBn: 'তোমার ভাইয়ের সামনে তোমার হাসি একটি সদকা।',
      textEn: 'Your smile in the face of your brother is a charity.',
      source: 'Tirmidhi 1956',
      sourceBn: 'তিরমিযী ১৯৫৬',
    ),
    DailyHadith(
      arabic:
          'مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا سَهَّلَ اللَّهُ لَهُ طَرِيقًا إِلَى الْجَنَّةِ',
      textBn:
          'যে ব্যক্তি জ্ঞান অর্জনের জন্য পথ চলে, আল্লাহ তার জন্য জান্নাতের পথ সহজ করে দেন।',
      textEn:
          'Whoever takes a path seeking knowledge, Allah makes the path to Paradise easy for him.',
      source: 'Sahih Muslim 2699',
      sourceBn: 'সহীহ মুসলিম ২৬৯৯',
    ),
    DailyHadith(
      arabic:
          'الْمُؤْمِنُ الْقَوِيُّ خَيْرٌ وَأَحَبُّ إِلَى اللَّهِ مِنَ الْمُؤْمِنِ الضَّعِيفِ',
      textBn:
          'শক্তিশালী মুমিন দুর্বল মুমিনের চেয়ে উত্তম ও আল্লাহর কাছে অধিক প্রিয়।',
      textEn:
          'The strong believer is better and more beloved to Allah than the weak believer.',
      source: 'Sahih Muslim 2664',
      sourceBn: 'সহীহ মুসলিম ২৬৬৪',
    ),
    DailyHadith(
      arabic:
          'اتَّقِ اللَّهَ حَيْثُمَا كُنْتَ وَأَتْبِعِ السَّيِّئَةَ الْحَسَنَةَ تَمْحُهَا وَخَالِقِ النَّاسَ بِخُلُقٍ حَسَنٍ',
      textBn:
          'তুমি যেখানেই থাকো আল্লাহকে ভয় করো, মন্দ কাজের পর ভালো কাজ করো - তা মন্দকে মুছে দেবে, এবং মানুষের সাথে সদ্ব্যবহার করো।',
      textEn:
          'Fear Allah wherever you are, follow a bad deed with a good one to erase it, and treat people with good character.',
      source: 'Tirmidhi 1987',
      sourceBn: 'তিরমিযী ১৯৮৭',
    ),
    DailyHadith(
      arabic:
          'لَا تَحَاسَدُوا وَلَا تَنَاجَشُوا وَلَا تَبَاغَضُوا وَلَا تَدَابَرُوا وَكُونُوا عِبَادَ اللَّهِ إِخْوَانًا',
      textBn:
          'পরস্পর হিংসা করো না, ঘৃণা করো না, পিছনে পড়ো না এবং আল্লাহর বান্দা হিসেবে ভাই ভাই হয়ে যাও।',
      textEn:
          'Do not envy one another, do not hate one another, do not turn away from one another; be servants of Allah as brothers.',
      source: 'Sahih Muslim 2564',
      sourceBn: 'সহীহ মুসলিম ২৫৬৪',
    ),
    DailyHadith(
      arabic: 'مَا نَقَصَتْ صَدَقَةٌ مِنْ مَالٍ',
      textBn: 'সদকা কখনো সম্পদ কমায় না।',
      textEn: 'Charity does not decrease wealth.',
      source: 'Sahih Muslim 2588',
      sourceBn: 'সহীহ মুসলিম ২৫৮৮',
    ),
    DailyHadith(
      arabic: 'خَيْرُ النَّاسِ أَنْفَعُهُمْ لِلنَّاسِ',
      textBn: 'সর্বশ্রেষ্ঠ মানুষ সেই যে মানুষের সবচেয়ে বেশি উপকারে আসে।',
      textEn: 'The best of people are those who are most beneficial to others.',
      source: 'Daraqutni',
      sourceBn: 'দারাকুতনী',
    ),
    DailyHadith(
      arabic:
          'مَنْ قَرَأَ حَرْفًا مِنْ كِتَابِ اللَّهِ فَلَهُ بِهِ حَسَنَةٌ وَالْحَسَنَةُ بِعَشْرِ أَمْثَالِهَا',
      textBn:
          'যে ব্যক্তি আল্লাহর কিতাবের একটি হরফ পড়বে, তার জন্য একটি নেকি রয়েছে এবং প্রতিটি নেকি দশগুণ।',
      textEn:
          'Whoever reads a letter from the Book of Allah, he will have a reward, and that reward will be multiplied by ten.',
      source: 'Tirmidhi 2910',
      sourceBn: 'তিরমিযী ২৯১০',
    ),
    DailyHadith(
      arabic:
          'إِنَّ اللَّهَ لَا يَنْظُرُ إِلَى صُوَرِكُمْ وَأَمْوَالِكُمْ وَلَكِنْ يَنْظُرُ إِلَى قُلُوبِكُمْ وَأَعْمَالِكُمْ',
      textBn:
          'নিশ্চয়ই আল্লাহ তোমাদের চেহারা ও সম্পদের দিকে তাকান না, বরং তিনি তোমাদের অন্তর ও আমলের দিকে তাকান।',
      textEn:
          'Allah does not look at your appearances or wealth, but rather He looks at your hearts and actions.',
      source: 'Sahih Muslim 2564',
      sourceBn: 'সহীহ মুসলিম ২৫৬৪',
    ),
    DailyHadith(
      arabic:
          'مَنْ صَامَ رَمَضَانَ إِيمَانًا وَاحْتِسَابًا غُفِرَ لَهُ مَا تَقَدَّمَ مِنْ ذَنْبِهِ',
      textBn:
          'যে ব্যক্তি ঈমানের সাথে ও সওয়াবের আশায় রমযান মাসে রোযা রাখে, তার পূর্বের সকল গুনাহ মাফ করে দেওয়া হয়।',
      textEn:
          'Whoever fasts Ramadan out of faith and hope for reward, his previous sins will be forgiven.',
      source: 'Sahih Bukhari 38',
      sourceBn: 'সহীহ বুখারী ৩৮',
    ),
    DailyHadith(
      arabic: 'أَحَبُّ الْأَعْمَالِ إِلَى اللَّهِ أَدْوَمُهَا وَإِنْ قَلَّ',
      textBn:
          'আল্লাহর কাছে সবচেয়ে প্রিয় আমল হলো যা নিয়মিত করা হয়, যদিও তা কম হয়।',
      textEn:
          'The most beloved deeds to Allah are those done consistently, even if small.',
      source: 'Sahih Bukhari 6464',
      sourceBn: 'সহীহ বুখারী ৬৪৬৪',
    ),
    DailyHadith(
      arabic: 'الْجَنَّةُ تَحْتَ أَقْدَامِ الْأُمَّهَاتِ',
      textBn: 'জান্নাত মায়ের পায়ের নিচে।',
      textEn: 'Paradise lies under the feet of mothers.',
      source: 'Nasai 3104',
      sourceBn: 'নাসাঈ ৩১০৪',
    ),
    DailyHadith(
      arabic: 'مَنْ لَمْ يَشْكُرِ النَّاسَ لَمْ يَشْكُرِ اللَّهَ',
      textBn:
          'যে মানুষের কৃতজ্ঞতা প্রকাশ করে না, সে আল্লাহর শুকরিয়াও আদায় করে না।',
      textEn: 'He who does not thank people, does not thank Allah.',
      source: 'Tirmidhi 1954',
      sourceBn: 'তিরমিযী ১৯৫৪',
    ),
    DailyHadith(
      arabic:
          'لَا يَدْخُلُ الْجَنَّةَ مَنْ كَانَ فِي قَلْبِهِ مِثْقَالُ ذَرَّةٍ مِنْ كِبْرٍ',
      textBn: 'যার অন্তরে অণু পরিমাণ অহংকার আছে, সে জান্নাতে প্রবেশ করবে না।',
      textEn:
          'He who has an atom\'s weight of pride in his heart will not enter Paradise.',
      source: 'Sahih Muslim 91',
      sourceBn: 'সহীহ মুসলিম ৯১',
    ),
    DailyHadith(
      arabic:
          'كُلُّ ابْنِ آدَمَ خَطَّاءٌ وَخَيْرُ الْخَطَّائِينَ التَّوَّابُونَ',
      textBn:
          'আদম সন্তানের প্রত্যেকেই ভুলকারী এবং ভুলকারীদের মধ্যে সর্বোত্তম হলো তওবাকারীরা।',
      textEn:
          'Every son of Adam sins, and the best of sinners are those who repent.',
      source: 'Tirmidhi 2499',
      sourceBn: 'তিরমিযী ২৪৯৯',
    ),
    DailyHadith(
      arabic: 'مَا مَلَأَ آدَمِيٌّ وِعَاءً شَرًّا مِنْ بَطْنٍ',
      textBn: 'পেটের চেয়ে খারাপ কোনো পাত্র আদম সন্তান পূর্ণ করেনি।',
      textEn: 'No human ever filled a vessel worse than his stomach.',
      source: 'Tirmidhi 2380',
      sourceBn: 'তিরমিযী ২৩৮০',
    ),
    DailyHadith(
      arabic: 'الدُّنْيَا سِجْنُ الْمُؤْمِنِ وَجَنَّةُ الْكَافِرِ',
      textBn: 'দুনিয়া মুমিনের কারাগার এবং কাফেরের জান্নাত।',
      textEn:
          'The world is a prison for the believer and a paradise for the disbeliever.',
      source: 'Sahih Muslim 2956',
      sourceBn: 'সহীহ মুসলিম ২৯৫৬',
    ),
    DailyHadith(
      arabic:
          'إِذَا مَاتَ الْإِنْسَانُ انْقَطَعَ عَمَلُهُ إِلَّا مِنْ ثَلَاثَةٍ',
      textBn:
          'মানুষ মারা গেলে তার আমল বন্ধ হয়ে যায়, তিনটি ব্যতীত: সদকায়ে জারিয়া, উপকারী ইলম, এবং নেক সন্তান যে তার জন্য দুআ করে।',
      textEn:
          'When a person dies, his deeds end except for three: ongoing charity, beneficial knowledge, or a righteous child who prays for him.',
      source: 'Sahih Muslim 1631',
      sourceBn: 'সহীহ মুসলিম ১৬৩১',
    ),
    DailyHadith(
      arabic: 'صَلُّوا كَمَا رَأَيْتُمُونِي أُصَلِّي',
      textBn: 'তোমরা আমাকে যেভাবে নামায পড়তে দেখো সেভাবে নামায পড়ো।',
      textEn: 'Pray as you have seen me praying.',
      source: 'Sahih Bukhari 631',
      sourceBn: 'সহীহ বুখারী ৬৩১',
    ),
    DailyHadith(
      arabic: 'أَفْضَلُ الذِّكْرِ لَا إِلَهَ إِلَّا اللَّهُ',
      textBn: 'সর্বোত্তম যিকির হলো লা ইলাহা ইল্লাল্লাহ।',
      textEn:
          'The best remembrance is: La ilaha illallah (There is no god but Allah).',
      source: 'Tirmidhi 3383',
      sourceBn: 'তিরমিযী ৩৩৮৩',
    ),
    DailyHadith(
      arabic:
          'مَنْ قَامَ لَيْلَةَ الْقَدْرِ إِيمَانًا وَاحْتِسَابًا غُفِرَ لَهُ مَا تَقَدَّمَ مِنْ ذَنْبِهِ',
      textBn:
          'যে ব্যক্তি ঈমানের সাথে ও সওয়াবের আশায় লাইলাতুল কদরে ইবাদত করে, তার পূর্বের সকল গুনাহ মাফ করে দেওয়া হয়।',
      textEn:
          'Whoever spends Lailatul Qadr in prayer out of faith and hope for reward, his previous sins are forgiven.',
      source: 'Sahih Bukhari 1901',
      sourceBn: 'সহীহ বুখারী ১৯০১',
    ),
  ];

  static const List<DailyAyat> ayats = [
    DailyAyat(
      arabic: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
      meaningBn: 'পরম করুণাময়, অতি দয়ালু আল্লাহর নামে।',
      meaningEn: 'In the name of Allah, the Most Gracious, the Most Merciful.',
      surahEn: 'Al-Fatiha',
      surahBn: 'আল-ফাতিহা',
      reference: '1:1',
    ),
    DailyAyat(
      arabic: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ',
      meaningBn:
          'আল্লাহ, তিনি ছাড়া কোনো ইলাহ নেই, তিনি চিরঞ্জীব, সর্বসত্তার ধারক।',
      meaningEn:
          'Allah - there is no deity except Him, the Ever-Living, the Sustainer of existence.',
      surahEn: 'Al-Baqarah',
      surahBn: 'আল-বাকারা',
      reference: '2:255',
    ),
    DailyAyat(
      arabic: 'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
      meaningBn: 'নিশ্চয়ই কষ্টের সাথে স্বস্তি আছে।',
      meaningEn: 'Indeed, with hardship comes ease.',
      surahEn: 'Ash-Sharh',
      surahBn: 'আশ-শারহ',
      reference: '94:6',
    ),
    DailyAyat(
      arabic: 'وَمَنْ يَتَوَكَّلْ عَلَى اللَّهِ فَهُوَ حَسْبُهُ',
      meaningBn: 'যে আল্লাহর উপর ভরসা করে, আল্লাহই তার জন্য যথেষ্ট।',
      meaningEn:
          'And whoever relies upon Allah - then He is sufficient for him.',
      surahEn: 'At-Talaq',
      surahBn: 'আত-তালাক',
      reference: '65:3',
    ),
    DailyAyat(
      arabic:
          'وَلَا تَيْأَسُوا مِنْ رَوْحِ اللَّهِ إِنَّهُ لَا يَيْأَسُ مِنْ رَوْحِ اللَّهِ إِلَّا الْقَوْمُ الْكَافِرُونَ',
      meaningBn:
          'আল্লাহর রহমত থেকে নিরাশ হয়ো না। নিশ্চয়ই কাফের সম্প্রদায় ছাড়া কেউ আল্লাহর রহমত থেকে নিরাশ হয় না।',
      meaningEn:
          'Do not despair of the mercy of Allah. Indeed, no one despairs of the mercy of Allah except the disbelieving people.',
      surahEn: 'Yusuf',
      surahBn: 'ইউসুফ',
      reference: '12:87',
    ),
    DailyAyat(
      arabic: 'فَاذْكُرُونِي أَذْكُرْكُمْ وَاشْكُرُوا لِي وَلَا تَكْفُرُونِ',
      meaningBn:
          'তোমরা আমাকে স্মরণ করো, আমি তোমাদের স্মরণ করবো। আমার প্রতি কৃতজ্ঞ হও এবং অকৃতজ্ঞ হয়ো না।',
      meaningEn:
          'Remember Me, and I will remember you. Be grateful to Me and do not deny Me.',
      surahEn: 'Al-Baqarah',
      surahBn: 'আল-বাকারা',
      reference: '2:152',
    ),
    DailyAyat(
      arabic: 'وَنَحْنُ أَقْرَبُ إِلَيْهِ مِنْ حَبْلِ الْوَرِيدِ',
      meaningBn: 'আমি তার ঘাড়ের রগের চেয়ে তার কাছে নিকটতর।',
      meaningEn: 'We are closer to him than his jugular vein.',
      surahEn: 'Qaf',
      surahBn: 'ক্বাফ',
      reference: '50:16',
    ),
    DailyAyat(
      arabic:
          'وَإِذَا سَأَلَكَ عِبَادِي عَنِّي فَإِنِّي قَرِيبٌ أُجِيبُ دَعْوَةَ الدَّاعِ إِذَا دَعَانِ',
      meaningBn:
          'আমার বান্দারা যখন আমার সম্পর্কে তোমাকে জিজ্ঞাসা করে, আমি তো নিকটেই। আমি প্রার্থনাকারীর প্রার্থনায় সাড়া দিই যখন সে আমাকে ডাকে।',
      meaningEn:
          'When My servants ask you about Me, I am near. I respond to the call of the caller when he calls upon Me.',
      surahEn: 'Al-Baqarah',
      surahBn: 'আল-বাকারা',
      reference: '2:186',
    ),
    DailyAyat(
      arabic:
          'إِنَّ اللَّهَ لَا يُغَيِّرُ مَا بِقَوْمٍ حَتَّىٰ يُغَيِّرُوا مَا بِأَنْفُسِهِمْ',
      meaningBn:
          'নিশ্চয়ই আল্লাহ কোনো জাতির অবস্থা পরিবর্তন করেন না যতক্ষণ না তারা নিজেদের অবস্থা নিজেরা পরিবর্তন করে।',
      meaningEn:
          'Indeed, Allah will not change the condition of a people until they change what is in themselves.',
      surahEn: 'Ar-Ra\'d',
      surahBn: 'আর-রা\'দ',
      reference: '13:11',
    ),
    DailyAyat(
      arabic: 'وَقُلْ رَبِّ زِدْنِي عِلْمًا',
      meaningBn: 'বলো, "হে আমার রব, আমার জ্ঞান বাড়িয়ে দিন।"',
      meaningEn: 'And say, "My Lord, increase me in knowledge."',
      surahEn: 'Ta-Ha',
      surahBn: 'ত্বা-হা',
      reference: '20:114',
    ),
    DailyAyat(
      arabic: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
      meaningBn: 'বলুন, তিনি আল্লাহ, এক-অদ্বিতীয়।',
      meaningEn: 'Say, "He is Allah, the One."',
      surahEn: 'Al-Ikhlas',
      surahBn: 'আল-ইখলাস',
      reference: '112:1',
    ),
    DailyAyat(
      arabic:
          'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
      meaningBn:
          'হে আমাদের রব, আমাদের দুনিয়ায় কল্যাণ দিন এবং আখিরাতেও কল্যাণ দিন এবং আমাদেরকে আগুনের আযাব থেকে রক্ষা করুন।',
      meaningEn:
          'Our Lord, give us good in this world and good in the Hereafter, and protect us from the punishment of the Fire.',
      surahEn: 'Al-Baqarah',
      surahBn: 'আল-বাকারা',
      reference: '2:201',
    ),
    DailyAyat(
      arabic: 'وَلَسَوْفَ يُعْطِيكَ رَبُّكَ فَتَرْضَىٰ',
      meaningBn: 'শীঘ্রই তোমার রব তোমাকে এত দেবেন যে তুমি সন্তুষ্ট হয়ে যাবে।',
      meaningEn:
          'And your Lord is going to give you, and you will be satisfied.',
      surahEn: 'Ad-Duha',
      surahBn: 'আদ-দুহা',
      reference: '93:5',
    ),
    DailyAyat(
      arabic: 'لَا يُكَلِّفُ اللَّهُ نَفْسًا إِلَّا وُسْعَهَا',
      meaningBn: 'আল্লাহ কাউকে তার সাধ্যের বাইরে কষ্ট দেন না।',
      meaningEn: 'Allah does not burden a soul beyond that it can bear.',
      surahEn: 'Al-Baqarah',
      surahBn: 'আল-বাকারা',
      reference: '2:286',
    ),
    DailyAyat(
      arabic:
          'وَتَعَاوَنُوا عَلَى الْبِرِّ وَالتَّقْوَىٰ وَلَا تَعَاوَنُوا عَلَى الْإِثْمِ وَالْعُدْوَانِ',
      meaningBn:
          'তোমরা সৎকাজ ও তাকওয়ায় একে অপরকে সাহায্য করো, পাপ ও সীমালঙ্ঘনে সাহায্য করো না।',
      meaningEn:
          'Cooperate in righteousness and piety, but do not cooperate in sin and aggression.',
      surahEn: 'Al-Ma\'idah',
      surahBn: 'আল-মায়িদাহ',
      reference: '5:2',
    ),
    DailyAyat(
      arabic: 'إِنَّمَا يَخْشَى اللَّهَ مِنْ عِبَادِهِ الْعُلَمَاءُ',
      meaningBn: 'আল্লাহর বান্দাদের মধ্যে কেবল জ্ঞানীরাই তাঁকে ভয় করে।',
      meaningEn:
          'Only those fear Allah, from among His servants, who have knowledge.',
      surahEn: 'Fatir',
      surahBn: 'ফাতির',
      reference: '35:28',
    ),
    DailyAyat(
      arabic: 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
      meaningBn: 'জেনে রাখো, আল্লাহর স্মরণেই অন্তরসমূহ প্রশান্ত হয়।',
      meaningEn: 'Verily, in the remembrance of Allah do hearts find rest.',
      surahEn: 'Ar-Ra\'d',
      surahBn: 'আর-রা\'দ',
      reference: '13:28',
    ),
    DailyAyat(
      arabic:
          'قُلْ إِنَّ صَلَاتِي وَنُسُكِي وَمَحْيَايَ وَمَمَاتِي لِلَّهِ رَبِّ الْعَالَمِينَ',
      meaningBn:
          'বলুন, আমার নামায, আমার ইবাদত, আমার জীবন ও আমার মৃত্যু সবই আল্লাহর জন্য, যিনি জগতসমূহের রব।',
      meaningEn:
          'Say, "Indeed, my prayer, my rites of sacrifice, my living and my dying are for Allah, Lord of the worlds."',
      surahEn: 'Al-An\'am',
      surahBn: 'আল-আনআম',
      reference: '6:162',
    ),
    DailyAyat(
      arabic: 'وَاصْبِرْ فَإِنَّ اللَّهَ لَا يُضِيعُ أَجْرَ الْمُحْسِنِينَ',
      meaningBn:
          'ধৈর্য ধারণ করো, নিশ্চয়ই আল্লাহ সৎকর্মশীলদের পুরস্কার নষ্ট করেন না।',
      meaningEn:
          'Be patient, for indeed, Allah does not allow the reward of those who do good to be lost.',
      surahEn: 'Hud',
      surahBn: 'হূদ',
      reference: '11:115',
    ),
    DailyAyat(
      arabic:
          'يَا أَيُّهَا الَّذِينَ آمَنُوا اسْتَعِينُوا بِالصَّبْرِ وَالصَّلَاةِ إِنَّ اللَّهَ مَعَ الصَّابِرِينَ',
      meaningBn:
          'হে মুমিনগণ, ধৈর্য ও সালাতের মাধ্যমে সাহায্য প্রার্থনা করো। নিশ্চয়ই আল্লাহ ধৈর্যশীলদের সাথে আছেন।',
      meaningEn:
          'O you who believe, seek help through patience and prayer. Indeed, Allah is with the patient.',
      surahEn: 'Al-Baqarah',
      surahBn: 'আল-বাকারা',
      reference: '2:153',
    ),
    DailyAyat(
      arabic: 'وَمَا خَلَقْتُ الْجِنَّ وَالْإِنْسَ إِلَّا لِيَعْبُدُونِ',
      meaningBn: 'আমি জিন ও মানুষকে কেবল আমার ইবাদতের জন্যই সৃষ্টি করেছি।',
      meaningEn: 'I did not create the jinn and mankind except to worship Me.',
      surahEn: 'Adh-Dhariyat',
      surahBn: 'আয-যারিয়াত',
      reference: '51:56',
    ),
    DailyAyat(
      arabic: 'ادْعُونِي أَسْتَجِبْ لَكُمْ',
      meaningBn: 'তোমরা আমাকে ডাকো, আমি তোমাদের ডাকে সাড়া দেবো।',
      meaningEn: 'Call upon Me; I will respond to you.',
      surahEn: 'Ghafir',
      surahBn: 'গাফির',
      reference: '40:60',
    ),
  ];
}
