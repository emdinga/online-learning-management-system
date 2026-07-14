class ClassModel {
  final String id;
  final String courseId;
  final String teacherId;
  final String className;
  final String classCode;

  ClassModel({
    required this.id,
    required this.courseId,
    required this.teacherId,
    required this.className,
    required this.classCode,
  });

  factory ClassModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ClassModel(
      id: json['id'],
      courseId: json['course_id'],
      teacherId: json['teacher_id'],
      className: json['class_name'],
      classCode: json['class_code'],
    );
  }
}