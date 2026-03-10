import 'package:flutter/material.dart';

class RatingTab extends StatefulWidget {
  const RatingTab({super.key});

  @override
  State<RatingTab> createState() => _RatingTabState();
}

class _RatingTabState extends State<RatingTab> {
  int rating = 0; // النجوم المختارة
  int? tempRating; // النجمة أثناء اللمس
  final TextEditingController _commentController = TextEditingController();
  final List<Map<String, dynamic>> comments = [];

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void submitRating() {
    if (rating == 0) return; // لا يسمح بالإرسال بدون تقييم

    FocusScope.of(context).unfocus(); // اخفاء الكيبورد

    setState(() {
      comments.add({
        'rating': rating,
        'comment': _commentController.text,
      });
      _commentController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("شكراً لك، سنأخذ تقييمك بعين الاعتبار!"),
        duration: Duration(seconds: 3),
        backgroundColor: Colors.brown,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("التقييم"),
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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                "قيم التطبيق",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                          color: Colors.black54,
                          offset: Offset(2, 2),
                          blurRadius: 4)
                    ]),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  int starNumber = index + 1;
                  Color starColor = (tempRating ?? rating) >= starNumber
                      ? Colors.amber
                      : Colors.grey;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        rating = starNumber;
                      });
                    },
                    onTapDown: (_) {
                      setState(() {
                        tempRating = starNumber;
                      });
                    },
                    onTapCancel: () {
                      setState(() {
                        tempRating = null;
                      });
                    },
                    onTapUp: (_) {
                      setState(() {
                        tempRating = null;
                      });
                    },
                    child: Icon(
                      Icons.star,
                      color: starColor,
                      size: 40,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _commentController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  hintText: "اكتب تعليقك هنا",
                  fillColor: Colors.white.withOpacity(0.8),
                  filled: true,
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: submitRating,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: const Text(
                  "إرسال",
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: comments.isEmpty
                    ? const Center(
                        child: Text(
                          "لا يوجد تعليقات بعد.",
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                    color: Colors.black54,
                                    offset: Offset(2, 2),
                                    blurRadius: 4)
                              ]),
                        ),
                      )
                    : ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          final item = comments[index];
                          return Card(
                            color: Colors.white.withOpacity(0.9),
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              leading: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(
                                  5,
                                  (i) => Icon(
                                    i < item['rating']
                                        ? Icons.star
                                        : Icons.star_border,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                ),
                              ),
                              title: Text(item['comment']),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
