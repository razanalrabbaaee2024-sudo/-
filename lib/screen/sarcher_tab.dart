import 'package:flutter/material.dart';

class SarcherTab extends StatelessWidget {
  const SarcherTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade300, Colors.red.shade800],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "أفضل الأماكن السياحية في الأردن",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _card(context, "البتراء"),
            _card(context, "وادي رم"),
            _card(context, "البحر الميت"),
            _card(context, "جبل نيبو"),
            _card(context, "جرش"),
          ],
        ),
      ),
    );
  }

  Widget _card(BuildContext context, String name) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(placeName: name),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          alignment: Alignment.center,
          child: Text(
            name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.brown,
            ),
          ),
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String placeName;

  const DetailPage({super.key, required this.placeName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(placeName),
        backgroundColor: Colors.brown,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade300, Colors.red.shade800],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          children: [
            Image.asset(
              _getImagePath(placeName),
              fit: BoxFit.cover,
              width: double.infinity,
              height: 250,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                _getPlaceDescription(placeName),
                style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                          color: Colors.black54,
                          offset: Offset(1, 1),
                          blurRadius: 2)
                    ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getImagePath(String name) {
    switch (name) {
      case "البتراء":
        return "assets/Image/albetra.jpg";
      case "وادي رم":
        return "assets/Image/wadi_ram.jpg";
      case "البحر الميت":
        return "assets/Image/dead_sea.jpg";
      case "جبل نيبو":
        return "assets/Image/mount_nebo.jpg";
      case "جرش":
        return "assets/Image/jerash.jpg";
      default:
        return "assets/Image/default.jpg";
    }
  }

  String _getPlaceDescription(String name) {
    switch (name) {
      case "البتراء":
        return "البتراء هي مدينة أثرية تقع في جنوب الأردن، مشهورة بمبانيها المنحوتة في الصخور الوردية وتعد من عجائب العالم.";
      case "وادي رم":
        return "وادي رم هو وادي صحراوي واسع في جنوب الأردن، مشهور بصخوره الحمراء المذهلة ومناظر الطبيعة الخلابة.";
      case "البحر الميت":
        return "البحر الميت هو أخفض نقطة على سطح الأرض ويشتهر بملوحته العالية وفوائده الصحية للبشرة.";
      case "جبل نيبو":
        return "جبل نيبو هو موقع تاريخي في الأردن، حيث يُعتقد أن النبي موسى شاهد أرض الميعاد منه.";
      case "جرش":
        return "جرش هي مدينة رومانية قديمة في شمال الأردن، معروفة بآثارها الرومانية المحفوظة مثل الأعمدة والمسرح.";
      default:
        return "معلومة عن هذا المعلم غير متوفرة حالياً.";
    }
  }
}
