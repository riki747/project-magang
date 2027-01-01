// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_collections.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetWarehouseLocalCollection on Isar {
  IsarCollection<WarehouseLocal> get warehouseLocals => this.collection();
}

const WarehouseLocalSchema = CollectionSchema(
  name: r'WarehouseLocal',
  id: -2929382848611647319,
  properties: {
    r'alamat': PropertySchema(id: 0, name: r'alamat', type: IsarType.string),
    r'deletedAt': PropertySchema(
      id: 1,
      name: r'deletedAt',
      type: IsarType.dateTime,
    ),
    r'id': PropertySchema(id: 2, name: r'id', type: IsarType.string),
    r'isActive': PropertySchema(id: 3, name: r'isActive', type: IsarType.bool),
    r'kodeGudang': PropertySchema(
      id: 4,
      name: r'kodeGudang',
      type: IsarType.string,
    ),
    r'lokasiCabang': PropertySchema(
      id: 5,
      name: r'lokasiCabang',
      type: IsarType.string,
    ),
    r'maxSkuCapacity': PropertySchema(
      id: 6,
      name: r'maxSkuCapacity',
      type: IsarType.long,
    ),
    r'namaGudang': PropertySchema(
      id: 7,
      name: r'namaGudang',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 8,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 9,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _warehouseLocalEstimateSize,
  serialize: _warehouseLocalSerialize,
  deserialize: _warehouseLocalDeserialize,
  deserializeProp: _warehouseLocalDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'kodeGudang': IndexSchema(
      id: -8108404352162582163,
      name: r'kodeGudang',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'kodeGudang',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _warehouseLocalGetId,
  getLinks: _warehouseLocalGetLinks,
  attach: _warehouseLocalAttach,
  version: '3.4.1',
);

int _warehouseLocalEstimateSize(
  WarehouseLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.alamat;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.kodeGudang.length * 3;
  bytesCount += 3 + object.lokasiCabang.length * 3;
  bytesCount += 3 + object.namaGudang.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  return bytesCount;
}

void _warehouseLocalSerialize(
  WarehouseLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.alamat);
  writer.writeDateTime(offsets[1], object.deletedAt);
  writer.writeString(offsets[2], object.id);
  writer.writeBool(offsets[3], object.isActive);
  writer.writeString(offsets[4], object.kodeGudang);
  writer.writeString(offsets[5], object.lokasiCabang);
  writer.writeLong(offsets[6], object.maxSkuCapacity);
  writer.writeString(offsets[7], object.namaGudang);
  writer.writeString(offsets[8], object.syncStatus);
  writer.writeDateTime(offsets[9], object.updatedAt);
}

WarehouseLocal _warehouseLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WarehouseLocal();
  object.alamat = reader.readStringOrNull(offsets[0]);
  object.deletedAt = reader.readDateTimeOrNull(offsets[1]);
  object.id = reader.readString(offsets[2]);
  object.isActive = reader.readBool(offsets[3]);
  object.isarId = id;
  object.kodeGudang = reader.readString(offsets[4]);
  object.lokasiCabang = reader.readString(offsets[5]);
  object.maxSkuCapacity = reader.readLong(offsets[6]);
  object.namaGudang = reader.readString(offsets[7]);
  object.syncStatus = reader.readString(offsets[8]);
  object.updatedAt = reader.readDateTime(offsets[9]);
  return object;
}

P _warehouseLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _warehouseLocalGetId(WarehouseLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _warehouseLocalGetLinks(WarehouseLocal object) {
  return [];
}

void _warehouseLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  WarehouseLocal object,
) {
  object.isarId = id;
}

extension WarehouseLocalByIndex on IsarCollection<WarehouseLocal> {
  Future<WarehouseLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  WarehouseLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<WarehouseLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<WarehouseLocal?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(WarehouseLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(WarehouseLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<WarehouseLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<WarehouseLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<WarehouseLocal?> getByKodeGudang(String kodeGudang) {
    return getByIndex(r'kodeGudang', [kodeGudang]);
  }

  WarehouseLocal? getByKodeGudangSync(String kodeGudang) {
    return getByIndexSync(r'kodeGudang', [kodeGudang]);
  }

  Future<bool> deleteByKodeGudang(String kodeGudang) {
    return deleteByIndex(r'kodeGudang', [kodeGudang]);
  }

  bool deleteByKodeGudangSync(String kodeGudang) {
    return deleteByIndexSync(r'kodeGudang', [kodeGudang]);
  }

  Future<List<WarehouseLocal?>> getAllByKodeGudang(
    List<String> kodeGudangValues,
  ) {
    final values = kodeGudangValues.map((e) => [e]).toList();
    return getAllByIndex(r'kodeGudang', values);
  }

  List<WarehouseLocal?> getAllByKodeGudangSync(List<String> kodeGudangValues) {
    final values = kodeGudangValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'kodeGudang', values);
  }

  Future<int> deleteAllByKodeGudang(List<String> kodeGudangValues) {
    final values = kodeGudangValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'kodeGudang', values);
  }

  int deleteAllByKodeGudangSync(List<String> kodeGudangValues) {
    final values = kodeGudangValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'kodeGudang', values);
  }

  Future<Id> putByKodeGudang(WarehouseLocal object) {
    return putByIndex(r'kodeGudang', object);
  }

  Id putByKodeGudangSync(WarehouseLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'kodeGudang', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByKodeGudang(List<WarehouseLocal> objects) {
    return putAllByIndex(r'kodeGudang', objects);
  }

  List<Id> putAllByKodeGudangSync(
    List<WarehouseLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'kodeGudang', objects, saveLinks: saveLinks);
  }
}

extension WarehouseLocalQueryWhereSort
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QWhere> {
  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension WarehouseLocalQueryWhere
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QWhereClause> {
  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause>
  isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause> isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause> idNotEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause>
  kodeGudangEqualTo(String kodeGudang) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'kodeGudang', value: [kodeGudang]),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterWhereClause>
  kodeGudangNotEqualTo(String kodeGudang) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeGudang',
                lower: [],
                upper: [kodeGudang],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeGudang',
                lower: [kodeGudang],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeGudang',
                lower: [kodeGudang],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeGudang',
                lower: [],
                upper: [kodeGudang],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension WarehouseLocalQueryFilter
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QFilterCondition> {
  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'alamat'),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'alamat'),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'alamat',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'alamat',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'alamat',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'alamat',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'alamat',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'alamat',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'alamat',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'alamat',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'alamat', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  alamatIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'alamat', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  deletedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  deletedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  deletedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deletedAt', value: value),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  deletedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  deletedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  deletedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deletedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  idLessThan(String value, {bool include = false, bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  idStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  idEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  idContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition> idMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isActive', value: value),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  isarIdGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  isarIdLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kodeGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kodeGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kodeGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kodeGudang',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kodeGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kodeGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kodeGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kodeGudang',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kodeGudang', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  kodeGudangIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kodeGudang', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lokasiCabang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lokasiCabang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lokasiCabang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lokasiCabang',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'lokasiCabang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'lokasiCabang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'lokasiCabang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'lokasiCabang',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lokasiCabang', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  lokasiCabangIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'lokasiCabang', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  maxSkuCapacityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'maxSkuCapacity', value: value),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  maxSkuCapacityGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'maxSkuCapacity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  maxSkuCapacityLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'maxSkuCapacity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  maxSkuCapacityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'maxSkuCapacity',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaGudang',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaGudang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaGudang',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaGudang', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  namaGudangIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaGudang', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension WarehouseLocalQueryObject
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QFilterCondition> {}

extension WarehouseLocalQueryLinks
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QFilterCondition> {}

extension WarehouseLocalQuerySortBy
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QSortBy> {
  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> sortByAlamat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamat', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByAlamatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamat', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> sortByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByKodeGudang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeGudang', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByKodeGudangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeGudang', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByLokasiCabang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lokasiCabang', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByLokasiCabangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lokasiCabang', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByMaxSkuCapacity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSkuCapacity', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByMaxSkuCapacityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSkuCapacity', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByNamaGudang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaGudang', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByNamaGudangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaGudang', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension WarehouseLocalQuerySortThenBy
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QSortThenBy> {
  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> thenByAlamat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamat', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByAlamatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamat', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> thenByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByKodeGudang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeGudang', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByKodeGudangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeGudang', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByLokasiCabang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lokasiCabang', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByLokasiCabangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lokasiCabang', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByMaxSkuCapacity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSkuCapacity', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByMaxSkuCapacityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSkuCapacity', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByNamaGudang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaGudang', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByNamaGudangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaGudang', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension WarehouseLocalQueryWhereDistinct
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct> {
  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct> distinctByAlamat({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alamat', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct>
  distinctByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deletedAt');
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct> distinctByKodeGudang({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kodeGudang', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct>
  distinctByLokasiCabang({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lokasiCabang', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct>
  distinctByMaxSkuCapacity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxSkuCapacity');
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct> distinctByNamaGudang({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaGudang', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WarehouseLocal, WarehouseLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension WarehouseLocalQueryProperty
    on QueryBuilder<WarehouseLocal, WarehouseLocal, QQueryProperty> {
  QueryBuilder<WarehouseLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<WarehouseLocal, String?, QQueryOperations> alamatProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alamat');
    });
  }

  QueryBuilder<WarehouseLocal, DateTime?, QQueryOperations>
  deletedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deletedAt');
    });
  }

  QueryBuilder<WarehouseLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WarehouseLocal, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<WarehouseLocal, String, QQueryOperations> kodeGudangProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kodeGudang');
    });
  }

  QueryBuilder<WarehouseLocal, String, QQueryOperations>
  lokasiCabangProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lokasiCabang');
    });
  }

  QueryBuilder<WarehouseLocal, int, QQueryOperations> maxSkuCapacityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxSkuCapacity');
    });
  }

  QueryBuilder<WarehouseLocal, String, QQueryOperations> namaGudangProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaGudang');
    });
  }

  QueryBuilder<WarehouseLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<WarehouseLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetRackLocalCollection on Isar {
  IsarCollection<RackLocal> get rackLocals => this.collection();
}

const RackLocalSchema = CollectionSchema(
  name: r'RackLocal',
  id: 1896461760483567190,
  properties: {
    r'deletedAt': PropertySchema(
      id: 0,
      name: r'deletedAt',
      type: IsarType.dateTime,
    ),
    r'deskripsi': PropertySchema(
      id: 1,
      name: r'deskripsi',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 2, name: r'id', type: IsarType.string),
    r'isActive': PropertySchema(id: 3, name: r'isActive', type: IsarType.bool),
    r'kodeRak': PropertySchema(id: 4, name: r'kodeRak', type: IsarType.string),
    r'locationType': PropertySchema(
      id: 5,
      name: r'locationType',
      type: IsarType.string,
    ),
    r'maxSku': PropertySchema(id: 6, name: r'maxSku', type: IsarType.long),
    r'namaRak': PropertySchema(id: 7, name: r'namaRak', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 8,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 9,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 10,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _rackLocalEstimateSize,
  serialize: _rackLocalSerialize,
  deserialize: _rackLocalDeserialize,
  deserializeProp: _rackLocalDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'warehouseId': IndexSchema(
      id: -3759612439572445753,
      name: r'warehouseId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'warehouseId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'kodeRak': IndexSchema(
      id: 5918779942627020141,
      name: r'kodeRak',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'kodeRak',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _rackLocalGetId,
  getLinks: _rackLocalGetLinks,
  attach: _rackLocalAttach,
  version: '3.4.1',
);

int _rackLocalEstimateSize(
  RackLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.deskripsi.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.kodeRak.length * 3;
  bytesCount += 3 + object.locationType.length * 3;
  bytesCount += 3 + object.namaRak.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _rackLocalSerialize(
  RackLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.deletedAt);
  writer.writeString(offsets[1], object.deskripsi);
  writer.writeString(offsets[2], object.id);
  writer.writeBool(offsets[3], object.isActive);
  writer.writeString(offsets[4], object.kodeRak);
  writer.writeString(offsets[5], object.locationType);
  writer.writeLong(offsets[6], object.maxSku);
  writer.writeString(offsets[7], object.namaRak);
  writer.writeString(offsets[8], object.syncStatus);
  writer.writeDateTime(offsets[9], object.updatedAt);
  writer.writeString(offsets[10], object.warehouseId);
}

RackLocal _rackLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RackLocal();
  object.deletedAt = reader.readDateTimeOrNull(offsets[0]);
  object.deskripsi = reader.readString(offsets[1]);
  object.id = reader.readString(offsets[2]);
  object.isActive = reader.readBool(offsets[3]);
  object.isarId = id;
  object.kodeRak = reader.readString(offsets[4]);
  object.locationType = reader.readString(offsets[5]);
  object.maxSku = reader.readLong(offsets[6]);
  object.namaRak = reader.readString(offsets[7]);
  object.syncStatus = reader.readString(offsets[8]);
  object.updatedAt = reader.readDateTime(offsets[9]);
  object.warehouseId = reader.readString(offsets[10]);
  return object;
}

P _rackLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _rackLocalGetId(RackLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _rackLocalGetLinks(RackLocal object) {
  return [];
}

void _rackLocalAttach(IsarCollection<dynamic> col, Id id, RackLocal object) {
  object.isarId = id;
}

extension RackLocalByIndex on IsarCollection<RackLocal> {
  Future<RackLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  RackLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<RackLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<RackLocal?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(RackLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(RackLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<RackLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(List<RackLocal> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<RackLocal?> getByKodeRak(String kodeRak) {
    return getByIndex(r'kodeRak', [kodeRak]);
  }

  RackLocal? getByKodeRakSync(String kodeRak) {
    return getByIndexSync(r'kodeRak', [kodeRak]);
  }

  Future<bool> deleteByKodeRak(String kodeRak) {
    return deleteByIndex(r'kodeRak', [kodeRak]);
  }

  bool deleteByKodeRakSync(String kodeRak) {
    return deleteByIndexSync(r'kodeRak', [kodeRak]);
  }

  Future<List<RackLocal?>> getAllByKodeRak(List<String> kodeRakValues) {
    final values = kodeRakValues.map((e) => [e]).toList();
    return getAllByIndex(r'kodeRak', values);
  }

  List<RackLocal?> getAllByKodeRakSync(List<String> kodeRakValues) {
    final values = kodeRakValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'kodeRak', values);
  }

  Future<int> deleteAllByKodeRak(List<String> kodeRakValues) {
    final values = kodeRakValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'kodeRak', values);
  }

  int deleteAllByKodeRakSync(List<String> kodeRakValues) {
    final values = kodeRakValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'kodeRak', values);
  }

  Future<Id> putByKodeRak(RackLocal object) {
    return putByIndex(r'kodeRak', object);
  }

  Id putByKodeRakSync(RackLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'kodeRak', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByKodeRak(List<RackLocal> objects) {
    return putAllByIndex(r'kodeRak', objects);
  }

  List<Id> putAllByKodeRakSync(
    List<RackLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'kodeRak', objects, saveLinks: saveLinks);
  }
}

extension RackLocalQueryWhereSort
    on QueryBuilder<RackLocal, RackLocal, QWhere> {
  QueryBuilder<RackLocal, RackLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension RackLocalQueryWhere
    on QueryBuilder<RackLocal, RackLocal, QWhereClause> {
  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> isarIdNotEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> isarIdGreaterThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> isarIdLessThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> idNotEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> warehouseIdEqualTo(
    String warehouseId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'warehouseId',
          value: [warehouseId],
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> warehouseIdNotEqualTo(
    String warehouseId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [],
                upper: [warehouseId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [warehouseId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [warehouseId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [],
                upper: [warehouseId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> kodeRakEqualTo(
    String kodeRak,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'kodeRak', value: [kodeRak]),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterWhereClause> kodeRakNotEqualTo(
    String kodeRak,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeRak',
                lower: [],
                upper: [kodeRak],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeRak',
                lower: [kodeRak],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeRak',
                lower: [kodeRak],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeRak',
                lower: [],
                upper: [kodeRak],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension RackLocalQueryFilter
    on QueryBuilder<RackLocal, RackLocal, QFilterCondition> {
  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deletedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  deletedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deletedAtEqualTo(
    DateTime? value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deletedAt', value: value),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  deletedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deletedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deletedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deletedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  deskripsiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deskripsi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'deskripsi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> deskripsiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deskripsi', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  deskripsiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'deskripsi', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> isActiveEqualTo(
    bool value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isActive', value: value),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> isarIdEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> isarIdGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> isarIdLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kodeRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kodeRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kodeRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kodeRak',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kodeRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kodeRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kodeRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kodeRak',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> kodeRakIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kodeRak', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  kodeRakIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kodeRak', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> locationTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'locationType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  locationTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'locationType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  locationTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'locationType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> locationTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'locationType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  locationTypeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'locationType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  locationTypeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'locationType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  locationTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'locationType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> locationTypeMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'locationType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  locationTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'locationType', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  locationTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'locationType', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> maxSkuEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'maxSku', value: value),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> maxSkuGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'maxSku',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> maxSkuLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'maxSku',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> maxSkuBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'maxSku',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaRak',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaRak',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaRak',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> namaRakIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaRak', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  namaRakIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaRak', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> syncStatusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> syncStatusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> syncStatusContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> syncStatusMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> updatedAtEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> updatedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> warehouseIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  warehouseIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> warehouseIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> warehouseIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'warehouseId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  warehouseIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> warehouseIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> warehouseIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition> warehouseIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'warehouseId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension RackLocalQueryObject
    on QueryBuilder<RackLocal, RackLocal, QFilterCondition> {}

extension RackLocalQueryLinks
    on QueryBuilder<RackLocal, RackLocal, QFilterCondition> {}

extension RackLocalQuerySortBy on QueryBuilder<RackLocal, RackLocal, QSortBy> {
  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByDeskripsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByDeskripsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByKodeRak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeRak', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByKodeRakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeRak', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByLocationType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationType', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByLocationTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationType', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByMaxSku() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSku', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByMaxSkuDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSku', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByNamaRak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaRak', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByNamaRakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaRak', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension RackLocalQuerySortThenBy
    on QueryBuilder<RackLocal, RackLocal, QSortThenBy> {
  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByDeskripsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByDeskripsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByKodeRak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeRak', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByKodeRakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeRak', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByLocationType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationType', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByLocationTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationType', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByMaxSku() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSku', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByMaxSkuDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxSku', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByNamaRak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaRak', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByNamaRakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaRak', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QAfterSortBy> thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension RackLocalQueryWhereDistinct
    on QueryBuilder<RackLocal, RackLocal, QDistinct> {
  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deletedAt');
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByDeskripsi({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deskripsi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByKodeRak({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kodeRak', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByLocationType({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'locationType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByMaxSku() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxSku');
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByNamaRak({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaRak', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<RackLocal, RackLocal, QDistinct> distinctByWarehouseId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension RackLocalQueryProperty
    on QueryBuilder<RackLocal, RackLocal, QQueryProperty> {
  QueryBuilder<RackLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<RackLocal, DateTime?, QQueryOperations> deletedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deletedAt');
    });
  }

  QueryBuilder<RackLocal, String, QQueryOperations> deskripsiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deskripsi');
    });
  }

  QueryBuilder<RackLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RackLocal, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<RackLocal, String, QQueryOperations> kodeRakProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kodeRak');
    });
  }

  QueryBuilder<RackLocal, String, QQueryOperations> locationTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'locationType');
    });
  }

  QueryBuilder<RackLocal, int, QQueryOperations> maxSkuProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxSku');
    });
  }

  QueryBuilder<RackLocal, String, QQueryOperations> namaRakProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaRak');
    });
  }

  QueryBuilder<RackLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<RackLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<RackLocal, String, QQueryOperations> warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetCategoryLocalCollection on Isar {
  IsarCollection<CategoryLocal> get categoryLocals => this.collection();
}

const CategoryLocalSchema = CollectionSchema(
  name: r'CategoryLocal',
  id: -1311674181132516467,
  properties: {
    r'deletedAt': PropertySchema(
      id: 0,
      name: r'deletedAt',
      type: IsarType.dateTime,
    ),
    r'deskripsi': PropertySchema(
      id: 1,
      name: r'deskripsi',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 2, name: r'id', type: IsarType.string),
    r'isActive': PropertySchema(id: 3, name: r'isActive', type: IsarType.bool),
    r'kodeKategori': PropertySchema(
      id: 4,
      name: r'kodeKategori',
      type: IsarType.string,
    ),
    r'locationScope': PropertySchema(
      id: 5,
      name: r'locationScope',
      type: IsarType.string,
    ),
    r'namaKategori': PropertySchema(
      id: 6,
      name: r'namaKategori',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 7,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tipe': PropertySchema(id: 8, name: r'tipe', type: IsarType.string),
    r'updatedAt': PropertySchema(
      id: 9,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _categoryLocalEstimateSize,
  serialize: _categoryLocalSerialize,
  deserialize: _categoryLocalDeserialize,
  deserializeProp: _categoryLocalDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'kodeKategori': IndexSchema(
      id: -6698910052278587749,
      name: r'kodeKategori',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'kodeKategori',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _categoryLocalGetId,
  getLinks: _categoryLocalGetLinks,
  attach: _categoryLocalAttach,
  version: '3.4.1',
);

int _categoryLocalEstimateSize(
  CategoryLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.deskripsi.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.kodeKategori.length * 3;
  bytesCount += 3 + object.locationScope.length * 3;
  bytesCount += 3 + object.namaKategori.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.tipe.length * 3;
  return bytesCount;
}

void _categoryLocalSerialize(
  CategoryLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.deletedAt);
  writer.writeString(offsets[1], object.deskripsi);
  writer.writeString(offsets[2], object.id);
  writer.writeBool(offsets[3], object.isActive);
  writer.writeString(offsets[4], object.kodeKategori);
  writer.writeString(offsets[5], object.locationScope);
  writer.writeString(offsets[6], object.namaKategori);
  writer.writeString(offsets[7], object.syncStatus);
  writer.writeString(offsets[8], object.tipe);
  writer.writeDateTime(offsets[9], object.updatedAt);
}

CategoryLocal _categoryLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CategoryLocal();
  object.deletedAt = reader.readDateTimeOrNull(offsets[0]);
  object.deskripsi = reader.readString(offsets[1]);
  object.id = reader.readString(offsets[2]);
  object.isActive = reader.readBool(offsets[3]);
  object.isarId = id;
  object.kodeKategori = reader.readString(offsets[4]);
  object.locationScope = reader.readString(offsets[5]);
  object.namaKategori = reader.readString(offsets[6]);
  object.syncStatus = reader.readString(offsets[7]);
  object.tipe = reader.readString(offsets[8]);
  object.updatedAt = reader.readDateTime(offsets[9]);
  return object;
}

P _categoryLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _categoryLocalGetId(CategoryLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _categoryLocalGetLinks(CategoryLocal object) {
  return [];
}

void _categoryLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  CategoryLocal object,
) {
  object.isarId = id;
}

extension CategoryLocalByIndex on IsarCollection<CategoryLocal> {
  Future<CategoryLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  CategoryLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<CategoryLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<CategoryLocal?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(CategoryLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(CategoryLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<CategoryLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<CategoryLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<CategoryLocal?> getByKodeKategori(String kodeKategori) {
    return getByIndex(r'kodeKategori', [kodeKategori]);
  }

  CategoryLocal? getByKodeKategoriSync(String kodeKategori) {
    return getByIndexSync(r'kodeKategori', [kodeKategori]);
  }

  Future<bool> deleteByKodeKategori(String kodeKategori) {
    return deleteByIndex(r'kodeKategori', [kodeKategori]);
  }

  bool deleteByKodeKategoriSync(String kodeKategori) {
    return deleteByIndexSync(r'kodeKategori', [kodeKategori]);
  }

  Future<List<CategoryLocal?>> getAllByKodeKategori(
    List<String> kodeKategoriValues,
  ) {
    final values = kodeKategoriValues.map((e) => [e]).toList();
    return getAllByIndex(r'kodeKategori', values);
  }

  List<CategoryLocal?> getAllByKodeKategoriSync(
    List<String> kodeKategoriValues,
  ) {
    final values = kodeKategoriValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'kodeKategori', values);
  }

  Future<int> deleteAllByKodeKategori(List<String> kodeKategoriValues) {
    final values = kodeKategoriValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'kodeKategori', values);
  }

  int deleteAllByKodeKategoriSync(List<String> kodeKategoriValues) {
    final values = kodeKategoriValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'kodeKategori', values);
  }

  Future<Id> putByKodeKategori(CategoryLocal object) {
    return putByIndex(r'kodeKategori', object);
  }

  Id putByKodeKategoriSync(CategoryLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'kodeKategori', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByKodeKategori(List<CategoryLocal> objects) {
    return putAllByIndex(r'kodeKategori', objects);
  }

  List<Id> putAllByKodeKategoriSync(
    List<CategoryLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'kodeKategori', objects, saveLinks: saveLinks);
  }
}

extension CategoryLocalQueryWhereSort
    on QueryBuilder<CategoryLocal, CategoryLocal, QWhere> {
  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CategoryLocalQueryWhere
    on QueryBuilder<CategoryLocal, CategoryLocal, QWhereClause> {
  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause>
  isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause> isarIdLessThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause> isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause> idNotEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause>
  kodeKategoriEqualTo(String kodeKategori) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'kodeKategori',
          value: [kodeKategori],
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterWhereClause>
  kodeKategoriNotEqualTo(String kodeKategori) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeKategori',
                lower: [],
                upper: [kodeKategori],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeKategori',
                lower: [kodeKategori],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeKategori',
                lower: [kodeKategori],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodeKategori',
                lower: [],
                upper: [kodeKategori],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension CategoryLocalQueryFilter
    on QueryBuilder<CategoryLocal, CategoryLocal, QFilterCondition> {
  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deletedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deletedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deletedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deletedAt', value: value),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deletedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deletedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deletedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deletedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deskripsi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'deskripsi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deskripsi', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  deskripsiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'deskripsi', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> idLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  idStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> idEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> idContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> idMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isActive', value: value),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  isarIdGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  isarIdLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kodeKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kodeKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kodeKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kodeKategori',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kodeKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kodeKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kodeKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kodeKategori',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kodeKategori', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  kodeKategoriIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kodeKategori', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'locationScope',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'locationScope',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'locationScope',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'locationScope',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'locationScope',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'locationScope',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'locationScope',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'locationScope',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'locationScope', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  locationScopeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'locationScope', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaKategori',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaKategori',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaKategori', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  namaKategoriIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaKategori', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> tipeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'tipe',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  tipeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tipe',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  tipeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tipe',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> tipeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tipe',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  tipeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'tipe',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  tipeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'tipe',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  tipeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'tipe',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition> tipeMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'tipe',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  tipeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tipe', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  tipeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'tipe', value: ''),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension CategoryLocalQueryObject
    on QueryBuilder<CategoryLocal, CategoryLocal, QFilterCondition> {}

extension CategoryLocalQueryLinks
    on QueryBuilder<CategoryLocal, CategoryLocal, QFilterCondition> {}

extension CategoryLocalQuerySortBy
    on QueryBuilder<CategoryLocal, CategoryLocal, QSortBy> {
  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortByDeskripsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByDeskripsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByKodeKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeKategori', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByKodeKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeKategori', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByLocationScope() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationScope', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByLocationScopeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationScope', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByNamaKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaKategori', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByNamaKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaKategori', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortByTipe() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipe', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortByTipeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipe', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension CategoryLocalQuerySortThenBy
    on QueryBuilder<CategoryLocal, CategoryLocal, QSortThenBy> {
  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByDeskripsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByDeskripsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByKodeKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeKategori', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByKodeKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodeKategori', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByLocationScope() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationScope', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByLocationScopeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'locationScope', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByNamaKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaKategori', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByNamaKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaKategori', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByTipe() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipe', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByTipeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipe', Sort.desc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension CategoryLocalQueryWhereDistinct
    on QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> {
  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deletedAt');
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctByDeskripsi({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deskripsi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctByKodeKategori({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kodeKategori', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct>
  distinctByLocationScope({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'locationScope',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctByNamaKategori({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaKategori', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctByTipe({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipe', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CategoryLocal, CategoryLocal, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension CategoryLocalQueryProperty
    on QueryBuilder<CategoryLocal, CategoryLocal, QQueryProperty> {
  QueryBuilder<CategoryLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CategoryLocal, DateTime?, QQueryOperations> deletedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deletedAt');
    });
  }

  QueryBuilder<CategoryLocal, String, QQueryOperations> deskripsiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deskripsi');
    });
  }

  QueryBuilder<CategoryLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CategoryLocal, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<CategoryLocal, String, QQueryOperations> kodeKategoriProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kodeKategori');
    });
  }

  QueryBuilder<CategoryLocal, String, QQueryOperations>
  locationScopeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'locationScope');
    });
  }

  QueryBuilder<CategoryLocal, String, QQueryOperations> namaKategoriProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaKategori');
    });
  }

  QueryBuilder<CategoryLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<CategoryLocal, String, QQueryOperations> tipeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipe');
    });
  }

  QueryBuilder<CategoryLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetSupplierLocalCollection on Isar {
  IsarCollection<SupplierLocal> get supplierLocals => this.collection();
}

const SupplierLocalSchema = CollectionSchema(
  name: r'SupplierLocal',
  id: -4719203046457429273,
  properties: {
    r'alamatWilayah': PropertySchema(
      id: 0,
      name: r'alamatWilayah',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 1, name: r'id', type: IsarType.string),
    r'isActive': PropertySchema(id: 2, name: r'isActive', type: IsarType.bool),
    r'kategoriUtama': PropertySchema(
      id: 3,
      name: r'kategoriUtama',
      type: IsarType.string,
    ),
    r'kodePemasok': PropertySchema(
      id: 4,
      name: r'kodePemasok',
      type: IsarType.string,
    ),
    r'leadTime': PropertySchema(
      id: 5,
      name: r'leadTime',
      type: IsarType.string,
    ),
    r'namaPemasok': PropertySchema(
      id: 6,
      name: r'namaPemasok',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 7,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 8,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _supplierLocalEstimateSize,
  serialize: _supplierLocalSerialize,
  deserialize: _supplierLocalDeserialize,
  deserializeProp: _supplierLocalDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'kodePemasok': IndexSchema(
      id: 5144677497095043203,
      name: r'kodePemasok',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'kodePemasok',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _supplierLocalGetId,
  getLinks: _supplierLocalGetLinks,
  attach: _supplierLocalAttach,
  version: '3.4.1',
);

int _supplierLocalEstimateSize(
  SupplierLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.alamatWilayah.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.kategoriUtama.length * 3;
  bytesCount += 3 + object.kodePemasok.length * 3;
  bytesCount += 3 + object.leadTime.length * 3;
  bytesCount += 3 + object.namaPemasok.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  return bytesCount;
}

void _supplierLocalSerialize(
  SupplierLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.alamatWilayah);
  writer.writeString(offsets[1], object.id);
  writer.writeBool(offsets[2], object.isActive);
  writer.writeString(offsets[3], object.kategoriUtama);
  writer.writeString(offsets[4], object.kodePemasok);
  writer.writeString(offsets[5], object.leadTime);
  writer.writeString(offsets[6], object.namaPemasok);
  writer.writeString(offsets[7], object.syncStatus);
  writer.writeDateTime(offsets[8], object.updatedAt);
}

SupplierLocal _supplierLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SupplierLocal();
  object.alamatWilayah = reader.readString(offsets[0]);
  object.id = reader.readString(offsets[1]);
  object.isActive = reader.readBool(offsets[2]);
  object.isarId = id;
  object.kategoriUtama = reader.readString(offsets[3]);
  object.kodePemasok = reader.readString(offsets[4]);
  object.leadTime = reader.readString(offsets[5]);
  object.namaPemasok = reader.readString(offsets[6]);
  object.syncStatus = reader.readString(offsets[7]);
  object.updatedAt = reader.readDateTime(offsets[8]);
  return object;
}

P _supplierLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _supplierLocalGetId(SupplierLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _supplierLocalGetLinks(SupplierLocal object) {
  return [];
}

void _supplierLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  SupplierLocal object,
) {
  object.isarId = id;
}

extension SupplierLocalByIndex on IsarCollection<SupplierLocal> {
  Future<SupplierLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  SupplierLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<SupplierLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<SupplierLocal?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(SupplierLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(SupplierLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<SupplierLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<SupplierLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<SupplierLocal?> getByKodePemasok(String kodePemasok) {
    return getByIndex(r'kodePemasok', [kodePemasok]);
  }

  SupplierLocal? getByKodePemasokSync(String kodePemasok) {
    return getByIndexSync(r'kodePemasok', [kodePemasok]);
  }

  Future<bool> deleteByKodePemasok(String kodePemasok) {
    return deleteByIndex(r'kodePemasok', [kodePemasok]);
  }

  bool deleteByKodePemasokSync(String kodePemasok) {
    return deleteByIndexSync(r'kodePemasok', [kodePemasok]);
  }

  Future<List<SupplierLocal?>> getAllByKodePemasok(
    List<String> kodePemasokValues,
  ) {
    final values = kodePemasokValues.map((e) => [e]).toList();
    return getAllByIndex(r'kodePemasok', values);
  }

  List<SupplierLocal?> getAllByKodePemasokSync(List<String> kodePemasokValues) {
    final values = kodePemasokValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'kodePemasok', values);
  }

  Future<int> deleteAllByKodePemasok(List<String> kodePemasokValues) {
    final values = kodePemasokValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'kodePemasok', values);
  }

  int deleteAllByKodePemasokSync(List<String> kodePemasokValues) {
    final values = kodePemasokValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'kodePemasok', values);
  }

  Future<Id> putByKodePemasok(SupplierLocal object) {
    return putByIndex(r'kodePemasok', object);
  }

  Id putByKodePemasokSync(SupplierLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'kodePemasok', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByKodePemasok(List<SupplierLocal> objects) {
    return putAllByIndex(r'kodePemasok', objects);
  }

  List<Id> putAllByKodePemasokSync(
    List<SupplierLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'kodePemasok', objects, saveLinks: saveLinks);
  }
}

extension SupplierLocalQueryWhereSort
    on QueryBuilder<SupplierLocal, SupplierLocal, QWhere> {
  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension SupplierLocalQueryWhere
    on QueryBuilder<SupplierLocal, SupplierLocal, QWhereClause> {
  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause>
  isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause> isarIdLessThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause> isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause> idNotEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause>
  kodePemasokEqualTo(String kodePemasok) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'kodePemasok',
          value: [kodePemasok],
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterWhereClause>
  kodePemasokNotEqualTo(String kodePemasok) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodePemasok',
                lower: [],
                upper: [kodePemasok],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodePemasok',
                lower: [kodePemasok],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodePemasok',
                lower: [kodePemasok],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'kodePemasok',
                lower: [],
                upper: [kodePemasok],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension SupplierLocalQueryFilter
    on QueryBuilder<SupplierLocal, SupplierLocal, QFilterCondition> {
  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'alamatWilayah',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'alamatWilayah',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'alamatWilayah',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'alamatWilayah',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'alamatWilayah',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'alamatWilayah',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'alamatWilayah',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'alamatWilayah',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'alamatWilayah', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  alamatWilayahIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'alamatWilayah', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition> idLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  idStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition> idEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition> idContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition> idMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isActive', value: value),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  isarIdGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  isarIdLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kategoriUtama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kategoriUtama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kategoriUtama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kategoriUtama',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kategoriUtama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kategoriUtama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kategoriUtama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kategoriUtama',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kategoriUtama', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kategoriUtamaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kategoriUtama', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kodePemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kodePemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kodePemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kodePemasok',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kodePemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kodePemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kodePemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kodePemasok',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kodePemasok', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  kodePemasokIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kodePemasok', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'leadTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'leadTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'leadTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'leadTime',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'leadTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'leadTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'leadTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'leadTime',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'leadTime', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  leadTimeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'leadTime', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaPemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaPemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaPemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaPemasok',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaPemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaPemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaPemasok',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaPemasok',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaPemasok', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  namaPemasokIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaPemasok', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension SupplierLocalQueryObject
    on QueryBuilder<SupplierLocal, SupplierLocal, QFilterCondition> {}

extension SupplierLocalQueryLinks
    on QueryBuilder<SupplierLocal, SupplierLocal, QFilterCondition> {}

extension SupplierLocalQuerySortBy
    on QueryBuilder<SupplierLocal, SupplierLocal, QSortBy> {
  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByAlamatWilayah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatWilayah', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByAlamatWilayahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatWilayah', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByKategoriUtama() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategoriUtama', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByKategoriUtamaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategoriUtama', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortByKodePemasok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodePemasok', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByKodePemasokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodePemasok', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortByLeadTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadTime', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByLeadTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadTime', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortByNamaPemasok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPemasok', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByNamaPemasokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPemasok', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SupplierLocalQuerySortThenBy
    on QueryBuilder<SupplierLocal, SupplierLocal, QSortThenBy> {
  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByAlamatWilayah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatWilayah', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByAlamatWilayahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatWilayah', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByKategoriUtama() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategoriUtama', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByKategoriUtamaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategoriUtama', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByKodePemasok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodePemasok', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByKodePemasokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kodePemasok', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByLeadTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadTime', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByLeadTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadTime', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByNamaPemasok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPemasok', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByNamaPemasokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPemasok', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SupplierLocalQueryWhereDistinct
    on QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> {
  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct>
  distinctByAlamatWilayah({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'alamatWilayah',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct>
  distinctByKategoriUtama({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'kategoriUtama',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> distinctByKodePemasok({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kodePemasok', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> distinctByLeadTime({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'leadTime', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> distinctByNamaPemasok({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaPemasok', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SupplierLocal, SupplierLocal, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension SupplierLocalQueryProperty
    on QueryBuilder<SupplierLocal, SupplierLocal, QQueryProperty> {
  QueryBuilder<SupplierLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<SupplierLocal, String, QQueryOperations>
  alamatWilayahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alamatWilayah');
    });
  }

  QueryBuilder<SupplierLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<SupplierLocal, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<SupplierLocal, String, QQueryOperations>
  kategoriUtamaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kategoriUtama');
    });
  }

  QueryBuilder<SupplierLocal, String, QQueryOperations> kodePemasokProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kodePemasok');
    });
  }

  QueryBuilder<SupplierLocal, String, QQueryOperations> leadTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'leadTime');
    });
  }

  QueryBuilder<SupplierLocal, String, QQueryOperations> namaPemasokProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaPemasok');
    });
  }

  QueryBuilder<SupplierLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<SupplierLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetOfficerProfileLocalCollection on Isar {
  IsarCollection<OfficerProfileLocal> get officerProfileLocals =>
      this.collection();
}

const OfficerProfileLocalSchema = CollectionSchema(
  name: r'OfficerProfileLocal',
  id: 9214225917387653176,
  properties: {
    r'authUserId': PropertySchema(
      id: 0,
      name: r'authUserId',
      type: IsarType.string,
    ),
    r'avatarUrl': PropertySchema(
      id: 1,
      name: r'avatarUrl',
      type: IsarType.string,
    ),
    r'email': PropertySchema(id: 2, name: r'email', type: IsarType.string),
    r'employeeCode': PropertySchema(
      id: 3,
      name: r'employeeCode',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 4, name: r'id', type: IsarType.string),
    r'joinedAt': PropertySchema(
      id: 5,
      name: r'joinedAt',
      type: IsarType.dateTime,
    ),
    r'lastLoginAt': PropertySchema(
      id: 6,
      name: r'lastLoginAt',
      type: IsarType.dateTime,
    ),
    r'localPhotoPath': PropertySchema(
      id: 7,
      name: r'localPhotoPath',
      type: IsarType.string,
    ),
    r'namaLengkap': PropertySchema(
      id: 8,
      name: r'namaLengkap',
      type: IsarType.string,
    ),
    r'role': PropertySchema(id: 9, name: r'role', type: IsarType.string),
    r'status': PropertySchema(id: 10, name: r'status', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 11,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 12,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 13,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _officerProfileLocalEstimateSize,
  serialize: _officerProfileLocalSerialize,
  deserialize: _officerProfileLocalDeserialize,
  deserializeProp: _officerProfileLocalDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'email': IndexSchema(
      id: -26095440403582047,
      name: r'email',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'email',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _officerProfileLocalGetId,
  getLinks: _officerProfileLocalGetLinks,
  attach: _officerProfileLocalAttach,
  version: '3.4.1',
);

int _officerProfileLocalEstimateSize(
  OfficerProfileLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.authUserId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.avatarUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.email.length * 3;
  bytesCount += 3 + object.employeeCode.length * 3;
  bytesCount += 3 + object.id.length * 3;
  {
    final value = object.localPhotoPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.namaLengkap.length * 3;
  bytesCount += 3 + object.role.length * 3;
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  {
    final value = object.warehouseId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _officerProfileLocalSerialize(
  OfficerProfileLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.authUserId);
  writer.writeString(offsets[1], object.avatarUrl);
  writer.writeString(offsets[2], object.email);
  writer.writeString(offsets[3], object.employeeCode);
  writer.writeString(offsets[4], object.id);
  writer.writeDateTime(offsets[5], object.joinedAt);
  writer.writeDateTime(offsets[6], object.lastLoginAt);
  writer.writeString(offsets[7], object.localPhotoPath);
  writer.writeString(offsets[8], object.namaLengkap);
  writer.writeString(offsets[9], object.role);
  writer.writeString(offsets[10], object.status);
  writer.writeString(offsets[11], object.syncStatus);
  writer.writeDateTime(offsets[12], object.updatedAt);
  writer.writeString(offsets[13], object.warehouseId);
}

OfficerProfileLocal _officerProfileLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = OfficerProfileLocal();
  object.authUserId = reader.readStringOrNull(offsets[0]);
  object.avatarUrl = reader.readStringOrNull(offsets[1]);
  object.email = reader.readString(offsets[2]);
  object.employeeCode = reader.readString(offsets[3]);
  object.id = reader.readString(offsets[4]);
  object.isarId = id;
  object.joinedAt = reader.readDateTimeOrNull(offsets[5]);
  object.lastLoginAt = reader.readDateTimeOrNull(offsets[6]);
  object.localPhotoPath = reader.readStringOrNull(offsets[7]);
  object.namaLengkap = reader.readString(offsets[8]);
  object.role = reader.readString(offsets[9]);
  object.status = reader.readString(offsets[10]);
  object.syncStatus = reader.readString(offsets[11]);
  object.updatedAt = reader.readDateTime(offsets[12]);
  object.warehouseId = reader.readStringOrNull(offsets[13]);
  return object;
}

P _officerProfileLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readDateTime(offset)) as P;
    case 13:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _officerProfileLocalGetId(OfficerProfileLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _officerProfileLocalGetLinks(
  OfficerProfileLocal object,
) {
  return [];
}

void _officerProfileLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  OfficerProfileLocal object,
) {
  object.isarId = id;
}

extension OfficerProfileLocalByIndex on IsarCollection<OfficerProfileLocal> {
  Future<OfficerProfileLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  OfficerProfileLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<OfficerProfileLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<OfficerProfileLocal?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(OfficerProfileLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(OfficerProfileLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<OfficerProfileLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<OfficerProfileLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<OfficerProfileLocal?> getByEmail(String email) {
    return getByIndex(r'email', [email]);
  }

  OfficerProfileLocal? getByEmailSync(String email) {
    return getByIndexSync(r'email', [email]);
  }

  Future<bool> deleteByEmail(String email) {
    return deleteByIndex(r'email', [email]);
  }

  bool deleteByEmailSync(String email) {
    return deleteByIndexSync(r'email', [email]);
  }

  Future<List<OfficerProfileLocal?>> getAllByEmail(List<String> emailValues) {
    final values = emailValues.map((e) => [e]).toList();
    return getAllByIndex(r'email', values);
  }

  List<OfficerProfileLocal?> getAllByEmailSync(List<String> emailValues) {
    final values = emailValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'email', values);
  }

  Future<int> deleteAllByEmail(List<String> emailValues) {
    final values = emailValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'email', values);
  }

  int deleteAllByEmailSync(List<String> emailValues) {
    final values = emailValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'email', values);
  }

  Future<Id> putByEmail(OfficerProfileLocal object) {
    return putByIndex(r'email', object);
  }

  Id putByEmailSync(OfficerProfileLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'email', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByEmail(List<OfficerProfileLocal> objects) {
    return putAllByIndex(r'email', objects);
  }

  List<Id> putAllByEmailSync(
    List<OfficerProfileLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'email', objects, saveLinks: saveLinks);
  }
}

extension OfficerProfileLocalQueryWhereSort
    on QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QWhere> {
  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhere>
  anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension OfficerProfileLocalQueryWhere
    on QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QWhereClause> {
  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  idNotEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  emailEqualTo(String email) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'email', value: [email]),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterWhereClause>
  emailNotEqualTo(String email) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'email',
                lower: [],
                upper: [email],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'email',
                lower: [email],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'email',
                lower: [email],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'email',
                lower: [],
                upper: [email],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension OfficerProfileLocalQueryFilter
    on
        QueryBuilder<
          OfficerProfileLocal,
          OfficerProfileLocal,
          QFilterCondition
        > {
  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'authUserId'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'authUserId'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'authUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'authUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'authUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'authUserId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'authUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'authUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'authUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'authUserId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'authUserId', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  authUserIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'authUserId', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'avatarUrl'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'avatarUrl'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'avatarUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'avatarUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'avatarUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'avatarUrl',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'avatarUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'avatarUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'avatarUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'avatarUrl',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'avatarUrl', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  avatarUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'avatarUrl', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'email',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'email',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'email',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'email',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'email',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'email',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'email',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'email',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'email', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  emailIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'email', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'employeeCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'employeeCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'employeeCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'employeeCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'employeeCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'employeeCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'employeeCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'employeeCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'employeeCode', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  employeeCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'employeeCode', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idLessThan(String value, {bool include = false, bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  isarIdGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  isarIdLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  joinedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'joinedAt'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  joinedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'joinedAt'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  joinedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'joinedAt', value: value),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  joinedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'joinedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  joinedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'joinedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  joinedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'joinedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  lastLoginAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastLoginAt'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  lastLoginAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastLoginAt'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  lastLoginAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastLoginAt', value: value),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  lastLoginAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastLoginAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  lastLoginAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastLoginAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  lastLoginAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastLoginAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'localPhotoPath'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'localPhotoPath'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'localPhotoPath',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'localPhotoPath',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'localPhotoPath', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  localPhotoPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'localPhotoPath', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaLengkap',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaLengkap',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaLengkap',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaLengkap',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaLengkap',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaLengkap',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaLengkap',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaLengkap',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaLengkap', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  namaLengkapIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaLengkap', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'role',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'role',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'role',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'role',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'role',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'role',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'role',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'role',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'role', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  roleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'role', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'status',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'status',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'warehouseId'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'warehouseId'),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'warehouseId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'warehouseId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension OfficerProfileLocalQueryObject
    on
        QueryBuilder<
          OfficerProfileLocal,
          OfficerProfileLocal,
          QFilterCondition
        > {}

extension OfficerProfileLocalQueryLinks
    on
        QueryBuilder<
          OfficerProfileLocal,
          OfficerProfileLocal,
          QFilterCondition
        > {}

extension OfficerProfileLocalQuerySortBy
    on QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QSortBy> {
  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByAuthUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authUserId', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByAuthUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authUserId', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByAvatarUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avatarUrl', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByAvatarUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avatarUrl', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByEmail() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'email', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByEmailDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'email', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByEmployeeCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'employeeCode', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByEmployeeCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'employeeCode', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByJoinedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'joinedAt', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByJoinedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'joinedAt', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByLastLoginAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginAt', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByLastLoginAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginAt', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByLocalPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByLocalPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByNamaLengkap() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaLengkap', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByNamaLengkapDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaLengkap', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByRole() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'role', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByRoleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'role', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension OfficerProfileLocalQuerySortThenBy
    on QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QSortThenBy> {
  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByAuthUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authUserId', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByAuthUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authUserId', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByAvatarUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avatarUrl', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByAvatarUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avatarUrl', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByEmail() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'email', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByEmailDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'email', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByEmployeeCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'employeeCode', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByEmployeeCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'employeeCode', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByJoinedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'joinedAt', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByJoinedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'joinedAt', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByLastLoginAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginAt', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByLastLoginAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginAt', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByLocalPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByLocalPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByNamaLengkap() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaLengkap', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByNamaLengkapDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaLengkap', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByRole() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'role', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByRoleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'role', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension OfficerProfileLocalQueryWhereDistinct
    on QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct> {
  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByAuthUserId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'authUserId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByAvatarUrl({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'avatarUrl', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByEmail({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'email', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByEmployeeCode({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'employeeCode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctById({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByJoinedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'joinedAt');
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByLastLoginAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastLoginAt');
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByLocalPhotoPath({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'localPhotoPath',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByNamaLengkap({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaLengkap', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByRole({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'role', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension OfficerProfileLocalQueryProperty
    on QueryBuilder<OfficerProfileLocal, OfficerProfileLocal, QQueryProperty> {
  QueryBuilder<OfficerProfileLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<OfficerProfileLocal, String?, QQueryOperations>
  authUserIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'authUserId');
    });
  }

  QueryBuilder<OfficerProfileLocal, String?, QQueryOperations>
  avatarUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'avatarUrl');
    });
  }

  QueryBuilder<OfficerProfileLocal, String, QQueryOperations> emailProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'email');
    });
  }

  QueryBuilder<OfficerProfileLocal, String, QQueryOperations>
  employeeCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'employeeCode');
    });
  }

  QueryBuilder<OfficerProfileLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<OfficerProfileLocal, DateTime?, QQueryOperations>
  joinedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'joinedAt');
    });
  }

  QueryBuilder<OfficerProfileLocal, DateTime?, QQueryOperations>
  lastLoginAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastLoginAt');
    });
  }

  QueryBuilder<OfficerProfileLocal, String?, QQueryOperations>
  localPhotoPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localPhotoPath');
    });
  }

  QueryBuilder<OfficerProfileLocal, String, QQueryOperations>
  namaLengkapProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaLengkap');
    });
  }

  QueryBuilder<OfficerProfileLocal, String, QQueryOperations> roleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'role');
    });
  }

  QueryBuilder<OfficerProfileLocal, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<OfficerProfileLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<OfficerProfileLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<OfficerProfileLocal, String?, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetProductLocalCollection on Isar {
  IsarCollection<ProductLocal> get productLocals => this.collection();
}

const ProductLocalSchema = CollectionSchema(
  name: r'ProductLocal',
  id: 5378941427168448430,
  properties: {
    r'b2bMaxQty': PropertySchema(
      id: 0,
      name: r'b2bMaxQty',
      type: IsarType.long,
    ),
    r'b2bMinQty': PropertySchema(
      id: 1,
      name: r'b2bMinQty',
      type: IsarType.long,
    ),
    r'barcode': PropertySchema(id: 2, name: r'barcode', type: IsarType.string),
    r'categoryId': PropertySchema(
      id: 3,
      name: r'categoryId',
      type: IsarType.string,
    ),
    r'defaultRackId': PropertySchema(
      id: 4,
      name: r'defaultRackId',
      type: IsarType.string,
    ),
    r'deletedAt': PropertySchema(
      id: 5,
      name: r'deletedAt',
      type: IsarType.dateTime,
    ),
    r'deskripsi': PropertySchema(
      id: 6,
      name: r'deskripsi',
      type: IsarType.string,
    ),
    r'hargaBeli': PropertySchema(
      id: 7,
      name: r'hargaBeli',
      type: IsarType.double,
    ),
    r'hargaJual': PropertySchema(
      id: 8,
      name: r'hargaJual',
      type: IsarType.double,
    ),
    r'id': PropertySchema(id: 9, name: r'id', type: IsarType.string),
    r'isActive': PropertySchema(id: 10, name: r'isActive', type: IsarType.bool),
    r'localPhotoPath': PropertySchema(
      id: 11,
      name: r'localPhotoPath',
      type: IsarType.string,
    ),
    r'merek': PropertySchema(id: 12, name: r'merek', type: IsarType.string),
    r'minStok': PropertySchema(id: 13, name: r'minStok', type: IsarType.long),
    r'namaProduk': PropertySchema(
      id: 14,
      name: r'namaProduk',
      type: IsarType.string,
    ),
    r'photoUrl': PropertySchema(
      id: 15,
      name: r'photoUrl',
      type: IsarType.string,
    ),
    r'posMaxQty': PropertySchema(
      id: 16,
      name: r'posMaxQty',
      type: IsarType.long,
    ),
    r'posMinQty': PropertySchema(
      id: 17,
      name: r'posMinQty',
      type: IsarType.long,
    ),
    r'satuan': PropertySchema(id: 18, name: r'satuan', type: IsarType.string),
    r'sku': PropertySchema(id: 19, name: r'sku', type: IsarType.string),
    r'supplierId': PropertySchema(
      id: 20,
      name: r'supplierId',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 21,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'taxPercent': PropertySchema(
      id: 22,
      name: r'taxPercent',
      type: IsarType.long,
    ),
    r'taxType': PropertySchema(id: 23, name: r'taxType', type: IsarType.string),
    r'typeLabel': PropertySchema(
      id: 24,
      name: r'typeLabel',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 25,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _productLocalEstimateSize,
  serialize: _productLocalSerialize,
  deserialize: _productLocalDeserialize,
  deserializeProp: _productLocalDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'sku': IndexSchema(
      id: -3348042439688860591,
      name: r'sku',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'sku',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'barcode': IndexSchema(
      id: 1156800733621869998,
      name: r'barcode',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'barcode',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'categoryId': IndexSchema(
      id: -8798048739239305339,
      name: r'categoryId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'categoryId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _productLocalGetId,
  getLinks: _productLocalGetLinks,
  attach: _productLocalAttach,
  version: '3.4.1',
);

int _productLocalEstimateSize(
  ProductLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.barcode;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.categoryId.length * 3;
  {
    final value = object.defaultRackId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.deskripsi.length * 3;
  bytesCount += 3 + object.id.length * 3;
  {
    final value = object.localPhotoPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.merek.length * 3;
  bytesCount += 3 + object.namaProduk.length * 3;
  {
    final value = object.photoUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.satuan.length * 3;
  bytesCount += 3 + object.sku.length * 3;
  {
    final value = object.supplierId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.taxType.length * 3;
  bytesCount += 3 + object.typeLabel.length * 3;
  return bytesCount;
}

void _productLocalSerialize(
  ProductLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.b2bMaxQty);
  writer.writeLong(offsets[1], object.b2bMinQty);
  writer.writeString(offsets[2], object.barcode);
  writer.writeString(offsets[3], object.categoryId);
  writer.writeString(offsets[4], object.defaultRackId);
  writer.writeDateTime(offsets[5], object.deletedAt);
  writer.writeString(offsets[6], object.deskripsi);
  writer.writeDouble(offsets[7], object.hargaBeli);
  writer.writeDouble(offsets[8], object.hargaJual);
  writer.writeString(offsets[9], object.id);
  writer.writeBool(offsets[10], object.isActive);
  writer.writeString(offsets[11], object.localPhotoPath);
  writer.writeString(offsets[12], object.merek);
  writer.writeLong(offsets[13], object.minStok);
  writer.writeString(offsets[14], object.namaProduk);
  writer.writeString(offsets[15], object.photoUrl);
  writer.writeLong(offsets[16], object.posMaxQty);
  writer.writeLong(offsets[17], object.posMinQty);
  writer.writeString(offsets[18], object.satuan);
  writer.writeString(offsets[19], object.sku);
  writer.writeString(offsets[20], object.supplierId);
  writer.writeString(offsets[21], object.syncStatus);
  writer.writeLong(offsets[22], object.taxPercent);
  writer.writeString(offsets[23], object.taxType);
  writer.writeString(offsets[24], object.typeLabel);
  writer.writeDateTime(offsets[25], object.updatedAt);
}

ProductLocal _productLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ProductLocal();
  object.b2bMaxQty = reader.readLong(offsets[0]);
  object.b2bMinQty = reader.readLong(offsets[1]);
  object.barcode = reader.readStringOrNull(offsets[2]);
  object.categoryId = reader.readString(offsets[3]);
  object.defaultRackId = reader.readStringOrNull(offsets[4]);
  object.deletedAt = reader.readDateTimeOrNull(offsets[5]);
  object.deskripsi = reader.readString(offsets[6]);
  object.hargaBeli = reader.readDouble(offsets[7]);
  object.hargaJual = reader.readDouble(offsets[8]);
  object.id = reader.readString(offsets[9]);
  object.isActive = reader.readBool(offsets[10]);
  object.isarId = id;
  object.localPhotoPath = reader.readStringOrNull(offsets[11]);
  object.merek = reader.readString(offsets[12]);
  object.minStok = reader.readLong(offsets[13]);
  object.namaProduk = reader.readString(offsets[14]);
  object.photoUrl = reader.readStringOrNull(offsets[15]);
  object.posMaxQty = reader.readLong(offsets[16]);
  object.posMinQty = reader.readLong(offsets[17]);
  object.satuan = reader.readString(offsets[18]);
  object.sku = reader.readString(offsets[19]);
  object.supplierId = reader.readStringOrNull(offsets[20]);
  object.syncStatus = reader.readString(offsets[21]);
  object.taxPercent = reader.readLong(offsets[22]);
  object.taxType = reader.readString(offsets[23]);
  object.typeLabel = reader.readString(offsets[24]);
  object.updatedAt = reader.readDateTime(offsets[25]);
  return object;
}

P _productLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readBool(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readLong(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readStringOrNull(offset)) as P;
    case 16:
      return (reader.readLong(offset)) as P;
    case 17:
      return (reader.readLong(offset)) as P;
    case 18:
      return (reader.readString(offset)) as P;
    case 19:
      return (reader.readString(offset)) as P;
    case 20:
      return (reader.readStringOrNull(offset)) as P;
    case 21:
      return (reader.readString(offset)) as P;
    case 22:
      return (reader.readLong(offset)) as P;
    case 23:
      return (reader.readString(offset)) as P;
    case 24:
      return (reader.readString(offset)) as P;
    case 25:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _productLocalGetId(ProductLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _productLocalGetLinks(ProductLocal object) {
  return [];
}

void _productLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  ProductLocal object,
) {
  object.isarId = id;
}

extension ProductLocalByIndex on IsarCollection<ProductLocal> {
  Future<ProductLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  ProductLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<ProductLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<ProductLocal?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(ProductLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(ProductLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<ProductLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(List<ProductLocal> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<ProductLocal?> getBySku(String sku) {
    return getByIndex(r'sku', [sku]);
  }

  ProductLocal? getBySkuSync(String sku) {
    return getByIndexSync(r'sku', [sku]);
  }

  Future<bool> deleteBySku(String sku) {
    return deleteByIndex(r'sku', [sku]);
  }

  bool deleteBySkuSync(String sku) {
    return deleteByIndexSync(r'sku', [sku]);
  }

  Future<List<ProductLocal?>> getAllBySku(List<String> skuValues) {
    final values = skuValues.map((e) => [e]).toList();
    return getAllByIndex(r'sku', values);
  }

  List<ProductLocal?> getAllBySkuSync(List<String> skuValues) {
    final values = skuValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'sku', values);
  }

  Future<int> deleteAllBySku(List<String> skuValues) {
    final values = skuValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'sku', values);
  }

  int deleteAllBySkuSync(List<String> skuValues) {
    final values = skuValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'sku', values);
  }

  Future<Id> putBySku(ProductLocal object) {
    return putByIndex(r'sku', object);
  }

  Id putBySkuSync(ProductLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'sku', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllBySku(List<ProductLocal> objects) {
    return putAllByIndex(r'sku', objects);
  }

  List<Id> putAllBySkuSync(
    List<ProductLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'sku', objects, saveLinks: saveLinks);
  }
}

extension ProductLocalQueryWhereSort
    on QueryBuilder<ProductLocal, ProductLocal, QWhere> {
  QueryBuilder<ProductLocal, ProductLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ProductLocalQueryWhere
    on QueryBuilder<ProductLocal, ProductLocal, QWhereClause> {
  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> isarIdNotEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> isarIdGreaterThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> isarIdLessThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> idNotEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> skuEqualTo(
    String sku,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'sku', value: [sku]),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> skuNotEqualTo(
    String sku,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sku',
                lower: [],
                upper: [sku],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sku',
                lower: [sku],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sku',
                lower: [sku],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sku',
                lower: [],
                upper: [sku],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> barcodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'barcode', value: [null]),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause>
  barcodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'barcode',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> barcodeEqualTo(
    String? barcode,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'barcode', value: [barcode]),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> barcodeNotEqualTo(
    String? barcode,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barcode',
                lower: [],
                upper: [barcode],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barcode',
                lower: [barcode],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barcode',
                lower: [barcode],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barcode',
                lower: [],
                upper: [barcode],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause> categoryIdEqualTo(
    String categoryId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'categoryId', value: [categoryId]),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterWhereClause>
  categoryIdNotEqualTo(String categoryId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId',
                lower: [],
                upper: [categoryId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId',
                lower: [categoryId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId',
                lower: [categoryId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId',
                lower: [],
                upper: [categoryId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension ProductLocalQueryFilter
    on QueryBuilder<ProductLocal, ProductLocal, QFilterCondition> {
  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMaxQtyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'b2bMaxQty', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMaxQtyGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'b2bMaxQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMaxQtyLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'b2bMaxQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMaxQtyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'b2bMaxQty',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMinQtyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'b2bMinQty', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMinQtyGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'b2bMinQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMinQtyLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'b2bMinQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  b2bMinQtyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'b2bMinQty',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'barcode'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'barcode'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'barcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'barcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'barcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'barcode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'barcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'barcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'barcode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'barcode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'barcode', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  barcodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'barcode', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'categoryId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'categoryId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'categoryId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'categoryId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'categoryId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'categoryId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'categoryId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'categoryId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'categoryId', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  categoryIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'categoryId', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'defaultRackId'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'defaultRackId'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'defaultRackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'defaultRackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'defaultRackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'defaultRackId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'defaultRackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'defaultRackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'defaultRackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'defaultRackId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'defaultRackId', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  defaultRackIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'defaultRackId', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deletedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deletedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'deletedAt'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deletedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deletedAt', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deletedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deletedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deletedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deletedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deletedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deskripsi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'deskripsi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'deskripsi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deskripsi', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  deskripsiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'deskripsi', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaBeliEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'hargaBeli',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaBeliGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'hargaBeli',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaBeliLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'hargaBeli',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaBeliBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'hargaBeli',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaJualEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'hargaJual',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaJualGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'hargaJual',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaJualLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'hargaJual',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  hargaJualBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'hargaJual',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isActive', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> isarIdEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  isarIdGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  isarIdLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'localPhotoPath'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'localPhotoPath'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'localPhotoPath',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'localPhotoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'localPhotoPath',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'localPhotoPath', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  localPhotoPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'localPhotoPath', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> merekEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'merek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  merekGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'merek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> merekLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'merek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> merekBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'merek',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  merekStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'merek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> merekEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'merek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> merekContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'merek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> merekMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'merek',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  merekIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'merek', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  merekIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'merek', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  minStokEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'minStok', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  minStokGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'minStok',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  minStokLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'minStok',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  minStokBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'minStok',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaProduk',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaProduk',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaProduk',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaProduk',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaProduk',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaProduk',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaProduk',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaProduk',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaProduk', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  namaProdukIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaProduk', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'photoUrl'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'photoUrl'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'photoUrl',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'photoUrl',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'photoUrl', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  photoUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'photoUrl', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMaxQtyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'posMaxQty', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMaxQtyGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'posMaxQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMaxQtyLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'posMaxQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMaxQtyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'posMaxQty',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMinQtyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'posMinQty', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMinQtyGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'posMinQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMinQtyLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'posMinQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  posMinQtyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'posMinQty',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> satuanEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'satuan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  satuanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'satuan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  satuanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'satuan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> satuanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'satuan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  satuanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'satuan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  satuanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'satuan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  satuanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'satuan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> satuanMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'satuan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  satuanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  satuanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'sku',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  skuGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'sku',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'sku',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'sku',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'sku',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'sku',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'sku',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'sku',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition> skuIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sku', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  skuIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sku', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'supplierId'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'supplierId'),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'supplierId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'supplierId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'supplierId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'supplierId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'supplierId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'supplierId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'supplierId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'supplierId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'supplierId', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  supplierIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'supplierId', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxPercentEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'taxPercent', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxPercentGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'taxPercent',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxPercentLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'taxPercent',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxPercentBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'taxPercent',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'taxType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'taxType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'taxType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'taxType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'taxType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'taxType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'taxType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'taxType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'taxType', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  taxTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'taxType', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'typeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'typeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'typeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'typeLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'typeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'typeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'typeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'typeLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'typeLabel', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  typeLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'typeLabel', value: ''),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension ProductLocalQueryObject
    on QueryBuilder<ProductLocal, ProductLocal, QFilterCondition> {}

extension ProductLocalQueryLinks
    on QueryBuilder<ProductLocal, ProductLocal, QFilterCondition> {}

extension ProductLocalQuerySortBy
    on QueryBuilder<ProductLocal, ProductLocal, QSortBy> {
  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByB2bMaxQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMaxQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByB2bMaxQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMaxQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByB2bMinQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMinQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByB2bMinQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMinQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByBarcode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barcode', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByBarcodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barcode', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByDefaultRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultRackId', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortByDefaultRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultRackId', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByDeskripsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByDeskripsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByHargaBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByHargaBeliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByHargaJual() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByHargaJualDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortByLocalPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortByLocalPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByMerek() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'merek', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByMerekDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'merek', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByMinStok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minStok', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByMinStokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minStok', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByNamaProduk() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaProduk', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortByNamaProdukDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaProduk', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByPosMaxQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMaxQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByPosMaxQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMaxQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByPosMinQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMinQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByPosMinQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMinQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortBySatuan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortBySatuanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortBySku() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sku', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortBySkuDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sku', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortBySupplierId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortBySupplierIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByTaxPercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxPercent', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  sortByTaxPercentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxPercent', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByTaxType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxType', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByTaxTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxType', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByTypeLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'typeLabel', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByTypeLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'typeLabel', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension ProductLocalQuerySortThenBy
    on QueryBuilder<ProductLocal, ProductLocal, QSortThenBy> {
  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByB2bMaxQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMaxQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByB2bMaxQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMaxQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByB2bMinQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMinQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByB2bMinQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'b2bMinQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByBarcode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barcode', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByBarcodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barcode', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByDefaultRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultRackId', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenByDefaultRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultRackId', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByDeskripsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByDeskripsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deskripsi', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByHargaBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByHargaBeliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByHargaJual() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByHargaJualDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenByLocalPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenByLocalPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByMerek() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'merek', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByMerekDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'merek', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByMinStok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minStok', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByMinStokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minStok', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByNamaProduk() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaProduk', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenByNamaProdukDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaProduk', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByPosMaxQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMaxQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByPosMaxQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMaxQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByPosMinQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMinQty', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByPosMinQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'posMinQty', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenBySatuan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenBySatuanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenBySku() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sku', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenBySkuDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sku', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenBySupplierId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenBySupplierIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByTaxPercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxPercent', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy>
  thenByTaxPercentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxPercent', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByTaxType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxType', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByTaxTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxType', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByTypeLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'typeLabel', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByTypeLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'typeLabel', Sort.desc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension ProductLocalQueryWhereDistinct
    on QueryBuilder<ProductLocal, ProductLocal, QDistinct> {
  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByB2bMaxQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'b2bMaxQty');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByB2bMinQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'b2bMinQty');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByBarcode({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'barcode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByCategoryId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'categoryId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByDefaultRackId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'defaultRackId',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deletedAt');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByDeskripsi({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deskripsi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByHargaBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hargaBeli');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByHargaJual() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hargaJual');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByLocalPhotoPath({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'localPhotoPath',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByMerek({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'merek', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByMinStok() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'minStok');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByNamaProduk({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaProduk', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByPhotoUrl({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'photoUrl', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByPosMaxQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'posMaxQty');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByPosMinQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'posMinQty');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctBySatuan({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'satuan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctBySku({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sku', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctBySupplierId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'supplierId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByTaxPercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'taxPercent');
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByTaxType({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'taxType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByTypeLabel({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'typeLabel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductLocal, ProductLocal, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension ProductLocalQueryProperty
    on QueryBuilder<ProductLocal, ProductLocal, QQueryProperty> {
  QueryBuilder<ProductLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<ProductLocal, int, QQueryOperations> b2bMaxQtyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'b2bMaxQty');
    });
  }

  QueryBuilder<ProductLocal, int, QQueryOperations> b2bMinQtyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'b2bMinQty');
    });
  }

  QueryBuilder<ProductLocal, String?, QQueryOperations> barcodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'barcode');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> categoryIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'categoryId');
    });
  }

  QueryBuilder<ProductLocal, String?, QQueryOperations>
  defaultRackIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultRackId');
    });
  }

  QueryBuilder<ProductLocal, DateTime?, QQueryOperations> deletedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deletedAt');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> deskripsiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deskripsi');
    });
  }

  QueryBuilder<ProductLocal, double, QQueryOperations> hargaBeliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hargaBeli');
    });
  }

  QueryBuilder<ProductLocal, double, QQueryOperations> hargaJualProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hargaJual');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ProductLocal, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<ProductLocal, String?, QQueryOperations>
  localPhotoPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localPhotoPath');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> merekProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'merek');
    });
  }

  QueryBuilder<ProductLocal, int, QQueryOperations> minStokProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'minStok');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> namaProdukProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaProduk');
    });
  }

  QueryBuilder<ProductLocal, String?, QQueryOperations> photoUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'photoUrl');
    });
  }

  QueryBuilder<ProductLocal, int, QQueryOperations> posMaxQtyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'posMaxQty');
    });
  }

  QueryBuilder<ProductLocal, int, QQueryOperations> posMinQtyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'posMinQty');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> satuanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'satuan');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> skuProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sku');
    });
  }

  QueryBuilder<ProductLocal, String?, QQueryOperations> supplierIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'supplierId');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<ProductLocal, int, QQueryOperations> taxPercentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'taxPercent');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> taxTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'taxType');
    });
  }

  QueryBuilder<ProductLocal, String, QQueryOperations> typeLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'typeLabel');
    });
  }

  QueryBuilder<ProductLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetInventoryLocalCollection on Isar {
  IsarCollection<InventoryLocal> get inventoryLocals => this.collection();
}

const InventoryLocalSchema = CollectionSchema(
  name: r'InventoryLocal',
  id: -7728381355647449418,
  properties: {
    r'id': PropertySchema(id: 0, name: r'id', type: IsarType.string),
    r'maxCapacity': PropertySchema(
      id: 1,
      name: r'maxCapacity',
      type: IsarType.long,
    ),
    r'productId': PropertySchema(
      id: 2,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyStok': PropertySchema(id: 3, name: r'qtyStok', type: IsarType.long),
    r'rackId': PropertySchema(id: 4, name: r'rackId', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 5,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 6,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 7,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _inventoryLocalEstimateSize,
  serialize: _inventoryLocalSerialize,
  deserialize: _inventoryLocalDeserialize,
  deserializeProp: _inventoryLocalDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'productId': IndexSchema(
      id: 5580769080710688203,
      name: r'productId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'productId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'warehouseId': IndexSchema(
      id: -3759612439572445753,
      name: r'warehouseId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'warehouseId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'rackId': IndexSchema(
      id: -4973139754078343800,
      name: r'rackId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'rackId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _inventoryLocalGetId,
  getLinks: _inventoryLocalGetLinks,
  attach: _inventoryLocalAttach,
  version: '3.4.1',
);

int _inventoryLocalEstimateSize(
  InventoryLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.rackId.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _inventoryLocalSerialize(
  InventoryLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.id);
  writer.writeLong(offsets[1], object.maxCapacity);
  writer.writeString(offsets[2], object.productId);
  writer.writeLong(offsets[3], object.qtyStok);
  writer.writeString(offsets[4], object.rackId);
  writer.writeString(offsets[5], object.syncStatus);
  writer.writeDateTime(offsets[6], object.updatedAt);
  writer.writeString(offsets[7], object.warehouseId);
}

InventoryLocal _inventoryLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = InventoryLocal();
  object.id = reader.readString(offsets[0]);
  object.isarId = id;
  object.maxCapacity = reader.readLong(offsets[1]);
  object.productId = reader.readString(offsets[2]);
  object.qtyStok = reader.readLong(offsets[3]);
  object.rackId = reader.readString(offsets[4]);
  object.syncStatus = reader.readString(offsets[5]);
  object.updatedAt = reader.readDateTime(offsets[6]);
  object.warehouseId = reader.readString(offsets[7]);
  return object;
}

P _inventoryLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _inventoryLocalGetId(InventoryLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _inventoryLocalGetLinks(InventoryLocal object) {
  return [];
}

void _inventoryLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  InventoryLocal object,
) {
  object.isarId = id;
}

extension InventoryLocalByIndex on IsarCollection<InventoryLocal> {
  Future<InventoryLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  InventoryLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<InventoryLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<InventoryLocal?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(InventoryLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(InventoryLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<InventoryLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<InventoryLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }
}

extension InventoryLocalQueryWhereSort
    on QueryBuilder<InventoryLocal, InventoryLocal, QWhere> {
  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension InventoryLocalQueryWhere
    on QueryBuilder<InventoryLocal, InventoryLocal, QWhereClause> {
  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause> isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause> idNotEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [id],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'id',
                lower: [],
                upper: [id],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  productIdEqualTo(String productId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'productId', value: [productId]),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  productIdNotEqualTo(String productId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [],
                upper: [productId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [productId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [productId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [],
                upper: [productId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  warehouseIdEqualTo(String warehouseId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'warehouseId',
          value: [warehouseId],
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  warehouseIdNotEqualTo(String warehouseId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [],
                upper: [warehouseId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [warehouseId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [warehouseId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'warehouseId',
                lower: [],
                upper: [warehouseId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause> rackIdEqualTo(
    String rackId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'rackId', value: [rackId]),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterWhereClause>
  rackIdNotEqualTo(String rackId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'rackId',
                lower: [],
                upper: [rackId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'rackId',
                lower: [rackId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'rackId',
                lower: [rackId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'rackId',
                lower: [],
                upper: [rackId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension InventoryLocalQueryFilter
    on QueryBuilder<InventoryLocal, InventoryLocal, QFilterCondition> {
  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  idLessThan(String value, {bool include = false, bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  idStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  idEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  idContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition> idMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  isarIdGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  isarIdLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  maxCapacityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'maxCapacity', value: value),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  maxCapacityGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'maxCapacity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  maxCapacityLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'maxCapacity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  maxCapacityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'maxCapacity',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'productId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'productId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'productId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'productId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'productId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'productId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'productId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'productId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  qtyStokEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyStok', value: value),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  qtyStokGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyStok',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  qtyStokLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyStok',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  qtyStokBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyStok',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'rackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'rackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'rackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'rackId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'rackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'rackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'rackId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'rackId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rackId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  rackIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'rackId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'warehouseId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'warehouseId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'warehouseId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension InventoryLocalQueryObject
    on QueryBuilder<InventoryLocal, InventoryLocal, QFilterCondition> {}

extension InventoryLocalQueryLinks
    on QueryBuilder<InventoryLocal, InventoryLocal, QFilterCondition> {}

extension InventoryLocalQuerySortBy
    on QueryBuilder<InventoryLocal, InventoryLocal, QSortBy> {
  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByMaxCapacity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxCapacity', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByMaxCapacityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxCapacity', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> sortByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> sortByQtyStok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyStok', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByQtyStokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyStok', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> sortByRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension InventoryLocalQuerySortThenBy
    on QueryBuilder<InventoryLocal, InventoryLocal, QSortThenBy> {
  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByMaxCapacity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxCapacity', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByMaxCapacityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxCapacity', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> thenByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> thenByQtyStok() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyStok', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByQtyStokDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyStok', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> thenByRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension InventoryLocalQueryWhereDistinct
    on QueryBuilder<InventoryLocal, InventoryLocal, QDistinct> {
  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct>
  distinctByMaxCapacity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxCapacity');
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct> distinctByProductId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct> distinctByQtyStok() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtyStok');
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct> distinctByRackId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rackId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<InventoryLocal, InventoryLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension InventoryLocalQueryProperty
    on QueryBuilder<InventoryLocal, InventoryLocal, QQueryProperty> {
  QueryBuilder<InventoryLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<InventoryLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<InventoryLocal, int, QQueryOperations> maxCapacityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxCapacity');
    });
  }

  QueryBuilder<InventoryLocal, String, QQueryOperations> productIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productId');
    });
  }

  QueryBuilder<InventoryLocal, int, QQueryOperations> qtyStokProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtyStok');
    });
  }

  QueryBuilder<InventoryLocal, String, QQueryOperations> rackIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rackId');
    });
  }

  QueryBuilder<InventoryLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<InventoryLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<InventoryLocal, String, QQueryOperations> warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}
