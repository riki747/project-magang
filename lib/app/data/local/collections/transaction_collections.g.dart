// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_collections.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetSalesInvoiceLocalCollection on Isar {
  IsarCollection<SalesInvoiceLocal> get salesInvoiceLocals => this.collection();
}

const SalesInvoiceLocalSchema = CollectionSchema(
  name: r'SalesInvoiceLocal',
  id: 7583829814673330891,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'customerAddress': PropertySchema(
      id: 1,
      name: r'customerAddress',
      type: IsarType.string,
    ),
    r'customerName': PropertySchema(
      id: 2,
      name: r'customerName',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 3, name: r'id', type: IsarType.string),
    r'isWalkIn': PropertySchema(id: 4, name: r'isWalkIn', type: IsarType.bool),
    r'noInvoice': PropertySchema(
      id: 5,
      name: r'noInvoice',
      type: IsarType.string,
    ),
    r'status': PropertySchema(id: 6, name: r'status', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 7,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tanggalInvoice': PropertySchema(
      id: 8,
      name: r'tanggalInvoice',
      type: IsarType.dateTime,
    ),
    r'updatedAt': PropertySchema(
      id: 9,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _salesInvoiceLocalEstimateSize,
  serialize: _salesInvoiceLocalSerialize,
  deserialize: _salesInvoiceLocalDeserialize,
  deserializeProp: _salesInvoiceLocalDeserializeProp,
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
    r'noInvoice': IndexSchema(
      id: 3939532564829459806,
      name: r'noInvoice',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'noInvoice',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _salesInvoiceLocalGetId,
  getLinks: _salesInvoiceLocalGetLinks,
  attach: _salesInvoiceLocalAttach,
  version: '3.4.1',
);

int _salesInvoiceLocalEstimateSize(
  SalesInvoiceLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.customerAddress.length * 3;
  bytesCount += 3 + object.customerName.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.noInvoice.length * 3;
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  return bytesCount;
}

void _salesInvoiceLocalSerialize(
  SalesInvoiceLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeString(offsets[1], object.customerAddress);
  writer.writeString(offsets[2], object.customerName);
  writer.writeString(offsets[3], object.id);
  writer.writeBool(offsets[4], object.isWalkIn);
  writer.writeString(offsets[5], object.noInvoice);
  writer.writeString(offsets[6], object.status);
  writer.writeString(offsets[7], object.syncStatus);
  writer.writeDateTime(offsets[8], object.tanggalInvoice);
  writer.writeDateTime(offsets[9], object.updatedAt);
}

SalesInvoiceLocal _salesInvoiceLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SalesInvoiceLocal();
  object.catatan = reader.readString(offsets[0]);
  object.customerAddress = reader.readString(offsets[1]);
  object.customerName = reader.readString(offsets[2]);
  object.id = reader.readString(offsets[3]);
  object.isWalkIn = reader.readBool(offsets[4]);
  object.isarId = id;
  object.noInvoice = reader.readString(offsets[5]);
  object.status = reader.readString(offsets[6]);
  object.syncStatus = reader.readString(offsets[7]);
  object.tanggalInvoice = reader.readDateTime(offsets[8]);
  object.updatedAt = reader.readDateTime(offsets[9]);
  return object;
}

P _salesInvoiceLocalDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _salesInvoiceLocalGetId(SalesInvoiceLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _salesInvoiceLocalGetLinks(
  SalesInvoiceLocal object,
) {
  return [];
}

void _salesInvoiceLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  SalesInvoiceLocal object,
) {
  object.isarId = id;
}

extension SalesInvoiceLocalByIndex on IsarCollection<SalesInvoiceLocal> {
  Future<SalesInvoiceLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  SalesInvoiceLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<SalesInvoiceLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<SalesInvoiceLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(SalesInvoiceLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(SalesInvoiceLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<SalesInvoiceLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<SalesInvoiceLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<SalesInvoiceLocal?> getByNoInvoice(String noInvoice) {
    return getByIndex(r'noInvoice', [noInvoice]);
  }

  SalesInvoiceLocal? getByNoInvoiceSync(String noInvoice) {
    return getByIndexSync(r'noInvoice', [noInvoice]);
  }

  Future<bool> deleteByNoInvoice(String noInvoice) {
    return deleteByIndex(r'noInvoice', [noInvoice]);
  }

  bool deleteByNoInvoiceSync(String noInvoice) {
    return deleteByIndexSync(r'noInvoice', [noInvoice]);
  }

  Future<List<SalesInvoiceLocal?>> getAllByNoInvoice(
    List<String> noInvoiceValues,
  ) {
    final values = noInvoiceValues.map((e) => [e]).toList();
    return getAllByIndex(r'noInvoice', values);
  }

  List<SalesInvoiceLocal?> getAllByNoInvoiceSync(List<String> noInvoiceValues) {
    final values = noInvoiceValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'noInvoice', values);
  }

  Future<int> deleteAllByNoInvoice(List<String> noInvoiceValues) {
    final values = noInvoiceValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'noInvoice', values);
  }

  int deleteAllByNoInvoiceSync(List<String> noInvoiceValues) {
    final values = noInvoiceValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'noInvoice', values);
  }

  Future<Id> putByNoInvoice(SalesInvoiceLocal object) {
    return putByIndex(r'noInvoice', object);
  }

  Id putByNoInvoiceSync(SalesInvoiceLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'noInvoice', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByNoInvoice(List<SalesInvoiceLocal> objects) {
    return putAllByIndex(r'noInvoice', objects);
  }

  List<Id> putAllByNoInvoiceSync(
    List<SalesInvoiceLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'noInvoice', objects, saveLinks: saveLinks);
  }
}

extension SalesInvoiceLocalQueryWhereSort
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QWhere> {
  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension SalesInvoiceLocalQueryWhere
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QWhereClause> {
  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
  noInvoiceEqualTo(String noInvoice) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'noInvoice', value: [noInvoice]),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterWhereClause>
  noInvoiceNotEqualTo(String noInvoice) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noInvoice',
                lower: [],
                upper: [noInvoice],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noInvoice',
                lower: [noInvoice],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noInvoice',
                lower: [noInvoice],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noInvoice',
                lower: [],
                upper: [noInvoice],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension SalesInvoiceLocalQueryFilter
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QFilterCondition> {
  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'customerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'customerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'customerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'customerAddress',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'customerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'customerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'customerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'customerAddress',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'customerAddress', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerAddressIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'customerAddress', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'customerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'customerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'customerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'customerName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'customerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'customerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'customerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'customerName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'customerName', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  customerNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'customerName', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  isWalkInEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isWalkIn', value: value),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noInvoice',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noInvoice',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noInvoice',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noInvoice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noInvoice',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noInvoice',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noInvoice',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noInvoice',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noInvoice', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  noInvoiceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noInvoice', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  tanggalInvoiceEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalInvoice', value: value),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  tanggalInvoiceGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalInvoice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  tanggalInvoiceLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalInvoice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  tanggalInvoiceBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalInvoice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterFilterCondition>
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

extension SalesInvoiceLocalQueryObject
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QFilterCondition> {}

extension SalesInvoiceLocalQueryLinks
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QFilterCondition> {}

extension SalesInvoiceLocalQuerySortBy
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QSortBy> {
  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByCustomerAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerAddress', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByCustomerAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerAddress', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByCustomerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerName', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByCustomerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerName', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByIsWalkIn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWalkIn', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByIsWalkInDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWalkIn', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByNoInvoice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noInvoice', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByNoInvoiceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noInvoice', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByTanggalInvoice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalInvoice', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByTanggalInvoiceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalInvoice', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SalesInvoiceLocalQuerySortThenBy
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QSortThenBy> {
  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByCustomerAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerAddress', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByCustomerAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerAddress', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByCustomerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerName', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByCustomerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customerName', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByIsWalkIn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWalkIn', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByIsWalkInDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWalkIn', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByNoInvoice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noInvoice', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByNoInvoiceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noInvoice', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByTanggalInvoice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalInvoice', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByTanggalInvoiceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalInvoice', Sort.desc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SalesInvoiceLocalQueryWhereDistinct
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct> {
  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByCatatan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByCustomerAddress({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'customerAddress',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByCustomerName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'customerName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByIsWalkIn() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isWalkIn');
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByNoInvoice({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noInvoice', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByTanggalInvoice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalInvoice');
    });
  }

  QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension SalesInvoiceLocalQueryProperty
    on QueryBuilder<SalesInvoiceLocal, SalesInvoiceLocal, QQueryProperty> {
  QueryBuilder<SalesInvoiceLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<SalesInvoiceLocal, String, QQueryOperations> catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<SalesInvoiceLocal, String, QQueryOperations>
  customerAddressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'customerAddress');
    });
  }

  QueryBuilder<SalesInvoiceLocal, String, QQueryOperations>
  customerNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'customerName');
    });
  }

  QueryBuilder<SalesInvoiceLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<SalesInvoiceLocal, bool, QQueryOperations> isWalkInProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isWalkIn');
    });
  }

  QueryBuilder<SalesInvoiceLocal, String, QQueryOperations>
  noInvoiceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noInvoice');
    });
  }

  QueryBuilder<SalesInvoiceLocal, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<SalesInvoiceLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<SalesInvoiceLocal, DateTime, QQueryOperations>
  tanggalInvoiceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalInvoice');
    });
  }

  QueryBuilder<SalesInvoiceLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetInvoiceItemLocalCollection on Isar {
  IsarCollection<InvoiceItemLocal> get invoiceItemLocals => this.collection();
}

const InvoiceItemLocalSchema = CollectionSchema(
  name: r'InvoiceItemLocal',
  id: -7231254723168934570,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'id': PropertySchema(id: 1, name: r'id', type: IsarType.string),
    r'invoiceId': PropertySchema(
      id: 2,
      name: r'invoiceId',
      type: IsarType.string,
    ),
    r'productId': PropertySchema(
      id: 3,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyDipesan': PropertySchema(
      id: 4,
      name: r'qtyDipesan',
      type: IsarType.long,
    ),
    r'satuan': PropertySchema(id: 5, name: r'satuan', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 6,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 7,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _invoiceItemLocalEstimateSize,
  serialize: _invoiceItemLocalSerialize,
  deserialize: _invoiceItemLocalDeserialize,
  deserializeProp: _invoiceItemLocalDeserializeProp,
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
    r'invoiceId': IndexSchema(
      id: 7861523084118270123,
      name: r'invoiceId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'invoiceId',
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
  },
  links: {},
  embeddedSchemas: {},

  getId: _invoiceItemLocalGetId,
  getLinks: _invoiceItemLocalGetLinks,
  attach: _invoiceItemLocalAttach,
  version: '3.4.1',
);

int _invoiceItemLocalEstimateSize(
  InvoiceItemLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.invoiceId.length * 3;
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.satuan.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  return bytesCount;
}

void _invoiceItemLocalSerialize(
  InvoiceItemLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeString(offsets[1], object.id);
  writer.writeString(offsets[2], object.invoiceId);
  writer.writeString(offsets[3], object.productId);
  writer.writeLong(offsets[4], object.qtyDipesan);
  writer.writeString(offsets[5], object.satuan);
  writer.writeString(offsets[6], object.syncStatus);
  writer.writeDateTime(offsets[7], object.updatedAt);
}

InvoiceItemLocal _invoiceItemLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = InvoiceItemLocal();
  object.catatan = reader.readString(offsets[0]);
  object.id = reader.readString(offsets[1]);
  object.invoiceId = reader.readString(offsets[2]);
  object.isarId = id;
  object.productId = reader.readString(offsets[3]);
  object.qtyDipesan = reader.readLong(offsets[4]);
  object.satuan = reader.readString(offsets[5]);
  object.syncStatus = reader.readString(offsets[6]);
  object.updatedAt = reader.readDateTime(offsets[7]);
  return object;
}

P _invoiceItemLocalDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _invoiceItemLocalGetId(InvoiceItemLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _invoiceItemLocalGetLinks(InvoiceItemLocal object) {
  return [];
}

void _invoiceItemLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  InvoiceItemLocal object,
) {
  object.isarId = id;
}

extension InvoiceItemLocalByIndex on IsarCollection<InvoiceItemLocal> {
  Future<InvoiceItemLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  InvoiceItemLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<InvoiceItemLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<InvoiceItemLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(InvoiceItemLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(InvoiceItemLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<InvoiceItemLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<InvoiceItemLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }
}

extension InvoiceItemLocalQueryWhereSort
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QWhere> {
  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension InvoiceItemLocalQueryWhere
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QWhereClause> {
  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
  invoiceIdEqualTo(String invoiceId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'invoiceId', value: [invoiceId]),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
  invoiceIdNotEqualTo(String invoiceId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [],
                upper: [invoiceId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [invoiceId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [invoiceId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [],
                upper: [invoiceId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
  productIdEqualTo(String productId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'productId', value: [productId]),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterWhereClause>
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
}

extension InvoiceItemLocalQueryFilter
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QFilterCondition> {
  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'invoiceId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'invoiceId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'invoiceId', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  invoiceIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'invoiceId', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  qtyDipesanEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyDipesan', value: value),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  qtyDipesanGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyDipesan',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  qtyDipesanLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyDipesan',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  qtyDipesanBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyDipesan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  satuanEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  satuanBetween(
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  satuanMatches(String pattern, {bool caseSensitive = true}) {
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  satuanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  satuanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterFilterCondition>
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

extension InvoiceItemLocalQueryObject
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QFilterCondition> {}

extension InvoiceItemLocalQueryLinks
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QFilterCondition> {}

extension InvoiceItemLocalQuerySortBy
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QSortBy> {
  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByInvoiceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByInvoiceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByQtyDipesan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyDipesan', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByQtyDipesanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyDipesan', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortBySatuan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortBySatuanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension InvoiceItemLocalQuerySortThenBy
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QSortThenBy> {
  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByInvoiceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByInvoiceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByQtyDipesan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyDipesan', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByQtyDipesanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyDipesan', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenBySatuan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenBySatuanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension InvoiceItemLocalQueryWhereDistinct
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct> {
  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct>
  distinctByCatatan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct>
  distinctByInvoiceId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'invoiceId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct>
  distinctByProductId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct>
  distinctByQtyDipesan() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtyDipesan');
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct> distinctBySatuan({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'satuan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension InvoiceItemLocalQueryProperty
    on QueryBuilder<InvoiceItemLocal, InvoiceItemLocal, QQueryProperty> {
  QueryBuilder<InvoiceItemLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<InvoiceItemLocal, String, QQueryOperations> catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<InvoiceItemLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<InvoiceItemLocal, String, QQueryOperations> invoiceIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'invoiceId');
    });
  }

  QueryBuilder<InvoiceItemLocal, String, QQueryOperations> productIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productId');
    });
  }

  QueryBuilder<InvoiceItemLocal, int, QQueryOperations> qtyDipesanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtyDipesan');
    });
  }

  QueryBuilder<InvoiceItemLocal, String, QQueryOperations> satuanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'satuan');
    });
  }

  QueryBuilder<InvoiceItemLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<InvoiceItemLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetPackingLocalCollection on Isar {
  IsarCollection<PackingLocal> get packingLocals => this.collection();
}

const PackingLocalSchema = CollectionSchema(
  name: r'PackingLocal',
  id: -2790430757919797109,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'id': PropertySchema(id: 1, name: r'id', type: IsarType.string),
    r'invoiceId': PropertySchema(
      id: 2,
      name: r'invoiceId',
      type: IsarType.string,
    ),
    r'items': PropertySchema(
      id: 3,
      name: r'items',
      type: IsarType.objectList,

      target: r'PackingItemEmbed',
    ),
    r'noPacking': PropertySchema(
      id: 4,
      name: r'noPacking',
      type: IsarType.string,
    ),
    r'officerId': PropertySchema(
      id: 5,
      name: r'officerId',
      type: IsarType.string,
    ),
    r'status': PropertySchema(id: 6, name: r'status', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 7,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tanggalPacking': PropertySchema(
      id: 8,
      name: r'tanggalPacking',
      type: IsarType.dateTime,
    ),
    r'totalKoli': PropertySchema(
      id: 9,
      name: r'totalKoli',
      type: IsarType.long,
    ),
    r'updatedAt': PropertySchema(
      id: 10,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _packingLocalEstimateSize,
  serialize: _packingLocalSerialize,
  deserialize: _packingLocalDeserialize,
  deserializeProp: _packingLocalDeserializeProp,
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
    r'noPacking': IndexSchema(
      id: 7530377121061575819,
      name: r'noPacking',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'noPacking',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'invoiceId': IndexSchema(
      id: 7861523084118270123,
      name: r'invoiceId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'invoiceId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {r'PackingItemEmbed': PackingItemEmbedSchema},

  getId: _packingLocalGetId,
  getLinks: _packingLocalGetLinks,
  attach: _packingLocalAttach,
  version: '3.4.1',
);

int _packingLocalEstimateSize(
  PackingLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.invoiceId.length * 3;
  bytesCount += 3 + object.items.length * 3;
  {
    final offsets = allOffsets[PackingItemEmbed]!;
    for (var i = 0; i < object.items.length; i++) {
      final value = object.items[i];
      bytesCount += PackingItemEmbedSchema.estimateSize(
        value,
        offsets,
        allOffsets,
      );
    }
  }
  bytesCount += 3 + object.noPacking.length * 3;
  {
    final value = object.officerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  return bytesCount;
}

void _packingLocalSerialize(
  PackingLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeString(offsets[1], object.id);
  writer.writeString(offsets[2], object.invoiceId);
  writer.writeObjectList<PackingItemEmbed>(
    offsets[3],
    allOffsets,
    PackingItemEmbedSchema.serialize,
    object.items,
  );
  writer.writeString(offsets[4], object.noPacking);
  writer.writeString(offsets[5], object.officerId);
  writer.writeString(offsets[6], object.status);
  writer.writeString(offsets[7], object.syncStatus);
  writer.writeDateTime(offsets[8], object.tanggalPacking);
  writer.writeLong(offsets[9], object.totalKoli);
  writer.writeDateTime(offsets[10], object.updatedAt);
}

PackingLocal _packingLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PackingLocal();
  object.catatan = reader.readString(offsets[0]);
  object.id = reader.readString(offsets[1]);
  object.invoiceId = reader.readString(offsets[2]);
  object.isarId = id;
  object.items =
      reader.readObjectList<PackingItemEmbed>(
        offsets[3],
        PackingItemEmbedSchema.deserialize,
        allOffsets,
        PackingItemEmbed(),
      ) ??
      [];
  object.noPacking = reader.readString(offsets[4]);
  object.officerId = reader.readStringOrNull(offsets[5]);
  object.status = reader.readString(offsets[6]);
  object.syncStatus = reader.readString(offsets[7]);
  object.tanggalPacking = reader.readDateTime(offsets[8]);
  object.totalKoli = reader.readLong(offsets[9]);
  object.updatedAt = reader.readDateTime(offsets[10]);
  return object;
}

P _packingLocalDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readObjectList<PackingItemEmbed>(
                offset,
                PackingItemEmbedSchema.deserialize,
                allOffsets,
                PackingItemEmbed(),
              ) ??
              [])
          as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _packingLocalGetId(PackingLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _packingLocalGetLinks(PackingLocal object) {
  return [];
}

void _packingLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  PackingLocal object,
) {
  object.isarId = id;
}

extension PackingLocalByIndex on IsarCollection<PackingLocal> {
  Future<PackingLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  PackingLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<PackingLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<PackingLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(PackingLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(PackingLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<PackingLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(List<PackingLocal> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<PackingLocal?> getByNoPacking(String noPacking) {
    return getByIndex(r'noPacking', [noPacking]);
  }

  PackingLocal? getByNoPackingSync(String noPacking) {
    return getByIndexSync(r'noPacking', [noPacking]);
  }

  Future<bool> deleteByNoPacking(String noPacking) {
    return deleteByIndex(r'noPacking', [noPacking]);
  }

  bool deleteByNoPackingSync(String noPacking) {
    return deleteByIndexSync(r'noPacking', [noPacking]);
  }

  Future<List<PackingLocal?>> getAllByNoPacking(List<String> noPackingValues) {
    final values = noPackingValues.map((e) => [e]).toList();
    return getAllByIndex(r'noPacking', values);
  }

  List<PackingLocal?> getAllByNoPackingSync(List<String> noPackingValues) {
    final values = noPackingValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'noPacking', values);
  }

  Future<int> deleteAllByNoPacking(List<String> noPackingValues) {
    final values = noPackingValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'noPacking', values);
  }

  int deleteAllByNoPackingSync(List<String> noPackingValues) {
    final values = noPackingValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'noPacking', values);
  }

  Future<Id> putByNoPacking(PackingLocal object) {
    return putByIndex(r'noPacking', object);
  }

  Id putByNoPackingSync(PackingLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'noPacking', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByNoPacking(List<PackingLocal> objects) {
    return putAllByIndex(r'noPacking', objects);
  }

  List<Id> putAllByNoPackingSync(
    List<PackingLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'noPacking', objects, saveLinks: saveLinks);
  }
}

extension PackingLocalQueryWhereSort
    on QueryBuilder<PackingLocal, PackingLocal, QWhere> {
  QueryBuilder<PackingLocal, PackingLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PackingLocalQueryWhere
    on QueryBuilder<PackingLocal, PackingLocal, QWhereClause> {
  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> isarIdNotEqualTo(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> isarIdGreaterThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> isarIdLessThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> isarIdBetween(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> noPackingEqualTo(
    String noPacking,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'noPacking', value: [noPacking]),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause>
  noPackingNotEqualTo(String noPacking) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPacking',
                lower: [],
                upper: [noPacking],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPacking',
                lower: [noPacking],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPacking',
                lower: [noPacking],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPacking',
                lower: [],
                upper: [noPacking],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause> invoiceIdEqualTo(
    String invoiceId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'invoiceId', value: [invoiceId]),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterWhereClause>
  invoiceIdNotEqualTo(String invoiceId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [],
                upper: [invoiceId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [invoiceId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [invoiceId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'invoiceId',
                lower: [],
                upper: [invoiceId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension PackingLocalQueryFilter
    on QueryBuilder<PackingLocal, PackingLocal, QFilterCondition> {
  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idEqualTo(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idStartsWith(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idEndsWith(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idContains(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idMatches(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'invoiceId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'invoiceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'invoiceId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'invoiceId', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  invoiceIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'invoiceId', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> isarIdEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> isarIdBetween(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  itemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, true, length, true);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  itemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, 0, true);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  itemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, false, 999999, true);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  itemsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, length, include);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  itemsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, include, 999999, true);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  itemsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'items',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noPacking',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noPacking',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noPacking',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noPacking',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noPacking',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noPacking',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noPacking',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noPacking',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noPacking', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  noPackingIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noPacking', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'officerId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'officerId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  officerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> statusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> statusBetween(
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> statusMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  tanggalPackingEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalPacking', value: value),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  tanggalPackingGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalPacking',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  tanggalPackingLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalPacking',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  tanggalPackingBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalPacking',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  totalKoliEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'totalKoli', value: value),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  totalKoliGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'totalKoli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  totalKoliLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'totalKoli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  totalKoliBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'totalKoli',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition>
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

extension PackingLocalQueryObject
    on QueryBuilder<PackingLocal, PackingLocal, QFilterCondition> {
  QueryBuilder<PackingLocal, PackingLocal, QAfterFilterCondition> itemsElement(
    FilterQuery<PackingItemEmbed> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'items');
    });
  }
}

extension PackingLocalQueryLinks
    on QueryBuilder<PackingLocal, PackingLocal, QFilterCondition> {}

extension PackingLocalQuerySortBy
    on QueryBuilder<PackingLocal, PackingLocal, QSortBy> {
  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByInvoiceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByInvoiceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByNoPacking() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPacking', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByNoPackingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPacking', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy>
  sortByTanggalPacking() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPacking', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy>
  sortByTanggalPackingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPacking', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByTotalKoli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalKoli', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByTotalKoliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalKoli', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension PackingLocalQuerySortThenBy
    on QueryBuilder<PackingLocal, PackingLocal, QSortThenBy> {
  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByInvoiceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByInvoiceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invoiceId', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByNoPacking() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPacking', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByNoPackingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPacking', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy>
  thenByTanggalPacking() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPacking', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy>
  thenByTanggalPackingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPacking', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByTotalKoli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalKoli', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByTotalKoliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalKoli', Sort.desc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension PackingLocalQueryWhereDistinct
    on QueryBuilder<PackingLocal, PackingLocal, QDistinct> {
  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctByCatatan({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctByInvoiceId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'invoiceId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctByNoPacking({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noPacking', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctByOfficerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'officerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctByStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct>
  distinctByTanggalPacking() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalPacking');
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctByTotalKoli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalKoli');
    });
  }

  QueryBuilder<PackingLocal, PackingLocal, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension PackingLocalQueryProperty
    on QueryBuilder<PackingLocal, PackingLocal, QQueryProperty> {
  QueryBuilder<PackingLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<PackingLocal, String, QQueryOperations> catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<PackingLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PackingLocal, String, QQueryOperations> invoiceIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'invoiceId');
    });
  }

  QueryBuilder<PackingLocal, List<PackingItemEmbed>, QQueryOperations>
  itemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'items');
    });
  }

  QueryBuilder<PackingLocal, String, QQueryOperations> noPackingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noPacking');
    });
  }

  QueryBuilder<PackingLocal, String?, QQueryOperations> officerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'officerId');
    });
  }

  QueryBuilder<PackingLocal, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<PackingLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<PackingLocal, DateTime, QQueryOperations>
  tanggalPackingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalPacking');
    });
  }

  QueryBuilder<PackingLocal, int, QQueryOperations> totalKoliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalKoli');
    });
  }

  QueryBuilder<PackingLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetDeliveryOrderLocalCollection on Isar {
  IsarCollection<DeliveryOrderLocal> get deliveryOrderLocals =>
      this.collection();
}

const DeliveryOrderLocalSchema = CollectionSchema(
  name: r'DeliveryOrderLocal',
  id: 5399662521904402818,
  properties: {
    r'alamatKirim': PropertySchema(
      id: 0,
      name: r'alamatKirim',
      type: IsarType.string,
    ),
    r'catatan': PropertySchema(id: 1, name: r'catatan', type: IsarType.string),
    r'ekspedisi': PropertySchema(
      id: 2,
      name: r'ekspedisi',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 3, name: r'id', type: IsarType.string),
    r'jenisPengiriman': PropertySchema(
      id: 4,
      name: r'jenisPengiriman',
      type: IsarType.string,
    ),
    r'namaSupir': PropertySchema(
      id: 5,
      name: r'namaSupir',
      type: IsarType.string,
    ),
    r'noPolisi': PropertySchema(
      id: 6,
      name: r'noPolisi',
      type: IsarType.string,
    ),
    r'noResi': PropertySchema(id: 7, name: r'noResi', type: IsarType.string),
    r'noSj': PropertySchema(id: 8, name: r'noSj', type: IsarType.string),
    r'officerId': PropertySchema(
      id: 9,
      name: r'officerId',
      type: IsarType.string,
    ),
    r'packingId': PropertySchema(
      id: 10,
      name: r'packingId',
      type: IsarType.string,
    ),
    r'penerimaNama': PropertySchema(
      id: 11,
      name: r'penerimaNama',
      type: IsarType.string,
    ),
    r'status': PropertySchema(id: 12, name: r'status', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 13,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tanggalKirim': PropertySchema(
      id: 14,
      name: r'tanggalKirim',
      type: IsarType.dateTime,
    ),
    r'updatedAt': PropertySchema(
      id: 15,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 16,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _deliveryOrderLocalEstimateSize,
  serialize: _deliveryOrderLocalSerialize,
  deserialize: _deliveryOrderLocalDeserialize,
  deserializeProp: _deliveryOrderLocalDeserializeProp,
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
    r'noSj': IndexSchema(
      id: -2201865792313769209,
      name: r'noSj',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'noSj',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'packingId': IndexSchema(
      id: -5164653720146622901,
      name: r'packingId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'packingId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _deliveryOrderLocalGetId,
  getLinks: _deliveryOrderLocalGetLinks,
  attach: _deliveryOrderLocalAttach,
  version: '3.4.1',
);

int _deliveryOrderLocalEstimateSize(
  DeliveryOrderLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.alamatKirim.length * 3;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.ekspedisi.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.jenisPengiriman.length * 3;
  bytesCount += 3 + object.namaSupir.length * 3;
  bytesCount += 3 + object.noPolisi.length * 3;
  bytesCount += 3 + object.noResi.length * 3;
  bytesCount += 3 + object.noSj.length * 3;
  {
    final value = object.officerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.packingId.length * 3;
  bytesCount += 3 + object.penerimaNama.length * 3;
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _deliveryOrderLocalSerialize(
  DeliveryOrderLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.alamatKirim);
  writer.writeString(offsets[1], object.catatan);
  writer.writeString(offsets[2], object.ekspedisi);
  writer.writeString(offsets[3], object.id);
  writer.writeString(offsets[4], object.jenisPengiriman);
  writer.writeString(offsets[5], object.namaSupir);
  writer.writeString(offsets[6], object.noPolisi);
  writer.writeString(offsets[7], object.noResi);
  writer.writeString(offsets[8], object.noSj);
  writer.writeString(offsets[9], object.officerId);
  writer.writeString(offsets[10], object.packingId);
  writer.writeString(offsets[11], object.penerimaNama);
  writer.writeString(offsets[12], object.status);
  writer.writeString(offsets[13], object.syncStatus);
  writer.writeDateTime(offsets[14], object.tanggalKirim);
  writer.writeDateTime(offsets[15], object.updatedAt);
  writer.writeString(offsets[16], object.warehouseId);
}

DeliveryOrderLocal _deliveryOrderLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DeliveryOrderLocal();
  object.alamatKirim = reader.readString(offsets[0]);
  object.catatan = reader.readString(offsets[1]);
  object.ekspedisi = reader.readString(offsets[2]);
  object.id = reader.readString(offsets[3]);
  object.isarId = id;
  object.jenisPengiriman = reader.readString(offsets[4]);
  object.namaSupir = reader.readString(offsets[5]);
  object.noPolisi = reader.readString(offsets[6]);
  object.noResi = reader.readString(offsets[7]);
  object.noSj = reader.readString(offsets[8]);
  object.officerId = reader.readStringOrNull(offsets[9]);
  object.packingId = reader.readString(offsets[10]);
  object.penerimaNama = reader.readString(offsets[11]);
  object.status = reader.readString(offsets[12]);
  object.syncStatus = reader.readString(offsets[13]);
  object.tanggalKirim = reader.readDateTime(offsets[14]);
  object.updatedAt = reader.readDateTime(offsets[15]);
  object.warehouseId = reader.readString(offsets[16]);
  return object;
}

P _deliveryOrderLocalDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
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
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readDateTime(offset)) as P;
    case 15:
      return (reader.readDateTime(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _deliveryOrderLocalGetId(DeliveryOrderLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _deliveryOrderLocalGetLinks(
  DeliveryOrderLocal object,
) {
  return [];
}

void _deliveryOrderLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  DeliveryOrderLocal object,
) {
  object.isarId = id;
}

extension DeliveryOrderLocalByIndex on IsarCollection<DeliveryOrderLocal> {
  Future<DeliveryOrderLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  DeliveryOrderLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<DeliveryOrderLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<DeliveryOrderLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(DeliveryOrderLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(DeliveryOrderLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<DeliveryOrderLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<DeliveryOrderLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<DeliveryOrderLocal?> getByNoSj(String noSj) {
    return getByIndex(r'noSj', [noSj]);
  }

  DeliveryOrderLocal? getByNoSjSync(String noSj) {
    return getByIndexSync(r'noSj', [noSj]);
  }

  Future<bool> deleteByNoSj(String noSj) {
    return deleteByIndex(r'noSj', [noSj]);
  }

  bool deleteByNoSjSync(String noSj) {
    return deleteByIndexSync(r'noSj', [noSj]);
  }

  Future<List<DeliveryOrderLocal?>> getAllByNoSj(List<String> noSjValues) {
    final values = noSjValues.map((e) => [e]).toList();
    return getAllByIndex(r'noSj', values);
  }

  List<DeliveryOrderLocal?> getAllByNoSjSync(List<String> noSjValues) {
    final values = noSjValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'noSj', values);
  }

  Future<int> deleteAllByNoSj(List<String> noSjValues) {
    final values = noSjValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'noSj', values);
  }

  int deleteAllByNoSjSync(List<String> noSjValues) {
    final values = noSjValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'noSj', values);
  }

  Future<Id> putByNoSj(DeliveryOrderLocal object) {
    return putByIndex(r'noSj', object);
  }

  Id putByNoSjSync(DeliveryOrderLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'noSj', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByNoSj(List<DeliveryOrderLocal> objects) {
    return putAllByIndex(r'noSj', objects);
  }

  List<Id> putAllByNoSjSync(
    List<DeliveryOrderLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'noSj', objects, saveLinks: saveLinks);
  }
}

extension DeliveryOrderLocalQueryWhereSort
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QWhere> {
  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhere>
  anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DeliveryOrderLocalQueryWhere
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QWhereClause> {
  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  noSjEqualTo(String noSj) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'noSj', value: [noSj]),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  noSjNotEqualTo(String noSj) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noSj',
                lower: [],
                upper: [noSj],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noSj',
                lower: [noSj],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noSj',
                lower: [noSj],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noSj',
                lower: [],
                upper: [noSj],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  packingIdEqualTo(String packingId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'packingId', value: [packingId]),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterWhereClause>
  packingIdNotEqualTo(String packingId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'packingId',
                lower: [],
                upper: [packingId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'packingId',
                lower: [packingId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'packingId',
                lower: [packingId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'packingId',
                lower: [],
                upper: [packingId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension DeliveryOrderLocalQueryFilter
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QFilterCondition> {
  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'alamatKirim',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'alamatKirim',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'alamatKirim',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'alamatKirim',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'alamatKirim',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'alamatKirim',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'alamatKirim',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'alamatKirim',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'alamatKirim', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  alamatKirimIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'alamatKirim', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'ekspedisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'ekspedisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'ekspedisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'ekspedisi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'ekspedisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'ekspedisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'ekspedisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'ekspedisi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'ekspedisi', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  ekspedisiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'ekspedisi', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'jenisPengiriman',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'jenisPengiriman',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'jenisPengiriman',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'jenisPengiriman',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'jenisPengiriman',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'jenisPengiriman',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'jenisPengiriman',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'jenisPengiriman',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'jenisPengiriman', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  jenisPengirimanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'jenisPengiriman', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaSupir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaSupir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaSupir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaSupir',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaSupir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaSupir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaSupir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaSupir',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaSupir', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  namaSupirIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaSupir', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noPolisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noPolisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noPolisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noPolisi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noPolisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noPolisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noPolisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noPolisi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noPolisi', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noPolisiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noPolisi', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noResi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noResi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noResi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noResi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noResi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noResi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noResi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noResi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noResi', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noResiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noResi', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noSj',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noSj',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noSj',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noSj',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noSj',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noSj',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noSj',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noSj',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noSj', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  noSjIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noSj', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'officerId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'officerId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  officerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'packingId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'packingId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'packingId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'packingId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'packingId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'packingId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'packingId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'packingId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'packingId', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  packingIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'packingId', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'penerimaNama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'penerimaNama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'penerimaNama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'penerimaNama',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'penerimaNama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'penerimaNama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'penerimaNama',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'penerimaNama',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'penerimaNama', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  penerimaNamaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'penerimaNama', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  tanggalKirimEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalKirim', value: value),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  tanggalKirimGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalKirim',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  tanggalKirimLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalKirim',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  tanggalKirimBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalKirim',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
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

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension DeliveryOrderLocalQueryObject
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QFilterCondition> {}

extension DeliveryOrderLocalQueryLinks
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QFilterCondition> {}

extension DeliveryOrderLocalQuerySortBy
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QSortBy> {
  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByAlamatKirim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatKirim', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByAlamatKirimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatKirim', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByEkspedisi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ekspedisi', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByEkspedisiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ekspedisi', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByJenisPengiriman() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jenisPengiriman', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByJenisPengirimanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jenisPengiriman', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNamaSupir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaSupir', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNamaSupirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaSupir', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNoPolisi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPolisi', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNoPolisiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPolisi', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNoResi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noResi', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNoResiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noResi', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNoSj() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSj', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByNoSjDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSj', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByPackingId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'packingId', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByPackingIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'packingId', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByPenerimaNama() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penerimaNama', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByPenerimaNamaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penerimaNama', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByTanggalKirim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalKirim', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByTanggalKirimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalKirim', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension DeliveryOrderLocalQuerySortThenBy
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QSortThenBy> {
  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByAlamatKirim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatKirim', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByAlamatKirimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alamatKirim', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByEkspedisi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ekspedisi', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByEkspedisiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ekspedisi', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByJenisPengiriman() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jenisPengiriman', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByJenisPengirimanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jenisPengiriman', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNamaSupir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaSupir', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNamaSupirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaSupir', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNoPolisi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPolisi', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNoPolisiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPolisi', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNoResi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noResi', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNoResiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noResi', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNoSj() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSj', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByNoSjDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSj', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByPackingId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'packingId', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByPackingIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'packingId', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByPenerimaNama() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penerimaNama', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByPenerimaNamaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penerimaNama', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByTanggalKirim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalKirim', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByTanggalKirimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalKirim', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension DeliveryOrderLocalQueryWhereDistinct
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct> {
  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByAlamatKirim({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alamatKirim', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByCatatan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByEkspedisi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ekspedisi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByJenisPengiriman({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'jenisPengiriman',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByNamaSupir({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaSupir', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByNoPolisi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noPolisi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByNoResi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noResi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByNoSj({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noSj', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByOfficerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'officerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByPackingId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'packingId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByPenerimaNama({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'penerimaNama', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByTanggalKirim() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalKirim');
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension DeliveryOrderLocalQueryProperty
    on QueryBuilder<DeliveryOrderLocal, DeliveryOrderLocal, QQueryProperty> {
  QueryBuilder<DeliveryOrderLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  alamatKirimProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alamatKirim');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations> catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  ekspedisiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ekspedisi');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  jenisPengirimanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jenisPengiriman');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  namaSupirProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaSupir');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  noPolisiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noPolisi');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations> noResiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noResi');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations> noSjProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noSj');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String?, QQueryOperations>
  officerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'officerId');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  packingIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'packingId');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  penerimaNamaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'penerimaNama');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<DeliveryOrderLocal, DateTime, QQueryOperations>
  tanggalKirimProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalKirim');
    });
  }

  QueryBuilder<DeliveryOrderLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<DeliveryOrderLocal, String, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetPodLocalCollection on Isar {
  IsarCollection<PodLocal> get podLocals => this.collection();
}

const PodLocalSchema = CollectionSchema(
  name: r'PodLocal',
  id: -7488529574345317630,
  properties: {
    r'deliveryOrderId': PropertySchema(
      id: 0,
      name: r'deliveryOrderId',
      type: IsarType.string,
    ),
    r'fotoBuktiUrl': PropertySchema(
      id: 1,
      name: r'fotoBuktiUrl',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 2, name: r'id', type: IsarType.string),
    r'kondisiBarang': PropertySchema(
      id: 3,
      name: r'kondisiBarang',
      type: IsarType.string,
    ),
    r'localPhotoPath': PropertySchema(
      id: 4,
      name: r'localPhotoPath',
      type: IsarType.string,
    ),
    r'namaPenerima': PropertySchema(
      id: 5,
      name: r'namaPenerima',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 6,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tanggalPod': PropertySchema(
      id: 7,
      name: r'tanggalPod',
      type: IsarType.dateTime,
    ),
    r'updatedAt': PropertySchema(
      id: 8,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _podLocalEstimateSize,
  serialize: _podLocalSerialize,
  deserialize: _podLocalDeserialize,
  deserializeProp: _podLocalDeserializeProp,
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
    r'deliveryOrderId': IndexSchema(
      id: -3302357044674164398,
      name: r'deliveryOrderId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'deliveryOrderId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _podLocalGetId,
  getLinks: _podLocalGetLinks,
  attach: _podLocalAttach,
  version: '3.4.1',
);

int _podLocalEstimateSize(
  PodLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.deliveryOrderId.length * 3;
  {
    final value = object.fotoBuktiUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.kondisiBarang.length * 3;
  {
    final value = object.localPhotoPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.namaPenerima.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  return bytesCount;
}

void _podLocalSerialize(
  PodLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.deliveryOrderId);
  writer.writeString(offsets[1], object.fotoBuktiUrl);
  writer.writeString(offsets[2], object.id);
  writer.writeString(offsets[3], object.kondisiBarang);
  writer.writeString(offsets[4], object.localPhotoPath);
  writer.writeString(offsets[5], object.namaPenerima);
  writer.writeString(offsets[6], object.syncStatus);
  writer.writeDateTime(offsets[7], object.tanggalPod);
  writer.writeDateTime(offsets[8], object.updatedAt);
}

PodLocal _podLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PodLocal();
  object.deliveryOrderId = reader.readString(offsets[0]);
  object.fotoBuktiUrl = reader.readStringOrNull(offsets[1]);
  object.id = reader.readString(offsets[2]);
  object.isarId = id;
  object.kondisiBarang = reader.readString(offsets[3]);
  object.localPhotoPath = reader.readStringOrNull(offsets[4]);
  object.namaPenerima = reader.readString(offsets[5]);
  object.syncStatus = reader.readString(offsets[6]);
  object.tanggalPod = reader.readDateTime(offsets[7]);
  object.updatedAt = reader.readDateTime(offsets[8]);
  return object;
}

P _podLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _podLocalGetId(PodLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _podLocalGetLinks(PodLocal object) {
  return [];
}

void _podLocalAttach(IsarCollection<dynamic> col, Id id, PodLocal object) {
  object.isarId = id;
}

extension PodLocalByIndex on IsarCollection<PodLocal> {
  Future<PodLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  PodLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<PodLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<PodLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(PodLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(PodLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<PodLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(List<PodLocal> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<PodLocal?> getByDeliveryOrderId(String deliveryOrderId) {
    return getByIndex(r'deliveryOrderId', [deliveryOrderId]);
  }

  PodLocal? getByDeliveryOrderIdSync(String deliveryOrderId) {
    return getByIndexSync(r'deliveryOrderId', [deliveryOrderId]);
  }

  Future<bool> deleteByDeliveryOrderId(String deliveryOrderId) {
    return deleteByIndex(r'deliveryOrderId', [deliveryOrderId]);
  }

  bool deleteByDeliveryOrderIdSync(String deliveryOrderId) {
    return deleteByIndexSync(r'deliveryOrderId', [deliveryOrderId]);
  }

  Future<List<PodLocal?>> getAllByDeliveryOrderId(
    List<String> deliveryOrderIdValues,
  ) {
    final values = deliveryOrderIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'deliveryOrderId', values);
  }

  List<PodLocal?> getAllByDeliveryOrderIdSync(
    List<String> deliveryOrderIdValues,
  ) {
    final values = deliveryOrderIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'deliveryOrderId', values);
  }

  Future<int> deleteAllByDeliveryOrderId(List<String> deliveryOrderIdValues) {
    final values = deliveryOrderIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'deliveryOrderId', values);
  }

  int deleteAllByDeliveryOrderIdSync(List<String> deliveryOrderIdValues) {
    final values = deliveryOrderIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'deliveryOrderId', values);
  }

  Future<Id> putByDeliveryOrderId(PodLocal object) {
    return putByIndex(r'deliveryOrderId', object);
  }

  Id putByDeliveryOrderIdSync(PodLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'deliveryOrderId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByDeliveryOrderId(List<PodLocal> objects) {
    return putAllByIndex(r'deliveryOrderId', objects);
  }

  List<Id> putAllByDeliveryOrderIdSync(
    List<PodLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'deliveryOrderId', objects, saveLinks: saveLinks);
  }
}

extension PodLocalQueryWhereSort on QueryBuilder<PodLocal, PodLocal, QWhere> {
  QueryBuilder<PodLocal, PodLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PodLocalQueryWhere on QueryBuilder<PodLocal, PodLocal, QWhereClause> {
  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> isarIdNotEqualTo(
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

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> isarIdGreaterThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> isarIdLessThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> isarIdBetween(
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

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> idNotEqualTo(String id) {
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

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> deliveryOrderIdEqualTo(
    String deliveryOrderId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'deliveryOrderId',
          value: [deliveryOrderId],
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterWhereClause> deliveryOrderIdNotEqualTo(
    String deliveryOrderId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'deliveryOrderId',
                lower: [],
                upper: [deliveryOrderId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'deliveryOrderId',
                lower: [deliveryOrderId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'deliveryOrderId',
                lower: [deliveryOrderId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'deliveryOrderId',
                lower: [],
                upper: [deliveryOrderId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension PodLocalQueryFilter
    on QueryBuilder<PodLocal, PodLocal, QFilterCondition> {
  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'deliveryOrderId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deliveryOrderId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deliveryOrderId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deliveryOrderId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'deliveryOrderId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'deliveryOrderId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'deliveryOrderId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'deliveryOrderId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deliveryOrderId', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  deliveryOrderIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'deliveryOrderId', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> fotoBuktiUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'fotoBuktiUrl'),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  fotoBuktiUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'fotoBuktiUrl'),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> fotoBuktiUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'fotoBuktiUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  fotoBuktiUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fotoBuktiUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> fotoBuktiUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fotoBuktiUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> fotoBuktiUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fotoBuktiUrl',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  fotoBuktiUrlStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'fotoBuktiUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> fotoBuktiUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'fotoBuktiUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> fotoBuktiUrlContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'fotoBuktiUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> fotoBuktiUrlMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'fotoBuktiUrl',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  fotoBuktiUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fotoBuktiUrl', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  fotoBuktiUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'fotoBuktiUrl', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idEqualTo(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idStartsWith(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idEndsWith(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idContains(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idMatches(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> isarIdEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> isarIdGreaterThan(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> isarIdLessThan(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> isarIdBetween(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> kondisiBarangEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kondisiBarang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  kondisiBarangGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kondisiBarang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> kondisiBarangLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kondisiBarang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> kondisiBarangBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kondisiBarang',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  kondisiBarangStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kondisiBarang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> kondisiBarangEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kondisiBarang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> kondisiBarangContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kondisiBarang',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> kondisiBarangMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kondisiBarang',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  kondisiBarangIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kondisiBarang', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  kondisiBarangIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kondisiBarang', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  localPhotoPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'localPhotoPath'),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  localPhotoPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'localPhotoPath'),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> localPhotoPathEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> localPhotoPathBetween(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> localPhotoPathMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  localPhotoPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'localPhotoPath', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  localPhotoPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'localPhotoPath', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> namaPenerimaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'namaPenerima',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  namaPenerimaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'namaPenerima',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> namaPenerimaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'namaPenerima',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> namaPenerimaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'namaPenerima',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  namaPenerimaStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'namaPenerima',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> namaPenerimaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'namaPenerima',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> namaPenerimaContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'namaPenerima',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> namaPenerimaMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'namaPenerima',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  namaPenerimaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'namaPenerima', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  namaPenerimaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'namaPenerima', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusEqualTo(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusGreaterThan(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusLessThan(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusBetween(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusEndsWith(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusContains(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusMatches(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> tanggalPodEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalPod', value: value),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> tanggalPodGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalPod',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> tanggalPodLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalPod',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> tanggalPodBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalPod',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> updatedAtEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> updatedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> updatedAtLessThan(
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

  QueryBuilder<PodLocal, PodLocal, QAfterFilterCondition> updatedAtBetween(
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

extension PodLocalQueryObject
    on QueryBuilder<PodLocal, PodLocal, QFilterCondition> {}

extension PodLocalQueryLinks
    on QueryBuilder<PodLocal, PodLocal, QFilterCondition> {}

extension PodLocalQuerySortBy on QueryBuilder<PodLocal, PodLocal, QSortBy> {
  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByDeliveryOrderId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deliveryOrderId', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByDeliveryOrderIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deliveryOrderId', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByFotoBuktiUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fotoBuktiUrl', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByFotoBuktiUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fotoBuktiUrl', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByKondisiBarang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisiBarang', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByKondisiBarangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisiBarang', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByLocalPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByLocalPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByNamaPenerima() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPenerima', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByNamaPenerimaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPenerima', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByTanggalPod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPod', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByTanggalPodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPod', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension PodLocalQuerySortThenBy
    on QueryBuilder<PodLocal, PodLocal, QSortThenBy> {
  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByDeliveryOrderId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deliveryOrderId', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByDeliveryOrderIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deliveryOrderId', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByFotoBuktiUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fotoBuktiUrl', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByFotoBuktiUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fotoBuktiUrl', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByKondisiBarang() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisiBarang', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByKondisiBarangDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisiBarang', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByLocalPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByLocalPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localPhotoPath', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByNamaPenerima() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPenerima', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByNamaPenerimaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaPenerima', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByTanggalPod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPod', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByTanggalPodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPod', Sort.desc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension PodLocalQueryWhereDistinct
    on QueryBuilder<PodLocal, PodLocal, QDistinct> {
  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctByDeliveryOrderId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'deliveryOrderId',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctByFotoBuktiUrl({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fotoBuktiUrl', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctByKondisiBarang({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'kondisiBarang',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctByLocalPhotoPath({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'localPhotoPath',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctByNamaPenerima({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaPenerima', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctByTanggalPod() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalPod');
    });
  }

  QueryBuilder<PodLocal, PodLocal, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension PodLocalQueryProperty
    on QueryBuilder<PodLocal, PodLocal, QQueryProperty> {
  QueryBuilder<PodLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<PodLocal, String, QQueryOperations> deliveryOrderIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deliveryOrderId');
    });
  }

  QueryBuilder<PodLocal, String?, QQueryOperations> fotoBuktiUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fotoBuktiUrl');
    });
  }

  QueryBuilder<PodLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PodLocal, String, QQueryOperations> kondisiBarangProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kondisiBarang');
    });
  }

  QueryBuilder<PodLocal, String?, QQueryOperations> localPhotoPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localPhotoPath');
    });
  }

  QueryBuilder<PodLocal, String, QQueryOperations> namaPenerimaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaPenerima');
    });
  }

  QueryBuilder<PodLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<PodLocal, DateTime, QQueryOperations> tanggalPodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalPod');
    });
  }

  QueryBuilder<PodLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetPurchaseRequestLocalCollection on Isar {
  IsarCollection<PurchaseRequestLocal> get purchaseRequestLocals =>
      this.collection();
}

const PurchaseRequestLocalSchema = CollectionSchema(
  name: r'PurchaseRequestLocal',
  id: 4965484120250931733,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'id': PropertySchema(id: 1, name: r'id', type: IsarType.string),
    r'items': PropertySchema(
      id: 2,
      name: r'items',
      type: IsarType.objectList,

      target: r'PrItemEmbed',
    ),
    r'lampiranFile': PropertySchema(
      id: 3,
      name: r'lampiranFile',
      type: IsarType.string,
    ),
    r'noPoReferensi': PropertySchema(
      id: 4,
      name: r'noPoReferensi',
      type: IsarType.string,
    ),
    r'noPr': PropertySchema(id: 5, name: r'noPr', type: IsarType.string),
    r'officerId': PropertySchema(
      id: 6,
      name: r'officerId',
      type: IsarType.string,
    ),
    r'status': PropertySchema(id: 7, name: r'status', type: IsarType.string),
    r'supplierId': PropertySchema(
      id: 8,
      name: r'supplierId',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 9,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tanggalPengiriman': PropertySchema(
      id: 10,
      name: r'tanggalPengiriman',
      type: IsarType.dateTime,
    ),
    r'tanggalPr': PropertySchema(
      id: 11,
      name: r'tanggalPr',
      type: IsarType.dateTime,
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

  estimateSize: _purchaseRequestLocalEstimateSize,
  serialize: _purchaseRequestLocalSerialize,
  deserialize: _purchaseRequestLocalDeserialize,
  deserializeProp: _purchaseRequestLocalDeserializeProp,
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
    r'noPr': IndexSchema(
      id: 121332318205889304,
      name: r'noPr',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'noPr',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {r'PrItemEmbed': PrItemEmbedSchema},

  getId: _purchaseRequestLocalGetId,
  getLinks: _purchaseRequestLocalGetLinks,
  attach: _purchaseRequestLocalAttach,
  version: '3.4.1',
);

int _purchaseRequestLocalEstimateSize(
  PurchaseRequestLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.items.length * 3;
  {
    final offsets = allOffsets[PrItemEmbed]!;
    for (var i = 0; i < object.items.length; i++) {
      final value = object.items[i];
      bytesCount += PrItemEmbedSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  {
    final value = object.lampiranFile;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.noPoReferensi;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.noPr.length * 3;
  {
    final value = object.officerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.length * 3;
  {
    final value = object.supplierId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _purchaseRequestLocalSerialize(
  PurchaseRequestLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeString(offsets[1], object.id);
  writer.writeObjectList<PrItemEmbed>(
    offsets[2],
    allOffsets,
    PrItemEmbedSchema.serialize,
    object.items,
  );
  writer.writeString(offsets[3], object.lampiranFile);
  writer.writeString(offsets[4], object.noPoReferensi);
  writer.writeString(offsets[5], object.noPr);
  writer.writeString(offsets[6], object.officerId);
  writer.writeString(offsets[7], object.status);
  writer.writeString(offsets[8], object.supplierId);
  writer.writeString(offsets[9], object.syncStatus);
  writer.writeDateTime(offsets[10], object.tanggalPengiriman);
  writer.writeDateTime(offsets[11], object.tanggalPr);
  writer.writeDateTime(offsets[12], object.updatedAt);
  writer.writeString(offsets[13], object.warehouseId);
}

PurchaseRequestLocal _purchaseRequestLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PurchaseRequestLocal();
  object.catatan = reader.readString(offsets[0]);
  object.id = reader.readString(offsets[1]);
  object.isarId = id;
  object.items =
      reader.readObjectList<PrItemEmbed>(
        offsets[2],
        PrItemEmbedSchema.deserialize,
        allOffsets,
        PrItemEmbed(),
      ) ??
      [];
  object.lampiranFile = reader.readStringOrNull(offsets[3]);
  object.noPoReferensi = reader.readStringOrNull(offsets[4]);
  object.noPr = reader.readString(offsets[5]);
  object.officerId = reader.readStringOrNull(offsets[6]);
  object.status = reader.readString(offsets[7]);
  object.supplierId = reader.readStringOrNull(offsets[8]);
  object.syncStatus = reader.readString(offsets[9]);
  object.tanggalPengiriman = reader.readDateTime(offsets[10]);
  object.tanggalPr = reader.readDateTime(offsets[11]);
  object.updatedAt = reader.readDateTime(offsets[12]);
  object.warehouseId = reader.readString(offsets[13]);
  return object;
}

P _purchaseRequestLocalDeserializeProp<P>(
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
      return (reader.readObjectList<PrItemEmbed>(
                offset,
                PrItemEmbedSchema.deserialize,
                allOffsets,
                PrItemEmbed(),
              ) ??
              [])
          as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readDateTime(offset)) as P;
    case 11:
      return (reader.readDateTime(offset)) as P;
    case 12:
      return (reader.readDateTime(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _purchaseRequestLocalGetId(PurchaseRequestLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _purchaseRequestLocalGetLinks(
  PurchaseRequestLocal object,
) {
  return [];
}

void _purchaseRequestLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  PurchaseRequestLocal object,
) {
  object.isarId = id;
}

extension PurchaseRequestLocalByIndex on IsarCollection<PurchaseRequestLocal> {
  Future<PurchaseRequestLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  PurchaseRequestLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<PurchaseRequestLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<PurchaseRequestLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(PurchaseRequestLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(PurchaseRequestLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<PurchaseRequestLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<PurchaseRequestLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<PurchaseRequestLocal?> getByNoPr(String noPr) {
    return getByIndex(r'noPr', [noPr]);
  }

  PurchaseRequestLocal? getByNoPrSync(String noPr) {
    return getByIndexSync(r'noPr', [noPr]);
  }

  Future<bool> deleteByNoPr(String noPr) {
    return deleteByIndex(r'noPr', [noPr]);
  }

  bool deleteByNoPrSync(String noPr) {
    return deleteByIndexSync(r'noPr', [noPr]);
  }

  Future<List<PurchaseRequestLocal?>> getAllByNoPr(List<String> noPrValues) {
    final values = noPrValues.map((e) => [e]).toList();
    return getAllByIndex(r'noPr', values);
  }

  List<PurchaseRequestLocal?> getAllByNoPrSync(List<String> noPrValues) {
    final values = noPrValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'noPr', values);
  }

  Future<int> deleteAllByNoPr(List<String> noPrValues) {
    final values = noPrValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'noPr', values);
  }

  int deleteAllByNoPrSync(List<String> noPrValues) {
    final values = noPrValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'noPr', values);
  }

  Future<Id> putByNoPr(PurchaseRequestLocal object) {
    return putByIndex(r'noPr', object);
  }

  Id putByNoPrSync(PurchaseRequestLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'noPr', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByNoPr(List<PurchaseRequestLocal> objects) {
    return putAllByIndex(r'noPr', objects);
  }

  List<Id> putAllByNoPrSync(
    List<PurchaseRequestLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'noPr', objects, saveLinks: saveLinks);
  }
}

extension PurchaseRequestLocalQueryWhereSort
    on QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QWhere> {
  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhere>
  anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PurchaseRequestLocalQueryWhere
    on QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QWhereClause> {
  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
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

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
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

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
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

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
  noPrEqualTo(String noPr) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'noPr', value: [noPr]),
      );
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterWhereClause>
  noPrNotEqualTo(String noPr) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPr',
                lower: [],
                upper: [noPr],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPr',
                lower: [noPr],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPr',
                lower: [noPr],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noPr',
                lower: [],
                upper: [noPr],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension PurchaseRequestLocalQueryFilter
    on
        QueryBuilder<
          PurchaseRequestLocal,
          PurchaseRequestLocal,
          QFilterCondition
        > {
  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  itemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, true, length, true);
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  itemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, 0, true);
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  itemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, false, 999999, true);
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  itemsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, length, include);
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  itemsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, include, 999999, true);
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  itemsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'items',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lampiranFile'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lampiranFile'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lampiranFile',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lampiranFile',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lampiranFile',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lampiranFile',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'lampiranFile',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'lampiranFile',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'lampiranFile',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'lampiranFile',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lampiranFile', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  lampiranFileIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'lampiranFile', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'noPoReferensi'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'noPoReferensi'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noPoReferensi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noPoReferensi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noPoReferensi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noPoReferensi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noPoReferensi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noPoReferensi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noPoReferensi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noPoReferensi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noPoReferensi', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPoReferensiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noPoReferensi', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noPr',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noPr',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noPr',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noPr',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noPr',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noPr',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noPr',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noPr',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noPr', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  noPrIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noPr', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'officerId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'officerId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  officerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  supplierIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'supplierId'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  supplierIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'supplierId'),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  supplierIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'supplierId', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  supplierIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'supplierId', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPengirimanEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalPengiriman', value: value),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPengirimanGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalPengiriman',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPengirimanLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalPengiriman',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPengirimanBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalPengiriman',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPrEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalPr', value: value),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPrGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalPr',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPrLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalPr',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  tanggalPrBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalPr',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension PurchaseRequestLocalQueryObject
    on
        QueryBuilder<
          PurchaseRequestLocal,
          PurchaseRequestLocal,
          QFilterCondition
        > {
  QueryBuilder<
    PurchaseRequestLocal,
    PurchaseRequestLocal,
    QAfterFilterCondition
  >
  itemsElement(FilterQuery<PrItemEmbed> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'items');
    });
  }
}

extension PurchaseRequestLocalQueryLinks
    on
        QueryBuilder<
          PurchaseRequestLocal,
          PurchaseRequestLocal,
          QFilterCondition
        > {}

extension PurchaseRequestLocalQuerySortBy
    on QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QSortBy> {
  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByLampiranFile() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lampiranFile', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByLampiranFileDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lampiranFile', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByNoPoReferensi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPoReferensi', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByNoPoReferensiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPoReferensi', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByNoPr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPr', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByNoPrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPr', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortBySupplierId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortBySupplierIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByTanggalPengiriman() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPengiriman', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByTanggalPengirimanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPengiriman', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByTanggalPr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPr', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByTanggalPrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPr', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension PurchaseRequestLocalQuerySortThenBy
    on QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QSortThenBy> {
  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByLampiranFile() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lampiranFile', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByLampiranFileDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lampiranFile', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByNoPoReferensi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPoReferensi', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByNoPoReferensiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPoReferensi', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByNoPr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPr', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByNoPrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPr', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenBySupplierId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenBySupplierIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByTanggalPengiriman() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPengiriman', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByTanggalPengirimanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPengiriman', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByTanggalPr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPr', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByTanggalPrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalPr', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension PurchaseRequestLocalQueryWhereDistinct
    on QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct> {
  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByCatatan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctById({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByLampiranFile({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lampiranFile', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByNoPoReferensi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'noPoReferensi',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByNoPr({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noPr', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByOfficerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'officerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctBySupplierId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'supplierId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByTanggalPengiriman() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalPengiriman');
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByTanggalPr() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalPr');
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<PurchaseRequestLocal, PurchaseRequestLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension PurchaseRequestLocalQueryProperty
    on
        QueryBuilder<
          PurchaseRequestLocal,
          PurchaseRequestLocal,
          QQueryProperty
        > {
  QueryBuilder<PurchaseRequestLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String, QQueryOperations>
  catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PurchaseRequestLocal, List<PrItemEmbed>, QQueryOperations>
  itemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'items');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String?, QQueryOperations>
  lampiranFileProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lampiranFile');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String?, QQueryOperations>
  noPoReferensiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noPoReferensi');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String, QQueryOperations> noPrProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noPr');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String?, QQueryOperations>
  officerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'officerId');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String, QQueryOperations>
  statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String?, QQueryOperations>
  supplierIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'supplierId');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<PurchaseRequestLocal, DateTime, QQueryOperations>
  tanggalPengirimanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalPengiriman');
    });
  }

  QueryBuilder<PurchaseRequestLocal, DateTime, QQueryOperations>
  tanggalPrProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalPr');
    });
  }

  QueryBuilder<PurchaseRequestLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<PurchaseRequestLocal, String, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetGoodsReceiptLocalCollection on Isar {
  IsarCollection<GoodsReceiptLocal> get goodsReceiptLocals => this.collection();
}

const GoodsReceiptLocalSchema = CollectionSchema(
  name: r'GoodsReceiptLocal',
  id: -7288236088551265867,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'id': PropertySchema(id: 1, name: r'id', type: IsarType.string),
    r'items': PropertySchema(
      id: 2,
      name: r'items',
      type: IsarType.objectList,

      target: r'GrnItemEmbed',
    ),
    r'kondisi': PropertySchema(id: 3, name: r'kondisi', type: IsarType.string),
    r'kurir': PropertySchema(id: 4, name: r'kurir', type: IsarType.string),
    r'noGrn': PropertySchema(id: 5, name: r'noGrn', type: IsarType.string),
    r'noPo': PropertySchema(id: 6, name: r'noPo', type: IsarType.string),
    r'noSuratJalan': PropertySchema(
      id: 7,
      name: r'noSuratJalan',
      type: IsarType.string,
    ),
    r'officerId': PropertySchema(
      id: 8,
      name: r'officerId',
      type: IsarType.string,
    ),
    r'prId': PropertySchema(id: 9, name: r'prId', type: IsarType.string),
    r'receivedAt': PropertySchema(
      id: 10,
      name: r'receivedAt',
      type: IsarType.dateTime,
    ),
    r'status': PropertySchema(id: 11, name: r'status', type: IsarType.string),
    r'supplierId': PropertySchema(
      id: 12,
      name: r'supplierId',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 13,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tanggalTerima': PropertySchema(
      id: 14,
      name: r'tanggalTerima',
      type: IsarType.dateTime,
    ),
    r'updatedAt': PropertySchema(
      id: 15,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 16,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _goodsReceiptLocalEstimateSize,
  serialize: _goodsReceiptLocalSerialize,
  deserialize: _goodsReceiptLocalDeserialize,
  deserializeProp: _goodsReceiptLocalDeserializeProp,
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
    r'noGrn': IndexSchema(
      id: 376966258491650446,
      name: r'noGrn',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'noGrn',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {r'GrnItemEmbed': GrnItemEmbedSchema},

  getId: _goodsReceiptLocalGetId,
  getLinks: _goodsReceiptLocalGetLinks,
  attach: _goodsReceiptLocalAttach,
  version: '3.4.1',
);

int _goodsReceiptLocalEstimateSize(
  GoodsReceiptLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.items.length * 3;
  {
    final offsets = allOffsets[GrnItemEmbed]!;
    for (var i = 0; i < object.items.length; i++) {
      final value = object.items[i];
      bytesCount += GrnItemEmbedSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.kondisi.length * 3;
  bytesCount += 3 + object.kurir.length * 3;
  bytesCount += 3 + object.noGrn.length * 3;
  bytesCount += 3 + object.noPo.length * 3;
  bytesCount += 3 + object.noSuratJalan.length * 3;
  {
    final value = object.officerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.prId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.supplierId.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _goodsReceiptLocalSerialize(
  GoodsReceiptLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeString(offsets[1], object.id);
  writer.writeObjectList<GrnItemEmbed>(
    offsets[2],
    allOffsets,
    GrnItemEmbedSchema.serialize,
    object.items,
  );
  writer.writeString(offsets[3], object.kondisi);
  writer.writeString(offsets[4], object.kurir);
  writer.writeString(offsets[5], object.noGrn);
  writer.writeString(offsets[6], object.noPo);
  writer.writeString(offsets[7], object.noSuratJalan);
  writer.writeString(offsets[8], object.officerId);
  writer.writeString(offsets[9], object.prId);
  writer.writeDateTime(offsets[10], object.receivedAt);
  writer.writeString(offsets[11], object.status);
  writer.writeString(offsets[12], object.supplierId);
  writer.writeString(offsets[13], object.syncStatus);
  writer.writeDateTime(offsets[14], object.tanggalTerima);
  writer.writeDateTime(offsets[15], object.updatedAt);
  writer.writeString(offsets[16], object.warehouseId);
}

GoodsReceiptLocal _goodsReceiptLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GoodsReceiptLocal();
  object.catatan = reader.readString(offsets[0]);
  object.id = reader.readString(offsets[1]);
  object.isarId = id;
  object.items =
      reader.readObjectList<GrnItemEmbed>(
        offsets[2],
        GrnItemEmbedSchema.deserialize,
        allOffsets,
        GrnItemEmbed(),
      ) ??
      [];
  object.kondisi = reader.readString(offsets[3]);
  object.kurir = reader.readString(offsets[4]);
  object.noGrn = reader.readString(offsets[5]);
  object.noPo = reader.readString(offsets[6]);
  object.noSuratJalan = reader.readString(offsets[7]);
  object.officerId = reader.readStringOrNull(offsets[8]);
  object.prId = reader.readStringOrNull(offsets[9]);
  object.receivedAt = reader.readDateTime(offsets[10]);
  object.status = reader.readString(offsets[11]);
  object.supplierId = reader.readString(offsets[12]);
  object.syncStatus = reader.readString(offsets[13]);
  object.tanggalTerima = reader.readDateTime(offsets[14]);
  object.updatedAt = reader.readDateTime(offsets[15]);
  object.warehouseId = reader.readString(offsets[16]);
  return object;
}

P _goodsReceiptLocalDeserializeProp<P>(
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
      return (reader.readObjectList<GrnItemEmbed>(
                offset,
                GrnItemEmbedSchema.deserialize,
                allOffsets,
                GrnItemEmbed(),
              ) ??
              [])
          as P;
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
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readDateTime(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readDateTime(offset)) as P;
    case 15:
      return (reader.readDateTime(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _goodsReceiptLocalGetId(GoodsReceiptLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _goodsReceiptLocalGetLinks(
  GoodsReceiptLocal object,
) {
  return [];
}

void _goodsReceiptLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  GoodsReceiptLocal object,
) {
  object.isarId = id;
}

extension GoodsReceiptLocalByIndex on IsarCollection<GoodsReceiptLocal> {
  Future<GoodsReceiptLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  GoodsReceiptLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<GoodsReceiptLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<GoodsReceiptLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(GoodsReceiptLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(GoodsReceiptLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<GoodsReceiptLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<GoodsReceiptLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<GoodsReceiptLocal?> getByNoGrn(String noGrn) {
    return getByIndex(r'noGrn', [noGrn]);
  }

  GoodsReceiptLocal? getByNoGrnSync(String noGrn) {
    return getByIndexSync(r'noGrn', [noGrn]);
  }

  Future<bool> deleteByNoGrn(String noGrn) {
    return deleteByIndex(r'noGrn', [noGrn]);
  }

  bool deleteByNoGrnSync(String noGrn) {
    return deleteByIndexSync(r'noGrn', [noGrn]);
  }

  Future<List<GoodsReceiptLocal?>> getAllByNoGrn(List<String> noGrnValues) {
    final values = noGrnValues.map((e) => [e]).toList();
    return getAllByIndex(r'noGrn', values);
  }

  List<GoodsReceiptLocal?> getAllByNoGrnSync(List<String> noGrnValues) {
    final values = noGrnValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'noGrn', values);
  }

  Future<int> deleteAllByNoGrn(List<String> noGrnValues) {
    final values = noGrnValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'noGrn', values);
  }

  int deleteAllByNoGrnSync(List<String> noGrnValues) {
    final values = noGrnValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'noGrn', values);
  }

  Future<Id> putByNoGrn(GoodsReceiptLocal object) {
    return putByIndex(r'noGrn', object);
  }

  Id putByNoGrnSync(GoodsReceiptLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'noGrn', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByNoGrn(List<GoodsReceiptLocal> objects) {
    return putAllByIndex(r'noGrn', objects);
  }

  List<Id> putAllByNoGrnSync(
    List<GoodsReceiptLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'noGrn', objects, saveLinks: saveLinks);
  }
}

extension GoodsReceiptLocalQueryWhereSort
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QWhere> {
  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GoodsReceiptLocalQueryWhere
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QWhereClause> {
  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
  noGrnEqualTo(String noGrn) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'noGrn', value: [noGrn]),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterWhereClause>
  noGrnNotEqualTo(String noGrn) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noGrn',
                lower: [],
                upper: [noGrn],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noGrn',
                lower: [noGrn],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noGrn',
                lower: [noGrn],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noGrn',
                lower: [],
                upper: [noGrn],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension GoodsReceiptLocalQueryFilter
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QFilterCondition> {
  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  itemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, true, length, true);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  itemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, 0, true);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  itemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, false, 999999, true);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  itemsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, length, include);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  itemsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, include, 999999, true);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  itemsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'items',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kondisi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kondisi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kondisi', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kondisiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kondisi', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kurir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kurir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kurir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kurir',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kurir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kurir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kurir',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kurir',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kurir', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  kurirIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kurir', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noGrn',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noGrn',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noGrn',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noGrn',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noGrn',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noGrn',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noGrn',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noGrn',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noGrn', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noGrnIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noGrn', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noPo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noPo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noPo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noPo',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noPo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noPo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noPo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noPo',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noPo', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noPoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noPo', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noSuratJalan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noSuratJalan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noSuratJalan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noSuratJalan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noSuratJalan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noSuratJalan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noSuratJalan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noSuratJalan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noSuratJalan', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  noSuratJalanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noSuratJalan', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'officerId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'officerId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  officerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'prId'),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'prId'),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'prId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'prId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'prId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'prId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'prId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'prId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'prId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'prId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'prId', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  prIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'prId', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  receivedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'receivedAt', value: value),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  receivedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'receivedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  receivedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'receivedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  receivedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'receivedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  supplierIdEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  supplierIdGreaterThan(
    String value, {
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  supplierIdLessThan(
    String value, {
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  supplierIdBetween(
    String lower,
    String upper, {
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  supplierIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'supplierId', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  supplierIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'supplierId', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  tanggalTerimaEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalTerima', value: value),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  tanggalTerimaGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalTerima',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  tanggalTerimaLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalTerima',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  tanggalTerimaBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalTerima',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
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

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension GoodsReceiptLocalQueryObject
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QFilterCondition> {
  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterFilterCondition>
  itemsElement(FilterQuery<GrnItemEmbed> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'items');
    });
  }
}

extension GoodsReceiptLocalQueryLinks
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QFilterCondition> {}

extension GoodsReceiptLocalQuerySortBy
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QSortBy> {
  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByKondisi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisi', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByKondisiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisi', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByKurir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kurir', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByKurirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kurir', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByNoGrn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noGrn', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByNoGrnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noGrn', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByNoPo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPo', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByNoPoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPo', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByNoSuratJalan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSuratJalan', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByNoSuratJalanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSuratJalan', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByPrId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByPrIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prId', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByReceivedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByReceivedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortBySupplierId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortBySupplierIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByTanggalTerima() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalTerima', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByTanggalTerimaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalTerima', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension GoodsReceiptLocalQuerySortThenBy
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QSortThenBy> {
  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByKondisi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisi', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByKondisiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kondisi', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByKurir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kurir', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByKurirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kurir', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByNoGrn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noGrn', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByNoGrnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noGrn', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByNoPo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPo', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByNoPoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noPo', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByNoSuratJalan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSuratJalan', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByNoSuratJalanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noSuratJalan', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByPrId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByPrIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prId', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByReceivedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByReceivedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenBySupplierId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenBySupplierIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supplierId', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByTanggalTerima() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalTerima', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByTanggalTerimaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalTerima', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension GoodsReceiptLocalQueryWhereDistinct
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct> {
  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByCatatan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByKondisi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kondisi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByKurir({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kurir', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByNoGrn({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noGrn', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct> distinctByNoPo({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noPo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByNoSuratJalan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noSuratJalan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByOfficerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'officerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct> distinctByPrId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'prId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByReceivedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'receivedAt');
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctBySupplierId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'supplierId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByTanggalTerima() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalTerima');
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension GoodsReceiptLocalQueryProperty
    on QueryBuilder<GoodsReceiptLocal, GoodsReceiptLocal, QQueryProperty> {
  QueryBuilder<GoodsReceiptLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations> catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GoodsReceiptLocal, List<GrnItemEmbed>, QQueryOperations>
  itemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'items');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations> kondisiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kondisi');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations> kurirProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kurir');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations> noGrnProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noGrn');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations> noPoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noPo');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations>
  noSuratJalanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noSuratJalan');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String?, QQueryOperations>
  officerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'officerId');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String?, QQueryOperations> prIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'prId');
    });
  }

  QueryBuilder<GoodsReceiptLocal, DateTime, QQueryOperations>
  receivedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'receivedAt');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations>
  supplierIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'supplierId');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<GoodsReceiptLocal, DateTime, QQueryOperations>
  tanggalTerimaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalTerima');
    });
  }

  QueryBuilder<GoodsReceiptLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<GoodsReceiptLocal, String, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetGrnCorrectionLocalCollection on Isar {
  IsarCollection<GrnCorrectionLocal> get grnCorrectionLocals =>
      this.collection();
}

const GrnCorrectionLocalSchema = CollectionSchema(
  name: r'GrnCorrectionLocal',
  id: 2672027528552342689,
  properties: {
    r'alasanKoreksi': PropertySchema(
      id: 0,
      name: r'alasanKoreksi',
      type: IsarType.string,
    ),
    r'correctedAt': PropertySchema(
      id: 1,
      name: r'correctedAt',
      type: IsarType.dateTime,
    ),
    r'grnId': PropertySchema(id: 2, name: r'grnId', type: IsarType.string),
    r'id': PropertySchema(id: 3, name: r'id', type: IsarType.string),
    r'officerId': PropertySchema(
      id: 4,
      name: r'officerId',
      type: IsarType.string,
    ),
    r'productId': PropertySchema(
      id: 5,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtySebelum': PropertySchema(
      id: 6,
      name: r'qtySebelum',
      type: IsarType.long,
    ),
    r'qtySesudah': PropertySchema(
      id: 7,
      name: r'qtySesudah',
      type: IsarType.long,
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

  estimateSize: _grnCorrectionLocalEstimateSize,
  serialize: _grnCorrectionLocalSerialize,
  deserialize: _grnCorrectionLocalDeserialize,
  deserializeProp: _grnCorrectionLocalDeserializeProp,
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
    r'grnId': IndexSchema(
      id: 5288535931535294277,
      name: r'grnId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'grnId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _grnCorrectionLocalGetId,
  getLinks: _grnCorrectionLocalGetLinks,
  attach: _grnCorrectionLocalAttach,
  version: '3.4.1',
);

int _grnCorrectionLocalEstimateSize(
  GrnCorrectionLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.alasanKoreksi.length * 3;
  bytesCount += 3 + object.grnId.length * 3;
  bytesCount += 3 + object.id.length * 3;
  {
    final value = object.officerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  return bytesCount;
}

void _grnCorrectionLocalSerialize(
  GrnCorrectionLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.alasanKoreksi);
  writer.writeDateTime(offsets[1], object.correctedAt);
  writer.writeString(offsets[2], object.grnId);
  writer.writeString(offsets[3], object.id);
  writer.writeString(offsets[4], object.officerId);
  writer.writeString(offsets[5], object.productId);
  writer.writeLong(offsets[6], object.qtySebelum);
  writer.writeLong(offsets[7], object.qtySesudah);
  writer.writeString(offsets[8], object.syncStatus);
  writer.writeDateTime(offsets[9], object.updatedAt);
}

GrnCorrectionLocal _grnCorrectionLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GrnCorrectionLocal();
  object.alasanKoreksi = reader.readString(offsets[0]);
  object.correctedAt = reader.readDateTime(offsets[1]);
  object.grnId = reader.readString(offsets[2]);
  object.id = reader.readString(offsets[3]);
  object.isarId = id;
  object.officerId = reader.readStringOrNull(offsets[4]);
  object.productId = reader.readString(offsets[5]);
  object.qtySebelum = reader.readLong(offsets[6]);
  object.qtySesudah = reader.readLong(offsets[7]);
  object.syncStatus = reader.readString(offsets[8]);
  object.updatedAt = reader.readDateTime(offsets[9]);
  return object;
}

P _grnCorrectionLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _grnCorrectionLocalGetId(GrnCorrectionLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _grnCorrectionLocalGetLinks(
  GrnCorrectionLocal object,
) {
  return [];
}

void _grnCorrectionLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  GrnCorrectionLocal object,
) {
  object.isarId = id;
}

extension GrnCorrectionLocalByIndex on IsarCollection<GrnCorrectionLocal> {
  Future<GrnCorrectionLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  GrnCorrectionLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<GrnCorrectionLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<GrnCorrectionLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(GrnCorrectionLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(GrnCorrectionLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<GrnCorrectionLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<GrnCorrectionLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }
}

extension GrnCorrectionLocalQueryWhereSort
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QWhere> {
  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhere>
  anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GrnCorrectionLocalQueryWhere
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QWhereClause> {
  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
  grnIdEqualTo(String grnId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'grnId', value: [grnId]),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterWhereClause>
  grnIdNotEqualTo(String grnId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'grnId',
                lower: [],
                upper: [grnId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'grnId',
                lower: [grnId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'grnId',
                lower: [grnId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'grnId',
                lower: [],
                upper: [grnId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension GrnCorrectionLocalQueryFilter
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QFilterCondition> {
  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'alasanKoreksi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'alasanKoreksi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'alasanKoreksi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'alasanKoreksi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'alasanKoreksi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'alasanKoreksi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'alasanKoreksi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'alasanKoreksi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'alasanKoreksi', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  alasanKoreksiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'alasanKoreksi', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  correctedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'correctedAt', value: value),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  correctedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'correctedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  correctedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'correctedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  correctedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'correctedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'grnId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'grnId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'grnId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'grnId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'grnId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'grnId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'grnId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'grnId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'grnId', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  grnIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'grnId', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'officerId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'officerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'officerId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  officerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySebelumEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtySebelum', value: value),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySebelumGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtySebelum',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySebelumLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtySebelum',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySebelumBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtySebelum',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySesudahEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtySesudah', value: value),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySesudahGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtySesudah',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySesudahLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtySesudah',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  qtySesudahBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtySesudah',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterFilterCondition>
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

extension GrnCorrectionLocalQueryObject
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QFilterCondition> {}

extension GrnCorrectionLocalQueryLinks
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QFilterCondition> {}

extension GrnCorrectionLocalQuerySortBy
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QSortBy> {
  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByAlasanKoreksi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alasanKoreksi', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByAlasanKoreksiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alasanKoreksi', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByCorrectedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'correctedAt', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByCorrectedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'correctedAt', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByGrnId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByGrnIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByQtySebelum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByQtySebelumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByQtySesudah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySesudah', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByQtySesudahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySesudah', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension GrnCorrectionLocalQuerySortThenBy
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QSortThenBy> {
  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByAlasanKoreksi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alasanKoreksi', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByAlasanKoreksiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alasanKoreksi', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByCorrectedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'correctedAt', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByCorrectedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'correctedAt', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByGrnId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByGrnIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByQtySebelum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByQtySebelumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByQtySesudah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySesudah', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByQtySesudahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySesudah', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension GrnCorrectionLocalQueryWhereDistinct
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct> {
  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByAlasanKoreksi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'alasanKoreksi',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByCorrectedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'correctedAt');
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByGrnId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'grnId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByOfficerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'officerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByProductId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByQtySebelum() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtySebelum');
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByQtySesudah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtySesudah');
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension GrnCorrectionLocalQueryProperty
    on QueryBuilder<GrnCorrectionLocal, GrnCorrectionLocal, QQueryProperty> {
  QueryBuilder<GrnCorrectionLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<GrnCorrectionLocal, String, QQueryOperations>
  alasanKoreksiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alasanKoreksi');
    });
  }

  QueryBuilder<GrnCorrectionLocal, DateTime, QQueryOperations>
  correctedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'correctedAt');
    });
  }

  QueryBuilder<GrnCorrectionLocal, String, QQueryOperations> grnIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'grnId');
    });
  }

  QueryBuilder<GrnCorrectionLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GrnCorrectionLocal, String?, QQueryOperations>
  officerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'officerId');
    });
  }

  QueryBuilder<GrnCorrectionLocal, String, QQueryOperations>
  productIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productId');
    });
  }

  QueryBuilder<GrnCorrectionLocal, int, QQueryOperations> qtySebelumProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtySebelum');
    });
  }

  QueryBuilder<GrnCorrectionLocal, int, QQueryOperations> qtySesudahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtySesudah');
    });
  }

  QueryBuilder<GrnCorrectionLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<GrnCorrectionLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const PackingItemEmbedSchema = Schema(
  name: r'PackingItemEmbed',
  id: 1517677330425527524,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'dimensiPLT': PropertySchema(
      id: 1,
      name: r'dimensiPLT',
      type: IsarType.string,
    ),
    r'koliLabel': PropertySchema(
      id: 2,
      name: r'koliLabel',
      type: IsarType.string,
    ),
    r'productId': PropertySchema(
      id: 3,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyPacked': PropertySchema(
      id: 4,
      name: r'qtyPacked',
      type: IsarType.long,
    ),
    r'satuan': PropertySchema(id: 5, name: r'satuan', type: IsarType.string),
  },

  estimateSize: _packingItemEmbedEstimateSize,
  serialize: _packingItemEmbedSerialize,
  deserialize: _packingItemEmbedDeserialize,
  deserializeProp: _packingItemEmbedDeserializeProp,
);

int _packingItemEmbedEstimateSize(
  PackingItemEmbed object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.dimensiPLT.length * 3;
  bytesCount += 3 + object.koliLabel.length * 3;
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.satuan.length * 3;
  return bytesCount;
}

void _packingItemEmbedSerialize(
  PackingItemEmbed object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeString(offsets[1], object.dimensiPLT);
  writer.writeString(offsets[2], object.koliLabel);
  writer.writeString(offsets[3], object.productId);
  writer.writeLong(offsets[4], object.qtyPacked);
  writer.writeString(offsets[5], object.satuan);
}

PackingItemEmbed _packingItemEmbedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PackingItemEmbed();
  object.catatan = reader.readString(offsets[0]);
  object.dimensiPLT = reader.readString(offsets[1]);
  object.koliLabel = reader.readString(offsets[2]);
  object.productId = reader.readString(offsets[3]);
  object.qtyPacked = reader.readLong(offsets[4]);
  object.satuan = reader.readString(offsets[5]);
  return object;
}

P _packingItemEmbedDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension PackingItemEmbedQueryFilter
    on QueryBuilder<PackingItemEmbed, PackingItemEmbed, QFilterCondition> {
  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'dimensiPLT',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'dimensiPLT',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'dimensiPLT',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'dimensiPLT',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'dimensiPLT',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'dimensiPLT',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'dimensiPLT',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'dimensiPLT',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'dimensiPLT', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  dimensiPLTIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'dimensiPLT', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'koliLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'koliLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'koliLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'koliLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'koliLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'koliLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'koliLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'koliLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'koliLabel', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  koliLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'koliLabel', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  qtyPackedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyPacked', value: value),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  qtyPackedGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyPacked',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  qtyPackedLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyPacked',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  qtyPackedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyPacked',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  satuanEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  satuanBetween(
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  satuanMatches(String pattern, {bool caseSensitive = true}) {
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

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  satuanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<PackingItemEmbed, PackingItemEmbed, QAfterFilterCondition>
  satuanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'satuan', value: ''),
      );
    });
  }
}

extension PackingItemEmbedQueryObject
    on QueryBuilder<PackingItemEmbed, PackingItemEmbed, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const PrItemEmbedSchema = Schema(
  name: r'PrItemEmbed',
  id: 3837049814616984886,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'productId': PropertySchema(
      id: 1,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyDiminta': PropertySchema(
      id: 2,
      name: r'qtyDiminta',
      type: IsarType.long,
    ),
    r'remainingQty': PropertySchema(
      id: 3,
      name: r'remainingQty',
      type: IsarType.long,
    ),
    r'satuan': PropertySchema(id: 4, name: r'satuan', type: IsarType.string),
  },

  estimateSize: _prItemEmbedEstimateSize,
  serialize: _prItemEmbedSerialize,
  deserialize: _prItemEmbedDeserialize,
  deserializeProp: _prItemEmbedDeserializeProp,
);

int _prItemEmbedEstimateSize(
  PrItemEmbed object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.satuan.length * 3;
  return bytesCount;
}

void _prItemEmbedSerialize(
  PrItemEmbed object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeString(offsets[1], object.productId);
  writer.writeLong(offsets[2], object.qtyDiminta);
  writer.writeLong(offsets[3], object.remainingQty);
  writer.writeString(offsets[4], object.satuan);
}

PrItemEmbed _prItemEmbedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PrItemEmbed();
  object.catatan = reader.readString(offsets[0]);
  object.productId = reader.readString(offsets[1]);
  object.qtyDiminta = reader.readLong(offsets[2]);
  object.remainingQty = reader.readLong(offsets[3]);
  object.satuan = reader.readString(offsets[4]);
  return object;
}

P _prItemEmbedDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension PrItemEmbedQueryFilter
    on QueryBuilder<PrItemEmbed, PrItemEmbed, QFilterCondition> {
  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> catatanEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  catatanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> catatanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> catatanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catatan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  catatanStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> catatanEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> catatanContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catatan',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> catatanMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catatan',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  qtyDimintaEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyDiminta', value: value),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  qtyDimintaGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyDiminta',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  qtyDimintaLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyDiminta',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  qtyDimintaBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyDiminta',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  remainingQtyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'remainingQty', value: value),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  remainingQtyGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'remainingQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  remainingQtyLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'remainingQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  remainingQtyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'remainingQty',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> satuanEqualTo(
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> satuanLessThan(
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> satuanBetween(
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> satuanEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> satuanContains(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition> satuanMatches(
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

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  satuanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<PrItemEmbed, PrItemEmbed, QAfterFilterCondition>
  satuanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'satuan', value: ''),
      );
    });
  }
}

extension PrItemEmbedQueryObject
    on QueryBuilder<PrItemEmbed, PrItemEmbed, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const GrnItemEmbedSchema = Schema(
  name: r'GrnItemEmbed',
  id: -2788220697099235756,
  properties: {
    r'kondisi': PropertySchema(id: 0, name: r'kondisi', type: IsarType.string),
    r'productId': PropertySchema(
      id: 1,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyAwal': PropertySchema(id: 2, name: r'qtyAwal', type: IsarType.long),
    r'qtyDiterima': PropertySchema(
      id: 3,
      name: r'qtyDiterima',
      type: IsarType.long,
    ),
    r'qtyPo': PropertySchema(id: 4, name: r'qtyPo', type: IsarType.long),
    r'satuan': PropertySchema(id: 5, name: r'satuan', type: IsarType.string),
  },

  estimateSize: _grnItemEmbedEstimateSize,
  serialize: _grnItemEmbedSerialize,
  deserialize: _grnItemEmbedDeserialize,
  deserializeProp: _grnItemEmbedDeserializeProp,
);

int _grnItemEmbedEstimateSize(
  GrnItemEmbed object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.kondisi.length * 3;
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.satuan.length * 3;
  return bytesCount;
}

void _grnItemEmbedSerialize(
  GrnItemEmbed object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.kondisi);
  writer.writeString(offsets[1], object.productId);
  writer.writeLong(offsets[2], object.qtyAwal);
  writer.writeLong(offsets[3], object.qtyDiterima);
  writer.writeLong(offsets[4], object.qtyPo);
  writer.writeString(offsets[5], object.satuan);
}

GrnItemEmbed _grnItemEmbedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GrnItemEmbed();
  object.kondisi = reader.readString(offsets[0]);
  object.productId = reader.readString(offsets[1]);
  object.qtyAwal = reader.readLong(offsets[2]);
  object.qtyDiterima = reader.readLong(offsets[3]);
  object.qtyPo = reader.readLong(offsets[4]);
  object.satuan = reader.readString(offsets[5]);
  return object;
}

P _grnItemEmbedDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension GrnItemEmbedQueryFilter
    on QueryBuilder<GrnItemEmbed, GrnItemEmbed, QFilterCondition> {
  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kondisi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'kondisi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'kondisi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kondisi', value: ''),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  kondisiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'kondisi', value: ''),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyAwalEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyAwal', value: value),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyAwalGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyAwal',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyAwalLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyAwal',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyAwalBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyAwal',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyDiterimaEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyDiterima', value: value),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyDiterimaGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyDiterima',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyDiterimaLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyDiterima',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyDiterimaBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyDiterima',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition> qtyPoEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyPo', value: value),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  qtyPoGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyPo',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition> qtyPoLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyPo',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition> qtyPoBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyPo',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition> satuanEqualTo(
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition> satuanBetween(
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition> satuanMatches(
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

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  satuanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<GrnItemEmbed, GrnItemEmbed, QAfterFilterCondition>
  satuanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'satuan', value: ''),
      );
    });
  }
}

extension GrnItemEmbedQueryObject
    on QueryBuilder<GrnItemEmbed, GrnItemEmbed, QFilterCondition> {}
