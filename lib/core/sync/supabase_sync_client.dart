import 'package:supabase_flutter/supabase_flutter.dart';
import 'sync_models.dart';

/// Production Supabase implementation of [RemoteSyncClient].
/// Relies on authenticated JWT + PostgreSQL RLS (`contractor_id = auth.uid()`).
class SupabaseSyncClient implements RemoteSyncClient {
  SupabaseSyncClient(this._client);

  final SupabaseClient _client;

  @override
  Future<void> upsertRow(String tableName, Map<String, dynamic> payload) async {
    try {
      await _client.from(tableName).upsert(payload, onConflict: 'id');
    } on PostgrestException catch (e) {
      throw RemoteSyncException(
        e.message,
        statusCode: int.tryParse(e.code ?? ''),
        pgCode: e.code,
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> fetchSince({
    required String tableName,
    required String contractorId,
    required DateTime? sinceUtc,
    int limit = 200,
  }) async {
    try {
      final base = _client
          .from(tableName)
          .select()
          .eq('contractor_id', contractorId);

      final query = sinceUtc != null
          ? base.gte('updated_at', sinceUtc.toUtc().toIso8601String())
          : base;

      final data = await query
          .order('updated_at', ascending: true)
          .limit(limit);

      return List<Map<String, dynamic>>.from(data as List);
    } on PostgrestException catch (e) {
      throw RemoteSyncException(
        e.message,
        statusCode: int.tryParse(e.code ?? ''),
        pgCode: e.code,
      );
    }
  }
}
