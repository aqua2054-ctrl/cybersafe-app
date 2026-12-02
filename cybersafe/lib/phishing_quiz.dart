
import 'dart:math';
import 'package:flutter/material.dart';

class PhishingQuizPage extends StatefulWidget {
  const PhishingQuizPage({super.key});

  @override
  State<PhishingQuizPage> createState() => _PhishingQuizPageState();
}

class _PhishingQuizPageState extends State<PhishingQuizPage> {
  final Color navy = const Color(0xFF071321);
  final Color cardColor = const Color(0xFF12263D);
  final Color blue = const Color(0xFF168BFF);

  late List<QuizQuestion> quizQuestions;
  int questionIndex = 0;
  int? selectedAnswer;
  int score = 0;
  bool finished = false;

 

static final List<QuizQuestion> allQuestions = [
    QuizQuestion('You receive an email asking you to verify your bank account through a link. What should you do?', ['Visit the official bank website yourself', 'Click the link', 'Reply with your account details', 'Forward it to friends'], 0, 'Visit the bank website using its official address. Never trust unexpected verification links.'),
    QuizQuestion('An unknown sender says you won a free smartphone. What is the safest response?', ['Share your address', 'Ignore and report the message', 'Click the prize link', 'Send your phone number'], 1, 'Unexpected prizes are commonly used as phishing bait.'),
    QuizQuestion('What is phishing?', ['A computer update', 'A type of antivirus', 'A method of stealing information using deceptive messages', 'A backup process'], 2, 'Phishing tricks people into revealing information or clicking harmful links.'),
    QuizQuestion('You receive an unexpected attachment named Invoice.exe. What should you do?', ['Open it immediately', 'Download it twice', 'Send it to everyone', 'Do not open it and report the message'], 3, 'Unexpected executable attachments can contain malware.'),
    QuizQuestion('A message claims your account will be deleted in 10 minutes unless you log in. What is this?', ['A pressure tactic', 'A normal reminder', 'A software update', 'A security certificate'], 0, 'Urgency and fear are common phishing tactics.'),
    QuizQuestion('How can you check whether a website address is suspicious?', ['Trust its logo', 'Check the spelling and actual domain', 'Trust every HTTPS website', 'Ignore the address'], 1, 'Look carefully for misspellings and unfamiliar domains.'),
    QuizQuestion('Someone asks for your OTP over a phone call. What should you do?', ['Share it', 'Send it by email', 'Never share it', 'Post it online'], 2, 'Never share OTPs, even with someone claiming to be bank staff.'),
    QuizQuestion('You receive a password reset email you did not request. What should you do?', ['Click every link', 'Reply with your password', 'Forward your OTP', 'Ignore suspicious links and check your account directly'], 3, 'Access your account through its official app or website.'),
    QuizQuestion('What does a shortened link sometimes hide?', ['The actual destination website', 'Your battery level', 'Your screen size', 'Your username'], 0, 'Shortened links can hide suspicious destinations.'),
    QuizQuestion('A friend sends you an unusual link from their account. What is safest?', ['Click it immediately', 'Ask your friend through another channel', 'Share it publicly', 'Enter your password'], 1, 'Their account may have been compromised. Verify first.'),
    QuizQuestion('Which is a warning sign of a phishing email?', ['A message you expected', 'A known company newsletter you subscribed to', 'A suspicious sender address', 'A normal receipt'], 2, 'Check the sender address carefully.'),
    QuizQuestion('A website asks for your bank PIN to receive a refund. What should you do?', ['Enter it', 'Share it in chat', 'Save it in the browser', 'Do not provide it'], 3, 'A legitimate refund should not require your bank PIN.'),
    QuizQuestion('What should you do with a suspicious email?', ['Report it as phishing', 'Reply to it', 'Click its attachment', 'Share your details'], 0, 'Reporting helps protect you and other users.'),
    QuizQuestion('A QR code on an unknown poster asks you to log in. What is safest?', ['Scan and enter details', 'Check the destination before opening it', 'Share your password', 'Disable security'], 1, 'QR codes can lead to fake login pages.'),
    QuizQuestion('Which password is safest?', ['password123', 'Mahima123', 'A long, unique passphrase', '12345678'], 2, 'Use long, unique passwords for each account.'),
    QuizQuestion('You receive a message pretending to be from a delivery company asking for a small fee. What should you do?', ['Pay through the link', 'Send card details', 'Reply with your OTP', 'Check the delivery through the official app'], 3, 'Check delivery information through the official service.'),
    QuizQuestion('What is a common goal of phishing?', ['Steal personal or financial information', 'Improve internet speed', 'Clean your computer', 'Increase storage'], 0, 'Attackers often want passwords, financial details or personal data.'),
    QuizQuestion('A login page has a familiar logo but an unusual web address. What should you do?', ['Trust the logo', 'Leave and use the official website', 'Enter your password', 'Disable your antivirus'], 1, 'Logos can be copied. The website address matters.'),
    QuizQuestion('Someone claiming to be technical support asks you to install remote-access software. What should you do?', ['Install it immediately', 'Share your screen password', 'Verify the request through official support', 'Give them control'], 2, 'Unsolicited remote access requests are dangerous.'),
    QuizQuestion('What is multi-factor authentication?', ['Using one password everywhere', 'Sharing passwords', 'Turning off account security', 'Using an additional verification method'], 3, 'MFA adds another layer of account protection.'),
    QuizQuestion('A social media giveaway asks for your password to enter. What should you do?', ['Never share your password', 'Provide it', 'Use your email password', 'Send your OTP'], 0, 'Legitimate giveaways should never need your account password.'),
    QuizQuestion('You see a spelling mistake in a bank email sender address. What might this indicate?', ['A guaranteed genuine email', 'A phishing attempt', 'A normal bank update', 'A secure connection'], 1, 'Lookalike sender addresses are often used in phishing.'),
    QuizQuestion('What should you do before downloading an app from an unknown website?', ['Download immediately', 'Disable phone security', 'Check the official app store or developer', 'Share your contacts'], 2, 'Use trusted sources and verify the developer.'),
    QuizQuestion('A stranger offers a job and asks you to pay a registration fee through a link. What is safest?', ['Pay immediately', 'Share your bank OTP', 'Send your card PIN', 'Verify the company independently'], 3, 'Unexpected fees and pressure can indicate a scam.'),
    QuizQuestion('What is spear phishing?', ['A targeted phishing attack against a specific person or group', 'A random software update', 'A type of firewall', 'A backup method'], 0, 'Spear phishing uses personal details to make messages convincing.'),
    QuizQuestion('A message asks you to urgently buy gift cards for your manager. What should you do?', ['Buy them immediately', 'Verify the request through another channel', 'Send the gift card codes', 'Share your banking password'], 1, 'Scammers often impersonate managers and request gift card codes.'),
    QuizQuestion('Why should you avoid logging in through links in unexpected messages?', ['They always load slowly', 'They use too much battery', 'They may lead to fake login pages', 'They change your wallpaper'], 2, 'Fake login pages can steal your credentials.'),
    QuizQuestion('What is the safest way to contact your bank about a suspicious message?', ['Use the phone number in the message', 'Reply to the sender', 'Call a number in a pop-up', 'Use the official number on your bank card or website'], 3, 'Use independently verified contact information.'),
    QuizQuestion('A pop-up says your computer is infected and gives a phone number. What should you do?', ['Do not call; close it and use trusted security software', 'Call immediately', 'Share your screen', 'Pay the pop-up'], 0, 'Fake security alerts often try to frighten users into paying scammers.'),
    QuizQuestion('Why should you use different passwords for different accounts?', ['It makes typing faster', 'One stolen password cannot unlock all your accounts', 'It removes spam', 'It prevents software updates'], 1, 'Unique passwords limit the damage if one account is compromised.'),
    QuizQuestion('An email asks you to enable macros in an unexpected document. What should you do?', ['Enable them', 'Forward the document', 'Verify the sender and avoid enabling them', 'Disable your firewall'], 2, 'Malicious documents may use macros to run harmful code.'),
    QuizQuestion('What should you do if you accidentally entered your password on a fake website?', ['Do nothing', 'Share the password with friends', 'Delete your browser', 'Change the password using the official website and enable MFA'], 3, 'Change the exposed password immediately and secure the account.'),
    QuizQuestion('Which message is most suspicious?', ['A message asking for your password to prevent account closure', 'A receipt for a purchase you made', 'A newsletter you subscribed to', 'A calendar reminder you created'], 0, 'Legitimate services should not ask you to send your password.'),
    QuizQuestion('What is business email compromise?', ['A printer issue', 'An attacker impersonating a business contact to trick someone', 'A normal email update', 'A Wi-Fi problem'], 1, 'Attackers may impersonate executives or suppliers to request money or data.'),
    QuizQuestion('A website address uses a misspelled version of a popular brand. What is this called?', ['A backup domain', 'A secure password', 'A lookalike domain', 'A browser update'], 2, 'Lookalike domains imitate trusted websites.'),
    QuizQuestion('Why should you keep your browser updated?', ['To make phishing impossible', 'To share passwords', 'To remove MFA', 'To receive security fixes and improvements'], 3, 'Updates help fix known security vulnerabilities.'),
    QuizQuestion('A stranger sends you a file through a messaging app. What should you do?', ['Verify the sender and file before opening', 'Open it without checking', 'Disable antivirus', 'Forward it to contacts'], 0, 'Unexpected files can contain malicious content.'),
    QuizQuestion('What is the safest action when a message asks for confidential company information?', ['Send it quickly', 'Verify the request and follow company policy', 'Post it online', 'Send it to a personal email'], 1, 'Sensitive information should only be shared with authorised people.'),
    QuizQuestion('What is vishing?', ['Phishing through printed letters', 'A computer backup', 'Phishing through voice calls', 'A password manager'], 2, 'Vishing uses phone calls or voice messages to trick victims.'),
    QuizQuestion('What is smishing?', ['A software update', 'A firewall setting', 'A type of encryption', 'Phishing through SMS or text messages'], 3, 'Smishing uses text messages to deliver scams and malicious links.'),
    QuizQuestion('A caller says they are from your bank and asks you to install an app. What should you do?', ['End the call and contact the bank independently', 'Install it', 'Share your OTP', 'Give remote access'], 0, 'Verify unexpected requests using official bank contact details.'),
    QuizQuestion('Why is public Wi-Fi risky for sensitive activity?', ['It always deletes files', 'Some networks may be unsafe or impersonated', 'It blocks all websites', 'It automatically changes passwords'], 1, 'Avoid sensitive transactions on untrusted networks.'),
    QuizQuestion('What should you do with a suspicious social media account asking for money?', ['Send money', 'Share your bank details', 'Verify the person through another channel', 'Send an OTP'], 2, 'An account may be fake or compromised.'),
    QuizQuestion('Which detail should never be shared in response to an unsolicited message?', ['A public company website', 'A general product name', 'A public support page', 'Your account password'], 3, 'Keep passwords private, even when a message looks genuine.'),
    QuizQuestion('What is the purpose of a password manager?', ['To securely store and help create unique passwords', 'To share passwords publicly', 'To remove malware automatically', 'To block all emails'], 0, 'A reputable password manager helps manage strong, unique passwords.'),
    QuizQuestion('An email attachment is unexpected but appears to come from a colleague. What is best?', ['Open it immediately', 'Confirm with the colleague through another channel', 'Enable all macros', 'Forward it externally'], 1, 'A colleague’s email account may have been compromised.'),
    QuizQuestion('What should you do if you receive an MFA approval request you did not initiate?', ['Approve it', 'Share the code', 'Deny it and secure your account', 'Ignore repeated requests forever'], 2, 'Unexpected MFA requests can indicate someone knows your password.'),
    QuizQuestion('Why do phishing messages often use familiar company branding?', ['To improve your internet speed', 'To update your device', 'To encrypt your files', 'To make the message look trustworthy'], 3, 'Attackers copy logos and layouts to make fake messages convincing.'),
    QuizQuestion('You receive an unexpected invoice with a payment link. What should you do?', ['Verify the invoice with the sender using known contact details', 'Pay immediately', 'Enter your card PIN', 'Download every attachment'], 0, 'Confirm unexpected payment requests independently.'),
    QuizQuestion('What is the best general rule for suspicious messages?', ['Trust messages that look professional', 'Stop, check the sender and verify through official channels', 'Click first and check later', 'Share the message with everyone'], 1, 'Pause and verify before clicking, paying or sharing information.'),
  ];


  @override
  void initState() {
    super.initState();
    startQuiz();
  }

  void startQuiz() {
    final shuffled = List<QuizQuestion>.from(allQuestions)..shuffle(Random());
    setState(() {
      quizQuestions = shuffled
    .take(5)
    .map((question) => question.shuffledOptions())
    .toList();
      questionIndex = 0;
      selectedAnswer = null;
      score = 0;
      finished = false;
    });
  }

  void chooseAnswer(int index) {
    if (selectedAnswer != null) return;
    setState(() {
      selectedAnswer = index;
      if (index == quizQuestions[questionIndex].correctAnswer) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (questionIndex == quizQuestions.length - 1) {
      setState(() => finished = true);
    } else {
      setState(() {
        questionIndex++;
        selectedAnswer = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      appBar: AppBar(
        title: const Text('Phishing Awareness'),
        backgroundColor: const Color(0xFF172033),
        foregroundColor: Colors.white,
      ),
      body: finished ? buildResults() : buildQuestion(),
    );
  }

  Widget buildQuestion() {
    final question = quizQuestions[questionIndex];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Icon(Icons.security, color: Color(0xFF168BFF), size: 48),
        const SizedBox(height: 16),
        const Text(
          'Test Your Phishing Knowledge',
          style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Identify suspicious messages and learn how to stay safe.',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        const SizedBox(height: 24),
        LinearProgressIndicator(
          value: (questionIndex + 1) / quizQuestions.length,
          backgroundColor: Colors.white12,
          color: blue,
          minHeight: 8,
        ),
        const SizedBox(height: 12),
        Text(
          'Question ${questionIndex + 1} of ${quizQuestions.length}',
          style: const TextStyle(color: Color(0xFF168BFF), fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: blue.withOpacity(0.6)),
          ),
          child: Text(
            question.question,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 20),
        ...List.generate(question.options.length, (index) {
          final isSelected = selectedAnswer == index;
          final isCorrect = index == question.correctAnswer;

          Color border = Colors.white24;
          Color background = cardColor;

          if (selectedAnswer != null && isCorrect) {
            border = Colors.green;
            background = Colors.green.withOpacity(0.12);
          } else if (isSelected && !isCorrect) {
            border = Colors.red;
            background = Colors.red.withOpacity(0.12);
          }

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: selectedAnswer == null ? () => chooseAnswer(index) : null,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: border, width: 1.5),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${String.fromCharCode(65 + index)}. ${question.options[index]}',
                        style: const TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                    if (selectedAnswer != null && isCorrect)
                      const Icon(Icons.check_circle, color: Colors.green),
                    if (isSelected && !isCorrect)
                      const Icon(Icons.cancel, color: Colors.red),
                  ],
                ),
              ),
            ),
          );
        }),
        if (selectedAnswer != null) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedAnswer == question.correctAnswer ? 'Correct!' : 'Not quite!',
                  style: TextStyle(
                    color: selectedAnswer == question.correctAnswer ? Colors.greenAccent : Colors.orangeAccent,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(question.explanation, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
              child: Text(questionIndex == 4 ? 'See Results' : 'Next Question'),
            ),
          ),
        ],
      ],
    );
  }

  Widget buildResults() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.emoji_events, color: Color(0xFFFFC247), size: 75),
            const SizedBox(height: 20),
            const Text(
              'Quiz Completed!',
              style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              '$score / 5',
              style: const TextStyle(color: Color(0xFF168BFF), fontSize: 42, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              score == 5
                  ? 'Excellent! You know how to spot phishing.'
                  : score >= 3
                      ? 'Good work! Keep practising.'
                      : 'Keep learning. You will improve with practice.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: startQuiz,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Another 5 Questions'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String explanation;

  QuizQuestion(
    this.question,
    this.options,
    this.correctAnswer,
    this.explanation,
  );

  QuizQuestion shuffledOptions() {
    final shuffledIndexes =
        List<int>.generate(options.length, (index) => index)..shuffle();

    return QuizQuestion(
      question,
      shuffledIndexes.map((index) => options[index]).toList(),
      shuffledIndexes.indexOf(correctAnswer),
      explanation,
    );
  }
}
