/*
 * MyTV OS application search.
 */

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app.dart';
import '../providers/apps_service.dart';

class AppSearchDialog extends StatefulWidget {
  const AppSearchDialog({super.key});

  @override
  State<AppSearchDialog> createState() => _AppSearchDialogState();
}

class _AppSearchDialogState extends State<AppSearchDialog> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appsService = context.watch<AppsService>();
    final List<App> apps = appsService.applications
        .where((app) => !app.hidden &&
            app.name.toLowerCase().contains(_query.trim().toLowerCase()))
        .toList();

    return AlertDialog(
      backgroundColor: const Color(0xFF171923),
      title: const Text('Cerca un’app', style: TextStyle(color: Colors.white)),
      content: SizedBox(
        width: 520,
        height: 420,
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Nome applicazione…',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: apps.isEmpty
                  ? const Center(
                      child: Text('Nessuna applicazione trovata',
                          style: TextStyle(color: Colors.white70)),
                    )
                  : ListView.builder(
                      itemCount: apps.length,
                      itemBuilder: (context, index) {
                        final app = apps[index];
                        return ListTile(
                          autofocus: index == 0 && _query.isEmpty,
                          leading: const Icon(Icons.apps, color: Colors.white70),
                          title: Text(app.name,
                              style: const TextStyle(color: Colors.white)),
                          onTap: () {
                            Navigator.of(context).pop();
                            appsService.launchApp(app);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Chiudi'),
        ),
      ],
    );
  }
}
