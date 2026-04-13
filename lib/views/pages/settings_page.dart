import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});

  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController fullNameController = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  String? menuItem = 'd1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        automaticallyImplyLeading: false,
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Settings", style: TextStyle(fontSize: 20)),

              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Snack Bar"),
                      duration: Duration(seconds: 5),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: Text("Open SnackBar"),
              ),
              Divider(color: Colors.teal, thickness: 5.0, endIndent: 200.0),
              SizedBox(
                height: 50.0,
                child: VerticalDivider(color: Colors.teal, thickness: 2.0),
              ),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('Title'),
                        content: Text('Dialog'),
                        actions: [
                          FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('Close'),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Text("Open Dialog"),
              ),

              DropdownButton(
                value: menuItem,
                items: [
                  DropdownMenuItem(value: 'd1', child: Text("data 1")),
                  DropdownMenuItem(value: 'd2', child: Text("data 2")),
                  DropdownMenuItem(value: 'd3', child: Text("data 3")),
                ],
                onChanged: (value) {
                  setState(() {
                    menuItem = value;
                  });
                },
              ),
              TextField(
                controller: fullNameController,
                decoration: InputDecoration(
                  label: Text("Full name"),
                  border: OutlineInputBorder(),
                  hint: Text("Please enter your fullname here"),
                ),
                onEditingComplete: () {
                  setState(() {});
                },
              ),
              Text(fullNameController.text),
              Checkbox(
                tristate: true,
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              CheckboxListTile(
                tristate: true,
                title: Text("AI Engineer"),
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              Switch(
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                title: Text("AI Engineer"),
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              Slider(
                max: 10.0,
                value: sliderValue,
                divisions: 10,
                onChanged: (value) {
                  setState(() {
                    sliderValue = value;
                    print(sliderValue);
                  });
                },
              ),
              GestureDetector(
                onTap: () {
                  print("tapped");
                },
                child: Image.asset("assets/images/bg.jpg"),
              ),
              InkWell(
                splashColor: Colors.teal,
                onTap: () {
                  print("tapped");
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  color: Colors.white12,
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: Text("Submit"),
              ),
              ElevatedButton(onPressed: () {}, child: Text("Submit")),
              FilledButton(onPressed: () {}, child: Text("Submit")),
              TextButton(onPressed: () {}, child: Text("Submit")),
              OutlinedButton(onPressed: () {}, child: Text("Submit")),
              CloseButton(),
              BackButton(),
            ],
          ),
        ),
      ),
    );
  }
}
