import 'dart:async';

void main() async {
  String myStr = reverseString("Pooja");
  print("Reverse of String:::" + myStr.toString()); //Reverse of String:::ajooP

  bool check = isPalindrome("A man a plan a canal Panama");

  print("\nvalidate pallindrome:::$check"); //validate pallindrome:::true

  int n = 7;
  for (int i = 0; i < n; i++) {
    print(
        "Fibbonaccii ::${fibonaccii(i)}"); //Fibbonaccii ::0 Fibbonaccii ::1 Fibbonaccii ::1 Fibbonaccii ::2 Fibbonaccii ::3 Fibbonaccii ::5 Fibbonaccii ::8
  }

  final debouncer = Debouncer(delay: Duration(seconds: 1));

  // Simulate rapid calls (like user typing)
  for (int i = 0; i < 5; i++) {
    debouncer(() {
      print("Executed at: ${DateTime.now()}");
    });
    await Future.delayed(Duration(milliseconds: 300)); // Simulate typing
  }

  // Final output will only show 1 execution after last call
}

class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer({required this.delay});

  void call(void Function() action) {
    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer(delay, action);
  }
}

int fibonaccii(int temp) {
  if (temp <= 1) return temp;
  return fibonaccii(temp - 1) + fibonaccii(temp - 2);
}

String reverseString(String input) {
  String reversed = '';
  for (int i = input.length - 1; i >= 0; i--) {
    reversed += input[i];
  }
  return reversed;
}

bool isPalindrome(String input) {
  String cleaned = '';
  for (int i = 0; i < input.length; i++) {
    if (input[i] != ' ') {
      cleaned += input[i].toLowerCase();
    }
  }
  print("\ncleaned text::::" + cleaned); //cleaned text::::amanaplanacanalpanama

  int left = 0;
  int right = cleaned.length - 1;

  while (left < right) {
    if (cleaned[left] != cleaned[right]) return false;
    left++;
    right--;
  }

  return true;
}
