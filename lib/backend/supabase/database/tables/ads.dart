import '../database.dart';

class AdsTable extends SupabaseTable<AdsRow> {
  @override
  String get tableName => 'ads';

  @override
  AdsRow createRow(Map<String, dynamic> data) => AdsRow(data);
}

class AdsRow extends SupabaseDataRow {
  AdsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get title => getField<String>('title')!;
  set title(String value) => setField<String>('title', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  int? get price => getField<int>('price');
  set price(int? value) => setField<int>('price', value);

  String? get location => getField<String>('location');
  set location(String? value) => setField<String>('location', value);

  String? get contactNumber => getField<String>('contact_number');
  set contactNumber(String? value) => setField<String>('contact_number', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get photoUrl => getField<String>('photo_url');
  set photoUrl(String? value) => setField<String>('photo_url', value);

  DateTime? get postedAt => getField<DateTime>('posted_at');
  set postedAt(DateTime? value) => setField<DateTime>('posted_at', value);

  List<String> get likes => getListField<String>('likes');
  set likes(List<String>? value) => setListField<String>('likes', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);
}
