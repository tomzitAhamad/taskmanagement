class Url {
  static final baseUrl = 'http://35.73.30.144:2005/api/v1';
  static final signUpUrl = '$baseUrl/Registration';
  static final signInUrl = '$baseUrl/Login';
  static final newTaskUrl = '$baseUrl/createTask';
  static final showTaskUrl = '$baseUrl/listTaskByStatus/New';
  static final showProgressTaskUrl = '$baseUrl/listTaskByStatus/Progress';
  static final completedTaskUrl = '$baseUrl/listTaskByStatus/Completed';
  static final cancelledTaskUrl = '$baseUrl/listTaskByStatus/Cancelled';
  static final showTaskItemUrl = '$baseUrl/taskStatusCount';
  static updateTaskStatusUrl(String taskId, String status) =>
      '$baseUrl/updateTaskStatus/$taskId/$status';
  static deleteTaskUrl(String taskId) => '$baseUrl/deleteTask/$taskId';
}
