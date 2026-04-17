import 'dart:io';

void main() {
  int balance = 100000;
  int attemps = 0;
  int pin = 1234;
  String accountNumber = '0123456789';
  List<String> history = [];
  print('==========================================');
  print('\n    Welcome To Adedoyin Banking System\n');
  print('===========================================');
  print('Please Kindly Enter Your account Number: \n');
  String? accountDigit = stdin.readLineSync();
  if (accountDigit == accountNumber) {
    while (attemps < 3) {
      print('\nEnter Your Pin: \n');
      int pinPassword = int.parse(stdin.readLineSync()!);

      if (pinPassword == pin) {
        print('\nAccess Granted!');
        break;
      } else {
        attemps = attemps + 1;
        print('Wrong Pin! You have ${3 - attemps} attemps left');
      }
    }
    if (attemps == 3) {
      print('Account Locked!');
      return;
    }
    while (true) {
      print('====== Bank Adedoyin ATM ======');
      print('1. Check Balance');
      print('2. Deposit');
      print('3. Withdrawal');
      print('4. Transfer');
      print('5. Transaction History');
      print('6. Exit');
      print('===============================');
      print('Enter your choice:');
      int choice = int.parse(stdin.readLineSync()!);
      switch (choice) {
        case 1:
          print('Balance: ₦$balance');
          break;

        case 2:
          print('=======Deposit=======');
          print('Enter Amount:');
          int amount = int.parse(stdin.readLineSync()!);

          print('You Entered $amount\n');
          balance = balance + amount;
          history.add('Deposit: ₦$amount');
          print('Balance : ₦$balance');

          while (true) {
            print('Do you want to make another deposit? (yes/no)');
            String? answer = stdin.readLineSync();
            String lowerCase = answer!.toLowerCase();

            if (lowerCase == 'yes') {
              print('Enter deposit amount:');
              int deposit = int.parse(stdin.readLineSync()!);
              balance = balance + deposit;
              history.add('Deposit: ₦$deposit');
              print('Deposit successful! Balance: ₦$balance');
            } else {
              break;
            }
          }
          break;
        case 3:
          print('Enter Amount: ');
          int amount2 = int.parse(stdin.readLineSync()!);
          print('You entered $amount2');
          if (amount2 > balance) {
            print('Insufficient Funds!');
          } else {
            balance = balance - amount2;
            history.add('Withdrawal: ₦$amount2');
            print('Withdrawal successful! Balance: ₦$balance');
            while (true) {
              print('Do you want to make another Withdrawal? (yes/no)');
              String? answer2 = stdin.readLineSync();
              String lowerCase2 = answer2!.toLowerCase();

              if (lowerCase2 == 'yes') {
                print('Enter Withdrawal amount:');
                int withdrawal = int.parse(stdin.readLineSync()!);
                if (withdrawal > balance) {
                  print('Insufficient Funds');
                } else {
                  balance = balance - withdrawal;
                  history.add('Withdrawal: ₦$withdrawal');
                  print('Withdrawal successful! Balance: ₦$balance');
                }
              } else {
                break;
              }
            }
          }
          break;
        case 4:
          print('Enter Recipient Name: ');
          String? name = stdin.readLineSync();
          print('Recipient Account: ');
          String? account = stdin.readLineSync();
          print('Enter Bank name you want to transfer to: ');
          String? bankName = stdin.readLineSync();
          print('Enter Amount: ');
          int amount3 = int.parse(stdin.readLineSync()!);
          print('\n========================');
          print('Recipient Name: ${name!.toUpperCase()}');
          print('Account Number: $account');
          print('Bank Name: ${bankName!.toUpperCase()}');
          print('Amount: $amount3');
          print('========================\n');
          if (amount3 > balance) {
            print('Insufficient Funds');
          } else {
            balance = balance - amount3;
            history.add('Transfer of ₦$amount3 to $name');
            print('Transfer of ₦$amount3 sent to $account successfully');
            print('Balance : ₦$balance');

            while (true) {
              print('Do you want to make another Transfer?');
              String? answer3 = stdin.readLineSync();
              String? transferReply = answer3!.toLowerCase();

              if (transferReply == 'yes') {
                print('Enter Recipient Name: ');
                String? name = stdin.readLineSync();
                print('Recipient Account: ');
                String? account = stdin.readLineSync();
                print('Enter Bank name you want to transfer to: ');
                String? bankName = stdin.readLineSync();
                print('Enter Amount: ');
                int amount3 = int.parse(stdin.readLineSync()!);
                print('\n========================');
                print('Recipient Name: ${name!.toUpperCase()}');
                print('Account Number: $account');
                print('Bank Name: ${bankName!.toUpperCase()}');
                print('Amount: $amount3');
                print('========================\n');
                if (amount3 > balance) {
                  print('Insufficient Funds');
                } else {
                  balance = balance - amount3;
                  history.add('Transfer of ₦$amount3 to $name');
                  print('Transfer of ₦$amount3 sent to $account successfully');
                  print('Balance : ₦$balance');
                }
              } else {
                print('Thank you for banking with us.');
                break;
              }
            }
          }
          break;
        case 5:
          print('================== Transaction History ==================');
          if (history.isEmpty) {
            print('No transactions yet!');
          } else {
            history.forEach((item) {
              print(item);
            });
          }
          break;
        case 6:
          print("Thanks For Banking With The Adedoyin's");
          return;
        default:
          print('Invalid option! Please choose 1-6');
      }
    }
  } else {
    print('Invalid Account Number');
  }
}
