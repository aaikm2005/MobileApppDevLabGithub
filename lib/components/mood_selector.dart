import 'package:flutter/material.dart';

class MoodItem {
  final String emotion;
  final Color color;
  final IconData? icon;

  const MoodItem({
    required this.emotion,
    required this.color,
    this.icon,
  });
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({
    super.key,
    this.moods,
    this.initialMood,
    this.onMoodSelected,
  });

  final List<MoodItem>? moods;
  final String? initialMood;
  final ValueChanged<MoodItem?>? onMoodSelected;

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  static const List<MoodItem> _defaultMoods = [
    MoodItem(
      emotion: 'Happy',
      color: Color.fromARGB(255, 255, 241, 41),
      icon: Icons.sentiment_very_satisfied,
    ),
    MoodItem(
      emotion: 'Sad',
      color: Color.fromARGB(255, 41, 101, 255),
      icon: Icons.sentiment_dissatisfied,
    ),
    MoodItem(
      emotion: 'Excited',
      color: Color.fromARGB(255, 255, 41, 41),
      icon: Icons.bolt,
    ),
    MoodItem(
      emotion: 'Relaxed',
      color: Color.fromARGB(255, 41, 255, 41),
      icon: Icons.self_improvement,
    ),
  ];

  String? _selectedEmotion;

  List<MoodItem> get _availableMoods {
    final customMoods = widget.moods;
    if (customMoods != null && customMoods.isNotEmpty) {
      return customMoods;
    }
    return _defaultMoods;
  }

  @override
  void initState() {
    super.initState();
    _selectedEmotion = widget.initialMood;
  }

  @override
  void didUpdateWidget(covariant MoodSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialMood != oldWidget.initialMood) {
      _selectedEmotion = widget.initialMood;
    }
  }

  void _handleMoodTap(MoodItem mood) {
    final isDeselecting = _selectedEmotion == mood.emotion;
    setState(() {
      _selectedEmotion = isDeselecting ? null : mood.emotion;
    });
    widget.onMoodSelected?.call(isDeselecting ? null : mood);
  }

  Color _contrastingTextColor(Color background) {
    return ThemeData.estimateBrightnessForColor(background) == Brightness.dark
        ? Colors.white
        : Colors.black87;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final moods = _availableMoods;
    MoodItem? selectedMood;
    for (final mood in moods) {
      if (mood.emotion == _selectedEmotion) {
        selectedMood = mood;
        break;
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 10),
        const Text(
          'How are you feeling today?',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: moods.map((mood) {
            final isSelected = mood.emotion == _selectedEmotion;
            final backgroundColor = isSelected
                ? mood.color
                : mood.color.withAlpha(45);
            final foregroundColor = isSelected
                ? _contrastingTextColor(mood.color)
                : theme.colorScheme.onSurface;
            final borderColor = isSelected
                ? theme.colorScheme.onSurface
                : mood.color.withAlpha(160);

            return Semantics(
              button: true,
              selected: isSelected,
              label: mood.emotion,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _handleMoodTap(mood),
                  borderRadius: BorderRadius.circular(14.0),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeInOut,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(14.0),
                      border: Border.all(
                        color: borderColor,
                        width: isSelected ? 2.0 : 1.2,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: mood.color.withAlpha(90),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : null,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (mood.icon != null) ...[
                          Icon(
                            mood.icon,
                            size: 20,
                            color: foregroundColor,
                          ),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          mood.emotion,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: foregroundColor,
                          ),
                        ),
                        if (isSelected) ...[
                          const SizedBox(width: 6),
                          Icon(
                            Icons.check_circle,
                            size: 18,
                            color: foregroundColor,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        Text(
          selectedMood != null
              ? 'Selected mood: ${selectedMood.emotion}'
              : 'Tap a mood to select',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight:
                selectedMood != null ? FontWeight.w600 : FontWeight.normal,
            color: selectedMood != null
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
