import 'package:flutter/material.dart';
import 'package:task_management_prac/data/model/taskModel.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/utilities/url.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';
import 'package:task_management_prac/widget/task_card.dart';

class CancelTaskListScreen extends StatefulWidget {
  const CancelTaskListScreen({super.key});

  @override
  State<CancelTaskListScreen> createState() => _CancelTaskListScreen();
}

class _CancelTaskListScreen extends State<CancelTaskListScreen> {
  List<Taskmodel> cancelData = [];

  bool showCancelTaskInProgress = false;
  Future<void> getCancelTaskList() async {
    showCancelTaskInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.getRequest(
      Url.cancelledTaskUrl,
    );
    showCancelTaskInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      List<Taskmodel> list = [];
      for (Map<String, dynamic> jesonData in networkResponse.body['data']) {
        list.add(Taskmodel.fromJson(jesonData));
      }
      cancelData = list;
    } else {
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCancelTaskList();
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
              visible: showCancelTaskInProgress == false,
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.separated(
                primary: false,
                shrinkWrap: true,
                itemCount: cancelData.length,
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskmodel: cancelData[index],
                    refreshList: () {
                      getCancelTaskList();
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
