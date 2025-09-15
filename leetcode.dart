// Given two strings s and t, return true if t is an anagram of s, and false otherwise.

 

// Example 1:

// Input: s = "anagram", t = "nagaram"

// Output: true

// Example 2:

// Input: s = "rat", t = "car"

// Output: false


String bubbleSortString(String s) {
  List<String> chars = s.split('');
  int n = chars.length;
  
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n - i - 1; j++) {
      if (chars[j] > chars[j + 1]) {
        
        String temp = chars[j];
        chars[j] = chars[j + 1];
        chars[j + 1] = temp;
      }
    }
  }
  
  return chars.join('');
}

bool isAnagram(String s, String t) {
  if (s.length != t.length) return false;

  String sortedS = bubbleSortString(s);
  String sortedT = bubbleSortString(t);

  return sortedS == sortedT;
}