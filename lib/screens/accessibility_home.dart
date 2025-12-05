import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/accessibility_cubit.dart';

class AccessibilityHome extends StatelessWidget {
  const AccessibilityHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accessibility Home')),
      body: BlocBuilder<AccessibilityCubit, AccessibilityState>(
        builder: (context, state) {
          return ListView(
            children: [
              ListTile(
                title: const Text('Text to Speech'),
                subtitle: Text(state.ttsEnabled ? 'Enabled' : 'Disabled'),
                trailing: Switch(
                  value: state.ttsEnabled,
                  onChanged: (val) {
                    context.read<AccessibilityCubit>().toggleTts(val);
                  },
                ),
              ),
              ListTile(
                title: const Text('Vibration / Haptic Feedback'),
                subtitle: Text(state.vibrationEnabled ? 'Enabled' : 'Disabled'),
                trailing: Switch(
                  value: state.vibrationEnabled,
                  onChanged: (val) {
                    context.read<AccessibilityCubit>().toggleVibration(val);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
