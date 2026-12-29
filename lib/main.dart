import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const GibiGubayeApp());
}

class GibiGubayeApp extends StatelessWidget {
  const GibiGubayeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ቦረና ዩኒቨርስቲ ግቢ ጉባኤ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B4D3E)),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/church.jpg.jpg',
                  height: 180,
                  width: 180,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'እንኳን ደህና መጡ',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AuthPage()),
                  );
                },
                child: const Text(
                  'ቀጥል (Sign Up / Login)',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  bool _isLoginMode = false;
  String _statusMessage = '';
  final _users = [];

  String _cleanPhone(String input) {
    return input.replaceAll(RegExp(r'\s+'), '').trim();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final phone = _cleanPhone(_phoneController.text);

    if (name.isEmpty || phone.isEmpty) {
      setState(() {
        _statusMessage = 'እባክዎ ስም እና ስልክ ቁጥር ያስገቡ።';
      });
      return;
    }

    if (!_isLoginMode) {
      final existingUser = _users.where(
        (u) =>
            (u['phone'] ?? '') == phone ||
            (u['name'] ?? '').toLowerCase() == name.toLowerCase(),
      );if (existingUser.isNotEmpty) {
        setState(() {
          _isLoginMode = true;
          _statusMessage =
              'ይህ ስልክ ቁጥር/ስም ቀደም ብሎ ተመዝግቧል። ደግሞ Sign Up ማድረግ አይቻልም — እባክዎ በLogin ይግቡ።';
        });
        return;
      }

      _users.add({'name': name, 'phone': phone});
      setState(() {
        _statusMessage = '';
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => HomePlaceholderPage(userName: name, phone: phone),
        ),
      );
    } else {
      final matched = _users.where(
        (u) =>
            (u['phone'] ?? '') == phone &&
            (u['name'] ?? '').toLowerCase() == name.toLowerCase(),
      );

      if (matched.isEmpty) {
        setState(() {
          _statusMessage =
              'የተመዘገበ ስም እና ስልክ ቁጥር አልተገኘም። አዲስ ከሆኑ ወደ Sign Up ይቀይሩ።';
        });
        return;
      }

      setState(() {
        _statusMessage = '';
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => HomePlaceholderPage(userName: name, phone: phone),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isLoginMode ? 'ግባ (Login)' : 'ተመዝገብ (Sign Up)'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('Sign Up')),
                        selected: !_isLoginMode,
                        onSelected: (_) {
                          setState(() {
                            _isLoginMode = false;
                            _statusMessage = '';
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('Login')),
                        selected: _isLoginMode,
                        onSelected: (_) {
                          setState(() {
                            _isLoginMode = true;
                            _statusMessage = '';
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'ሙሉ ስም',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'ስልክ ቁጥር',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                if (_statusMessage.isNotEmpty)
                  Text(
                    _statusMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: Text(_isLoginMode ? 'Login' : 'Sign Up'),
                  ),
                ),
              ],
            ),
          ),
        ),
      )));
  }
  }
  
class HomePlaceholderPage extends StatelessWidget {
  final String userName;
  final String phone;

  const HomePlaceholderPage({
    super.key,
    required this.userName,
    required this.phone,
  });void _openBoxDetail(
    BuildContext context,
    String title,
    List<String> items,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(),
            itemBuilder: (_, index) => ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: Text(items[index]),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ቦረና ዩኒቨርስቲ ግቢ ጉባኤ'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  'እንኳን ደህና መጡ: $userName ($phone)',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _BoxCard(
                    title: 'አባላት ዝርዝር',
                    subtitle: 'የግቢ ጉባኤ አባላት',
                    icon: Icons.groups,
                    onTap: () => _openBoxDetail(context, 'አባላት ዝርዝር', [
        '1. mulugeta _4th year__male',
        '2. yeabsera abayneh _4th year__male',
        '3. wendemagegn tesfaye _4th year__male',
        '4. ermeyas belay _4th year__male',
        '5. tefera yenebeb _4th year__male',
        '6. walelegn _4th year__male',
        '7. yohanes demrew _4th year__male',
        '8. fekeru _4th year__male',
        '9. besrat _4th year__male',
        '10. beneyam teku _4th year__male',
        '11. yoseph kefeyalew _4th year__male',
        '12. enbakom _4th year__male',
        '13. temesgen derese _4th year__male',
        '14. wasihun mekonen _4th year__male',
        '15. jenberu abebe _4th year__male',
        '16. asmere _4th year__male',
        '17. legese regasa _4th year__male',
        '18. abreham selemon _4th year__male',
        '19. berhanu bayesa _4th year__male',
        '20. mekonen tadese _4th year__male',
        '21. yohans temesgen _4th year__male',
        '22. dereje _4th year__male',
        '23. dechasa _4th year__male',
        '24. getu neguse _4th year__male',
        '25. getachew berhanu _4th year__male',
        '26. seyamregn bekele _4th year__male',
        '27. tadese dejene _4th year__male',
        '28. yefru dagne _4th year__male',
        '29. yealem zewed yechenek _4th year__female',
        '30. bertukan neguse _4th year__female',
        '31. mehret fekadu _4th year__female',
        '32. kedest kasaye _4th year__female',
        '33. belaynesh negash _4th year__female',
        '34. belaynesh yoseph _4th year__female',
        '35. tsige _4th year__female',
        '36. tezeta _4th year__female',
        '37. bontu _4th year__female',
        '38. lomi _4th year__female',
        '39. hawi _4th year__female',
        '40. bektu _4th year__female',
        '41. fantu _4th year__female',
        '42. chaltu _4th year__female',
        '43. yeshi hareg _4th year__female',
        '44. yeshi werk _4th year__female',
        '45. tena _4th year__female',
        '46. getasel _4th year__female',
        '47. teruset _4th year__female',
        '48. serkalem _4th year__female',
        '49. tegist _4th year__female',
        '50. zewditu _4th year__female',
        '51. almaz hayle _4th year__female',
        '52. bertukan admasu _4th year__female',
        '53. bertukan _4th year__female',
        '54. be emnet _4th year__female',
        '55. serke _4th year__female',
        '56. kemena _4th year__female',
        '57. senke _4th year__female',
        '58. amagu _4th year__female',
        '59. atsedu _4th year__female',
        '60. tehtena _4th year__female',
        '61. eyerusalem _4th year__female',
        '62. kalkidan _4th year__female',
        '63. kalkidan _4th year__female',
        '64. gadese boja _4th year__female',
        '65. mekir _4th year__female',
        '66. leul mengistu _3rd year__male',
        '67. yohans afewerk _3rd year__male',
        '68. temesgen derese _3rd year__male',
        '69. bemnet lema _3rd year__male',
        '70. felemon g/egziyabher _3rd year__male',
        '71. lemi tadese _3rd year__male',
        '72. demese tafese _3rd year__male',
        '73. asinake demeke _3rd year__male',
        '74. biruh berle _3rd year__male',
        '75. natnael tariku _3rd year__male',
        '76. melaku mekete _3rd year__male',
        '77. mesafent alemu _3rd year__male',
        '78. amanuel alemu _3rd year__male',
        '79. abenezer abreham _3rd year__male',
        '80. adisu hayilu _3rd year__male',
        '81. alemayehu _3rd year__male',
        '82. beyene bayu _3rd year__male',
        '83. werku godana _3rd year__male',
        '84. werku _3rd year__male',
        '85. hayilu bayisa _3rd year__male',
        '86. megersa _3rd year__male',
        '87. zelalem leul _3rd year__male',
        '88. zelalem _3rd year__male',
        '89. yohans fikadu _3rd year__male',
        '90. gelana _3rd year__male',
        '91. fedasa germa _3rd year__male',
        '92. dejene negawo _3rd year__male',
        '93. wedase mariyam mebrate _3rd year__female',
        '94. zerfinesh fola _3rd year__female',
        '95. bezawit webshet _3rd year__female',
        '96. yordanos degefa _3rd year__female',
        '97. helen bekele _3rd year__female',
        '98. betelhem engeda _3rd year__female',
        '99. dureti wariso _3rd year__female',
        '100. weynishet mekuriya _3rd year__female',
        '101. eden girma _3rd year__female',
        '102. elsabet _3rd year__female',
        '103. nahil _3rd year__female',
        '104. meron chernet _3rd year__female',
        '105. kume _3rd year__female',
        '106. serawit _3rd year__female',
        '107. abayenesh _3rd year__female',
        '108. mahider temesgen _3rd year__female',
        '109. etaferaw ayele _3rd year__female',
        '110. betelhem wendwesen _3rd year__female',
        '111. amarech adele _3rd year__female',
        '112. genet kataro _3rd year__female',
        '113. kebebush gebaynesh _3rd year__female',
        '114. hiwot feleke _3rd year__female',
        '115. ayantu abera _3rd year__female',
        '116. bertukan _3rd year__female',
        '117. eyerus ahemed _3rd year__female',
        '118. tsenat mulu alem _3rd year__female',
        '119. feregenet almaw _3rd year__female',
        '120. lamrot _3rd year__female',
        '121. tsion _3rd year__female',
        '122. eyerusalem _3rd year__female',
        '123. abdiwaq daba _2nd year__male',
        '124. dagim tariku _2nd year__male',
        '125. mikiyas lemma _2nd year__male',
        '126. habtamu sayile _2nd year__male',
        '127. fikir asefa _2nd year__male',
        '128. sisay tamiru _2nd year__male',
        '129. dukashe dunkata _2nd year__male',
        '130. yeshambel tigab _2nd year__male',
        '131. bekam tefera _2nd year__male',
        '132. bezawerq ayele _2nd year__male',
        '133. regasa beyera _2nd year__male',
        '134. misgana abera _2nd year__male',
        '135. firewsembet taye _2nd year__male',
        '136. dakeba hirko _2nd year__male',
        '137. belay yaada _2nd year__male',
        '138. yohanis labana _2nd year__male',
        '139. bahiru bezabih _2nd year__male',
        '140. diriba shiferaw _2nd year__male',
        '141. dagne wende _2nd year__male',
        '142. yohans lamina _2nd year__male',
        '143. abay zinabu _2nd year__male',
        '144. belayneh adugna _2nd year__male',
        '145. sintayehu jano _2nd year__male',
        '146. isra\'el warku _2nd year__male',
        '147. ashebir ditana _2nd year__male',
        '148. bawqu gasha _2nd year__male',
        '149. habtamnesh tariku _2nd year__female',
        '150. eyerus h/markos _2nd year__female',
        '151. chaltu bekele _2nd year__female',
        '152. dinkayew bedasa _2nd year__female',
        '153. maireg dejene _2nd year__female',
        '154. mekdes _2nd year__female',
        '155. samrawit sisay _2nd year__female',
        '156. ayyantu _2nd year__female',
        '157. kalkidan _2nd year__female',
        '158. mikaela _2nd year__female',
        '159. ayinalem _2nd year__female',
        '160. biftu fayisa _2nd year__female',
        '161. abebech _2nd year__female',
        '162. kidist mitiku _2nd year__female',
        '163. obse mulugeta _2nd year__female',
        '164. michu ragasa _1st year__male',
        '165. geleta shelema _1st year__male',
        '166. melkamu achamo _1st year__male',
        '167. tola gemechu _1st year__male',
        '168. wako samuel _1st year__male',
        '169. firaol tefera _1st year__male',
        '170. tolera tarekegn _1st year__male',
        '171. fetene derbe _1st year__male',
        '172. fetene deriba _1st year__male',
        '173. dereje girma _1st year__male',
        '174. abe siyu _1st year__male',
        '175. samuel gemeda _1st year__male',
        '176. amanuel dika _1st year__male',
        '177. tigabu adisu _1st year__male',
        '178. gebisa kebede _1st year__male',
        '179. debela mengistu _1st year__male',
        '180. feyisa megersa _1st year__male',
        '181. tariku eshetu _1st year__male',
        '182. mesfin girma _1st year__male',
        '183. ashenafi _1st year__male',
        '184. hayilu kebede _1st year__male',
        '185. firehiwot gishu _1st year__female',
        '186. hamelmal legese _1st year__female',
        '187. fenet gimma _1st year__female',
        '188. firehiwot tesfaye _1st year__female',
        '189. gelane teferi _1st year__female',
        '190. woyinu duresa _1st year__female',
        '191. blen _1st year__female',
        '192. burtukan wendu _1st year__female',
        '193. belexu abiyot _1st year__female',
        '194. webete terefe _Remedial__female',
        '195. abeba mesfen _Remedial__female',
        '196. tiyobste mareye _Remedial__female',
        '197. kalkidan kebret _Remedial__female',
        '198. emebet mesfen _Remedial__female',
        '199. mekdes getu _Remedial__female',
        '200. hiywet birhan _Remedial__female',
        '201. emebet atanew _Remedial__female',
        '202. boni mekonen _Remedial__female',
        '203. dawit tegabu _Remedial__female',
        '204. yeabsera zewdu _Remedial__female',
        '205. weletu abebe _Remedial__female',
        '206. betselot g/maryam _Remedial__female',
        '207. tena bewket _Remedial__female',
        '208. helen getu _Remedial__female',
        '209. tsehay alem _Remedial__female',
        '210. yeabsira getahun _Remedial__female',
        '211. welene yetagesu _Remedial__female',
        '212. lamrot zemedu _Remedial__female',
        '213. yordanos _Remedial__female',
        '214. bekiltu negese _Remedial__female',
        '215. yanet adugna _Remedial__female',
        '216. metadel betew _Remedial__female',
        '217. mahlet mekonen _Remedial__female',
        '218. banchi ayew _Remedial__female',
        '219. tenebeb getahun _Remedial__female',
        '220. tegist _Remedial__female',
        '221. getu kumsa _Remedial__female',
        '222. gefti erecha _Remedial__female',
        '223. sefen kebede _Remedial__female',
        '224. lemlem meteku _Remedial__female',
        '225. haymanot mesgana _Remedial__female',
        '226. abreham tegabu _Remedial__female',
        '227. loza bekele _Remedial__female',
        '228. galane abba _Remedial__female',
        '229. sena roba _Remedial__female',
        '230. burte mekonin _Remedial__female',
        '231. aynalem belayneh _Remedial__female',
        '232. kaseech _Remedial__female',
        '233. burtukan gada _Remedial__female',
        '234. sena temesgen _Remedial__female',
        '235. shito regada _Remedial__female',
        '236. fekireheywet asefa _Remedial__female',
        '237. gifti erecha _Remedial__female',                
                    ]),
                  ),
                  _BoxCard(
                    title: 'ኮሚቴ ሰብሳቢዎች',
                    subtitle: 'የኮሚቴ አመራሮች',
                    icon: Icons.admin_panel_settings,
                    onTap: () => Navigator.of(context).push(
  MaterialPageRoute(builder: (_) => const CommitteeLeadersPage()),
),
        
                  ),
                  _BoxCard(
                    title: 'ፎቶ ማህደር',
                    subtitle: 'የጉባኤ ፎቶዎች',
                    icon: Icons.photo_library,
                    onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PhotoMahiderPage()),
                );
              },
                  ),
                  _BoxCard(
                    title: 'ፕሮግራም መልዕክቶች',
                    subtitle: 'ማሳወቂያና መርሃ ግብር',
                    icon: Icons.campaign,
                    onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const ProgramMessagesPage()),
                  ),
                    
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoxCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final VoidCallback onTap;

  const _BoxCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.accentColor = const Color(0xFF1E3A8A),
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.94),
      elevation: 3,
      shadowColor: accentColor.withValues(alpha: 0.25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: accentColor.withValues(alpha: 0.35), width: 1.4),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container( 
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 32, color: accentColor),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF475569),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class PhotoMahiderPage extends StatelessWidget {
  const PhotoMahiderPage({super.key});

Future<List<String>> _loadPhotos() async {
    final raw = await rootBundle.loadString('assets/photo_mahider/photos.json');
    final List<dynamic> names = json.decode(raw);
    return names
        .map((name) => 'assets/photo_mahider/${name.toString().trim()}')
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ፎቶ ማኅደር')),
      body: FutureBuilder<List<String>>(
        future: _loadPhotos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final photos = snapshot.data ?? [];
          if (photos.isEmpty) {
            return const Center(child: Text('ምንም ፎቶ አልተገኘም'));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemCount: photos.length,
            itemBuilder: (context, index) {
              final path = photos[index];
              return GestureDetector(
               onTap: () {
  final controller = PageController(initialPage: index);
  showDialog(
    context: context,
    barrierColor: Colors.black87,
    builder: (dialogContext) {
      int current = index;
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            backgroundColor: Colors.black,
            insetPadding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.maxFinite,
              height: MediaQuery.of(context).size.height * 0.82,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: controller,
                    itemCount: photos.length,
                    onPageChanged: (i) => setDialogState(() => current = i),
                    itemBuilder: (_, i) => InteractiveViewer(
                      minScale: 0.8,
                      maxScale: 4.0,
                      child: Center(
                        child: Image.asset(
                          photos[i],
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  // ከላይ ቆጠራ እና መዝጊያ
                  Positioned(
                    top: 8,
                    left: 12,
                    right: 8,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${current + 1} / ${photos.length}',
                            style: const TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () => Navigator.of(dialogContext).pop(),
                        ),
                      ],
                    ),
                  ),
                  // የቀደመው ፎቶ ቀስት
                  if (current > 0)
                    Positioned(
                      left: 6,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: CircleAvatar(
                          backgroundColor: Colors.black54,
                          child: IconButton(
                            icon: const Icon(Icons.chevron_left, color: Colors.white),
                            onPressed: () => controller.previousPage(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeInOut,
                            ),
                          ),
                        ),
                      ),
                    ),
                  // ቀጣይ ፎቶ ቀስት
                  if (current < photos.length - 1)
                    Positioned(
                      right: 6,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: CircleAvatar(
                          backgroundColor: Colors.black54,
                          child: IconButton(
                            icon: const Icon(Icons.chevron_right, color: Colors.white),
                            onPressed: () => controller.nextPage(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeInOut,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      );
    },
  ).whenComplete(() => controller.dispose());
},
                child: Image.asset(
                  path,
                  fit: BoxFit.cover,
                  cacheWidth: 500,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
class ProgramMessagesPage extends StatefulWidget {
  const ProgramMessagesPage({super.key});

  @override
  State<ProgramMessagesPage> createState() => _ProgramMessagesPageState();
}

class _ProgramMessagesPageState extends State<ProgramMessagesPage> {
  String _selectedDay = 'ሁሉም';

  static const List<_ProgramItem> _items = [
    _ProgramItem('ሰኞ', 'ማታ', '12:00 - 1:30', 'የንስሐ ትምህርት', Icons.menu_book),
    _ProgramItem('ማክሰኞ', 'ጠዋት', '11:00 - 1:00', 'ኪነ ጥበብ ልምምድ', Icons.palette),
    _ProgramItem('ማክሰኞ', 'ማታ', '12:00 - 1:30', 'መዝሙር ጥናት', Icons.music_note),
    _ProgramItem('ረቡዕ', 'ከሰዓት', '10:00 - 1:30', 'የኦሮሚኛ ጸሎት', Icons.volunteer_activism),
    _ProgramItem('ሐሙስ', 'ማታ', '12:00 - 1:30', 'የወረብ ጥናት', Icons.library_music),
    _ProgramItem('አርብ', 'ከሰዓት', '10:00 - 11:30', 'የግዕዝ ጸሎት', Icons.auto_stories),
    _ProgramItem('ቅዳሜ', 'ከሰዓት', '9:00 - 10:30', 'የወረብ ጥናት', Icons.library_music),
    _ProgramItem('እሁድ', 'ጠዋት', 'ከቅዳሴ በኋላ', 'በየባቹ የኮርስ ትምህርት ይሰጣል', Icons.school, highlight: true),
  ];

  static const List<String> _days = [
    'ሁሉም',
    'ሰኞ',
    'ማክሰኞ',
    'ረቡዕ',
    'ሐሙስ',
    'አርብ',
    'ቅዳሜ',
    'እሁድ',
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedDay == 'ሁሉም'
        ? _items
        : _items.where((e) => e.day == _selectedDay).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ፕሮግራም መልዕክቶች'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(14, 14, 14, 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.brown.shade800, Colors.amber.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ሳምንታዊ የጉባኤ መርሃ ግብር',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'ማሳወቂያ፣ የጸሎት እና የትምህርት ሰዓታት',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              scrollDirection: Axis.horizontal,
              itemCount: _days.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final day = _days[i];
                final selected = day == _selectedDay;
                return ChoiceChip(
                  label: Text(day),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedDay = day),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 18),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: item.highlight ? 3 : 1.5,
                  color: item.highlight ? Colors.amber.shade50 : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: item.highlight
                        ? BorderSide(color: Colors.amber.shade700, width: 1.2)
                        : BorderSide.none,
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: item.highlight
                          ? Colors.amber.shade800
                          : Colors.brown.shade700,
                      child: Icon(item.icon, color: Colors.white),
                    ),
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          _TagChip(text: item.day),
                          _TagChip(text: '${item.period} • ${item.time}'),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String text;
  const _TagChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: Colors.grey.shade800),
      ),
    );
  }
}

class _ProgramItem {
  final String day;
  final String period;
  final String time;
  final String title;
  final IconData icon;
  final bool highlight;

  const _ProgramItem(
    this.day,
    this.period,
    this.time,
    this.title,
    this.icon, {
    this.highlight = false,
  });
}
class CommitteeLeadersPage extends StatefulWidget {
  const CommitteeLeadersPage({super.key});

  @override
  State<CommitteeLeadersPage> createState() => _CommitteeLeadersPageState();
}

class _CommitteeLeadersPageState extends State<CommitteeLeadersPage> {
  String _query = '';

 static const List<_LeaderItem> _leaders = [
    _LeaderItem(1, 'ዋና ሰብሳቢ', 'Leul Mengistu', '0983838403', Icons.stars),
    _LeaderItem(2, 'ምክትል ሰብሳቢ', 'Yohanes Daba', '0939675068', Icons.support_agent),
    _LeaderItem(3, 'ጸሐፊ', 'Wedase Mariyam Mebrate', '0974747820', Icons.edit_note),
    _LeaderItem(4, 'ትምህርትና ሐዋርያት ክፍል', 'Habtamu Sahyle', '0944343604', Icons.menu_book),
    _LeaderItem(5, 'ልማት ክፍል', 'Addisu Berhanu', '0919318309', Icons.volunteer_activism),
    _LeaderItem(6, 'እቅድና ክትትል', 'Chaltu Bekele', '0961821241', Icons.fact_check),
    _LeaderItem(7, 'መዝሙር ክፍል', 'Betelhem Africa', '0970056087', Icons.music_note),
    _LeaderItem(8, 'ሙያና በጎ አድራጎት', 'Eden Girma', '0965569193', Icons.favorite),
    _LeaderItem(9, 'ባችና ማስተባበሪያ', 'Yohanes Afework', '0966495633', Icons.groups),
    _LeaderItem(10, 'አባላት ክፍል', 'Dagim Tariku', '0977935592', Icons.people),
    _LeaderItem(11, 'ኦዲትና ኢንስፔክሽን', 'Zerfnesh Fola', '0927876292', Icons.verified_user),
    _LeaderItem(12, 'ቋንቋና ልዩ ፍላጎት', 'Weyneshet Mekuriya', '0996246514', Icons.translate),
    _LeaderItem(13, 'ንብረት ክፍል', 'Elsabet Masho', '0992510531', Icons.inventory_2),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _leaders.where((item) {
      final q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return item.role.toLowerCase().contains(q) ||
          item.name.toLowerCase().contains(q) ||
          item.phone.contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ኮሚቴ ሰብሳቢዎች'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.brown.shade800, Colors.amber.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'የጉባኤ ኮሚቴ አመራሮች',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'የክፍል ሰብሳቢዎች መረጃ እና የመገናኛ ስልክ ቁጥሮች',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'በስም፣ ፈልግ...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 2, 14, 18),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                final isTopLead = item.number <= 3;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: isTopLead ? 3 : 1.5,
                  color: isTopLead ? Colors.amber.shade50 : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: isTopLead
                        ? BorderSide(color: Colors.amber.shade700, width: 1.1)
                        : BorderSide.none,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: isTopLead
                              ? Colors.amber.shade800
                              : Colors.brown.shade700,
                          child: Text(
                            '${item.number}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.brown.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      item.role,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.brown.shade900,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(
                                    Icons.phone,
                                    size: 15,
                                    color: Colors.grey.shade700,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    item.phone,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: Colors.grey.shade800,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'ቁጥር ቅዳ',
                          icon: Icon(Icons.copy, color: Colors.brown.shade700),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: item.phone));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${item.phone} ተቀድቷል'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LeaderItem {
  final int number;
  final String role;
  final String name;
  final String phone;
  final IconData icon;

  const _LeaderItem(this.number, this.role, this.name, this.phone, this.icon);
}