import '../database.dart';

class RoommatesTable extends SupabaseTable<RoommatesRow> {
  @override
  String get tableName => 'roommates';

  @override
  RoommatesRow createRow(Map<String, dynamic> data) => RoommatesRow(data);
}

class RoommatesRow extends SupabaseDataRow {
  RoommatesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => RoommatesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get name => getField<String>('name')!;
  set name(String value) => setField<String>('name', value);

  String get location => getField<String>('location')!;
  set location(String value) => setField<String>('location', value);

  int? get budget => getField<int>('budget');
  set budget(int? value) => setField<int>('budget', value);

  String? get imageurl => getField<String>('imageurl');
  set imageurl(String? value) => setField<String>('imageurl', value);
}
