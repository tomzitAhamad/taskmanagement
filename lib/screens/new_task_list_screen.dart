import 'package:flutter/material.dart';
import 'package:task_management_prac/data/model/taskModel.dart';
import 'package:task_management_prac/data/model/taskModelItem.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/screens/add_new_task.dart';
import 'package:task_management_prac/utilities/url.dart';
import 'package:task_management_prac/widget/circularProgress.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';
import 'package:task_management_prac/widget/task_card.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});

  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  List<Taskmodel> allData = [];
  List<Taskmodelitem> allDataItem = [];
  bool showTaskInProgress = false;
  bool showTaskItemInProgress = false;
  goToAdd() {
    Navigator.pushNamed(context, AddNewTask.name);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getNewTaskItem();
    getNewTaskList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: goToAdd,
        child: Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 8),
            tasks_items(),
            SizedBox(height: 10),
            Visibility(
              visible: showTaskInProgress == false,
              replacement: SizedBox(height: 200, child: CircularProgress()),
              child: ListView.separated(
                primary: false,
                shrinkWrap: true,
                itemCount: allData.length,
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskmodel: allData[index],
                    refreshList: () {
                      getNewTaskList();
                      getNewTaskItem();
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

  Widget tasks_items() {
    return SizedBox(
      height: 80,
      child: Visibility(
        visible: showTaskItemInProgress == false,
        replacement: CircularProgress(),
        child: ListView.builder(
          itemCount: allDataItem.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Card(
              margin: EdgeInsets.only(left: 16),
              color: Colors.white,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      allDataItem[index].sum.toString(),
                      style: TextTheme.of(context).titleLarge,
                    ),
                    Text(
                      allDataItem[index].id,
                      style: TextTheme.of(context).labelSmall,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> getNewTaskList() async {
    showTaskInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.getRequest(
      Url.showTaskUrl,
    );
    showTaskInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      List<Taskmodel> list = [];
      for (Map<String, dynamic> jesonData in networkResponse.body['data']) {
        list.add(Taskmodel.fromJson(jesonData));
      }
      allData = list;
    } else {
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  Future<void> getNewTaskItem() async {
    showTaskItemInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.getRequest(
      Url.showTaskItemUrl,
    );
    showTaskItemInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      List<Taskmodelitem> listItems = [];
      for (Map<String, dynamic> jesonData in networkResponse.body['data']) {
        listItems.add(Taskmodelitem.fromJson(jesonData));
      }
      allDataItem = listItems;
    } else {
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }
}
