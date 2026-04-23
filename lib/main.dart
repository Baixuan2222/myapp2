import 'package:date_field/date_field.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '我的通訊錄',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ContactFormPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ContactFormPage extends StatefulWidget {
  const ContactFormPage({super.key});

  @override
  State<ContactFormPage> createState() => _ContactFormPageState();
}

class _ContactFormPageState extends State<ContactFormPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final List<String> _interestOptions = <String>[
    '球類運動',
    '游泳',
    '音樂',
    '看電影',
    '旅遊',
    '電腦遊戲',
  ];
  final List<String> _selectedInterests = <String>[];

  DateTime? _birthday;
  String _resultText = '尚未送出好友資料';

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    final String name = _nameController.text.trim();
    final String phone = _phoneController.text.trim();
    final String birthdayText = _birthday == null
        ? '未設定'
        : '${_birthday!.year}/${_birthday!.month.toString().padLeft(2, '0')}/${_birthday!.day.toString().padLeft(2, '0')}';
    final String interestsText =
        _selectedInterests.isEmpty ? '未選擇' : _selectedInterests.join('、');

    setState(() {
      _resultText = '好友姓名：$name\n'
          '好友電話號碼：$phone\n'
          '好友生日：$birthdayText\n'
          '好友興趣：$interestsText';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的通訊錄')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: '好友姓名',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: '好友電話號碼',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DateTimeFormField(
              mode: DateTimeFieldPickerMode.date,
              style: Theme.of(context).textTheme.bodyLarge,
              decoration: const InputDecoration(
                labelText: '好友生日',
                border: OutlineInputBorder(),
              ),
              onChanged: (DateTime? value) {
                setState(() {
                  _birthday = value;
                });
              },
            ),
            const SizedBox(height: 12),
            Text(
              '好友興趣',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ..._interestOptions.map((String interest) {
              return CheckboxListTile(
                value: _selectedInterests.contains(interest),
                title: Text(interest),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                onChanged: (bool? checked) {
                  setState(() {
                    if (checked == true) {
                      _selectedInterests.add(interest);
                    } else {
                      _selectedInterests.remove(interest);
                    }
                  });
                },
              );
            }),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _submitForm,
              child: const Text('確定'),
            ),
            const SizedBox(height: 16),
            Text(
              _resultText,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
