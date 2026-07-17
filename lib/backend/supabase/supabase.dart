import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

export 'database/database.dart';
export 'storage/storage.dart';

String _requiredConfig(String key, String dartDefineValue) {
  final envValue = dotenv.env[key];
  if (envValue != null && envValue.isNotEmpty) {
    return envValue;
  }
  if (dartDefineValue.isNotEmpty) {
    return dartDefineValue;
  }

  throw StateError(
    'Missing required configuration: $key. Provide it in .env or with --dart-define.',
  );
}

String get _kSupabaseUrl => _requiredConfig(
      'SUPABASE_URL',
      const String.fromEnvironment('SUPABASE_URL'),
    );
String get _kSupabaseAnonKey => _requiredConfig(
      'SUPABASE_ANON_KEY',
      const String.fromEnvironment('SUPABASE_ANON_KEY'),
    );

class SupaFlow {
  SupaFlow._();

  static SupaFlow? _instance;
  static SupaFlow get instance => _instance ??= SupaFlow._();

  final _supabase = Supabase.instance.client;
  static SupabaseClient get client => instance._supabase;

  static Future initialize() => Supabase.initialize(
        url: _kSupabaseUrl,
        headers: {
          'X-Client-Info': 'flutterflow',
        },
        anonKey: _kSupabaseAnonKey,
        debug: false,
        authOptions:
            FlutterAuthClientOptions(authFlowType: AuthFlowType.implicit),
      );
}
