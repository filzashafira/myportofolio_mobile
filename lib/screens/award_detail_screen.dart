import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/award.dart';

class AwardDetailScreen extends StatelessWidget {
  const AwardDetailScreen({required this.award, super.key});

  final Award award;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(award.title)),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (award.id != null) SelectableText('ID: ${award.id}'),
        if (award.awardImageUrl.isNotEmpty)
          Image.network(
            award.awardImageUrl,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        if (award.awardImageUrl.isNotEmpty)
          SelectableText('Award image URL: ${award.awardImageUrl}'),
        Text(award.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        Text('Tech stack: ${award.techStack}'),
        const SizedBox(height: 12),
        Text(award.description),
        const SizedBox(height: 12),
        Text('Stars: ${award.starCount}'),
        Text('Starred by you: ${award.isStarred ? 'Yes' : 'No'}'),
        Text('Starred by: ${award.starredByNames}'),
        if (award.awardUrl.isNotEmpty) ...[
          const SizedBox(height: 12),
          SelectableText('Award URL: ${award.awardUrl}'),
        ],
      ],
    ),
  );
}
