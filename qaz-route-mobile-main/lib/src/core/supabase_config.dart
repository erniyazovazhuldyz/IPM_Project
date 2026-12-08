/// Supabase connection settings.
///
/// Values come from `--dart-define-from-file=supabase.env.json`
/// (copy `supabase.env.example.json`, see README).
/// There is no fallback project: without the file the app shows a setup
/// error screen instead of connecting to an unknown backend.
abstract final class SupabaseConfig {
  static const url = String.fromEnvironment('SUPABASE_URL');

  static const anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;
}
