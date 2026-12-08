import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:qaz_route_mobile/src/core/supabase_config.dart';
import 'package:qaz_route_mobile/src/widget/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!SupabaseConfig.isConfigured) {
    runApp(const _ConfigErrorApp());
    return;
  }

  debugPrint('Supabase: ${SupabaseConfig.url}');

  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
    debug: kDebugMode,
  );

  runApp(const App());
}

/// Shown when the app was started without supabase.env.json.
class _ConfigErrorApp extends StatelessWidget {
  const _ConfigErrorApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.settings_outlined, size: 56),
                  SizedBox(height: 16),
                  Text(
                    'Backend is not configured',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Copy supabase.env.example.json to supabase.env.json, '
                    'add the Supabase URL and anon key, then run:\n\n'
                    'flutter run --dart-define-from-file=supabase.env.json',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
