import 'package:json_annotation/json_annotation.dart';

part 'github_user_model.g.dart';

@JsonSerializable()
class GithubUser {
  final String login;
  @JsonKey(name: 'avatar_url')
  final String avatarUrl;
  final String? name;
  final String? bio;
  @JsonKey(name: 'public_repos')
  final int publicRepos;
  final int followers;
  final int following;

  GithubUser({
    required this.login,
    required this.avatarUrl,
    this.name,
    this.bio,
    required this.publicRepos,
    required this.followers,
    required this.following,
  });

  factory GithubUser.fromJson(Map<String, dynamic> json) => _$GithubUserFromJson(json);
  Map<String, dynamic> toJson() => _$GithubUserToJson(this);
}
