import 'package:flutter/material.dart';
import 'package:task_manager_app_with_api/task_manager/data/models/task_model.dart';
import 'package:task_manager_app_with_api/task_manager/data/service/api_caller.dart';
import 'package:task_manager_app_with_api/task_manager/utils/urls.dart';
import 'package:task_manager_app_with_api/task_manager/widget/task_card.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  List<TaskModel>taskList = [];
  Future<void> getAllTask() async {
    final response = await ApiCaller.getRequest(URL: TMUrls.AllTaskURL('Completed'));

    if (!mounted) return;

    List<TaskModel> temList = [];

    if (response.isSuccess &&
        response.responseData is Map &&
        response.responseData['data'] is List) {
      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        temList.add(TaskModel.fromJson(jsonData));
      }
      taskList = temList;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.errorMessage ?? 'Something went wrong....???')),
      );
    }

    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAllTask();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:ListView.builder(
          itemCount: taskList.length,
          itemBuilder: (context, index){
            return TaskCard(taskModel: taskList[index], cardColor: Colors.blue, refreshParent: () {
              getAllTask();
            },
            );
          }),
    );
  }
}
