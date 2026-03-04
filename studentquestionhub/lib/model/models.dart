
// lib/models/question.dart
// यह अब Firestore-विशिष्ट लॉजिक के बिना एक शुद्ध Dart मॉडल है
class Question {
  final String id;
  final String text;
  final String semester;
  final String branch;
  final String year;
  final String subject;
  final int appearanceCount;
  // एम्बेडिंग अब फ्रंट-एंड मॉडल में सीधे उपयोग नहीं की जा रही है
  // क्योंकि विश्लेषण बैकएंड पर होता है और छात्र ऐप केवल प्रदर्शित करता है।
  // यदि आप इसे केवल दिखाने के लिए रखना चाहते हैं, तो इसे List<double>? के रूप में रख सकते हैं।
  // final List<double>? embedding;

  Question({
    required this.id,
    required this.text,
    required this.semester,
    required this.branch,
    required this.year,
    required this.subject,
    required this.appearanceCount,
    // this.embedding, // यदि आप इसे मॉडल में रखना चाहते हैं
  });

// अब Firestore DocumentSnapshot से बनाने की आवश्यकता नहीं है
// यह केवल डेटा को मैन्युअल रूप से बनाने या JSON से डीसीरियलाइज़ करने के लिए हो सकता है
// उदाहरण के लिए, यदि आप स्थानीय JSON फ़ाइल से डेटा लोड करते हैं।
}
