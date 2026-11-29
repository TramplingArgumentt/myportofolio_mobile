import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  String _dateLabel(BuildContext context, DateTime? date) {
    if (date == null) return 'Tidak diisi';
    return MaterialLocalizations.of(context).formatMediumDate(date.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    final category = experience.getCategoryDisplay.isEmpty
        ? experience.category
        : experience.getCategoryDisplay;

    return Scaffold(
      appBar: AppBar(title: const Text('Experience Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (experience.thumbnail?.trim().isNotEmpty == true)
                      Image.network(
                        experience.thumbnail!,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox.shrink(),
                      ),
                    Text(
                      experience.title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    _DetailRow(label: 'ID', value: experience.id ?? '-'),
                    _DetailRow(label: 'Kategori', value: category),
                    _DetailRow(
                      label: 'Deskripsi',
                      value: experience.description,
                    ),
                    _DetailRow(
                      label: 'Thumbnail',
                      value: experience.thumbnail ?? 'Tidak diisi',
                    ),
                    _DetailRow(
                      label: 'Tanggal mulai',
                      value: _dateLabel(context, experience.startedAt),
                    ),
                    _DetailRow(
                      label: 'Tanggal selesai',
                      value: _dateLabel(context, experience.endedAt),
                    ),
                    _DetailRow(
                      label: 'Status',
                      value: experience.isOngoing
                          ? 'Sedang berlangsung'
                          : 'Selesai',
                    ),
                    _DetailRow(
                      label: 'Jumlah bintang',
                      value: experience.starCount.toString(),
                    ),
                    _DetailRow(
                      label: 'Disukai',
                      value: experience.isStarred ? 'Ya' : 'Tidak',
                    ),
                    _DetailRow(
                      label: 'Pengguna yang memberi bintang',
                      value: experience.starredByNames.isEmpty
                          ? 'Tidak ada'
                          : experience.starredByNames,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          SelectableText(value),
        ],
      ),
    );
  }
}
