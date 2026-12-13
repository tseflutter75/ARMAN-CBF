class FeedReceiveFilterModel {
  int? id;
  String? clusterName;

  FeedReceiveFilterModel({this.id, this.clusterName});

  factory FeedReceiveFilterModel.fromJson(Map<String, dynamic> json) {
    return FeedReceiveFilterModel(
      id: json['id'],
      clusterName: json['cluster_name'],
    );
  }
}
