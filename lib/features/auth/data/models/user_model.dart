class UserModel {
  final int adminuserid;
  final int employeeType;
  final String employeeTypeName;
  final int empoloyeeid;
  final int companyid;
  final int departmentid;

  final String namebangla;
  final String nameenglish;
  final String email;
  final String username;
  final String companyName;
  final String departmentname;
  final String designationname;
  final String joiningdate;
  final String mobile;
  final String image;
  final String agreementType;

  UserModel({
    required this.adminuserid,
    required this.employeeType,
    required this.employeeTypeName,
    required this.empoloyeeid,
    required this.companyid,
    required this.departmentid,

    required this.namebangla,
    required this.nameenglish,
    required this.email,
    required this.username,
    required this.companyName,
    required this.departmentname,
    required this.designationname,
    required this.joiningdate,
    required this.mobile,
    required this.image,
    required this.agreementType,
  });

  factory UserModel.fromJson(Map<String, dynamic> jsonData) {
    return UserModel(
      adminuserid: jsonData["adminuserid"] ?? 0,
      employeeType: jsonData["employee_type"] ?? 0,
      employeeTypeName: jsonData["employee_type_name"] ?? "",
      empoloyeeid: jsonData["emp_id"] ?? 0,
      companyid: jsonData["company_id"] ?? 0,
      departmentid: jsonData["department_id"] ?? 0,
      namebangla: jsonData["name_bn"] ?? "No Name",
      nameenglish: jsonData["name_en"] ?? "",
      email: jsonData["email"] ?? "",
      username: jsonData["username"] ?? "",
      companyName: jsonData["companyName"] ?? "",
      departmentname: jsonData["department"] ?? "",
      designationname: jsonData["designation"] ?? "",
      joiningdate: jsonData["joining_date"] ?? "",
      mobile: jsonData["mobile"] ?? "",
      agreementType: jsonData['agreement_type'] ?? "",
      image: jsonData['image'] != null
          ? jsonData['image'].toString().replaceAll(
              "storageimages",
              "storage/images",
            )
          : '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "adminuserid": adminuserid,
      "employee_type": employeeType,
      "employee_type_name": employeeTypeName,
      "emp_id": empoloyeeid,
      "company_id": companyid,
      "department_id": departmentid,
      "name_bn": namebangla,
      "name_en": nameenglish,
      "email": email,
      "username": username,
      "companyName": companyName,
      "department": departmentname,
      "designation": designationname,
      "joining_date": joiningdate,
      "mobile": mobile,
      "agreement_type": agreementType,
      "image": image,
    };
  }
}
