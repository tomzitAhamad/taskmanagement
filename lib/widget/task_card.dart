import 'package:flutter/material.dart';
import 'package:task_management_prac/data/model/taskModel.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/utilities/url.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.taskmodel,
    required this.refreshList,
  });
  final Taskmodel taskmodel;
  final VoidCallback refreshList;
  static Color getStatusColor(String stutas) {
    switch (stutas) {
      case 'New':
        return Colors.blue;
      case 'Progress':
        return Colors.amber;

      case 'Cancelled':
        return Colors.red;
      case 'Completed':
        return Colors.green;

      default:
        return Colors.pink;
    }
  }

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  showChangeStatus() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Change status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('New'),
              trailing: isCurrentStatus('New') ? Icon(Icons.done) : null,
              onTap: () {
                onTapTaskTile('New');
              },
            ),
            ListTile(
              title: Text('Progress'),
              trailing: isCurrentStatus('Progress') ? Icon(Icons.done) : null,
              onTap: () {
                onTapTaskTile('Progress');
              },
            ),
            ListTile(
              title: Text('Cancel'),
              trailing: isCurrentStatus('Cancel') ? Icon(Icons.done) : null,
              onTap: () {
                onTapTaskTile('Cancel');
              },
            ),
            ListTile(
              title: Text('Completed'),
              trailing: isCurrentStatus('Completed') ? Icon(Icons.done) : null,
              onTap: () {
                onTapTaskTile('Completed');
              },
            ),
          ],
        ),
      ),
    );
  }

  onTapTaskTile(String status) {
    if (isCurrentStatus(status)) return;
    Navigator.pop(context);
    changeStatus(status);
  }

  bool changeInProgress = false;
  bool deleteInProgress = false;

  Future<void> changeStatus(String status) async {
    changeInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.getRequest(
      Url.updateTaskStatusUrl(widget.taskmodel.id, status),
    );
    if (networkResponse.isSuccessed) {
      widget.refreshList();
    } else {
      changeInProgress = false;
      setState(() {});
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  Future<void> deleteTask() async {
    deleteInProgress = true;
    setState(() {});
    NetworkResponse networkResponse = await NetworkCaller.getRequest(
      Url.deleteTaskUrl(widget.taskmodel.id),
    );
    if (networkResponse.isSuccessed) {
      widget.refreshList();
    } else {
      deleteInProgress = false;
      setState(() {});
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  bool isCurrentStatus(String status) {
    return widget.taskmodel.status == status;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ListTile(
        tileColor: Colors.white,
        title: Text(widget.taskmodel.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.taskmodel.description,
              style: const TextStyle(color: Colors.grey),
            ),
            Text('Date: ${widget.taskmodel.createDate}'),
            const SizedBox(height: 5),
            Row(
              children: [
                Chip(
                  labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                  label: Text(
                    widget.taskmodel.status,
                    style: const TextStyle(color: Colors.white),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  backgroundColor: TaskCard.getStatusColor(
                    widget.taskmodel.status,
                  ),
                ),
                const Spacer(),
                Visibility(
                  visible: changeInProgress == false,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: IconButton(
                    onPressed: () {
                      showChangeStatus();
                    },
                    icon: const Icon(Icons.edit),
                    color: Colors.grey,
                  ),
                ),
                Visibility(
                  visible: deleteInProgress == false,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: IconButton(
                    onPressed: () {
                      deleteTask();
                    },
                    icon: const Icon(Icons.delete),
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
