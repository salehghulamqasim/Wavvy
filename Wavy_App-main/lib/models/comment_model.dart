class CommentsModel {
  CommentsModel({
    required this.commentId,
    required this.postId,
    required this.userId,
    required this.salonId,
    required this.commentContent,
    required this.commentImageUrl,
    required this.likesCount,
    required this.createdAt,
    required this.updatedAt,
  });
  late final int commentId;
  late final int postId;
  late final int userId;
  late final int salonId;
  late final String commentContent;
  late final String commentImageUrl;
  late final int likesCount;
  late final String createdAt;
  late final String updatedAt;

  CommentsModel.fromJson(Map<String, dynamic> json) {
    commentId = json['comment_id'] ?? 0;
    postId = json['post_id'];
    userId = json['user_id'];
    salonId = json['salon_id'];
    commentContent = json['comment_content'];
    commentImageUrl = json['comment_image_url'];
    likesCount = json['likes_count'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['comment_id'] = commentId;
    data['post_id'] = postId;
    data['user_id'] = userId;
    data['salon_id'] = salonId;
    data['comment_content'] = commentContent;
    data['comment_image_url'] = commentImageUrl;
    data['likes_count'] = likesCount;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  // @override
  // String toString() {
  //   return 'CommentModel(commentContent: $commentContent)';
  // }
}
