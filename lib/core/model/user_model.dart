class UserModel {
  //Collection Name:
  static const String collectionName = 'Users';

  //Attributes:
  String? id;
  String? name;
  String? email;

  //Constructor:
  UserModel({required this.id, required this.email, required this.name});

  //json ==> object
  UserModel.fromJson(Map<String, dynamic> data)
    : this(
        id: data['id'] as String?,
        name: data['name'] as String?,
        email: data['email'] as String?,
      );
  //object ==>json
  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email};
  }
}
