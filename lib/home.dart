import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isChecked = false;
  SharedPreferences? sharedPreferences;

  @override
  void initState() {
    SharedPreferences.getInstance().then((value) {
      sharedPreferences = value;
      _viewCheckBoxState();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Visibility(
                visible: isChecked,
                maintainState: true,
                maintainSize: true,
                maintainAnimation: true,
                child: Image.network(
                  width: 200,
                  'https://hips.hearstapps.com/hmg-prod/images/grape-hyacinth-1613418212.jpg',
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    }
                  },
                  errorBuilder: (context, error, stackTrace) => Text(
                    error.toString(),
                    textAlign: .center,
                    style: TextStyle(color: Colors.red, fontWeight: .bold),
                  ),
                ),
              ),
              SizedBox(height: 8),
              CheckboxListTile(
                controlAffinity: .leading,
                title: Text('Show/Hide Image'),
                subtitle: Text('Change Image Visibility'),
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value!;
                  });
                  _saveCheckBoxState();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveCheckBoxState() async {
    if (sharedPreferences != null) {
      bool saved = await sharedPreferences!.setBool('isChecked', isChecked);
      if (saved) {
        print('saved');
      } else {
        print('not saved');
      }
    }
  }

  void _viewCheckBoxState() {
    setState(() {
      isChecked = sharedPreferences?.getBool('isChecked') ?? false;
    });
  }
}
