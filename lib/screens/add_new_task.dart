import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/screens/mainbottomholder.dart';
import 'package:task_management_prac/screens/sign_in.dart';

import 'package:task_management_prac/utilities/tm_app_bar.dart';
import 'package:task_management_prac/utilities/url.dart';
import 'package:task_management_prac/widget/background.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';

class AddNewTask extends StatefulWidget {
  const AddNewTask({super.key});
  static final name = '/newTask';

  @override
  State<AddNewTask> createState() => _AddNewTaskState();
}

class _AddNewTaskState extends State<AddNewTask> {
  bool addInProgress = false;
  TextEditingController titleEditingController = TextEditingController();
  TextEditingController descriptionEditingController = TextEditingController();
  addTask() {
    if (globalKey.currentState!.validate()) {
      addTaskApi();
    } else {
      Scaffoldmsg.showMassage(context, 'Complete the input text');
    }
  }

  clearEditingController() {
    titleEditingController.clear();
    descriptionEditingController.clear();
  }

  GlobalKey<FormState> globalKey = GlobalKey<FormState>();

  Future<void> addTaskApi() async {
    Map<String, dynamic> taskBody = {
      "title": titleEditingController.text.trim(),
      "description": descriptionEditingController.text.trim(),
      "status": "New",
    };
    addInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.postRequest(
      Url.newTaskUrl,
      body: taskBody,
    );
    addInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      Scaffoldmsg.showMassage(context, 'Task added');
      clearEditingController();
    } else {
      clearEditingController();
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: tmappbar(fromUpdateProfile: true),
      body: Background(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                SizedBox(height: 36),
                Text('Add New Task', style: TextTheme.of(context).titleLarge),
                TextFormField(
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Plz enter the title';
                    } else {
                      return null;
                    }
                  },
                  controller: titleEditingController,
                  decoration: InputDecoration(hintText: 'Title'),
                ),
                TextFormField(
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Plz enter the descriptions';
                    } else {
                      return null;
                    }
                  },
                  controller: descriptionEditingController,
                  maxLines: 5,
                  decoration: InputDecoration(hintText: 'Description'),
                ),
                SizedBox(height: 8),
                Visibility(
                  visible: addInProgress == false,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: FilledButton(
                    onPressed: () {
                      addTask();
                    },
                    child: Icon(Icons.arrow_circle_right_outlined),
                  ),
                ),
                Center(
                  child: Column(
                    children: [
                      SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),

                          children: [
                            TextSpan(
                              text: 'Main bottom page',
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    Mainbottomholder.name,
                                    (predicate) => false,
                                  );
                                },
                              style: TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
