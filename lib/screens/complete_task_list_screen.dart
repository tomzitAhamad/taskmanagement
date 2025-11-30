import 'package:flutter/material.dart';
import 'package:task_management_prac/data/model/taskModel.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/utilities/url.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';
import 'package:task_management_prac/widget/task_card.dart';

class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() => _CompletedTaskListScreen();
}

class _CompletedTaskListScreen extends State<CompletedTaskListScreen> {
  List<Taskmodel> completedData = [];

  bool showCompletedsTaskInProgress = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCompletedTaskList();
  }

  Future<void> getCompletedTaskList() async {
    showCompletedsTaskInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.getRequest(
      Url.completedTaskUrl,
    );
    showCompletedsTaskInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      List<Taskmodel> list = [];
      for (Map<String, dynamic> jesonData in networkResponse.body['data']) {
        list.add(Taskmodel.fromJson(jesonData));
      }
      completedData = list;
    } else {
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 8),

            SizedBox(height: 10),
            Visibility(
              visible: showCompletedsTaskInProgress == false,
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.separated(
                primary: false,
                shrinkWrap: true,
                itemCount: completedData.length,
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskmodel: completedData[index],
                    refreshList: () {
                      getCompletedTaskList();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
