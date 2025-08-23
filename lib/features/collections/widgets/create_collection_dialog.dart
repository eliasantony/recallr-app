import 'package:flutter/material.dart';
import '../../../utils/color_hex.dart';
import 'icon_catalog.dart';

class CreateCollectionResult {
  final String name;
  final String? description;
  final String? colorHex;
  final String? icon;
  CreateCollectionResult({
    required this.name,
    this.description,
    this.colorHex,
    this.icon,
  });
}

class CreateCollectionDialog extends StatefulWidget {
  const CreateCollectionDialog({super.key});

  @override
  State<CreateCollectionDialog> createState() => _CreateCollectionDialogState();
}

class _CreateCollectionDialogState extends State<CreateCollectionDialog> {
  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  String? _selectedColorHex;
  String? _selectedIcon;

  static const palette = [
    '#1A73E8',
    '#34A853',
    '#FBBC05',
    '#EA4335',
    '#A142F4',
    '#00ACC1',
    '#FF7043',
    '#8D6E63',
  ];

  @override
  void dispose() {
    nameCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Constrain dialog content height — avoids intrinsic-dimension issues with viewports.
    return AlertDialog(
      scrollable: true,
      title: const Text('Create Collection'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420, maxHeight: 520),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Color',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 16,
              children: [
                for (final hex in palette)
                  GestureDetector(
                    onTap: () => setState(() => _selectedColorHex = hex),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: parseHexColor(hex),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _selectedColorHex == hex
                              ? Colors.white
                              : Colors.black12,
                          width: _selectedColorHex == hex ? 1 : 0.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Icon',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            const SizedBox(height: 8),
            // Use a Wrap to avoid nested viewports/intrinsics in AlertDialog.
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final name in iconNames)
                  InkWell(
                    onTap: () => setState(() => _selectedIcon = name),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _selectedIcon == name
                              ? Colors.black
                              : Colors.black12,
                          width: _selectedIcon == name ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(child: Icon(iconFromName(name))),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final name = nameCtrl.text.trim();
            if (name.isEmpty) return;
            Navigator.pop(
              context,
              CreateCollectionResult(
                name: name,
                description: descCtrl.text.trim().isEmpty
                    ? null
                    : descCtrl.text.trim(),
                colorHex: _selectedColorHex,
                icon: _selectedIcon,
              ),
            );
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
