import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/details_controller.dart';
import 'package:intl/intl.dart';
import '../../../core/values/app_colors.dart';

class DetailsView extends GetView<DetailsController> {
  const DetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.canvasSubtle,
      appBar: AppBar(
        title: Text('${controller.username}'),
        backgroundColor: AppColors.canvasDefault,
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.canvasDefault,
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              children: [
                const Icon(Icons.book_outlined, size: 20, color: AppColors.fgSubtle),
                const SizedBox(width: 8),
                Text(
                  'Repositories',
                  style: theme.textTheme.titleMedium,
                ),
                const Spacer(),
                Obx(() => FilterChip(
                      label: Text(
                        controller.sortType.value == SortType.stars ? "Stars" : "Updated",
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      selected: true,
                      onSelected: (_) => controller.toggleSort(),
                      backgroundColor: AppColors.canvasSubtle,
                      selectedColor: AppColors.accentSubtle,
                      side: BorderSide(
                        color: controller.sortType.value == SortType.stars
                            ? AppColors.accentEmphasis.withOpacity(0.5)
                            : AppColors.borderDefault
                      ),
                      showCheckmark: false,
                      avatar: Icon(
                        controller.sortType.value == SortType.stars
                            ? Icons.star_rate_rounded
                            : Icons.access_time_rounded,
                        size: 14,
                        color: AppColors.accentEmphasis,
                      ),
                    )),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.repos.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.folder_off_outlined, size: 64, color: AppColors.fgSubtle),
                      const SizedBox(height: 16),
                      Text(
                        'No repositories found',
                        style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.fgSubtle),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.repos.length,
                itemBuilder: (context, index) {
                  final repo = controller.repos[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: InkWell(
                        onTap: () {}, // Future expansion: open repo URL
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                repo.name,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: AppColors.accentEmphasis,
                                ),
                              ),
                              if (repo.description != null && repo.description!.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  repo.description!,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: AppColors.fgDefault,
                                    height: 1.4,
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  if (repo.language != null) ...[
                                    _buildInfoItem(
                                      context,
                                      repo.language!,
                                      Icons.circle,
                                      color: _getLanguageColor(repo.language!),
                                    ),
                                    const SizedBox(width: 16),
                                  ],
                                  _buildInfoItem(
                                    context,
                                    repo.stargazersCount.toString(),
                                    Icons.star_border_rounded,
                                  ),
                                  const Spacer(),
                                  Text(
                                    DateFormat.yMMMd().format(repo.updatedAt),
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, String text, IconData icon, {Color? color}) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 14, color: color ?? AppColors.fgSubtle),
        const SizedBox(width: 4),
        Text(
          text,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.fgSubtle,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getLanguageColor(String language) {
    switch (language.toLowerCase()) {
      case 'dart': return Colors.cyan;
      case 'java': return Colors.orange;
      case 'kotlin': return Colors.deepPurple;
      case 'swift': return Colors.orangeAccent;
      case 'javascript': return Colors.yellow.shade700;
      case 'typescript': return Colors.blue;
      case 'python': return Colors.blue.shade900;
      case 'html': return Colors.deepOrange;
      case 'css': return Colors.indigo;
      default: return Colors.grey;
    }
  }
}
