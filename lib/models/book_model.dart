class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final int chapters;
  final String content;
  final String audioPath;
  final String icon;
  final String category;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.chapters,
    required this.content,
    required this.audioPath,
    required this.icon,
    required this.category,
  });

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      author: map['author'] as String? ?? '',
      description: map['description'] as String? ?? '',
      chapters: map['chapters'] as int? ?? 0,
      content: map['content'] as String? ?? '',
      audioPath: map['audioPath'] as String? ?? '',
      icon: map['icon'] as String? ?? '📖',
      category: map['category'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'description': description,
      'chapters': chapters,
      'content': content,
      'audioPath': audioPath,
      'icon': icon,
      'category': category,
    };
  }

  // Static method to get default sacred books with their content
  static List<Book> getDefaultBooks() {
    return [
      Book(
        id: 'hanuman_chalisa',
        title: 'Hanuman Chalisa',
        author: 'Tulsidas',
        description: 'A 40-verse devotional hymn dedicated to Lord Hanuman',
        chapters: 1,
        content: '''दोहा

श्रीगुरु चरन सरोज रज,
निज मनु मुकुरु सुधारि ।
बरनउँ रघुबर बिमल जसु,
जो दायकु फल चारि ।।
बुद्धिहीन तनु जानिके,
सुमिरौं पवन-कुमार ।
बल बुधि बिद्या देहु मोहिं,
हरहु कलेस बिकार ।।

चालीसा

जय हनुमान ज्ञान गुन सागर ।
जय कपीस तिहुँ लोक उजागर ।। १ ।।

राम दूत अतुलित बल धामा ।
अंजनि-पुत्र पवनसुत नामा ।। २ ।।

महाबीर बिक्रम बजरंगी ।
कुमति निवार सुमति के संगी ।। ३ ।।

कंचन बरन बिराज सुबेसा ।
कानन कुंडल कुंचति केसा ।। ४ ।।

हाथ बज्र औ ध्वजा बिराजै ।
काँधे मूँज जनेऊ साजै ।। ५ ।।

संकर सुवन केसरीनंदन ।
तेज प्रताप महा जग बंदन ।। ६ ।।

बिद्यावान गुनी अति चातुर ।
राम काज करिबे को आतुर ।। ७ ।।

प्रभु चरित्र सुनिबे को रसिया ।
राम लखन सीता मन बसिया ।। ८ ।।

सूक्ष्म रूप धरि सियहिं दिखावा ।
बिकट रूप धरि लंक जरावा ।। ९ ।।

भीम रूप धरि असुर सँहारे ।
रामचंद्र के काज सँवारे ।। १० ।।

लाय सजीवन लखन जियाये ।
श्रीरघुबीर हरषि उर लाये ।।११ ।।

रघुपति कीन्ही बहुत बडाई ।
तुम मम प्रिय भरतहि सम भाई ।। १२ ।।

सहस बदन तुम्हरो जस गावैं ।
अस कहि श्रीपति कंठ लगावैं ।। १३ ।।

सनकादिक ब्रह्मादि मुनीसा ।
नारद सारद सहित अहीसा ।। १४ ।।

जम कुबेर दिगपाल जहाँ ते ।
कबि कोबिद कहि सके कहाँ ते ।। १५ ।।

तुम उपकार सुग्रीवहिं कीन्हा ।
राम मिलाय राज पद दीन्हा ।। १६ ।।

तुम्हरो मन्त्र बिभीषन माना ।
लंकेस्वर भए सब जग जाना ।। १७ ।।

जुग सहस्र जोजन पर भानू ।
लील्यो ताहि मधुर फल जानू ।। १८ ।।

प्रभु मुद्रिका मेलि मुख माहीं ।
जलधि लांघि गये अचरज नाहीं ।। १९ ।।

दुर्गम काज जगत के जेते ।
सुगम अनुग्रह तुम्हरे तेते ।। २० ।।

राम दुआरे तुम रखवारे ।
होत न आज्ञा बिनु पैसारे ।। २१ ।।

सब सुख लहै तुम्हारी सरना ।
तुम रच्छक काहू को डर ना ।।२२ ।।

आपन तेज सम्हारो आपै ।
तीनों लोक हाँक ते काँपै ।। २३ ।।

भूत पिसाच निकट नहिं आवै ।
महाबीर जब नाम सुनावै ।। २४ ।।

नासै रोग हरै सब पीरा ।
जपत निरंतर हनुमत बीरा ।। २५ ।।

संकट तें हनुमान छुडावै ।
मन क्रम बचन ध्यान जो लावै ।। २६ ।।

सब पर राम तपस्वी राजा ।
तिन के काज सकल तुम साजा ।। २७ ।।

और मनोरथ जो कोइ लावै ।
सोइ अमित जीवन फल पावै ।। २८ ।।

चारों जुग परताप तुम्हारा ।
है परसिद्ध जगत उजियारा ।। २९ ।।

साधु संत के तुम रखवारे ।
असुर निकंदन राम दुलारे ।। ३० ।।

अष्ट सिद्धि नौ निधि के दाता ।
अस बर दीन जानकी माता ।। ३१ ।।

राम रसायन तुम्हरे पासा ।
सदा रहो रघुपति के दासा ।। ३२ ।।

तुम्हरे भजन राम को पावै ।
जनम जनम के दुख बिसरावै ।। ३३ ।।

अंत काल रघुबर पुर जाई ।
जहाँ जन्म हरि-भक्त कहाई ।। ३४ ।।

और देवता चित्त न धरई ।
हनुमत सेइ सर्ब सुख करई ।। ३५ ।।

संकट कटै मिटै सब पीरा ।
जो सुमिरै हनुमत बलबीरा ।। ३६ ।।

जै जै जै हनुमान गोसाई ।
कृपा करहु गुरु देव की नाई ।। ३७ ।।

जो सत बार पाठ कर कोई ।
छूटहि बंदि महा सुख होई ।। ३८ ।।

जो यह पढै हनुमानचालीसा ।
होय सिद्धि साखी गौरीसा ।। ३९ ।।

तुलसीदास सदा हरि चेरा ।
कीजै नाथ हृदय महँ डेरा ।। ४० ।।

दोहा

पवनतनय संकट हरन, मंगल मूरति रूप ।
राम लखन सीता सहित, हृदय बसहु सुर भूप ।।''',
        audioPath: 'audio/14_Gayatry_Mantra_-_klub_i_ogi.m4a',
        icon: '🙏',
        category: 'Devotional',
      ),
      Book(
        id: 'bhagavad_gita',
        title: 'Bhagavad Gita',
        author: 'Vyasa',
        description: 'Sacred dialogue between Lord Krishna and Arjuna',
        chapters: 18,
        content: '''भगवद्गीता

अर्जुन उवाच
सेनयोरुभयोर्मध्ये रथं स्थापय मेऽच्युत ।
यावद्एतान्निरीक्षेऽहं योद्धुकामानवस्थितान् ।। 1.21 ।।

कैर्मया तव धर्म्या तव कर्तव्यम् न विद्यते ।
न हि कल्मषकृत्कश्चिन्मुह्यति परम् तप् ।। 2.33 ।।

योगः कर्मसु कौशलम् ।। 2.50 ।।

कर्मण्येवाधिकारस्ते मा फलेषु कदाचन् ।
मा कर्मफलहेतुर्भूर्मा ते सङ्गोऽस्त्वकर्मणि ।। 2.47 ।।

यदा यदा हि धर्मस्य ग्लानिर्भवति भारत ।
अभ्युत्थानमधर्मस्य तदात्मानं सृजाम्यहम् ।। 4.7 ।।

सर्वधर्मान्परित्यज्य मामेकं शरणं व्रज ।
अहं त्वां सर्वपापेभ्यो मोक्षयिष्यामि मा शुचः ।। 18.66 ।।

The Bhagavad Gita is one of the most important philosophical texts in Hinduism. It teaches the path of righteousness, duty, and devotion. The core message is about performing one's duty without attachment to the results.''',
        audioPath: 'audio/Anup_Jalota_-_Om_Jai_Jagdish_Har.m4a',
        icon: '📖',
        category: 'Philosophy',
      ),
      Book(
        id: 'ramayana',
        title: 'Ramayana',
        author: 'Valmiki',
        description: 'Epic tale of Lord Rama and his journey',
        chapters: 7,
        content: '''रामायण

The Ramayana is an ancient Sanskrit epic that narrates the life and exploits of Lord Rama, an avatar of Vishnu. It is one of the longest epic poems ever written, with over 100,000 couplets divided into seven books.

Key Episodes:

1. Birth of Rama
Dasharatha, the king of Ayodhya, had four sons from his three wives. Rama was born to Kaushalya, Bharata to Kaikeyi, and Lakshmana and Shatrughna to Sumitra.

2. Exile of Rama
When Rama was about to be coronated, Kaikeyi used a boon that Dasharatha had granted her to send Rama into exile for fourteen years.

3. Abduction of Sita
During the exile, the demon king Ravana abducted Sita, the wife of Rama, and took her to Lanka.

4. The Search for Sita
Rama and Lakshmana searched for Sita and formed an alliance with Hanuman and the monkey army led by Sugriva.

5. The Great War
A great war was fought between Rama's army and Ravana's forces. Rama defeated Ravana and rescued Sita.

6. Return to Ayodhya
After the fourteen years of exile, Rama returned to Ayodhya with Sita and Lakshmana, and was crowned king.

7. The Ideal Kingdom
Rama ruled Ayodhya justly and became the ideal king, establishing 'Ram Rajya' – a kingdom of truth, righteousness, and prosperity.''',
        audioPath: 'audio/Gulshan_Kumar_-_Sheree_Hanuman.m4a',
        icon: '⚔️',
        category: 'Epic',
      ),
      Book(
        id: 'shiva_purana',
        title: 'Shiva Purana',
        author: 'Vyasa',
        description: 'Sacred text devoted to Lord Shiva',
        chapters: 12,
        content: '''शिवपुराण

शिवपुराण भगवान शिव को समर्पित एक महत्वपूर्ण पुराण है। यह भगवान शिव की शक्ति, महिमा और लीलाओं का वर्णन करता है।

मुख्य विषय:

1. शिव का परिचय
भगवान शिव सर्वोच्च देवता हैं। वे ब्रह्मा (सृष्टि के निर्माता), विष्णु (पालनकर्ता) और शिव (संहारकर्ता) की त्रिमूर्ति में तीसरे स्थान पर हैं।

2. शिव की पूजा
शिवपुराण में शिव की पूजा की विधि और महत्व का विस्तृत वर्णन है। शिवलिंग को शिव की पूजा का मुख्य रूप माना जाता है।

3. शिव की मूर्तियाँ
भगवान शिव को विभिन्न रूपों में दिखाया जाता है - नटराज (नृत्य के देवता), अर्धनारीश्वर (आधे शिव, आधे पार्वती), महाकाल आदि।

4. पार्वती की कथा
देवी पार्वती के द्वारा भगवान शिव को पति के रूप में प्राप्त करने की कथा का विस्तृत वर्णन है।

5. गणेश और कार्तिकेय
शिव और पार्वती के पुत्रों गणेश और कार्तिकेय (स्कंद) की कथाएँ।

6. मोक्ष का मार्ग
शिवपुराण में मोक्ष प्राप्ति के लिए शिव की भक्ति और ध्यान के महत्व के बारे में बताया गया है।''',
        audioPath: 'audio/Mahesh_Kale_-_Kanada_Raja_Pand.m4a',
        icon: '🕉️',
        category: 'Purana',
      ),
    ];
  }
}
