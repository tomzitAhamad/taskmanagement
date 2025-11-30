import 'package:flutter/material.dart';
import 'package:task_management_prac/data/model/taskModel.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/utilities/url.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';
import 'package:task_management_prac/widget/task_card.dart';

class ProgressTaskListScreen extends StatefulWidget {
  const ProgressTaskListScreen({super.key});

  @override
  State<ProgressTaskListScreen> createState() => _ProgressTaskListScreen();
}

class _ProgressTaskListScreen extends State<ProgressTaskListScreen> {
  List<Taskmodel> progressData = [];

  bool showProgressTaskInProgress = false;

  Future<void> getProgressTaskList() async {
    showProgressTaskInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.getRequest(
      Url.showProgressTaskUrl,
    );
    showProgressTaskInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      List<Taskmodel> list = [];
      for (Map<String, dynamic> jesonData in networkResponse.body['data']) {
        list.add(Taskmodel.fromJson(jesonData));
      }
      progressData = list;
    } else {
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProgressTaskList();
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
              visible: showProgressTaskInProgress == false,
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.separated(
                primary: false,
                shrinkWrap: true,
                itemCount: progressData.length,
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskmodel: progressData[index],
                    refreshList: () {
                      getProgressTaskList();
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
