import 'package:json_annotation/json_annotation.dart';

part 'github_repo_model.g.dart';

@JsonSerializable()
class GithubRepo {
  final String name;
  final String? description;
  @JsonKey(name: 'stargazers_count')
  final int stargazersCount;
  final String? language;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  GithubRepo({
    required this.name,
    this.description,
    required this.stargazersCount,
    this.language,
    required this.updatedAt,
  });

  factory GithubRepo.fromJson(Map<String, dynamic> json) => _$GithubRepoFromJson(json);
  Map<String, dynamic> toJson() => _$GithubRepoToJson(this);
}
